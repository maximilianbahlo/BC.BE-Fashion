namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using System.Utilities;

codeunit 5618866 "Purch Order Matrix Item Size"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Colours Assigned" = R,
        tabledata "BET FN Distribution Line Purch" = RM,
        tabledata "BET FN Size Runs Assigned" = R,
        tabledata Date = R,
        tabledata "Default Lot Detail Line" = R,
        tabledata "Default Lot Header" = R,
        tabledata "Item Variant" = R,
        tabledata Location = R,
        tabledata "Purchase Header" = R,
        tabledata "Purchase Line" = RIMD,
        tabledata "Purchase Order Matrix Entry" = R,
        tabledata "Purch Matrix Line" = RIMD;

    /// <summary>
    /// Retrieves all item variants for the specified item and colour, sorted by size runs and size sequences.
    /// Renumbers the sequence numbers sequentially per colour.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing item number and colour filter</param>
    /// <param name="TempItemVariant">Temporary item variant record to populate with sorted variants</param>
    internal procedure GetItemVariants(PurchMatrixHeader: Record "Purch Matrix Header"; var TempItemVariant: Record "Item Variant" temporary)
    var
        ItemVariant: Record "Item Variant";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        NextSequence: Integer;
    begin
        PurchMatrixHeader.TestField("Item No.");
        PurchMatrixHeader.TestField(Colour);

        TempItemVariant.Reset();
        TempItemVariant.DeleteAll(false);

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", PurchMatrixHeader."Item No.");
        BETFNColoursAssigned.SetLoadFields("Colour Code");
        BETFNColoursAssigned.FindSet(false);    // must exist

        NextSequence := 0;

        repeat
            BETFNSizeRunsAssigned.Reset();
            BETFNSizeRunsAssigned.SetRange("Item No.", PurchMatrixHeader."Item No.");
            BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run Group Sequence");
            BETFNSizeRunsAssigned.SetLoadFields("Size Run");
            BETFNSizeRunsAssigned.FindSet(false);   // must exist

            repeat
                ItemVariant.Reset();
                ItemVariant.SetRange("Item No.", PurchMatrixHeader."Item No.");
                ItemVariant.SetRange("BET FN Colour", BETFNColoursAssigned."Colour Code");
                ItemVariant.SetRange("BET FN Size Run", BETFNSizeRunsAssigned."Size Run");
                ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");

                if ItemVariant.FindSet(false) then
                    repeat
                        NextSequence += 1;

                        TempItemVariant := ItemVariant;
                        TempItemVariant."BET FN Sequence Size" := NextSequence;
                        TempItemVariant.Insert(false);
                    until ItemVariant.Next() = 0;
            until BETFNSizeRunsAssigned.Next() = 0;

            NextSequence := 0;  // sort per colour, but over all size runs
        until BETFNColoursAssigned.Next() = 0;
    end;


    /// <summary>
    /// Prompts user to select locations for the purchase matrix, either from a location group or individual locations.
    /// Populates temporary location and date records with the selection.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing item and receipt date information</param>
    /// <param name="TempDate">Temporary date record that will be filled with the expected receipt date</param>
    /// <param name="TempLocation">Temporary location record that will be filled with selected locations</param>
    /// <param name="UseLocationGroup">If true, shows location group selection; if false, shows individual location selection</param>
    /// <returns>True if locations were selected, false if selection was cancelled</returns>
    internal procedure GetLocations(PurchMatrixHeader: Record "Purch Matrix Header";
                                    var TempDate: Record Date temporary;
                                    var TempLocation: Record Location temporary;
                                    UseLocationGroup: Boolean): Boolean

    var
        LocationSelected: Record Location;
        BETFNLocationGroup: Record "BET FN Location Group";
        LocationList: Page "Location List";
        BETFNLocationGroupPage: Page "BET FN Location Group";
        IsHandled: Boolean;
        HandledResult: Boolean;
    begin

        OnBeforeGetLocations(PurchMatrixHeader, TempDate, TempLocation, UseLocationGroup, IsHandled, HandledResult);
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
                exit;

            LocationList.SetSelection(LocationSelected);
        end;

        if not LocationSelected.Find('-') then
            exit(false);

        repeat
            if not TempLocation.Get(LocationSelected.Code) then begin
                TempLocation.Init();
                TempLocation := LocationSelected;
                TempLocation.Insert(false);
            end;
        until LocationSelected.Next() = 0;

        if not TempDate.Get(TempDate."Period Type"::Date, PurchMatrixHeader."Expected Receipt Date") then begin
            TempDate.Init();
            TempDate."Period Type" := TempDate."Period Type"::Date;
            TempDate."Period Start" := PurchMatrixHeader."Expected Receipt Date";
            TempDate.Insert(false);
        end;

        exit(true);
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
                this.InsertQuantityTotalLineForSizeRun(PurchMatrixHeader, PurchMatrixLineHelper, PurchMatrixLine);
                this.InsertDistributionLinesForDirection(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);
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

    local procedure InsertQuantityTotalLineForSizeRun(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        PurchMatrixLineHelper.Validate("Location Code", PurchMatrixHeader."Location Code");
        PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::"Quantity (Total)");
        this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);
    end;

    local procedure InsertDistributionLinesForDirection(PurchMatrixHeader: Record "Purch Matrix Header"; var Location: Record Location; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        case PurchMatrixHeader."Distribution Direction" of
            PurchMatrixHeader."Distribution Direction"::"Top Down":
                this.InsertTopDownLinesForSizeRun(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);

            PurchMatrixHeader."Distribution Direction"::"Bottom Up":
                this.InsertBottomUpLinesForSizeRun(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);
        end;
    end;

    local procedure InsertTopDownLinesForSizeRun(PurchMatrixHeader: Record "Purch Matrix Header"; var Location: Record Location; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        PurchMatrixLineHelper.Validate("Default Lot No.", '');
        PurchMatrixLineHelper.Validate("Lot Quantity", 0);
        PurchMatrixLineHelper.Validate("Location Code", PurchMatrixHeader."Location Code");

        PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::"Distribution Hold");
        this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);

        PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::"Quantity to Distribute");
        this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);

        PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLineHelper."Line Type"::"Distribution Remainder");
        this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);

        this.InsertTopDownLocationLinesForSizeRun(PurchMatrixHeader, Location, PurchMatrixLineHelper, PurchMatrixLine);
    end;

    local procedure InsertTopDownLocationLinesForSizeRun(PurchMatrixHeader: Record "Purch Matrix Header"; var Location: Record Location; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        repeat
            if Location.Code = PurchMatrixHeader."Location Code" then
                continue;

            PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLine."Line Type"::Location);
            PurchMatrixLineHelper.Validate("Location Code", Location.Code);
            PurchMatrixLineHelper.Validate("Location Ranking", Location."BET FN Ranking");
            PurchMatrixLineHelper.Validate("Direct Shipment", Location."BET FN Direct Shipment");

            this.OnGenerateMatrixLines_AfterCopyFieldsFromLocation(PurchMatrixHeader, Location, PurchMatrixLine, PurchMatrixLineHelper);
            this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine);
        until Location.Next() = 0;
    end;

    local procedure InsertBottomUpLinesForSizeRun(PurchMatrixHeader: Record "Purch Matrix Header"; var Location: Record Location; var PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        repeat
            // Zeile für alle Lagerorte, auch den der Bestellung anlegen
            PurchMatrixLineHelper.Validate("Line Type", PurchMatrixLine."Line Type"::Location);
            PurchMatrixLineHelper.Validate("Location Code", Location.Code);
            PurchMatrixLineHelper.Validate("Location Ranking", Location."BET FN Ranking");
            PurchMatrixLineHelper.Validate("Direct Shipment", Location."BET FN Direct Shipment");
            PurchMatrixLineHelper.Validate("Default Lot No.", '');
            PurchMatrixLineHelper.Validate("Lot Quantity", 0);

            this.OnGenerateMatrixLines_AfterCopyFieldsFromLocation(PurchMatrixHeader, Location, PurchMatrixLine, PurchMatrixLineHelper);
            this.InsertMatrixLine(PurchMatrixLineHelper, PurchMatrixLine)
        until Location.Next() = 0;

    end;

    /// <summary>
    /// Generates all matrix lines for the purchase matrix based on assigned colours and size runs.
    /// Creates lines for each combination of colour, size run, date, and location based on matrix recording type.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="Date">Date records containing the expected receipt dates</param>
    /// <param name="Location">Location records containing the target locations</param>
    /// <param name="PurchMatrixLine">Matrix lines record to insert generated lines into</param>
    /// <param name="TempItemVariant">Temporary item variants for validation and filtering</param>
    internal procedure GenerateMatrixLines(PurchMatrixHeader: Record "Purch Matrix Header"; var Date: Record Date; var Location: Record Location; var PurchMatrixLine: Record "Purch Matrix Line"; var TempItemVariant: Record "Item Variant" temporary)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        InvalidMatrixRecordingTypeErr: Label 'The matrix recording type %1 is not valid.', Comment = '%1 matrix recording type';
    begin
        PurchMatrixLine.Reset();
        if not PurchMatrixLine.IsEmpty() then
            PurchMatrixLine.DeleteAll(true);

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", PurchMatrixHeader."Item No.");
        BETFNColoursAssigned.SetLoadFields("Colour Code");

        if not BETFNColoursAssigned.Find('-') then
            exit;

        repeat
            case PurchMatrixHeader."Matrix Recording Type" of
                PurchMatrixHeader."Matrix Recording Type"::"Size Run Horizontal":
                    this.GenerateMatrixLinesForSizeRun(PurchMatrixHeader, Date, Location, PurchMatrixLine, '', BETFNColoursAssigned."Colour Code");

                PurchMatrixHeader."Matrix Recording Type"::"Size Run Vertical":
                    begin
                        BETFNSizeRunsAssigned.Reset();
                        BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run");
                        BETFNSizeRunsAssigned.SetRange("Item No.", PurchMatrixHeader."Item No.");
                        BETFNSizeRunsAssigned.SetLoadFields("Size Run");
                        BETFNSizeRunsAssigned.FindSet(false);   // must exist

                        repeat
                            TempItemVariant.Reset();
                            TempItemVariant.SetRange("Item No.", PurchMatrixHeader."Item No.");
                            TempItemVariant.SetRange("BET FN Colour", BETFNColoursAssigned."Colour Code");
                            TempItemVariant.SetRange("BET FN Size Run", BETFNSizeRunsAssigned."Size Run");

                            if not TempItemVariant.IsEmpty() then
                                this.GenerateMatrixLinesForSizeRun(PurchMatrixHeader, Date, Location, PurchMatrixLine, BETFNSizeRunsAssigned."Size Run", BETFNColoursAssigned."Colour Code");
                        until BETFNSizeRunsAssigned.Next() = 0;
                    end;

                else
                    Error(InvalidMatrixRecordingTypeErr, PurchMatrixHeader."Matrix Recording Type");
            end;
        until BETFNColoursAssigned.Next() = 0;
    end;

    /// <summary>
    /// Gets the next available line number for a new matrix line entry.
    /// </summary>
    /// <param name="PurchMatrixLineHelper">Helper record with the context (not used in current implementation)</param>
    /// <param name="TempPurchMatrixLine">Temporary existing matrix lines to determine the next line number from</param>
    /// <returns>The next available line number (last line number + 10000)</returns>
    procedure GetNextLineNo(PurchMatrixLineHelper: Record "Purch Matrix Line"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary): Integer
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

                    TempPurchMatrixLine.Reset();
                    TempPurchMatrixLine.SetRange("Line Type", PurchMatrixLineHelper."Line Type");

                    if TempPurchMatrixLine.FindLast() then
                        EntryNo := TempPurchMatrixLine."Line No." + 10000;

                    if EntryNo > 10000 then begin
                        // add empty line before each total quantity line
                        TempPurchMatrixLine2.Copy(TempPurchMatrixLine, true);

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
                TempPurchMatrixLine.Reset();
                TempPurchMatrixLine.SetRange(Colour, PurchMatrixLineHelper.Colour);
                TempPurchMatrixLine.SetRange("Size Run", PurchMatrixLineHelper."Size Run");
                TempPurchMatrixLine.SetRange("Expected Receipt Date", PurchMatrixLineHelper."Expected Receipt Date");
                TempPurchMatrixLine.SetRange("Matrix Recording Type", PurchMatrixLineHelper."Matrix Recording Type");
                if not TempPurchMatrixLine.FindLast() then
                    POMErrorHelper.ThrowPurchMatrixLocationLineNotFoundError(PurchMatrixLineHelper.Colour, PurchMatrixLineHelper."Size Run", PurchMatrixLineHelper."Expected Receipt Date");

                EntryNo := TempPurchMatrixLine."Line No." + 1;
            end;
        end;

        exit(EntryNo);
    end;

    /// <summary>
    /// Inserts a new matrix line with all fields from the helper record.
    /// Sets proper indentation levels based on line type and raises integration events.
    /// </summary>
    /// <param name="PurchMatrixLineHelper">Template matrix line with values to insert</param>
    /// <param name="PurchMatrixLine">Target matrix line record to insert into</param>
    internal procedure InsertMatrixLine(PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
        PurchMatrixLine.Init();
        PurchMatrixLine.Validate("Source Type", PurchMatrixLineHelper."Source Type");
        PurchMatrixLine.Validate("Source No.", PurchMatrixLineHelper."Source No.");
        PurchMatrixLine.Validate("Line No.", this.GetNextLineNo(PurchMatrixLineHelper, PurchMatrixLine));
        PurchMatrixLine.Validate("Source Location Code", PurchMatrixLineHelper."Source Location Code");
        PurchMatrixLine.Validate("Location Code", PurchMatrixLineHelper."Location Code");
        PurchMatrixLine.Validate("Item No.", PurchMatrixLineHelper."Item No.");
        PurchMatrixLine.Validate(Colour, PurchMatrixLineHelper.Colour);
        PurchMatrixLine.Validate("Size Run", PurchMatrixLineHelper."Size Run");
        PurchMatrixLine.Validate("Line Type", PurchMatrixLineHelper."Line Type");
        PurchMatrixLine.Validate("Expected Receipt Date", PurchMatrixLineHelper."Expected Receipt Date");
        PurchMatrixLine.Validate("Matrix Recording Type", PurchMatrixLineHelper."Matrix Recording Type");
        PurchMatrixLine.Validate("Location Ranking", PurchMatrixLineHelper."Location Ranking");
        PurchMatrixLine.Validate("Direct Shipment", PurchMatrixLineHelper."Direct Shipment");
        PurchMatrixLine.Validate("Default Lot No.", PurchMatrixLineHelper."Default Lot No.");
        PurchMatrixLine.Validate("Lot Quantity", PurchMatrixLineHelper."Lot Quantity");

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

        //end;
    end;

    /// <summary>
    /// Saves a quantity value for a specific variant code and matrix line into the purchase order matrix entries.
    /// Creates a new entry if it doesn't exist or updates an existing entry.
    /// For Bottom Up distribution, also updates the total line automatically.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="PurchMatrixLine">The matrix line the quantity belongs to</param>
    /// <param name="VariantCode">The item variant code to save the quantity for</param>
    /// <param name="Value">The quantity value to save (must be >= 0)</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entry record to insert or update</param>
    /// <param name="ClearLot">If true, clears the default lot number and lot quantity when value changes</param>
    procedure SaveValueFromMatrix(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchMatrixLine: Record "Purch Matrix Line"; VariantCode: Code[10]; Value: Decimal; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; ClearLot: Boolean)
    var
        TempPurchMatrixLineTotal: Record "Purch Matrix Line" temporary;
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        POMErrorHelper: Codeunit "POM Error Helper";
        OriginQuantity: Decimal;
        CurrQuantity: Decimal;
        ValueLessZeroErr: Label 'The value must be greater than or equal to zero.';
        NoVariantCodeErr: Label 'The variant code must be provided.';
        NextEntryNo: Integer;
    begin
        if Value < 0 then
            Error(ValueLessZeroErr);

        if VariantCode = '' then
            Error(NoVariantCodeErr);

        TempPurchaseOrderMatrixEntry.Reset();
        TempPurchaseOrderMatrixEntry.SetRange("Line Type", PurchMatrixLine."Line Type");
        TempPurchaseOrderMatrixEntry.SetRange("Item No.", PurchMatrixLine."Item No.");
        TempPurchaseOrderMatrixEntry.SetRange(Colour, PurchMatrixLine.Colour);
        TempPurchaseOrderMatrixEntry.SetRange("Size Run", PurchMatrixLine."Size Run");
        TempPurchaseOrderMatrixEntry.SetRange("Location Code", PurchMatrixLine."Location Code");
        TempPurchaseOrderMatrixEntry.SetRange("Expected Receipt Date", PurchMatrixLine."Expected Receipt Date");
        TempPurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchMatrixLine."Matrix Recording Type");
        TempPurchaseOrderMatrixEntry.SetRange("Matrix Recording Value", VariantCode);

        OriginQuantity := 0;

        if not TempPurchaseOrderMatrixEntry.FindFirst() then begin
            NextEntryNo := PurchaseOrderMatrixMgt.GetNextPurchMatrixEntryEntryNo(PurchMatrixLine."Source Type", PurchMatrixLine."Source No.", TempPurchaseOrderMatrixEntry);

            TempPurchaseOrderMatrixEntry.Init();
            TempPurchaseOrderMatrixEntry."Source Type" := PurchMatrixLine."Source Type";
            TempPurchaseOrderMatrixEntry."Source No." := PurchMatrixLine."Source No.";
            TempPurchaseOrderMatrixEntry."Entry No." := NextEntryNo;
            NextEntryNo += 1;
            TempPurchaseOrderMatrixEntry."Line Type" := PurchMatrixLine."Line Type";
            TempPurchaseOrderMatrixEntry."Source Location Code" := PurchMatrixLine."Source Location Code";
            TempPurchaseOrderMatrixEntry."Location Code" := PurchMatrixLine."Location Code";
            TempPurchaseOrderMatrixEntry."Expected Receipt Date" := PurchMatrixLine."Expected Receipt Date";
            TempPurchaseOrderMatrixEntry."Location Ranking" := PurchMatrixLine."Location Ranking";
            TempPurchaseOrderMatrixEntry."Direct Shipment" := PurchMatrixLine."Direct Shipment";
            TempPurchaseOrderMatrixEntry."Item No." := PurchMatrixLine."Item No.";
            TempPurchaseOrderMatrixEntry.Colour := PurchMatrixLine.Colour;
            TempPurchaseOrderMatrixEntry."Size Run" := PurchMatrixLine."Size Run";
            TempPurchaseOrderMatrixEntry."Matrix Recording Type" := PurchMatrixLine."Matrix Recording Type";
            TempPurchaseOrderMatrixEntry."Matrix Recording Value" := VariantCode;
            TempPurchaseOrderMatrixEntry."Default Lot No." := PurchMatrixLine."Default Lot No.";
            TempPurchaseOrderMatrixEntry."Lot Quantity" := PurchMatrixLine."Lot Quantity";
            TempPurchaseOrderMatrixEntry.Quantity := Value;
            TempPurchaseOrderMatrixEntry.Insert(false);
        end else begin
            OriginQuantity := TempPurchaseOrderMatrixEntry.Quantity;
            TempPurchaseOrderMatrixEntry.Quantity := Value;
            TempPurchaseOrderMatrixEntry.Modify(false);
        end;

        if ClearLot then begin
            PurchMatrixLine.Validate("Default Lot No.", '');
            PurchMatrixLine.Validate("Lot Quantity", 0);
            PurchMatrixLine.Modify(false);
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

            CurrQuantity := this.GetMatrixQuantity(TempPurchaseOrderMatrixEntry, TempPurchMatrixLineTotal, VariantCode);
            this.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLineTotal, VariantCode, CurrQuantity + Value - OriginQuantity, TempPurchaseOrderMatrixEntry, false);
        end;
    end;

    /// <summary>
    /// Updates purchase order matrix entries with current values from a matrix line.
    /// Synchronizes location ranking, direct shipment, default lot number, and lot quantity fields.
    /// </summary>
    /// <param name="PurchMatrixLine">The source matrix line with current values</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries to update</param>
    internal procedure UpdatePurchMatrixEntries(PurchMatrixLine: Record "Purch Matrix Line"; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        Modified: Boolean;
    begin
        this.SetPurchaseOrderMatrixEntryFiltersForUpdate(PurchMatrixLine, TempPurchaseOrderMatrixEntry);

        if TempPurchaseOrderMatrixEntry.Find('-') then
            repeat
                this.SyncPurchaseOrderMatrixEntryFromLine(PurchMatrixLine, TempPurchaseOrderMatrixEntry, Modified);

                this.OnUpdatePurchMatrixEntries_BeforeModify(PurchMatrixLine, TempPurchaseOrderMatrixEntry, Modified);

                if Modified then
                    TempPurchaseOrderMatrixEntry.Modify(false);
            until TempPurchaseOrderMatrixEntry.Next() = 0;

        TempPurchaseOrderMatrixEntry.Reset();
    end;

    local procedure SetPurchaseOrderMatrixEntryFiltersForUpdate(PurchMatrixLine: Record "Purch Matrix Line"; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        TempPurchaseOrderMatrixEntry.Reset();
        TempPurchaseOrderMatrixEntry.SetRange("Item No.", PurchMatrixLine."Item No.");
        TempPurchaseOrderMatrixEntry.SetRange(Colour, PurchMatrixLine.Colour);
        TempPurchaseOrderMatrixEntry.SetRange("Size Run", PurchMatrixLine."Size Run");
        TempPurchaseOrderMatrixEntry.SetRange("Location Code", PurchMatrixLine."Location Code");
        TempPurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchMatrixLine."Matrix Recording Type");
        TempPurchaseOrderMatrixEntry.SetRange("Expected Receipt Date", PurchMatrixLine."Expected Receipt Date");
        TempPurchaseOrderMatrixEntry.SetFilter("Matrix Recording Value", '<>%1', '');
        TempPurchaseOrderMatrixEntry.SetRange("Line Type", PurchMatrixLine."Line Type");
    end;

    local procedure SyncPurchaseOrderMatrixEntryFromLine(PurchMatrixLine: Record "Purch Matrix Line"; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; var Modified: Boolean)
    begin
        Modified := false;

        this.UpdateLocationRankingIfChanged(PurchMatrixLine, TempPurchaseOrderMatrixEntry, Modified);
        this.UpdateDirectShipmentIfChanged(PurchMatrixLine, TempPurchaseOrderMatrixEntry, Modified);
        this.UpdateDefaultLotNoIfChanged(PurchMatrixLine, TempPurchaseOrderMatrixEntry, Modified);
        this.UpdateLotQuantityIfChanged(PurchMatrixLine, TempPurchaseOrderMatrixEntry, Modified);
    end;

    local procedure UpdateLocationRankingIfChanged(PurchMatrixLine: Record "Purch Matrix Line"; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; var Modified: Boolean)
    begin
        if TempPurchaseOrderMatrixEntry."Location Ranking" <> PurchMatrixLine."Location Ranking" then begin
            TempPurchaseOrderMatrixEntry."Location Ranking" := PurchMatrixLine."Location Ranking";
            Modified := true;
        end;
    end;

    local procedure UpdateDirectShipmentIfChanged(PurchMatrixLine: Record "Purch Matrix Line"; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; var Modified: Boolean)
    begin
        if TempPurchaseOrderMatrixEntry."Direct Shipment" <> PurchMatrixLine."Direct Shipment" then begin
            TempPurchaseOrderMatrixEntry."Direct Shipment" := PurchMatrixLine."Direct Shipment";
            Modified := true;
        end;
    end;

    local procedure UpdateDefaultLotNoIfChanged(PurchMatrixLine: Record "Purch Matrix Line"; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; var Modified: Boolean)
    begin
        if TempPurchaseOrderMatrixEntry."Default Lot No." <> PurchMatrixLine."Default Lot No." then begin
            TempPurchaseOrderMatrixEntry."Default Lot No." := PurchMatrixLine."Default Lot No.";
            Modified := true;
        end;
    end;

    local procedure UpdateLotQuantityIfChanged(PurchMatrixLine: Record "Purch Matrix Line"; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; var Modified: Boolean)
    begin
        if TempPurchaseOrderMatrixEntry."Lot Quantity" <> PurchMatrixLine."Lot Quantity" then begin
            TempPurchaseOrderMatrixEntry."Lot Quantity" := PurchMatrixLine."Lot Quantity";
            Modified := true;
        end;
    end;

#pragma warning disable LC0095
    /// <summary>
    /// Calculates the quantity values for each item variant code in the matrix and provides a total.
    /// The total includes all variants for the colour and size run, not just the ones in the array.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="PurchMatrixLine">The matrix line to calculate values for</param>
    /// <param name="ItemVariantCodes">Array of item variant codes to retrieve quantities for (up to 32)</param>
    /// <param name="PurchaseOrderMatrixEntry">Purchase order matrix entries containing the quantity data</param>
    /// <param name="ValueSet">Output array where indices 1-32 contain variant quantities and index 33 contains the total</param>
    /// <param name="TempItemVariant">Temporary item variants used to calculate the total quantity</param>
    internal procedure CalculatePurchaseOrderMatrixValues(PurchMatrixHeader: Record "Purch Matrix Header"; PurchMatrixLine: Record "Purch Matrix Line"; ItemVariantCodes: array[32] of Code[10]; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; var ValueSet: array[33] of Decimal; var TempItemVariant: Record "Item Variant" temporary)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
        Idx: Integer;
    begin
        Clear(ValueSet);

        for Idx := 1 to ArrayLen(ItemVariantCodes) do begin
            if ItemVariantCodes[Idx] = '' then
                break;

            ValueSet[Idx] := GetMatrixQuantity(PurchaseOrderMatrixEntry, PurchMatrixLine, ItemVariantCodes[Idx]);
        end;

        // calculate total quantity with all data
        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Sequence Size");
        TempItemVariant.SetRange("Item No.", PurchMatrixLine."Item No.");
        TempItemVariant.SetRange("BET FN Colour", PurchMatrixLine.Colour);

        if PurchMatrixLine."Size Run" <> '' then
            TempItemVariant.SetRange("BET FN Size Run", PurchMatrixLine."Size Run");

        if not TempItemVariant.Find('-') then
            POMErrorHelper.ThrowItemVariantNotFoundError(PurchMatrixLine."Item No.", PurchMatrixLine.Colour);

        repeat
            ValueSet[33] += GetMatrixQuantity(PurchaseOrderMatrixEntry, PurchMatrixLine, TempItemVariant.Code);
        until TempItemVariant.Next() = 0;
    end;
#pragma warning restore LC0095

    /// <summary>
    /// Retrieves the total quantity for a specific item variant code from temporary matrix entries.
    /// </summary>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries to sum quantities from</param>
    /// <param name="PurchMatrixLine">The matrix line to filter entries by</param>
    /// <param name="VariantCode">The item variant code to get the quantity for</param>
    /// <returns>The total quantity for the specified variant code</returns>
    procedure GetMatrixQuantity(var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; PurchMatrixLine: Record "Purch Matrix Line"; VariantCode: Code[10]): Decimal
    begin
        TempPurchaseOrderMatrixEntry.Reset();
        TempPurchaseOrderMatrixEntry.SetRange("Item No.", PurchMatrixLine."Item No.");
        TempPurchaseOrderMatrixEntry.SetRange("Location Code", PurchMatrixLine."Location Code");
        TempPurchaseOrderMatrixEntry.SetRange(Colour, PurchMatrixLine.Colour);
        TempPurchaseOrderMatrixEntry.SetRange("Size Run", PurchMatrixLine."Size Run");
        TempPurchaseOrderMatrixEntry.SetRange("Line Type", PurchMatrixLine."Line Type");
        TempPurchaseOrderMatrixEntry.SetRange("Matrix Recording Value", VariantCode);
        TempPurchaseOrderMatrixEntry.SetRange("Expected Receipt Date", PurchMatrixLine."Expected Receipt Date");
        TempPurchaseOrderMatrixEntry.CalcSums(Quantity);

        exit(TempPurchaseOrderMatrixEntry.Quantity);
    end;

    /// <summary>
    /// Transfers matrix entries with quantities into actual purchase order lines.
    /// Deletes existing lines for the item and creates new lines grouped by variant, location, and receipt date.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="PurchaseOrderMatrixEntry">Purchase order matrix entries to transfer</param>
    internal procedure TakeOverMatrixEntriesIntoPurchaseOrder(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    var
        PurchaseLine: Record "Purchase Line";
        PurchaseHeader: Record "Purchase Header";
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        this.DeletePurchaseLinesForTakeOver(PurchMatrixHeader, PurchaseLine);

        PurchaseHeader.SetLoadFields("Location Code");
        if not PurchaseHeader.Get(PurchMatrixHeader."Source Type", PurchMatrixHeader."Source No.") then
            POMErrorHelper.ThrowPurchaseHeaderNotFoundError(PurchMatrixHeader."Source Type", PurchMatrixHeader."Source No.");

        this.SetMatrixEntryFilterForTakeOver(PurchaseHeader, PurchaseOrderMatrixEntry);

        if PurchaseOrderMatrixEntry.FindSet(false) then
            repeat
                this.TakeOverMatrixEntryIntoPurchaseLine(PurchMatrixHeader, PurchaseOrderMatrixEntry, PurchaseLine);
            until PurchaseOrderMatrixEntry.Next() = 0;

        PurchaseOrderMatrixEntry.Reset();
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

    local procedure SetMatrixEntryFilterForTakeOver(PurchaseHeader: Record "Purchase Header"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetFilter(Quantity, '>0');
        PurchaseOrderMatrixEntry.SetRange("Location Code", PurchaseHeader."Location Code");
        PurchaseOrderMatrixEntry.SetRange("Line Type", PurchaseOrderMatrixEntry."Line Type"::"Quantity (Total)");
    end;

    local procedure TakeOverMatrixEntryIntoPurchaseLine(PurchMatrixHeader: Record "Purch Matrix Header"; PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; var PurchaseLine: Record "Purchase Line")
    begin
        this.SetPurchaseLineFilterForTakeOver(PurchMatrixHeader, PurchaseOrderMatrixEntry, PurchaseLine);
        if not PurchaseLine.FindFirst() then begin
            this.CreatePurchaseLineFromMatrixEntry(PurchMatrixHeader, PurchaseOrderMatrixEntry, PurchaseLine);
            exit;
        end;

        PurchaseLine.Validate(Quantity, PurchaseLine.Quantity + PurchaseOrderMatrixEntry.Quantity);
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
        PurchaseLine.SetRange("Variant Code", PurchaseOrderMatrixEntry."Matrix Recording Value");
        PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;
    end;

    local procedure CreatePurchaseLineFromMatrixEntry(PurchMatrixHeader: Record "Purch Matrix Header"; PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; var PurchaseLine: Record "Purchase Line")
    var
        NextLineNo: Integer;
    begin
        NextLineNo := this.GetNextPurchaseLineNoForTakeOver(PurchMatrixHeader, PurchaseLine);

        PurchaseLine.Init();
        PurchaseLine.Validate("Document Type", PurchMatrixHeader."Source Type");
        PurchaseLine.Validate("Document No.", PurchMatrixHeader."Source No.");
        PurchaseLine.Validate("Line No.", NextLineNo);
        PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
        PurchaseLine.Validate("No.", PurchaseOrderMatrixEntry."Item No.");
        PurchaseLine.Validate("Expected Receipt Date", PurchaseOrderMatrixEntry."Expected Receipt Date");
        PurchaseLine.Validate("Variant Code", Text.CopyStr(PurchaseOrderMatrixEntry."Matrix Recording Value", 1, Text.MaxStrLen(PurchaseLine."Variant Code")));
        PurchaseLine.Validate(Quantity, PurchaseOrderMatrixEntry.Quantity);

        this.ValidateGrossSalesPriceIfRetailConsignment(PurchaseLine);

        PurchaseLine.Insert(true);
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
    /// Copies all variant quantities from one location line to multiple target location lines.
    /// Only works with Bottom Up distribution direction and within the same colour and size run.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header (must have Bottom Up distribution)</param>
    /// <param name="SourcePurchMatrixLine">The source location line to copy quantities from</param>
    /// <param name="TempTargetPurchMatrixLine">Temporary target location lines to copy quantities to</param>
    /// <param name="TempItemVariant">Temporary item variants to iterate through for copying</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update with copied quantities</param>
    internal procedure CopyLocationLineToLocationLines(PurchMatrixHeader: Record "Purch Matrix Header"; SourcePurchMatrixLine: Record "Purch Matrix Line"; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        NoTargetLocationLinesSelectedErr: Label 'No target location lines selected to copy to. Please select at least one target location.';
    begin
        this.ValidateSourceLocationLineCopy(PurchMatrixHeader, SourcePurchMatrixLine);

        if not TempTargetPurchMatrixLine.Find('-') then
            Error(NoTargetLocationLinesSelectedErr);

        repeat
            this.CopySourceLocationLineToTargetLocationLine(PurchMatrixHeader, SourcePurchMatrixLine, TempTargetPurchMatrixLine, TempItemVariant, TempPurchaseOrderMatrixEntry);
        until TempTargetPurchMatrixLine.Next() = 0;
    end;

    local procedure ValidateSourceLocationLineCopy(PurchMatrixHeader: Record "Purch Matrix Header"; SourcePurchMatrixLine: Record "Purch Matrix Line")
    begin
        PurchMatrixHeader.TestField("Distribution Direction", PurchMatrixHeader."Distribution Direction"::"Bottom Up");

        SourcePurchMatrixLine.TestField("Line Type", SourcePurchMatrixLine."Line Type"::Location);
        SourcePurchMatrixLine.TestField("Location Code");
        SourcePurchMatrixLine.TestField("Item No.");
        SourcePurchMatrixLine.TestField(Colour);
    end;

    local procedure CopySourceLocationLineToTargetLocationLine(PurchMatrixHeader: Record "Purch Matrix Header"; SourcePurchMatrixLine: Record "Purch Matrix Line"; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        // make sure, we copy inside the current size run only. The size run can be empty if more than one size run is displayed in one matrix line
        TempTargetPurchMatrixLine.TestField("Line Type", TempTargetPurchMatrixLine."Line Type"::Location);
        TempTargetPurchMatrixLine.TestField("Location Code");
        TempTargetPurchMatrixLine.TestField("Item No.", SourcePurchMatrixLine."Item No.");
        TempTargetPurchMatrixLine.TestField(Colour, SourcePurchMatrixLine.Colour);
        TempTargetPurchMatrixLine.TestField("Size Run", SourcePurchMatrixLine."Size Run");

        if TempTargetPurchMatrixLine."Location Code" = SourcePurchMatrixLine."Location Code" then
            exit;

        this.CopyVariantQuantitiesToTargetLocationLine(PurchMatrixHeader, SourcePurchMatrixLine, TempTargetPurchMatrixLine, TempItemVariant, TempPurchaseOrderMatrixEntry);
        this.CopyDefaultLotToTargetLocationLine(SourcePurchMatrixLine, TempTargetPurchMatrixLine, TempPurchaseOrderMatrixEntry);
    end;

    local procedure CopyVariantQuantitiesToTargetLocationLine(PurchMatrixHeader: Record "Purch Matrix Header"; SourcePurchMatrixLine: Record "Purch Matrix Line"; TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
        SourceQuantity: Decimal;
    begin
        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Sequence Size");
        TempItemVariant.SetRange("Item No.", SourcePurchMatrixLine."Item No.");
        TempItemVariant.SetRange("BET FN Colour", SourcePurchMatrixLine.Colour);

        if TempTargetPurchMatrixLine."Size Run" <> '' then
            TempItemVariant.SetRange("BET FN Size Run", TempTargetPurchMatrixLine."Size Run");

        if not TempItemVariant.Find('-') then
            POMErrorHelper.ThrowItemVariantNotFoundError(SourcePurchMatrixLine."Item No.", SourcePurchMatrixLine.Colour);

        repeat
            SourceQuantity := this.GetMatrixQuantity(TempPurchaseOrderMatrixEntry, SourcePurchMatrixLine, TempItemVariant.Code);
            this.SaveValueFromMatrix(PurchMatrixHeader, TempTargetPurchMatrixLine, TempItemVariant.Code, SourceQuantity, TempPurchaseOrderMatrixEntry, true);
        until TempItemVariant.Next() = 0;
    end;

    local procedure CopyDefaultLotToTargetLocationLine(SourcePurchMatrixLine: Record "Purch Matrix Line"; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    begin
        if SourcePurchMatrixLine."Default Lot No." = '' then
            exit;

        TempTargetPurchMatrixLine."Default Lot No." := SourcePurchMatrixLine."Default Lot No.";
        TempTargetPurchMatrixLine."Lot Quantity" := SourcePurchMatrixLine."Lot Quantity";
        TempTargetPurchMatrixLine.Modify(false);

        this.UpdatePurchMatrixEntries(TempTargetPurchMatrixLine, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Allows user to select target locations and copies quantities from the source location to them.
    /// Shows a selection page for target locations and confirms before copying.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary source location line to copy from</param>
    /// <param name="TempItemVariant">Temporary item variants for copying</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update</param>
    internal procedure SelectLocationsAndStartCopy(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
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

        this.CopyLocationLineToLocationLines(PurchMatrixHeader, TempPurchMatrixLine, TempPurchMatrixLine2, TempItemVariant, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Copies quantities from source colour lines to target colour lines.
    /// Matches variants by size run and size, handling default lot information.
    /// For Top Down distribution, clears existing distribution data before copying.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="TempSourcePurchMatrixLine">Temporary source colour lines to copy from</param>
    /// <param name="TempBETFNColoursAssigned">Temporary assigned colours representing the target colours</param>
    /// <param name="TempItemVariant">Temporary item variants for source colour</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update</param>
    internal procedure CopyColourLinesToColourLines(PurchMatrixHeader: Record "Purch Matrix Header"; var TempSourcePurchMatrixLine: Record "Purch Matrix Line" temporary; var TempBETFNColoursAssigned: Record "BET FN Colours Assigned"; var TempItemVariant: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary;
        TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary;
        TempItemVariantTarget: Record "Item Variant" temporary;
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        TempSourcePurchMatrixLine2.Copy(TempSourcePurchMatrixLine, true);
        TempTargetPurchMatrixLine.Copy(TempSourcePurchMatrixLine, true);

        TempItemVariantTarget.Copy(TempItemVariant, true);

        TempSourcePurchMatrixLine.TestField("Item No.");
        TempSourcePurchMatrixLine.TestField(Colour);

        this.SetSourcePurchMatrixLineFiltersForColourCopy(PurchMatrixHeader, TempSourcePurchMatrixLine, TempSourcePurchMatrixLine2);

        if not TempSourcePurchMatrixLine2.Find('-') then
            POMErrorHelper.ThrowPurchMatrixLineTotalNotFoundError(TempSourcePurchMatrixLine.Colour, TempSourcePurchMatrixLine."Size Run", TempSourcePurchMatrixLine."Expected Receipt Date");

        repeat
            this.CopySourceColourLineToTargetColours(PurchMatrixHeader, TempSourcePurchMatrixLine2, TempBETFNColoursAssigned, TempTargetPurchMatrixLine, TempItemVariant, TempItemVariantTarget, TempPurchaseOrderMatrixEntry);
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

    local procedure CopySourceColourLineToTargetColours(PurchMatrixHeader: Record "Purch Matrix Header"; TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary; var TempBETFNColoursAssigned: Record "BET FN Colours Assigned"; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempItemVariantTarget: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        NoTargetColourSelectedErr: Label 'No target colours selected to copy to. Please select at least one target colour.';
    begin
        TempBETFNColoursAssigned.SetRange("Item No.", TempSourcePurchMatrixLine2."Item No.");
        TempBETFNColoursAssigned.SetFilter("Colour Code", '<>%1', TempSourcePurchMatrixLine2.Colour);

        if not TempBETFNColoursAssigned.Find('-') then
            Error(NoTargetColourSelectedErr);

        repeat
            this.CopySourceColourLineToTargetColour(PurchMatrixHeader, TempSourcePurchMatrixLine2, TempBETFNColoursAssigned."Colour Code", TempTargetPurchMatrixLine, TempItemVariant, TempItemVariantTarget, TempPurchaseOrderMatrixEntry);
        until TempBETFNColoursAssigned.Next() = 0;
    end;

    local procedure CopySourceColourLineToTargetColour(PurchMatrixHeader: Record "Purch Matrix Header"; TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary; TargetColourCode: Code[35]; var TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempItemVariantTarget: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
    begin
        this.SetTargetPurchMatrixLineFiltersForColourCopy(TempSourcePurchMatrixLine2, TargetColourCode, TempTargetPurchMatrixLine);
        if not TempTargetPurchMatrixLine.Find('-') then
            exit;

        if PurchMatrixHeader."Distribution Direction" = PurchMatrixHeader."Distribution Direction"::"Top Down" then
            PurchaseOrderMatrixMgt.ClearDistributionDataForItemColours(PurchMatrixHeader, TempTargetPurchMatrixLine."Size Run", TargetColourCode, TempPurchaseOrderMatrixEntry);

        this.CopyVariantQuantitiesToTargetColourLine(PurchMatrixHeader, TempSourcePurchMatrixLine2, TargetColourCode, TempTargetPurchMatrixLine, TempItemVariant, TempItemVariantTarget, TempPurchaseOrderMatrixEntry);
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

    local procedure CopyVariantQuantitiesToTargetColourLine(PurchMatrixHeader: Record "Purch Matrix Header"; TempSourcePurchMatrixLine2: Record "Purch Matrix Line" temporary; TargetColourCode: Code[35]; TempTargetPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempItemVariantTarget: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        POMErrorHelper: Codeunit "POM Error Helper";
        SourceQuantity: Decimal;
    begin
        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Sequence Size");
        TempItemVariant.SetRange("Item No.", TempSourcePurchMatrixLine2."Item No.");
        TempItemVariant.SetRange("BET FN Colour", TempSourcePurchMatrixLine2.Colour);

        if TempSourcePurchMatrixLine2."Size Run" <> '' then
            TempItemVariant.SetRange("BET FN Size Run", TempSourcePurchMatrixLine2."Size Run");

        if not TempItemVariant.Find('-') then
            POMErrorHelper.ThrowItemVariantNotFoundError(TempSourcePurchMatrixLine2."Item No.", TempSourcePurchMatrixLine2.Colour);

        repeat
            TempItemVariantTarget.Reset();
            TempItemVariantTarget.SetRange("Item No.", TempSourcePurchMatrixLine2."Item No.");
            TempItemVariantTarget.SetRange("BET FN Colour", TargetColourCode);
            TempItemVariantTarget.SetRange("BET FN Size Run", TempItemVariant."BET FN Size Run");
            TempItemVariantTarget.SetRange("BET FN Size", TempItemVariant."BET FN Size");

            if TempItemVariantTarget.FindFirst() then begin
                SourceQuantity := this.GetMatrixQuantity(TempPurchaseOrderMatrixEntry, TempSourcePurchMatrixLine2, TempItemVariant.Code);
                this.SaveValueFromMatrix(PurchMatrixHeader, TempTargetPurchMatrixLine, TempItemVariantTarget.Code, SourceQuantity, TempPurchaseOrderMatrixEntry, true);
            end;
        until TempItemVariant.Next() = 0;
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
    /// Allows user to select target colours and copies quantities from the source colour to them.
    /// Shows a selection page for target colours and confirms before copying.
    /// Different confirmation messages for Top Down (with distribution reset) vs Bottom Up.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary source colour line to copy from</param>
    /// <param name="TempItemVariant">Temporary item variants for copying</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update</param>
    internal procedure SelectColoursAssignedAndStartCopy(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant" temporary; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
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

        this.CopyColourLinesToColourLines(PurchMatrixHeader, TempPurchMatrixLine, TempBETFNColoursAssigned, TempItemVariant, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Copies purchase order matrix entries into item distribution headers and lines.
    /// Creates temporary distribution records that can be used for further processing.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header to copy from</param>
    /// <param name="TempBETFNDistributionHdrPurch">Temporary distribution header to populate</param>
    internal procedure CopyMatrixEntriesToItemDistribution(var PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        TempBETFNDistributionLinePurch: Record "BET FN Distribution Line Purch" temporary;
        ItemVariant: Record "Item Variant";
        BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        POMErrorHelper: Codeunit "POM Error Helper";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        SizeIndex: Integer;
        Quantity: Decimal;
        CreatingItemDistributionTxt: Label 'Creating Item Distribution from Matrix Entries...';
        SizeIsNotIncludedInItemDistributionErr: Label 'The size %1 is not included in the item distribution for Item %2, Colour %3 and Size Run %4.', Comment = '%1 size, %2 item, %3 colour, %4 size run';
    begin
        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.TestField("No.");
        PurchaseHeader.TestField("Location Code");

        PurchaseOrderMatrixEntry.Reset();
#pragma warning disable AA0210
        PurchaseOrderMatrixEntry.SetCurrentKey("Source No.", "Entry No.", "Source Type");
        PurchaseOrderMatrixEntry.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchaseOrderMatrixEntry.SetRange("Source No.", PurchaseHeader."No.");
        PurchaseOrderMatrixEntry.SetRange("Line Type", PurchaseOrderMatrixEntry."Line Type"::Location);
        PurchaseOrderMatrixEntry.SetFilter("Location Code", '<>%1', PurchaseHeader."Location Code");
        PurchaseOrderMatrixEntry.SetFilter("Quantity", '<>%1', 0);
        PurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchaseHeader."BET FN Matrix Recording Type");
        PurchaseOrderMatrixEntry.SetFilter("Matrix Recording Value", '<>%1', '');
#pragma warning restore AA0210

        this.OnAfterFilterPurchaseOrderMatrixEntry_CopyMatrixEntriesToItemDistribution(PurchaseHeader, PurchaseOrderMatrixEntry);

        PurchaseOrderMatrixEntry.FindSet(false);    // must exist

        BETFNDialogMgt.OpenDialog(PurchaseOrderMatrixEntry.Count(), CreatingItemDistributionTxt);

        TempBETFNDistributionLinePurch.Reset();
        TempBETFNDistributionLinePurch.DeleteAll(false);

        repeat
            BETFNDialogMgt.UpdateDialog(0);

            if not ItemVariant.Get(PurchaseOrderMatrixEntry."Item No.", CopyStr(PurchaseOrderMatrixEntry."Matrix Recording Value", 1, MaxStrLen(ItemVariant.Code))) then
                POMErrorHelper.ThrowItemVariantByCodeNotFoundError(PurchaseOrderMatrixEntry."Item No.", CopyStr(PurchaseOrderMatrixEntry."Matrix Recording Value", 1, MaxStrLen(ItemVariant.Code)));

            TempBETFNDistributionHdrPurch.Reset();
            TempBETFNDistributionHdrPurch.SetRange("Allocation Type", TempBETFNDistributionHdrPurch."Allocation Type"::Purchase);
            TempBETFNDistributionHdrPurch.SetRange("Item No.", ItemVariant."Item No.");
            TempBETFNDistributionHdrPurch.SetRange(Colour, ItemVariant."BET FN Colour");
            TempBETFNDistributionHdrPurch.SetRange("Size Run", ItemVariant."BET FN Size Run");
            TempBETFNDistributionHdrPurch.SetRange("Source Document No.", PurchaseHeader."No.");

            this.OnAfterFilterTempDistributionHeader_CopyMatrixEntriesToItemDistribution(PurchaseHeader, PurchaseOrderMatrixEntry, ItemVariant, TempBETFNDistributionHdrPurch);

            if not TempBETFNDistributionHdrPurch.Find('-') then
                POMErrorHelper.ThrowDistributionHeaderNotFoundError(ItemVariant."Item No.", ItemVariant."BET FN Colour", ItemVariant."BET FN Size Run");

            BETFNDistributionLinePurch.Reset();
            BETFNDistributionLinePurch.ReadIsolation := IsolationLevel::UpdLock;
            BETFNDistributionLinePurch.SetRange("Allocation Type", BETFNDistributionLinePurch."Allocation Type"::Purchase);
            BETFNDistributionLinePurch.SetRange("Distribution No.", TempBETFNDistributionHdrPurch."No.");
            BETFNDistributionLinePurch.SetRange("Item No.", ItemVariant."Item No.");
            BETFNDistributionLinePurch.SetRange(Colour, ItemVariant."BET FN Colour");
            BETFNDistributionLinePurch.SetRange("Size Run", ItemVariant."BET FN Size Run");
            BETFNDistributionLinePurch.SetRange("Line Type", BETFNDistributionLinePurch."Line Type"::Branch);
            BETFNDistributionLinePurch.SetRange("Location Code", PurchaseOrderMatrixEntry."Location Code");

            if not BETFNDistributionLinePurch.FindFirst() then
                POMErrorHelper.ThrowDistributionLineNotFoundError(ItemVariant."Item No.", ItemVariant."BET FN Colour", ItemVariant."BET FN Size Run", PurchaseOrderMatrixEntry."Location Code");

            SizeIndex := PurchaseOrderMatrixMgt.FindItemDistributionSizeIndex(BETFNDistributionLinePurch, ItemVariant."BET FN Size", TempBETFNDistributionLinePurch);

            if SizeIndex = -1 then
                Error(SizeIsNotIncludedInItemDistributionErr, ItemVariant."BET FN Size", ItemVariant."Item No.", ItemVariant."BET FN Colour", ItemVariant."BET FN Size Run");

            RecordRef.GetTable(BETFNDistributionLinePurch);
            FieldRef := RecordRef.Field(BETFNDistributionLinePurch.FieldNo("Field 1") + SizeIndex);

            Quantity := 0;

            if Format(FieldRef.Value()) <> '' then
                Evaluate(Quantity, FieldRef.Value());

            FieldRef.Validate(Quantity + PurchaseOrderMatrixEntry."Quantity");

            RecordRef.SetTable(BETFNDistributionLinePurch);

            BETFNDistributionLinePurch.Validate(Ranking, PurchaseOrderMatrixEntry."Location Ranking");
            BETFNDistributionLinePurch.Validate("Direct Shipment", PurchaseOrderMatrixEntry."Direct Shipment");

            this.OnBeforeModifyDistributionLine_CopyMatrixEntriesToItemDistribution(PurchaseHeader, PurchaseOrderMatrixEntry, ItemVariant, TempBETFNDistributionHdrPurch, BETFNDistributionLinePurch);

            BETFNDistributionLinePurch.Modify(false);
        until PurchaseOrderMatrixEntry.Next() = 0;

        BETFNDialogMgt.CloseDialog();
    end;

    /// <summary>
    /// Sets up filters on the default lot header for the factbox display.
    /// Filters by size run, vendor, brand, season, division, main waregroup, and item category.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing filter criteria</param>
    /// <param name="PurchMatrixLine">The current matrix line to determine size run filter</param>
    /// <param name="TempItemVariant">Temporary item variants to build size run filter when line has no size run</param>
    /// <param name="DefaultLotHeader">Default lot header to apply filters to</param>
    internal procedure GetDefaultLotFactBoxFilter(PurchMatrixHeader: Record "Purch Matrix Header"; PurchMatrixLine: Record "Purch Matrix Line"; var TempItemVariant: Record "Item Variant" temporary; var DefaultLotHeader: Record "Default Lot Header")
    begin
        DefaultLotHeader.Reset();
        DefaultLotHeader.FilterGroup(2);
        DefaultLotHeader.SetRange("Source Type", DefaultLotHeader."Source Type"::"Size Run");

        if PurchMatrixLine."Size Run" = '' then
            DefaultLotHeader.SetFilter("Source Code", this.GetSizeRunFilter(TempItemVariant, PurchMatrixHeader."Item No.", PurchMatrixHeader.Colour))
        else
            DefaultLotHeader.SetRange("Source Code", PurchMatrixLine."Size Run");

        DefaultLotHeader.SetRange("Vendor No.", PurchMatrixHeader."Buy-from Vendor No.");
        DefaultLotHeader.SetFilter(Brand, '%1|%2', PurchMatrixHeader."Brand Code", '');
        DefaultLotHeader.SetFilter(Season, '%1|%2', PurchMatrixHeader."Season Code", '');
        DefaultLotHeader.SetFilter(Division, '%1|%2', PurchMatrixHeader."Division Code", '');
        DefaultLotHeader.SetFilter("Main Waregroup", '%1|%2', PurchMatrixHeader."Main Waregroup Code", '');
        DefaultLotHeader.SetFilter("Item Category Code", '%1|%2', PurchMatrixHeader."Item Category Code", '');
        DefaultLotHeader.FilterGroup(0);
    end;

    local procedure GetSizeRunFilter(var TempItemVariant: Record "Item Variant" temporary; ItemNo: Code[20]; ColourCode: Code[35]): Text
    var
        LastSizeRun: Text;
        SizeRunFilter: Text;
    begin
        Clear(LastSizeRun);
        Clear(SizeRunFilter);

        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run");
        TempItemVariant.SetRange("Item No.", ItemNo);
        TempItemVariant.SetRange("BET FN Colour", ColourCode);

        if not TempItemVariant.Find('-') then
            exit(SizeRunFilter);

        repeat
            if LastSizeRun = TempItemVariant."BET FN Size Run" then
                continue;

            if SizeRunFilter <> '' then
                SizeRunFilter += '|';

            SizeRunFilter += TempItemVariant."BET FN Size Run";

            LastSizeRun := TempItemVariant."BET FN Size Run";
        until TempItemVariant.Next() = 0;

        TempItemVariant.Reset();

        exit(SizeRunFilter);
    end;

    /// <summary>
    /// Validates a default lot code selection and updates the lot quantity.
    /// Clears lot quantity if code is empty, otherwise sets it to 1 for new lot codes.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="PurchMatrixLine">The matrix line being validated</param>
    /// <param name="TempItemVariant">Temporary item variants for filter building</param>
    /// <param name="xLotNo">The previous lot number before the change</param>
    /// <returns>True if the lot code changed, false otherwise</returns>
    internal procedure ValidateDefaultLotCode(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchMatrixLine: Record "Purch Matrix Line"; var TempItemVariant: Record "Item Variant" temporary; xLotNo: Code[20]): Boolean
    var
        DefaultLotHeader: Record "Default Lot Header";
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if PurchMatrixLine."Default Lot No." = '' then
            PurchMatrixLine.Validate("Lot Quantity", 0)
        else begin
            this.GetDefaultLotFactBoxFilter(PurchMatrixHeader, PurchMatrixLine, TempItemVariant, DefaultLotHeader);

            DefaultLotHeader.SetRange("No.", PurchMatrixLine."Default Lot No.");
            if not DefaultLotHeader.FindFirst() then
                POMErrorHelper.ThrowDefaultLotNotFoundError(PurchMatrixLine."Default Lot No.");
            DefaultLotHeader.TestField("No.");

            if xLotNo <> PurchMatrixLine."Default Lot No." then
                PurchMatrixLine.Validate("Lot Quantity", 1);
        end;

        exit(PurchMatrixLine."Default Lot No." <> xLotNo);
    end;

    /// <summary>
    /// Validates and distributes quantities based on a default lot and lot quantity multiplier.
    /// Multiplies lot detail quantities by the lot quantity and saves to matrix entries.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="TempPurchMatrixLine">Temporary matrix line containing lot code and quantity</param>
    /// <param name="TempItemVariant">Temporary item variants for the lot's size run</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary matrix entries to update with calculated quantities</param>
    /// <returns>True if validation and distribution succeeded</returns>
    internal procedure ValidateDefaultLotQuantity(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; var TempItemVariant: Record "Item Variant"; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary): Boolean
    var
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        DefaultLotHeader: Record "Default Lot Header";
        POMErrorHelper: Codeunit "POM Error Helper";
        Quantity: Decimal;
    begin
        if (TempPurchMatrixLine."Lot Quantity" = 0) or (TempPurchMatrixLine."Default Lot No." = '') then
            exit;

        DefaultLotHeader.SetLoadFields("Source Type", "Source Code");
        if not DefaultLotHeader.Get(TempPurchMatrixLine."Default Lot No.") then
            POMErrorHelper.ThrowDefaultLotNotFoundError(TempPurchMatrixLine."Default Lot No.");
        DefaultLotHeader.TestField("Source Type", DefaultLotHeader."Source Type"::"Size Run");

        TempPurchMatrixLine.TestField("Item No.");
        TempPurchMatrixLine.TestField(Colour);

        TempItemVariant.Reset();
        TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
        TempItemVariant.SetRange("Item No.", TempPurchMatrixLine."Item No.");
        TempItemVariant.SetRange("BET FN Colour", TempPurchMatrixLine.Colour);
        TempItemVariant.SetRange("BET FN Size Run", DefaultLotHeader."Source Code");
        if not TempItemVariant.Find('-') then
            POMErrorHelper.ThrowItemVariantNotFoundError(TempPurchMatrixLine."Item No.", TempPurchMatrixLine.Colour);

        repeat
            Quantity := 0;

            DefaultLotDetailLine.Reset();
            DefaultLotDetailLine.SetRange("Default Lot No.", DefaultLotHeader."No.");
            DefaultLotDetailLine.SetRange("Size Run", TempItemVariant."BET FN Size Run");
            DefaultLotDetailLine.SetRange("Size", TempItemVariant."BET FN Size");
            DefaultLotDetailLine.SetLoadFields(Quantity);

            if DefaultLotDetailLine.FindFirst() then
                Quantity := DefaultLotDetailLine.Quantity * TempPurchMatrixLine."Lot Quantity";

            this.SaveValueFromMatrix(PurchMatrixHeader, TempPurchMatrixLine, TempItemVariant.Code, Quantity, TempPurchaseOrderMatrixEntry, false);
        until TempItemVariant.Next() = 0;
    end;

    /// <summary>
    /// Calculates the minimum and maximum size sequence numbers for a matrix column range.
    /// Handles different matrix recording types (Size Run Horizontal vs Vertical).
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header containing the matrix recording type</param>
    /// <param name="PurchMatrixLine">The current matrix line to determine colour and size run context</param>
    /// <param name="TempItemVariant">Temporary item variants to calculate sequence range from</param>
    /// <param name="CurrentStartIndex">The starting column index (1-based)</param>
    /// <param name="CurrentEndIndex">The ending column index (1-based)</param>
    /// <param name="MinSizeSequence">Output: The minimum size sequence number in the range</param>
    /// <param name="MaxSizeSequence">Output: The maximum size sequence number in the range</param>
    internal procedure GetMinMaxSizeSequence(PurchMatrixHeader: Record "Purch Matrix Header"; PurchMatrixLine: Record "Purch Matrix Line"; var TempItemVariant: Record "Item Variant" temporary; CurrentStartIndex: Integer; CurrentEndIndex: Integer; var MinSizeSequence: Integer; var MaxSizeSequence: Integer)
    var
        SizeRunStartSizeSequence: Integer;
        InvalidMatrixRecordingTypeErr: Label 'The matrix recording type %1 is invalid.', Comment = '%1 matrix recording type';
    begin
        TempItemVariant.Reset();
        TempItemVariant.SetRange("Item No.", PurchMatrixLine."Item No.");
        TempItemVariant.SetRange("BET FN Colour", PurchMatrixLine.Colour);

        case PurchMatrixHeader."Matrix Recording Type" of
            PurchMatrixHeader."Matrix Recording Type"::"Size Run Horizontal":
                TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Sequence Size");

            PurchMatrixHeader."Matrix Recording Type"::"Size Run Vertical":
                begin
                    PurchMatrixLine.TestField("Size Run");
                    TempItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                    TempItemVariant.SetRange("BET FN Size Run", PurchMatrixLine."Size Run");
                end;

            else
                Error(InvalidMatrixRecordingTypeErr, PurchMatrixLine."Matrix Recording Type");
        end;

        SizeRunStartSizeSequence := 0;

        if TempItemVariant.FindFirst() then
            SizeRunStartSizeSequence := TempItemVariant."BET FN Sequence Size";

        MinSizeSequence := SizeRunStartSizeSequence + CurrentStartIndex - 1;
        MaxSizeSequence := SizeRunStartSizeSequence + CurrentEndIndex - 1;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnUpdatePurchMatrixEntries_BeforeModify(PurchMatrixLine: Record "Purch Matrix Line"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; Modified: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGenerateMatrixLines_AfterCopyFieldsFromLocation(PurchMatrixHeader: Record "Purch Matrix Header"; Location: Record Location; var PurchMatrixLine: Record "Purch Matrix Line"; var PurchMatrixLineHelper: Record "Purch Matrix Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertMatrixLine_BeforeInsertMatrixLine(PurchMatrixLineHelper: Record "Purch Matrix Line"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPurchaseOrderMatrixEntry_CopyMatrixEntriesToItemDistribution(PurchaseHeader: Record "Purchase Header"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterTempDistributionHeader_CopyMatrixEntriesToItemDistribution(PurchaseHeader: Record "Purchase Header"; PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; ItemVariant: Record "Item Variant"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyDistributionLine_CopyMatrixEntriesToItemDistribution(PurchaseHeader: Record "Purchase Header"; PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"; ItemVariant: Record "Item Variant"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; var BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetLocations(PurchMatrixHeader: Record "Purch Matrix Header"; var TempDate: Record Date temporary; var TempLocation: Record Location temporary; UseLocationGroup: Boolean; var IsHandled: Boolean; var HandledResult: Boolean)
    begin
    end;

}