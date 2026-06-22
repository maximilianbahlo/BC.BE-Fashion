namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using System.Utilities;

codeunit 5618862 "Purch Order Matrix Item Lot"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Colours Assigned" = R,
        tabledata "BET FN Lot Header" = R,
        tabledata "BET FN Lot Line" = RI,
        tabledata "BET FN Size Runs Assigned" = R,
        tabledata Date = RI,
        tabledata Location = RI,
        tabledata "Purchase Header" = R,
        tabledata "Purchase Line" = RIMD,
        tabledata "Purchase Order Matrix Entry" = RIM,
        tabledata "Purch Matrix Line" = RID;

    /// <summary>
    /// Prompts user to select locations for the purchase matrix, either from a location group or individual locations.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing item and receipt date information</param>
    /// <param name="Date">Date record that will be filled with the expected receipt date</param>
    /// <param name="Location">Location record that will be filled with selected locations</param>
    /// <param name="UseLocationGroup">If true, shows location group selection; if false, shows individual location selection</param>
    /// <returns>True if locations were selected, false if selection was cancelled</returns>
    procedure GetLocations(PurchMatrixHeader: Record "Purch Matrix Header"; var Date: Record Date; var Location: Record Location; UseLocationGroup: Boolean): Boolean
    var
        LocationSelected: Record Location;
        BETFNLocationGroup: Record "BET FN Location Group";
        LocationList: Page "Location List";
        BETFNLocationGroupPage: Page "BET FN Location Group";
        IsHandled: Boolean;
        HandledResult: Boolean;
    begin
        OnBeforeGetLocations(PurchMatrixHeader, Date, Location, UseLocationGroup, IsHandled, HandledResult);
        if IsHandled then
            exit(HandledResult);


        if UseLocationGroup then begin
            Clear(BETFNLocationGroupPage);
            BETFNLocationGroupPage.LookupMode(true);

            if BETFNLocationGroupPage.RunModal() <> Action::LookupOK then
                exit;

            BETFNLocationGroupPage.GetRecord(BETFNLocationGroup);

            BETFNLocationGroup.TestField(Code);

            LocationSelected.Reset();
            LocationSelected.SetFilter(Code, BETFNLocationGroup.GetLocationFilter(BETFNLocationGroup.Code, ''));
        end else begin
            LocationSelected.Reset();
            LocationSelected.SetRange("BET FN Shop", true);
            LocationSelected.SetRange("BET FN Active", true);
            LocationList.SetTableView(LocationSelected);
            LocationList.LookupMode(true);
            if LocationList.RunModal() <> Action::LookupOK then
                exit(false);

            LocationList.SetSelection(LocationSelected);
        end;
        if not LocationSelected.Find('-') then
            exit(false);

        repeat
            if not Location.Get(LocationSelected.Code) then begin
                Location.Init();
                Location.Validate(Code, LocationSelected.Code);
                Location.Insert(false);
            end;
        until LocationSelected.Next() = 0;

        if not Date.Get(Date."Period Type"::Date, PurchMatrixHeader."Expected Receipt Date") then begin
            Date.Init();
            Date.Validate("Period Type", Date."Period Type"::Date);
            Date.Validate("Period Start", PurchMatrixHeader."Expected Receipt Date");
            Date.Insert(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// Calculates the quantity values for each item lot code in the matrix and provides a total.
    /// </summary>
    /// <param name="PurchMatrixLine">The matrix line to calculate values for</param>
    /// <param name="ItemLotCodes">Array of item lot codes to retrieve quantities for (up to 32)</param>
    /// <param name="PurchaseOrderMatrixEntry">Purchase order matrix entries containing the quantity data</param>
    /// <param name="ValueSet">Output array where indices 1-32 contain lot quantities and index 33 contains the total</param>
    internal procedure CalculatePurchaseOrderMatrixValues(var PurchMatrixLine: Record "Purch Matrix Line";
                                                          ItemLotCodes: array[32] of Code[10];
                                                          var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
                                                          var ValueSet: array[33] of Decimal)
    var
        Idx: Integer;
    begin
        Clear(ValueSet);

        for Idx := 1 to ArrayLen(ItemLotCodes) do begin
            if ItemLotCodes[Idx] = '' then
                break;

            GetMatrixQuantity(PurchMatrixLine, ItemLotCodes[Idx], PurchaseOrderMatrixEntry);

            ValueSet[Idx] := PurchaseOrderMatrixEntry.Quantity;
            ValueSet[33] += PurchaseOrderMatrixEntry.Quantity;
        end;
    end;

    /// <summary>
    /// Generates all matrix lines for the purchase matrix based on assigned colours and size runs.
    /// Creates lines for each combination of colour, size run, date, and location.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="Date">Date records containing the expected receipt dates</param>
    /// <param name="Location">Location records containing the target locations</param>
    /// <param name="PurchMatrixLine">Matrix lines record to insert generated lines into</param>
    internal procedure GenerateMatrixLines(PurchMatrixHeader: Record "Purch Matrix Header";
                                           var Date: Record Date;
                                           var Location: Record Location;
                                           var PurchMatrixLine: Record "Purch Matrix Line")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
    begin
        PurchMatrixLine.Reset();
        if not PurchMatrixLine.IsEmpty() then
            PurchMatrixLine.DeleteAll(true);

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", PurchMatrixHeader."Item No.");
        BETFNColoursAssigned.SetLoadFields("Item No.", "Colour Code");
        if not BETFNColoursAssigned.Find('-') then
            exit;

        repeat
            BETFNSizeRunsAssigned.Reset();
            BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run");
            BETFNSizeRunsAssigned.SetRange("Item No.", BETFNColoursAssigned."Item No.");
            BETFNSizeRunsAssigned.SetLoadFields("Size Run");
            if BETFNSizeRunsAssigned.Find('-') then
                repeat
                    this.GenerateMatrixLinesForSizeRun(PurchMatrixHeader, Date, Location, PurchMatrixLine, BETFNSizeRunsAssigned."Size Run", BETFNColoursAssigned."Colour Code");
                until BETFNSizeRunsAssigned.Next() = 0;
        until BETFNColoursAssigned.Next() = 0;
    end;

    local procedure GenerateMatrixLinesForSizeRun(PurchMatrixHeader: Record "Purch Matrix Header"; var Date: Record Date; var Location: Record Location; var PurchMatrixLine: Record "Purch Matrix Line"; SizeRun: Code[10]; ColourCode: Code[35])
    var
        PurchMatrixLineHelper: Record "Purch Matrix Line";
    begin
        Date.Reset();
        if not Date.Find('-') then
            exit;

        repeat
            this.InitializePurchMatrixLineHelperForDate(PurchMatrixHeader, Date, SizeRun, ColourCode, PurchMatrixLineHelper);

            if Location.Find('-') then begin
                this.InsertQuantityTotalLine(PurchMatrixHeader, PurchMatrixLineHelper, PurchMatrixLine);
                this.InsertDistributionDirectionLines(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);
            end;
        until Date.Next() = 0;
    end;

    local procedure InitializePurchMatrixLineHelperForDate(PurchMatrixHeader: Record "Purch Matrix Header"; Date: Record Date; SizeRun: Code[10]; ColourCode: Code[35]; var PurchMatrixLineHelper: Record "Purch Matrix Line")
    begin
        PurchMatrixLineHelper.Init();
        PurchMatrixLineHelper.Validate("Source Type", PurchMatrixHeader."Source Type");
        PurchMatrixLineHelper.Validate("Source No.", PurchMatrixHeader."Source No.");
        PurchMatrixLineHelper.Validate("Source Location Code", PurchMatrixHeader."Location Code");
        PurchMatrixLineHelper.Validate("Location Code", PurchMatrixHeader."Location Code");
        PurchMatrixLineHelper.Validate("Item No.", PurchMatrixHeader."Item No.");
        PurchMatrixLineHelper.Validate(Colour, ColourCode);
        PurchMatrixLineHelper.Validate("Size Run", SizeRun);
        PurchMatrixLineHelper.Validate("Matrix Recording Type", PurchMatrixHeader."Matrix Recording Type");
        PurchMatrixLineHelper.Validate("Expected Receipt Date", Date."Period Start");
    end;

    local procedure InsertQuantityTotalLine(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        PurchMatrixLineHelper.Validate("Location Code", PurchMatrixHeader."Location Code");
        PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::"Quantity (Total)");
        this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);
    end;

    local procedure InsertDistributionDirectionLines(PurchMatrixHeader: Record "Purch Matrix Header"; var Location: Record Location; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        case PurchMatrixHeader."Distribution Direction" of
            PurchMatrixHeader."Distribution Direction"::"Top Down":
                this.InsertTopDownDistributionLines(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);
            PurchMatrixHeader."Distribution Direction"::"Bottom Up":
                this.InsertBottomUpDistributionLines(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);
        end;
    end;

    local procedure InsertTopDownDistributionLines(PurchMatrixHeader: Record "Purch Matrix Header"; var Location: Record Location; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        PurchMatrixLineHelper.Validate("Location Code", PurchMatrixHeader."Location Code");
        PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::"Distribution Hold");
        this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);

        PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::"Quantity to Distribute");
        this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);

        PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::"Distribution Remainder");
        this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);

        this.InsertLocationLines(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);
    end;

    local procedure InsertBottomUpDistributionLines(PurchMatrixHeader: Record "Purch Matrix Header"; var Location: Record Location; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        this.InsertLocationLines(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);
    end;

    local procedure InsertLocationLines(PurchMatrixHeader: Record "Purch Matrix Header"; var Location: Record Location; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        repeat
            if Location.Code = PurchMatrixHeader."Location Code" then
                continue;

            PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::Location);
            PurchMatrixLineHelper.Validate("Location Code", Location.Code);
            PurchMatrixLineHelper.Validate("Location Ranking", Location."BET FN Ranking");
            PurchMatrixLineHelper.Validate("Direct Shipment", Location."BET FN Direct Shipment");

            this.OnGenerateMatrixLines_AfterCopyFieldsFromLocation(PurchMatrixHeader, Location, PurchMatrixLine, PurchMatrixLineHelper);
            this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);
        until Location.Next() = 0;
    end;

    /// <summary>
    /// Gets the next available line number for a new matrix line entry.
    /// </summary>
    /// <param name="PurchMatrixLineHelper">Helper record with the context (not used in current implementation)</param>
    /// <param name="PurchMatrixLine">Existing matrix lines to determine the next line number from</param>
    /// <returns>The next available line number (last line number + 10000)</returns>
    procedure GetNextLineNo(PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line"): Integer
    var
        TempPurchMatrixLine2: Record "Purch Matrix Line" temporary;
        POMErrorHelper: Codeunit "POM Error Helper";
        EntryNo: Integer;
    begin
        case PurchMatrixLineHelper."Line Type" of
            PurchMatrixLineHelper."Line Type"::"Quantity (Total)":
                begin
                    // find the last quantity total line and add 10000
                    EntryNo := 10000;

                    PurchMatrixLine.Reset();
                    PurchMatrixLine.SetRange("Line Type", PurchMatrixLineHelper."Line Type");

                    if PurchMatrixLine.FindLast() then
                        EntryNo := PurchMatrixLine."Line No." + 10000;

                    if EntryNo > 10000 then begin
                        // add empty line before each total quantity line
                        TempPurchMatrixLine2.Copy(PurchMatrixLine, true);

                        TempPurchMatrixLine2.Reset();
                        TempPurchMatrixLine2.SetRange("Line Type", PurchMatrixLineHelper."Line Type");
                        TempPurchMatrixLine2.SetRange("Source Type", PurchMatrixLineHelper."Source Type");
                        TempPurchMatrixLine2.SetRange("Source No.", PurchMatrixLineHelper."Source No.");
                        TempPurchMatrixLine2.SetRange("Item No.", PurchMatrixLineHelper."Item No.");
                        TempPurchMatrixLine2.SetRange(Colour, PurchMatrixLineHelper.Colour);
                        TempPurchMatrixLine2.SetRange("Matrix Recording Type", PurchMatrixLineHelper."Matrix Recording Type");
                        TempPurchMatrixLine2.SetRange("Expected Receipt Date", PurchMatrixLineHelper."Expected Receipt Date");

                        if not TempPurchMatrixLine2.IsEmpty() then begin
                            Clear(TempPurchMatrixLine2);
                            TempPurchMatrixLine2."Source Type" := PurchMatrixLineHelper."Source Type";
                            TempPurchMatrixLine2."Source No." := PurchMatrixLineHelper."Source No.";
                            TempPurchMatrixLine2."Line No." := EntryNo - 1;
                            TempPurchMatrixLine2."Line Type" := TempPurchMatrixLine2."Line Type"::" ";
                            TempPurchMatrixLine2."Item No." := PurchMatrixLineHelper."Item No.";
                            TempPurchMatrixLine2.Colour := PurchMatrixLineHelper.Colour;
                            TempPurchMatrixLine2."Size Run" := PurchMatrixLineHelper."Size Run";
                            TempPurchMatrixLine2."Expected Receipt Date" := PurchMatrixLineHelper."Expected Receipt Date";
                            TempPurchMatrixLine2."Matrix Recording Type" := PurchMatrixLineHelper."Matrix Recording Type";
                            TempPurchMatrixLine2.Insert(false);
                        end;
                    end;
                end;

            else begin
                PurchMatrixLine.Reset();
                PurchMatrixLine.SetRange(Colour, PurchMatrixLineHelper.Colour);
                PurchMatrixLine.SetRange("Size Run", PurchMatrixLineHelper."Size Run");
                PurchMatrixLine.SetRange("Expected Receipt Date", PurchMatrixLineHelper."Expected Receipt Date");
                PurchMatrixLine.SetRange("Matrix Recording Type", PurchMatrixLineHelper."Matrix Recording Type");
                if not PurchMatrixLine.FindLast() then
                    POMErrorHelper.ThrowPurchMatrixLineTotalNotFoundError(PurchMatrixLineHelper.Colour, PurchMatrixLineHelper."Size Run", PurchMatrixLineHelper."Expected Receipt Date");

                EntryNo := PurchMatrixLine."Line No." + 1;
            end;
        end;

        exit(EntryNo);
    end;

    /// <summary>
    /// Allows user to select target locations and copies quantities from the source location to them.
    /// Shows a selection page for target locations and confirms before copying.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary source location line to copy from</param>
    /// <param name="TempBETFNLotLine">Temporary item lot lines for copying</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update</param>
    internal procedure SelectLocationsAndStartCopy(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        TempPurchMatrixLine2: Record "Purch Matrix Line" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        PurchaseOrderMatrixLines: Page "Purchase Order Matrix Lines";
        ThereAreNoTargetLocationsErr: Label 'There are no target locations to copy to. Please select locations first.';
        ReallyCopyLocationsQst: Label 'Really copy all quantities from location %1 to %2 other locations (the existing quantities will be overwritten)?', Comment = '%1: source location, %2: target location count';
    begin
        TempPurchMatrixLine.TestField("Line Type", TempPurchMatrixLine."Line Type"::Location);
        TempPurchMatrixLine.TestField("Item No.");
        TempPurchMatrixLine.TestField(Colour);

        TempPurchMatrixLine2.Copy(TempPurchMatrixLine, true);

        TempPurchMatrixLine2.Reset();
        TempPurchMatrixLine2.FilterGroup(2);
        TempPurchMatrixLine2.SetRange("Item No.", TempPurchMatrixLine."Item No.");
        TempPurchMatrixLine2.SetRange(Colour, TempPurchMatrixLine.Colour);
        TempPurchMatrixLine2.SetRange("Size Run", TempPurchMatrixLine."Size Run");
        TempPurchMatrixLine2.SetRange("Line Type", TempPurchMatrixLine2."Line Type"::Location);
        TempPurchMatrixLine2.SetRange("Matrix Recording Type", TempPurchMatrixLine."Matrix Recording Type");
        TempPurchMatrixLine2.SetFilter("Location Code", '<>%1', TempPurchMatrixLine."Location Code");
        TempPurchMatrixLine2.FilterGroup(0);

        if TempPurchMatrixLine2.IsEmpty() then
            Error(ThereAreNoTargetLocationsErr);

        Clear(PurchaseOrderMatrixLines);
        PurchaseOrderMatrixLines.SetData(TempPurchMatrixLine2);
        PurchaseOrderMatrixLines.LookupMode := true;

        if PurchaseOrderMatrixLines.RunModal() <> Action::LookupOK then
            exit;

        PurchaseOrderMatrixLines.GetSelection(TempPurchMatrixLine2);

        if not ConfirmManagement.GetResponse(StrSubstNo(ReallyCopyLocationsQst, TempPurchMatrixLine."Location Code", TempPurchMatrixLine2.Count()), false) then
            exit;

        this.CopyLocationLineToLocationLines(PurchMatrixHeader, TempPurchMatrixLine, TempPurchMatrixLine2, TempBETFNLotLine, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Copies all lot quantities from one location line to multiple target location lines.
    /// Only works with Bottom Up distribution direction and within the same colour and size run.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header (must have Bottom Up distribution)</param>
    /// <param name="SourcePurchMatrixLine">The source location line to copy quantities from</param>
    /// <param name="TempTargetPurchMatrixLine">Temporary target location lines to copy quantities to</param>
    /// <param name="TempBETFNLotLine">Temporary lot lines to iterate through for copying</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update with copied quantities</param>
    internal procedure CopyLocationLineToLocationLines(PurchMatrixHeader: Record "Purch Matrix Header"; SourcePurchMatrixLine: Record "Purch Matrix Line"; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
        SourceQuantity: Decimal;
        NoTargetLocationLinesSelectedErr: Label 'No target location lines selected to copy to. Please select at least one target location.';
    begin
        PurchMatrixHeader.TestField("Distribution Direction", PurchMatrixHeader."Distribution Direction"::"Bottom Up");

        SourcePurchMatrixLine.TestField("Line Type", SourcePurchMatrixLine."Line Type"::Location);
        SourcePurchMatrixLine.TestField("Location Code");
        SourcePurchMatrixLine.TestField("Item No.");
        SourcePurchMatrixLine.TestField(Colour);

        if not TempTargetPurchMatrixLine.Find('-') then
            Error(NoTargetLocationLinesSelectedErr);

        repeat
            // make sure, we copy inside the current size run only. The size run can be empty if more than one size run is displayed in one matrix line
            TempTargetPurchMatrixLine.TestField("Line Type", TempTargetPurchMatrixLine."Line Type"::Location);
            TempTargetPurchMatrixLine.TestField("Location Code");
            TempTargetPurchMatrixLine.TestField("Item No.", SourcePurchMatrixLine."Item No.");
            TempTargetPurchMatrixLine.TestField(Colour, SourcePurchMatrixLine.Colour);
            TempTargetPurchMatrixLine.TestField("Size Run", SourcePurchMatrixLine."Size Run");

            if TempTargetPurchMatrixLine."Location Code" <> SourcePurchMatrixLine."Location Code" then begin
                TempBETFNLotLine.Reset();
                TempBETFNLotLine.SetRange(Colour, SourcePurchMatrixLine.Colour);
                TempBETFNLotLine.SetRange("Size Run", TempTargetPurchMatrixLine."Size Run");
                if not TempBETFNLotLine.Find('-') then
                    POMErrorHelper.ThrowLotLineNotFoundError(SourcePurchMatrixLine.Colour, TempTargetPurchMatrixLine."Size Run");

                repeat
                    SourceQuantity := this.GetMatrixQuantity(SourcePurchMatrixLine, TempBETFNLotLine."Lot Code", TempPurchaseOrderMatrixEntry);
                    this.SaveValueFromMatrix(PurchMatrixHeader, TempTargetPurchMatrixLine, TempBETFNLotLine."Lot Code", SourceQuantity, TempPurchaseOrderMatrixEntry);
                until TempBETFNLotLine.Next() = 0;

                if SourcePurchMatrixLine."Default Lot No." <> '' then begin
                    TempTargetPurchMatrixLine."Default Lot No." := SourcePurchMatrixLine."Default Lot No.";
                    TempTargetPurchMatrixLine."Lot Quantity" := SourcePurchMatrixLine."Lot Quantity";
                    TempTargetPurchMatrixLine.Modify(false);

                    this.UpdatePurchMatrixEntries(TempTargetPurchMatrixLine, TempPurchaseOrderMatrixEntry);
                end;
            end;
        until TempTargetPurchMatrixLine.Next() = 0;
    end;

    /// <summary>
    /// Allows user to select target colours and copies quantities from the source colour to them.
    /// Shows a selection page for target colours and confirms before copying.
    /// Different confirmation messages for Top Down (with distribution reset) vs Bottom Up.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary source colour line to copy from</param>
    /// <param name="TempBETFNLotLine">Temporary lot lines for source colour</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update</param>
    internal procedure SelectColoursAssignedAndStartCopy(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        TempBETFNColoursAssigned: Record "BET FN Colours Assigned" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNAssignedColours: Page "BET FN Assigned Colours";
        ConfirmText: Text;
        ThereAreNoTargetColoursErr: Label 'There are no target colours to copy to.';
        ReallyCopyColoursQst: Label 'Really copy all quantities from colour %1 to %2 other colour(s) (the existing quantities will be overwritten)?', Comment = '%1: source colour, %2: target colour count';
        ReallyCopyColoursAnResetDistributionQst: Label 'Really copy all quantities from colour %1 to %2 other colour(s) and reset distribution data of the target colour(s)?', Comment = '%1: source colour, %2: target colour count';
        InvalidDistributionDirectionErr: Label 'The distribution direction %1 is invalid.', Comment = '%1 distribution direction';
    begin
        TempPurchMatrixLine.TestField("Item No.");
        TempPurchMatrixLine.TestField(Colour);

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.FilterGroup(2);
        BETFNColoursAssigned.SetRange("Item No.", TempPurchMatrixLine."Item No.");
        BETFNColoursAssigned.SetFilter("Colour Code", '<>%1', TempPurchMatrixLine.Colour);
        BETFNColoursAssigned.FilterGroup(0);

        if BETFNColoursAssigned.IsEmpty() then
            Error(ThereAreNoTargetColoursErr);

        Clear(BETFNAssignedColours);
        BETFNAssignedColours.SetTableView(BETFNColoursAssigned);
        BETFNAssignedColours.LookupMode := true;

        if BETFNAssignedColours.RunModal() <> Action::LookupOK then
            exit;

        BETFNColoursAssigned.Reset();
        BETFNAssignedColours.SetSelection(BETFNColoursAssigned);

        BETFNColoursAssigned.FindSet(false);    // must exist

        repeat
            TempBETFNColoursAssigned := BETFNColoursAssigned;
            TempBETFNColoursAssigned.Insert(false);
        until BETFNColoursAssigned.Next() = 0;

        TempBETFNColoursAssigned.Reset();

        case PurchMatrixHeader."Distribution Direction" of
            PurchMatrixHeader."Distribution Direction"::"Bottom Up":
                ConfirmText := StrSubstNo(ReallyCopyColoursQst, TempPurchMatrixLine.Colour, TempBETFNColoursAssigned.Count());

            PurchMatrixHeader."Distribution Direction"::"Top Down":
                ConfirmText := StrSubstNo(ReallyCopyColoursAnResetDistributionQst, TempPurchMatrixLine.Colour, TempBETFNColoursAssigned.Count());

            else
                Error(InvalidDistributionDirectionErr, PurchMatrixHeader."Distribution Direction");
        end;

        if not ConfirmManagement.GetResponse(ConfirmText, false) then
            exit;

        this.CopyColourLinesToColourLines(PurchMatrixHeader, TempPurchMatrixLine, TempBETFNColoursAssigned, TempBETFNLotLine, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Copies quantities from source colour lines to target colour lines.
    /// Matches variants by size run and size, handling default lot information.
    /// For Top Down distribution, clears existing distribution data before copying.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="TempSourcePurchMatrixLine">Temporary source colour lines to copy from</param>
    /// <param name="TempBETFNColoursAssigned">Temporary assigned colours representing the target colours</param>
    /// <param name="TempBETFNLotLine">Temporary lot lines for source colour</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update</param>
    internal procedure CopyColourLinesToColourLines(PurchMatrixHeader: Record "Purch Matrix Header"; var TempSourcePurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNColoursAssigned: Record "BET FN Colours Assigned"; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary;
        TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary;
        TempBETFNLotLineTarget: Record "BET FN Lot Line" temporary;
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        TempSourcePurchMatrixLine2.Copy(TempSourcePurchMatrixLine, true);
        TempTargetPurchMatrixLine.Copy(TempSourcePurchMatrixLine, true);

        TempBETFNLotLineTarget.Copy(TempBETFNLotLine, true);

        TempSourcePurchMatrixLine.TestField("Item No.");
        TempSourcePurchMatrixLine.TestField(Colour);

        this.SetSourcePurchMatrixLineFiltersForColourCopy(PurchMatrixHeader, TempSourcePurchMatrixLine, TempSourcePurchMatrixLine2);

        if not TempSourcePurchMatrixLine2.Find('-') then
            POMErrorHelper.ThrowPurchMatrixLineTotalNotFoundError(TempSourcePurchMatrixLine.Colour, TempSourcePurchMatrixLine."Size Run", TempSourcePurchMatrixLine."Expected Receipt Date");

        repeat
            this.CopySourceColourLineToTargetColours(PurchMatrixHeader, TempSourcePurchMatrixLine2, TempBETFNColoursAssigned, TempTargetPurchMatrixLine, TempBETFNLotLine, TempBETFNLotLineTarget, TempPurchaseOrderMatrixEntry);
        until TempSourcePurchMatrixLine2.Next() = 0;
    end;

    local procedure SetSourcePurchMatrixLineFiltersForColourCopy(PurchMatrixHeader: Record "Purch Matrix Header"; TempSourcePurchMatrixLine: Record "Purch Matrix Line" temporary; var TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary)
    var
        DistributionDirectionInvalidErr: Label 'The distribution direction %1 is invalid.', Comment = '%1 distribution direction';
    begin
        TempSourcePurchMatrixLine2.Reset();
#pragma warning disable AA0210
        TempSourcePurchMatrixLine2.SetRange("Item No.", TempSourcePurchMatrixLine."Item No.");
        TempSourcePurchMatrixLine2.SetRange(Colour, TempSourcePurchMatrixLine.Colour);
        TempSourcePurchMatrixLine2.SetRange("Matrix Recording Type", TempSourcePurchMatrixLine."Matrix Recording Type");
        TempSourcePurchMatrixLine2.SetRange("Expected Receipt Date", TempSourcePurchMatrixLine."Expected Receipt Date");

        case PurchMatrixHeader."Distribution Direction" of
            PurchMatrixHeader."Distribution Direction"::"Bottom Up":
                TempSourcePurchMatrixLine2.SetRange("Line Type", TempSourcePurchMatrixLine2."Line Type"::Location);
            PurchMatrixHeader."Distribution Direction"::"Top Down":
                TempSourcePurchMatrixLine2.SetRange("Line Type", TempSourcePurchMatrixLine2."Line Type"::"Quantity (Total)");
            else
                Error(DistributionDirectionInvalidErr, PurchMatrixHeader."Distribution Direction");
        end;
#pragma warning restore AA0210
    end;

    local procedure CopySourceColourLineToTargetColours(PurchMatrixHeader: Record "Purch Matrix Header"; TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary; var TempBETFNColoursAssigned: Record "BET FN Colours Assigned"; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempBETFNLotLineTarget: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        NoTargetColourSelectedErr: Label 'No target colours selected to copy to. Please select at least one target colour.';
    begin
        TempBETFNColoursAssigned.SetRange("Item No.", TempSourcePurchMatrixLine2."Item No.");
        TempBETFNColoursAssigned.SetFilter("Colour Code", '<>%1', TempSourcePurchMatrixLine2.Colour);

        if not TempBETFNColoursAssigned.Find('-') then
            Error(NoTargetColourSelectedErr);

        repeat
            this.CopySourceColourLineToTargetColour(PurchMatrixHeader, TempSourcePurchMatrixLine2, TempBETFNColoursAssigned."Colour Code", TempTargetPurchMatrixLine, TempBETFNLotLine, TempBETFNLotLineTarget, TempPurchaseOrderMatrixEntry);
        until TempBETFNColoursAssigned.Next() = 0;
    end;

    local procedure CopySourceColourLineToTargetColour(PurchMatrixHeader: Record "Purch Matrix Header"; TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary; TargetColourCode: Code[35]; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempBETFNLotLineTarget: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        this.SetTargetPurchMatrixLineFiltersForColourCopy(TempSourcePurchMatrixLine2, TargetColourCode, TempTargetPurchMatrixLine);
        if not TempTargetPurchMatrixLine.Find('-') then
            exit;

        if PurchMatrixHeader."Distribution Direction" = PurchMatrixHeader."Distribution Direction"::"Top Down" then
            PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(PurchMatrixHeader, TempTargetPurchMatrixLine."Size Run", TargetColourCode, TempPurchaseOrderMatrixEntry);

        this.CopyLotQuantitiesToTargetColourLine(PurchMatrixHeader, TempSourcePurchMatrixLine2, TargetColourCode, TempTargetPurchMatrixLine, TempBETFNLotLine, TempBETFNLotLineTarget, TempPurchaseOrderMatrixEntry);
        this.CopyDefaultLotToTargetColourLine(TempSourcePurchMatrixLine2, TempTargetPurchMatrixLine, TempPurchaseOrderMatrixEntry);
    end;

    local procedure SetTargetPurchMatrixLineFiltersForColourCopy(TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary; TargetColourCode: Code[35]; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary)
    begin
        // make sure, we copy inside the current size run only. The size run can be empty if more than one size run is displayed in one matrix line
        TempTargetPurchMatrixLine.Reset();
        TempTargetPurchMatrixLine.SetRange("Matrix Recording Type", TempSourcePurchMatrixLine2."Matrix Recording Type");
        TempTargetPurchMatrixLine.SetRange("Item No.", TempSourcePurchMatrixLine2."Item No.");
        TempTargetPurchMatrixLine.SetRange(Colour, TargetColourCode);
        TempTargetPurchMatrixLine.SetRange("Line Type", TempSourcePurchMatrixLine2."Line Type");
        TempTargetPurchMatrixLine.SetRange("Size Run", TempSourcePurchMatrixLine2."Size Run");
        TempTargetPurchMatrixLine.SetRange("Expected Receipt Date", TempSourcePurchMatrixLine2."Expected Receipt Date");
        TempTargetPurchMatrixLine.SetRange("Location Code", TempSourcePurchMatrixLine2."Location Code");
    end;

    local procedure CopyLotQuantitiesToTargetColourLine(PurchMatrixHeader: Record "Purch Matrix Header"; TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary; TargetColourCode: Code[35]; TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNLotLine: Record "BET FN Lot Line" temporary; var TempBETFNLotLineTarget: Record "BET FN Lot Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
        SourceQuantity: Decimal;
    begin
        TempBETFNLotLine.Reset();
        TempBETFNLotLine.SetRange(Colour, TempSourcePurchMatrixLine2.Colour);
        TempBETFNLotLine.SetRange("Size Run", TempSourcePurchMatrixLine2."Size Run");
        if not TempBETFNLotLine.Find('-') then
            POMErrorHelper.ThrowLotLineNotFoundError(TempSourcePurchMatrixLine2.Colour, TempSourcePurchMatrixLine2."Size Run");

        repeat
            TempBETFNLotLineTarget.Reset();
            TempBETFNLotLineTarget.SetRange(Colour, TargetColourCode);
            TempBETFNLotLineTarget.SetRange("Size Run", TempBETFNLotLine."Size Run");
            TempBETFNLotLineTarget.SetRange("Lot Code", TempBETFNLotLine."Lot Code");

            if TempBETFNLotLineTarget.FindFirst() then begin
                SourceQuantity := this.GetMatrixQuantity(TempSourcePurchMatrixLine2, TempBETFNLotLine."Lot Code", TempPurchaseOrderMatrixEntry);
                this.SaveValueFromMatrix(PurchMatrixHeader, TempTargetPurchMatrixLine, TempBETFNLotLineTarget."Lot Code", SourceQuantity, TempPurchaseOrderMatrixEntry);
            end;
        until TempBETFNLotLine.Next() = 0;
    end;

    local procedure CopyDefaultLotToTargetColourLine(TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        if TempSourcePurchMatrixLine2."Default Lot No." = '' then
            exit;

        TempTargetPurchMatrixLine."Default Lot No." := TempSourcePurchMatrixLine2."Default Lot No.";
        TempTargetPurchMatrixLine."Lot Quantity" := TempSourcePurchMatrixLine2."Lot Quantity";
        TempTargetPurchMatrixLine.Modify(false);

        this.UpdatePurchMatrixEntries(TempTargetPurchMatrixLine, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Retrieves all item lots for the specified item and populates lot lines with sequence numbers.
    /// Uses the Purchase Order Matrix Item Lot query to find all lot combinations.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing the item number to query</param>
    /// <param name="BETFNLotLine">Lot line record that will be filled with lot code, colour, and size run information</param>
    internal procedure GetItemLots(PurchMatrixHeader: Record "Purch Matrix Header"; var BETFNLotLine: Record "BET FN Lot Line")
    var
        PurchaseOrderMatrixItemLot: Query "Purchase Order Matrix Item Lot";
        NextLineNo: Integer;
        NextSequenceNo: Integer;
    begin
        Clear(PurchaseOrderMatrixItemLot);
        PurchaseOrderMatrixItemLot.SetRange(ItemNo, PurchMatrixHeader."Item No.");
        PurchaseOrderMatrixItemLot.Open();
        while PurchaseOrderMatrixItemLot.Read() do begin
            BETFNLotLine.Reset();
            BETFNLotLine.SetRange(Colour, PurchaseOrderMatrixItemLot.Colour);
            BETFNLotLine.SetRange("Size Run", PurchaseOrderMatrixItemLot.SizeRun);
            if not BETFNLotLine.FindLast() then begin
                BETFNLotLine.SetRange("Size Run");
                if not BETFNLotLine.FindLast() then
                    NextSequenceNo := 1
                else
                    NextSequenceNo := BETFNLotLine."Size Line No.";
            end else
                NextSequenceNo := BETFNLotLine."Size Line No." + 1;

            BETFNLotLine.Init();
            BETFNLotLine.Validate("Lot Code", PurchaseOrderMatrixItemLot.LotCode);
            NextLineNo += 10000;
            BETFNLotLine.Validate("Line No.", NextLineNo);
            BETFNLotLine.Validate("Size Line No.", NextSequenceNo);
            BETFNLotLine.Validate(Colour, PurchaseOrderMatrixItemLot.Colour);
            BETFNLotLine.Validate("Size Run", PurchaseOrderMatrixItemLot.SizeRun);
            BETFNLotLine.Insert(false);
        end;
    end;

    /// <summary>
    /// Inserts a new matrix line if it doesn't already exist, based on key fields.
    /// Sets proper indentation levels based on line type and raises integration events.
    /// </summary>
    /// <param name="PurchMatrixLineHelper">Template matrix line with values to insert</param>
    /// <param name="PurchMatrixLine">Target matrix line record to insert into</param>
    internal procedure InsertMatrixLine(PurchMatrixLineHelper: Record "Purch Matrix Line";
                                        var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        PurchMatrixLine.Reset();
        PurchMatrixLine.SetRange(Colour, PurchMatrixLineHelper.Colour);
        PurchMatrixLine.SetRange("Size Run", PurchMatrixLineHelper."Size Run");
        PurchMatrixLine.SetRange("Line Type", PurchMatrixLineHelper."Line Type");
        PurchMatrixLine.SetRange("Location Code", PurchMatrixLineHelper."Location Code");
        PurchMatrixLine.SetRange("Expected Receipt Date", PurchMatrixLineHelper."Expected Receipt Date");
        PurchMatrixLine.SetRange("Matrix Recording Type", PurchMatrixLineHelper."Matrix Recording Type");
        if not PurchMatrixLine.FindFirst() then begin
            PurchMatrixLine.Init();
            PurchMatrixLine.Validate("Source Type", PurchMatrixLineHelper."Source Type");
            PurchMatrixLine.Validate("Source No.", PurchMatrixLineHelper."Source No.");
            PurchMatrixLine.Validate("Line No.", this.GetNextLineNo(PurchMatrixLineHelper, PurchMatrixLine));
            PurchMatrixLine.Validate("Source Location Code", PurchMatrixLineHelper."Source Location Code");
            PurchMatrixLine.Validate("Location Code", PurchMatrixLineHelper."Location Code");
            PurchMatrixLine.Validate("Location Ranking", PurchMatrixLineHelper."Location Ranking");
            PurchMatrixLine.Validate("Direct Shipment", PurchMatrixLineHelper."Direct Shipment");
            PurchMatrixLine.Validate("Item No.", PurchMatrixLineHelper."Item No.");
            PurchMatrixLine.Validate(Colour, PurchMatrixLineHelper.Colour);
            PurchMatrixLine.Validate("Size Run", PurchMatrixLineHelper."Size Run");
            PurchMatrixLine.Validate("Line Type", PurchMatrixLineHelper."Line Type");
            PurchMatrixLine.Validate("Expected Receipt Date", PurchMatrixLineHelper."Expected Receipt Date");
            PurchMatrixLine.Validate("Matrix Recording Type", PurchMatrixLineHelper."Matrix Recording Type");
            case PurchMatrixLine."Line Type" of
                PurchMatrixLine."Line Type"::"Distribution Hold",
                PurchMatrixLine."Line Type"::"Distribution Remainder",
                PurchMatrixLine."Line Type"::"Quantity to Distribute":
                    PurchMatrixLine.Validate(Indentation, 1);

                PurchMatrixLine."Line Type"::Location:
                    PurchMatrixLine.Validate(Indentation, 2);
            end;

            this.OnInsertMatrixLine_BeforeInsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);

            PurchMatrixLine.Insert(false);
        end;
    end;

    /// <summary>
    /// Saves the specified quantity value for a given item lot code in the purchase order matrix entry.
    /// If the entry doesn't exist, it will be created. If it exists, the quantity
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="PurchMatrixLine">The matrix line the quantity belongs to</param>
    /// <param name="ItemLotCode">The item lot code to save the quantity for</param>
    /// <param name="Value">The quantity value to save (must be >= 0)</param>
    /// <param name="PurchaseOrderMatrixEntry">Purchase order matrix entry record to insert or update</param>
    internal procedure SaveValueFromMatrix(PurchMatrixHeader: Record "Purch Matrix Header";
                                           PurchMatrixLine: Record "Purch Matrix Line";
                                           ItemLotCode: Code[10];
                                           Value: Decimal;
                                           var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    var
        TempPurchMatrixLineTotal: Record "Purch Matrix Line" temporary;
        BETFNLotHeader: Record "BET FN Lot Header";
        POMErrorHelper: Codeunit "POM Error Helper";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        OriginQuantity: Decimal;
        CurrQuantity: Decimal;
        ValueLessZeroErr: Label 'The value must be greater than or equal to zero.';
        NextEntryNo: Integer;
    begin
        if Value < 0 then
            Error(ValueLessZeroErr);

        OriginQuantity := 0;

        BETFNLotHeader.SetLoadFields("Item Lot Type");
        if not BETFNLotHeader.Get(PurchMatrixLine."Item No.", ItemLotCode) then
            POMErrorHelper.ThrowLotHeaderNotFoundError(PurchMatrixLine."Item No.", ItemLotCode);

        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetRange("Line Type", PurchMatrixLine."Line Type");
        PurchaseOrderMatrixEntry.SetRange("Item No.", PurchMatrixLine."Item No.");
        if BETFNLotHeader."Item Lot Type" = BETFNLotHeader."Item Lot Type"::"Single Colour" then begin
            PurchaseOrderMatrixEntry.SetRange(Colour, PurchMatrixLine.Colour);
            PurchaseOrderMatrixEntry.SetRange("Size Run", PurchMatrixLine."Size Run");
        end;
        PurchaseOrderMatrixEntry.SetRange("Location Code", PurchMatrixLine."Location Code");
        PurchaseOrderMatrixEntry.SetRange("Expected Receipt Date", PurchMatrixLine."Expected Receipt Date");
        PurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchMatrixLine."Matrix Recording Type");
        PurchaseOrderMatrixEntry.SetRange("Matrix Recording Value", ItemLotCode);
        if not PurchaseOrderMatrixEntry.FindFirst() then begin
            NextEntryNo := PurchaseOrderMatrixMgt.GetNextPurchMatrixEntryEntryNo(PurchMatrixLine."Source Type", PurchMatrixLine."Source No.", PurchaseOrderMatrixEntry);

            PurchaseOrderMatrixEntry.Init();
            PurchaseOrderMatrixEntry.Validate("Source Type", PurchMatrixLine."Source Type");
            PurchaseOrderMatrixEntry.Validate("Source No.", PurchMatrixLine."Source No.");
            PurchaseOrderMatrixEntry.Validate("Entry No.", NextEntryNo);
            NextEntryNo += 1;
            PurchaseOrderMatrixEntry.Validate("Line Type", PurchMatrixLine."Line Type");
            PurchaseOrderMatrixEntry.Validate("Source Location Code", PurchMatrixLine."Source Location Code");
            PurchaseOrderMatrixEntry.Validate("Location Code", PurchMatrixLine."Location Code");
            PurchaseOrderMatrixEntry.Validate("Expected Receipt Date", PurchMatrixLine."Expected Receipt Date");
            PurchaseOrderMatrixEntry.Validate("Location Ranking", PurchMatrixLine."Location Ranking");
            PurchaseOrderMatrixEntry.Validate("Direct Shipment", PurchMatrixLine."Direct Shipment");
            PurchaseOrderMatrixEntry.Validate("Item No.", PurchMatrixLine."Item No.");
            if BETFNLotHeader."Item Lot Type" = BETFNLotHeader."Item Lot Type"::"Single Colour" then begin
                PurchaseOrderMatrixEntry.Validate(Colour, PurchMatrixLine.Colour);
                PurchaseOrderMatrixEntry.Validate("Size Run", PurchMatrixLine."Size Run");
            end;
            PurchaseOrderMatrixEntry.Validate("Matrix Recording Type", PurchMatrixLine."Matrix Recording Type");
            PurchaseOrderMatrixEntry.Validate("Matrix Recording Value", ItemLotCode);
            PurchaseOrderMatrixEntry.Validate(Quantity, Value);
            PurchaseOrderMatrixEntry.Insert(false);
        end else begin
            OriginQuantity := PurchaseOrderMatrixEntry.Quantity;
            PurchaseOrderMatrixEntry.Validate(Quantity, Value);
            PurchaseOrderMatrixEntry.Modify(false);
        end;

        if (PurchMatrixHeader."Distribution Direction" = PurchMatrixHeader."Distribution Direction"::"Bottom Up") and (PurchMatrixLine."Line Type" = PurchMatrixLine."Line Type"::Location) then begin
            TempPurchMatrixLineTotal.Copy(PurchMatrixLine, true);

            TempPurchMatrixLineTotal.Reset();
            TempPurchMatrixLineTotal.SetRange("Item No.", PurchMatrixLine."Item No.");
            TempPurchMatrixLineTotal.SetRange(Colour, PurchMatrixLine.Colour);
            TempPurchMatrixLineTotal.SetRange("Size Run", PurchMatrixLine."Size Run");
            TempPurchMatrixLineTotal.SetRange("Matrix Recording Type", PurchMatrixLine."Matrix Recording Type");
            TempPurchMatrixLineTotal.SetRange("Line Type", TempPurchMatrixLineTotal."Line Type"::"Quantity (Total)");
            TempPurchMatrixLineTotal.SetRange("Expected Receipt Date", PurchMatrixLine."Expected Receipt Date");
            if not TempPurchMatrixLineTotal.Find('-') then
                POMErrorHelper.ThrowPurchMatrixLineTotalNotFoundError(PurchMatrixLine.Colour, PurchMatrixLine."Size Run", PurchMatrixLine."Expected Receipt Date");

            CurrQuantity := this.GetMatrixQuantity(TempPurchMatrixLineTotal, ItemLotCode, PurchaseOrderMatrixEntry);
            this.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineTotal, ItemLotCode, CurrQuantity + Value - OriginQuantity, PurchaseOrderMatrixEntry);
        end;

    end;

    /// <summary>
    /// Updates purchase order matrix entries with current values from a matrix line.
    /// Synchronizes location ranking and direct shipment flags.
    /// </summary>
    /// <param name="PurchMatrixLine">The source matrix line with current values</param>
    /// <param name="PurchaseOrderMatrixEntry">Purchase order matrix entries to update</param>
    internal procedure UpdatePurchMatrixEntries(PurchMatrixLine: Record "Purch Matrix Line"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    var
        Modified: Boolean;
    begin
        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetRange("Line Type", PurchMatrixLine."Line Type");
        PurchaseOrderMatrixEntry.SetRange("Item No.", PurchMatrixLine."Item No.");
        PurchaseOrderMatrixEntry.SetRange(Colour, PurchMatrixLine.Colour);
        PurchaseOrderMatrixEntry.SetRange("Size Run", PurchMatrixLine."Size Run");
        PurchaseOrderMatrixEntry.SetRange("Location Code", PurchMatrixLine."Location Code");
        PurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchMatrixLine."Matrix Recording Type");
        PurchaseOrderMatrixEntry.SetRange("Expected Receipt Date", PurchMatrixLine."Expected Receipt Date");
        PurchaseOrderMatrixEntry.SetFilter("Matrix Recording Value", '<>%1', '');
        if PurchaseOrderMatrixEntry.Find('-') then
            repeat
                Modified := false;

                if PurchaseOrderMatrixEntry."Location Ranking" <> PurchMatrixLine."Location Ranking" then begin
                    PurchaseOrderMatrixEntry.Validate("Location Ranking", PurchMatrixLine."Location Ranking");
                    Modified := true;
                end;

                if PurchaseOrderMatrixEntry."Direct Shipment" <> PurchMatrixLine."Direct Shipment" then begin
                    PurchaseOrderMatrixEntry.Validate("Direct Shipment", PurchMatrixLine."Direct Shipment");
                    Modified := true;
                end;

                this.OnUpdatePurchMatrixEntries_BeforeModify(PurchMatrixLine, PurchaseOrderMatrixEntry, Modified);

                if Modified then
                    PurchaseOrderMatrixEntry.Modify(false);

            until PurchaseOrderMatrixEntry.Next() = 0;
        PurchaseOrderMatrixEntry.Reset();
    end;

    /// <summary>
    /// Transfers matrix entries with quantities into actual purchase order lines.
    /// Deletes existing lines for the item and creates new lines grouped by lot code and receipt date.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="PurchaseOrderMatrixEntry">Purchase order matrix entries to transfer</param>
    internal procedure TakeOverMatrixEntriesIntoPurchaseOrder(PurchMatrixHeader: Record "Purch Matrix Header";
                                                              var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        POMErrorHelper: Codeunit "POM Error Helper";
        NextLineNo: Integer;
    begin
        this.DeletePurchaseLinesForTakeOver(PurchMatrixHeader, PurchaseLine);

        PurchaseHeader.SetLoadFields("Location Code");
        if not PurchaseHeader.Get(PurchMatrixHeader."Source Type", PurchMatrixHeader."Source No.") then
            POMErrorHelper.ThrowPurchaseHeaderNotFoundError(PurchMatrixHeader."Source Type", PurchMatrixHeader."Source No.");

        this.SetMatrixEntryFilterForTakeOver(PurchaseOrderMatrixEntry);

        if not PurchaseOrderMatrixEntry.FindSet() then
            exit;

        repeat
            this.TakeOverMatrixEntryIntoPurchaseLine(PurchMatrixHeader, PurchaseOrderMatrixEntry, PurchaseLine, NextLineNo);
        until PurchaseOrderMatrixEntry.Next() = 0;
    end;

    local procedure DeletePurchaseLinesForTakeOver(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchMatrixHeader."Source No.");
        PurchaseLine.SetRange("Document Type", PurchMatrixHeader."Source Type");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", PurchMatrixHeader."Item No.");

        if not PurchaseLine.IsEmpty() then
            PurchaseLine.DeleteAll(true);
    end;

    local procedure SetMatrixEntryFilterForTakeOver(var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetFilter(Quantity, '>0');
        PurchaseOrderMatrixEntry.SetRange("Line Type", PurchaseOrderMatrixEntry."Line Type"::"Quantity (Total)");
    end;

    local procedure TakeOverMatrixEntryIntoPurchaseLine(PurchMatrixHeader: Record "Purch Matrix Header"; PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; var PurchaseLine: Record "Purchase Line"; var NextLineNo: Integer)
    begin
        this.SetPurchaseLineFilterForTakeOver(PurchMatrixHeader, PurchaseOrderMatrixEntry, PurchaseLine);

        if not PurchaseLine.FindFirst() then
            this.CreatePurchaseLineFromMatrixEntry(PurchMatrixHeader, PurchaseOrderMatrixEntry, PurchaseLine, NextLineNo)
        else
            PurchaseLine.Validate("BET FN Lot Quantity", PurchaseLine."BET FN Lot Quantity" + PurchaseOrderMatrixEntry.Quantity);

        this.ValidateGrossSalesPriceIfRetailConsignment(PurchaseLine);
        PurchaseLine.Modify(false);
    end;

    local procedure SetPurchaseLineFilterForTakeOver(PurchMatrixHeader: Record "Purch Matrix Header"; PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", Type, "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %");
        PurchaseLine.SetRange("Document No.", PurchMatrixHeader."Source No.");
        PurchaseLine.SetRange("Document Type", PurchMatrixHeader."Source Type");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", PurchaseOrderMatrixEntry."Item No.");
        PurchaseLine.SetRange("Expected Receipt Date", PurchaseOrderMatrixEntry."Expected Receipt Date");
        PurchaseLine.SetRange("Location Code", PurchaseOrderMatrixEntry."Source Location Code");
        PurchaseLine.SetRange("BET FN Lot Code", PurchaseOrderMatrixEntry."Matrix Recording Value");
        PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;
    end;

    local procedure CreatePurchaseLineFromMatrixEntry(PurchMatrixHeader: Record "Purch Matrix Header"; PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; var PurchaseLine: Record "Purchase Line"; var NextLineNo: Integer)
    begin
        NextLineNo := this.GetNextPurchaseLineNoForTakeOver(PurchMatrixHeader, PurchaseLine);

        PurchaseLine.Init();
        PurchaseLine.Validate("Document Type", PurchMatrixHeader."Source Type");
        PurchaseLine.Validate("Document No.", PurchMatrixHeader."Source No.");
        PurchaseLine.Validate("Line No.", NextLineNo);
        PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
        PurchaseLine.Validate("No.", PurchaseOrderMatrixEntry."Item No.");
        PurchaseLine.Validate("Expected Receipt Date", PurchaseOrderMatrixEntry."Expected Receipt Date");
        PurchaseLine.Insert(true);

        PurchaseLine.Validate("BET FN Lot Code", Text.CopyStr(PurchaseOrderMatrixEntry."Matrix Recording Value", 1, Text.MaxStrLen(PurchaseLine."BET FN Lot Code")));
        PurchaseLine.Validate("BET FN Lot Quantity", PurchaseOrderMatrixEntry.Quantity);
    end;

    local procedure GetNextPurchaseLineNoForTakeOver(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchaseLine: Record "Purchase Line"): Integer
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchMatrixHeader."Source No.");
        PurchaseLine.SetRange("Document Type", PurchMatrixHeader."Source Type");
        PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;

        if PurchaseLine.FindLast() then
            exit(PurchaseLine."Line No." + 10000);

        exit(10000);
    end;

    local procedure ValidateGrossSalesPriceIfRetailConsignment(var PurchaseLine: Record "Purchase Line")
    begin
        if PurchaseLine."BET FN Retail Consignment Type" <> PurchaseLine."BET FN Retail Consignment Type"::" " then
            PurchaseLine.Validate("BET FN Gross Sales Price LCY");  // validate here, it is not validated upon validation of the "No." field
    end;

    /// <summary>
    /// Retrieves the total quantity for a specific item lot code from matrix entries.
    /// </summary>
    /// <param name="PurchMatrixLine">The matrix line to filter entries by</param>
    /// <param name="ItemLotCode">The item lot code to get the quantity for</param>
    /// <param name="PurchaseOrderMatrixEntry">Purchase order matrix entries to sum quantities from</param>
    /// <returns>The total quantity for the specified lot code</returns>
    procedure GetMatrixQuantity(PurchMatrixLine: Record "Purch Matrix Line"; ItemLotCode: Code[10]; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"): Decimal
    begin
        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetRange("Item No.", PurchMatrixLine."Item No.");
        PurchaseOrderMatrixEntry.SetFilter(Colour, '%1|%2', PurchMatrixLine.Colour, '');
        PurchaseOrderMatrixEntry.SetFilter("Size Run", '%1|%2', PurchMatrixLine."Size Run", '');
        PurchaseOrderMatrixEntry.SetRange("Line Type", PurchMatrixLine."Line Type");
        if PurchMatrixLine."Line Type" = PurchMatrixLine."Line Type"::Location then
            PurchaseOrderMatrixEntry.SetRange("Location Code", PurchMatrixLine."Location Code");
        PurchaseOrderMatrixEntry.SetRange("Matrix Recording Value", ItemLotCode);
        PurchaseOrderMatrixEntry.SetRange("Expected Receipt Date", PurchMatrixLine."Expected Receipt Date");
        PurchaseOrderMatrixEntry.CalcSums(Quantity);

        exit(PurchaseOrderMatrixEntry.Quantity);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnUpdatePurchMatrixEntries_BeforeModify(PurchMatrixLine: Record "Purch Matrix Line"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; var Modified: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertMatrixLine_BeforeInsertMatrixLine(PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGenerateMatrixLines_AfterCopyFieldsFromLocation(PurchMatrixHeader: Record "Purch Matrix Header"; Location: Record Location; var PurchMatrixLine: Record "Purch Matrix Line"; var PurchMatrixLineHelper: Record "Purch Matrix Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetLocations(PurchMatrixHeader: Record "Purch Matrix Header"; var Date: Record Date; var Location: Record Location; UseLocationGroup: Boolean; var IsHandled: Boolean; var HandledResult: Boolean)
    begin
    end;

}
