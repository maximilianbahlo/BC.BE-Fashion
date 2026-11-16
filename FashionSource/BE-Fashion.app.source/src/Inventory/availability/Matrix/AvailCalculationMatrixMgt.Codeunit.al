namespace BeTerna.Fashion.Inventory.Availability.Matrix;

using BeTerna.Fashion.Inventory.Availability;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;

codeunit 5232532 "Avail Calculation Matrix Mgt"
{
    Access = Public;
    Permissions =
        tabledata "Availability Apply Entry" = rimd,
        tabledata "Availability Entry" = rid,
        tabledata "BET FN Colours Assigned" = rid,
        tabledata "BET FN Season Colour" = r,
        tabledata "BET FN Size Runs Assigned" = r,
        tabledata Item = r,
        tabledata "Item Variant" = rid,
        tabledata Location = r;

    var
        AvailabilityFacade: Codeunit "Availability Facade";

    /// <summary>
    /// Calculates the availability of items in batch.
    /// </summary>
    /// <param name="TempAvailabilityParameter"></param>
    /// <param name="AvailabilityEntry_Date"></param>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="AvailabilityApplyEntry"></param>
    /// <param name="Availability_Items"></param>
    /// <param name="ItemVariant"></param>
    internal procedure GetAvailabilityForItems(var TempAvailabilityParameter: Record "Availability Parameter" temporary;
                                               var AvailabilityEntry_Date: Record "Availability Entry";
                                               var AvailabilityEntry: Record "Availability Entry";
                                               var AvailabilityApplyEntry: Record "Availability Apply Entry";
                                               var Availability_Items: Record "Availability Entry";
                                               var ItemVariant: Record "Item Variant")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Item: Record Item;
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        Location: Record Location;
        TempLocation: Record Location temporary;
        SalesLine: Record "Sales Line";
        TempBETFNColoursAssigned: Record "BET FN Colours Assigned" temporary;
        TempAvailabilityEntry_Date: Record "Availability Entry" temporary;
        TempAvailabilityEntry_Variant: Record "Availability Entry" temporary;
        TempAvailabilityEntry: Record "Availability Entry" temporary;
        TempAvailabilityApplyEntry: Record "Availability Apply Entry" temporary;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        NextEntryNo_Date: Integer;
        NextEntryNo_Entry: Integer;
        NextEntryNo_ApplEntry: Integer;
        CountArray: array[5] of Integer;
        CreateMatrixLbl: Label 'Create Matrix...';
        TextArray: array[5] of Text[100];
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        NextEntryNo_Date := 1;
        NextEntryNo_Entry := 1;
        NextEntryNo_ApplEntry := 1;

        TextArray[1] := CopyStr(Item.TableCaption(), 1, 100);
        TextArray[2] := CopyStr(TempBETFNColoursAssigned.TableCaption(), 1, 100);

        AvailabilityEntry_Date.Reset();
        if not AvailabilityEntry_Date.IsEmpty() then
            AvailabilityEntry_Date.DeleteAll();

        AvailabilityEntry.Reset();
        if not AvailabilityEntry.IsEmpty() then
            AvailabilityEntry.DeleteAll();

        AvailabilityApplyEntry.Reset();
        if not AvailabilityApplyEntry.IsEmpty() then
            AvailabilityApplyEntry.DeleteAll();

        Availability_Items.Reset();
        if not Availability_Items.IsEmpty() then
            Availability_Items.DeleteAll();

        ItemVariant.Reset();
        if not ItemVariant.IsEmpty() then
            ItemVariant.DeleteAll();

        // Get location(s) for calculation
        Location.Reset();
        if TempAvailabilityParameter.GetFilter("Location Filter") <> '' then
            Location.SetFilter(Code, TempAvailabilityParameter.GetFilter("Location Filter"))
        else
            Location.SetFilter(Code, BETFNFashionSetup."Central Warehouse Whole Sale");
        if Location.Find('-') then
            repeat
                TempLocation.Init();
                TempLocation := Location;
                TempLocation.Insert();
            until Location.Next() = 0;

        Item.Reset();
        if TempAvailabilityParameter.GetFilter("Item No. Filter") <> '' then
            Item.SetFilter("No.", TempAvailabilityParameter.GetFilter("Item No. Filter"));

        if TempAvailabilityParameter.GetFilter("Item No. 2 Filter") <> '' then
            Item.SetFilter("No. 2", TempAvailabilityParameter.GetFilter("Item No. 2 Filter"));

        CountArray[1] := Item.Count();
        BETFNDialogMgt.OpenDialogMultiLine(2, TextArray, CreateMatrixLbl);
        BETFNDialogMgt.SetCountArray(2, CountArray);
        BETFNDialogMgt.UpdateCountArray(1, CountArray[1], true);

        Item.FindSet(false);
        repeat
            BETFNDialogMgt.UpdateDialogMultiLine(1, 10);

            GetColoursAssigned(Item, TempAvailabilityParameter, TempBETFNColoursAssigned);

            CountArray[2] := TempBETFNColoursAssigned.Count();
            BETFNDialogMgt.UpdateCountArray(2, CountArray[2], true);

            if TempBETFNColoursAssigned.Find('-') then
                repeat
                    BETFNDialogMgt.UpdateDialogMultiLine(2, 0);

                    BETFNSizeRunsAssigned.Reset();
                    BETFNSizeRunsAssigned.SetCurrentKey("Item No.");
                    BETFNSizeRunsAssigned.SetRange("Item No.", TempBETFNColoursAssigned."Item No.");

                    if TempAvailabilityParameter.GetFilter("Size Run Filter") <> '' then
                        BETFNSizeRunsAssigned.SetFilter("Size Run", TempAvailabilityParameter.GetFilter("Size Run Filter"));

                    if BETFNSizeRunsAssigned.Find('-') then
                        repeat
                            TempLocation.Reset();
                            if TempLocation.Find('-') then
                                repeat
                                    // 1. Add informations to sales order line further calculation
                                    SalesLine.Init();
                                    SalesLine."Document Type" := SalesLine."Document Type"::Order;
                                    SalesLine."Document No." := '';
                                    SalesLine.Type := SalesLine.Type::Item;
                                    SalesLine."Shipment Date" := WorkDate();
                                    if BETFNFashionSetup."Check Current Sales Season" then
                                        if BETFNFashionSetup."Current Sales Season" = '' then
                                            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Current Sales Season"));
                                    SalesLine."BET FN Order Season" := BETFNFashionSetup."Current Sales Season";
                                    SalesLine."Location Code" := TempLocation.Code;
                                    if Format(Location."Outbound Whse. Handling Time") = '' then
                                        Evaluate(SalesLine."Outbound Whse. Handling Time", '<0D>')
                                    else
                                        Evaluate(SalesLine."Outbound Whse. Handling Time", Format(Location."Outbound Whse. Handling Time"));

                                    SalesLine."No." := Item."No.";
                                    SalesLine."BET FN No 2" := Item."No. 2";
                                    SalesLine."BET FN Colour" := TempBETFNColoursAssigned."Colour Code";
                                    SalesLine."BET FN Size Run" := BETFNSizeRunsAssigned."Size Run";
                                    SalesLine."Location Code" := TempLocation.Code;
                                    SalesLine."Unit of Measure Code" := Item."Base Unit of Measure";
                                    SalesLine."Qty. per Unit of Measure" := 1;

                                    // 2. Start availability calculation
                                    AvailabilityFacade.Calculate(
                                        SalesLine,
                                        TempAvailabilityParameter,
                                        TempAvailabilityEntry_Date,
                                        TempAvailabilityEntry_Variant,
                                        TempAvailabilityEntry,
                                        AvailabilityApplyEntry
                                    );

                                    // 3. Write availability calculation in the target table
                                    WriteAvailabilityTables(TempAvailabilityEntry_Date,
                                                            TempAvailabilityEntry,
                                                            TempAvailabilityApplyEntry,
                                                            AvailabilityEntry_Date,
                                                            AvailabilityEntry,
                                                            AvailabilityApplyEntry,
                                                            Availability_Items,
                                                            TempAvailabilityEntry_Variant,
                                                            ItemVariant,
                                                            NextEntryNo_Date,
                                                            NextEntryNo_Entry,
                                                            NextEntryNo_ApplEntry);
                                until TempLocation.Next() = 0;
                        until BETFNSizeRunsAssigned.Next() = 0;
                until TempBETFNColoursAssigned.Next() = 0;
        until Item.Next() = 0;
        BETFNDialogMgt.CloseDialog();
    end;

    /// <summary>
    /// Calculates the availability for a specific item variant and date
    /// </summary>
    /// <param name="TempAvailabilityParameter"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="Date"></param>
    /// <param name="LocationCode"></param>
    /// <returns>Calculated availability quantity for the requested item variant.</returns>
    internal procedure GetAvailabilityForVariant(var TempAvailabilityParameter: Record "Availability Parameter" temporary; ItemVariant: Record "Item Variant"; Date: Date; LocationCode: Code[10]): Decimal
    var
        TempAvailabilityEntry: Record "Availability Entry" temporary;
        TempAvailabilityApplyEntry: Record "Availability Apply Entry" temporary;
    begin
        this.GetAvailabilitiesForItemVariant(TempAvailabilityParameter, ItemVariant, Date, LocationCode, TempAvailabilityEntry, TempAvailabilityApplyEntry);

        TempAvailabilityEntry.Reset();
        TempAvailabilityEntry.SetRange("Item No.", ItemVariant."Item No.");
        TempAvailabilityEntry.SetRange("Variant Code", ItemVariant.Code);
        TempAvailabilityEntry.SetRange("Start Date", 0D, Date);
        TempAvailabilityEntry.CalcSums("Available Qty. (actual)");
        exit(TempAvailabilityEntry."Available Qty. (actual)")
    end;

    /// <summary>
    /// Calculates the availability for a specific item variant and date
    /// </summary>
    /// <param name="TempAvailabilityParameter"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="Date"></param>
    /// <param name="LocationCode"></param>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="AvailabilityApplyEntry"></param>
    internal procedure GetAvailabilitiesForItemVariant(var TempAvailabilityParameter: Record "Availability Parameter" temporary; ItemVariant: Record "Item Variant"; Date: Date; LocationCode: Code[10]; var AvailabilityEntry: Record "Availability Entry"; var AvailabilityApplyEntry: Record "Availability Apply Entry")
    var
        SalesLine: Record "Sales Line";
        Location: Record Location;
        Item: Record Item;
        TempAvailabilityEntry_Date: Record "Availability Entry" temporary;
        TempAvailabilityEntry_Variant: Record "Availability Entry" temporary;
    begin
        Location.Get(LocationCode);
        Item.Get(ItemVariant."Item No.");

        SalesLine.Init();
        SalesLine."No." := ItemVariant."Item No.";
        SalesLine."BET FN Colour" := ItemVariant."BET FN Colour";
        SalesLine."BET FN Size Run" := ItemVariant."BET FN Size Run";
        SalesLine."Variant Code" := ItemVariant.Code;
        SalesLine."Shipment Date" := Date;
        SalesLine."Unit of Measure Code" := Item."Base Unit of Measure";
        SalesLine."Qty. per Unit of Measure" := 1;
        SalesLine."Location Code" := LocationCode;
        if Format(Location."Outbound Whse. Handling Time") = '' then
            Evaluate(SalesLine."Outbound Whse. Handling Time", '<0D>')
        else
            Evaluate(SalesLine."Outbound Whse. Handling Time", Format(Location."Outbound Whse. Handling Time"));

        AvailabilityFacade.Calculate(
            SalesLine,
            TempAvailabilityParameter,
            TempAvailabilityEntry_Date,
            TempAvailabilityEntry_Variant,
            AvailabilityEntry,
            AvailabilityApplyEntry
        );
    end;

    /// <summary>
    /// This function is used to get the colours assigned to a given item based on the availability parameter settings.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="AvailabilityParameter"></param>
    /// <param name="BETFNColoursAssigned"></param>
    local procedure GetColoursAssigned(Item: Record Item; var AvailabilityParameter: Record "Availability Parameter"; var BETFNColoursAssigned: Record "BET FN Colours Assigned")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNColoursAssignedLoop: Record "BET FN Colours Assigned";
        BETFNSeasonColour: Record "BET FN Season Colour";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNColoursAssigned.Reset();
        if not BETFNColoursAssigned.IsEmpty() then
            BETFNColoursAssigned.DeleteAll();

        if AvailabilityParameter."Show All Colours" then begin
            BETFNColoursAssignedLoop.Reset();
            BETFNColoursAssignedLoop.SetRange("Item No.", Item."No.");
            if AvailabilityParameter.GetFilter("Colour Filter") <> '' then
                BETFNColoursAssignedLoop.SetFilter("Colour Code", AvailabilityParameter.GetFilter("Colour Filter"));
            if BETFNColoursAssignedLoop.Find('-') then
                repeat
                    BETFNColoursAssigned.Init();
                    BETFNColoursAssigned := BETFNColoursAssignedLoop;
                    BETFNColoursAssigned.Insert();
                until BETFNColoursAssignedLoop.Next() = 0;
        end else begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            if BETFNFashionSetup."Current Sales Season" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("Current Sales Season"));

            BETFNSeasonColour.Reset();
            BETFNSeasonColour.SetRange("Item No.", Item."No.");
            if AvailabilityParameter.GetFilter("Colour Filter") <> '' then
                BETFNSeasonColour.SetFilter("Colour Code", AvailabilityParameter.GetFilter("Colour Filter"));
            BETFNSeasonColour.SetRange("Season Code", BETFNFashionSetup."Current Sales Season");
            if BETFNSeasonColour.Find('-') then
                repeat
                    BETFNColoursAssigned.Init();
                    BETFNColoursAssigned."Item No." := BETFNSeasonColour."Item No.";
                    BETFNColoursAssigned."Colour Code" := BETFNSeasonColour."Colour Code";
                    BETFNColoursAssigned.Insert();
                until BETFNSeasonColour.Next() = 0;
        end;
    end;

    /// <summary>
    /// This function is used to write the availability tables.
    /// </summary>
    /// <param name="FromAvailabilityEntry_Date"></param>
    /// <param name="FromAvailabilityEntry"></param>
    /// <param name="FromAvailabilityApplyEntry"></param>
    /// <param name="ToAvailabilityEntry_Date"></param>
    /// <param name="ToAvailabilityEntry"></param>
    /// <param name="ToAvailabilityApplyEntry"></param>
    /// <param name="Availability_Items"></param>
    /// <param name="AvailabilityEntry_Variant"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="NextEntryNo_Date"></param>
    /// <param name="NextEntryNo_Entry"></param>
    /// <param name="NextEntryNo_ApplEntry"></param>
    local procedure WriteAvailabilityTables(var FromAvailabilityEntry_Date: Record "Availability Entry";
                                            var FromAvailabilityEntry: Record "Availability Entry";
                                            var FromAvailabilityApplyEntry: Record "Availability Apply Entry";
                                            var ToAvailabilityEntry_Date: Record "Availability Entry";
                                            var ToAvailabilityEntry: Record "Availability Entry";
                                            var ToAvailabilityApplyEntry: Record "Availability Apply Entry";
                                            var Availability_Items: Record "Availability Entry";
                                            var AvailabilityEntry_Variant: Record "Availability Entry";
                                            var ItemVariant: Record "Item Variant";
                                            var NextEntryNo_Date: Integer;
                                            var NextEntryNo_Entry: Integer;
                                            var NextEntryNo_ApplEntry: Integer)
    var
        CumulativeAvailability: Decimal;
        SizeSequence: Integer;
    begin
        // 1. Write entries in the matrix
        // 1.1. Item lines
        FromAvailabilityEntry_Date.Reset();
        if FromAvailabilityEntry_Date.FindSet(false) then begin
            ToAvailabilityEntry_Date.Init();
            ToAvailabilityEntry_Date."Entry No." := NextEntryNo_Date;
            NextEntryNo_Date += 1;
            ToAvailabilityEntry_Date."Line Type" := FromAvailabilityEntry_Date."Line Type"::Size;
            ToAvailabilityEntry_Date."Item No." := FromAvailabilityEntry_Date."Item No.";
            ToAvailabilityEntry_Date."Item No. 2" := FromAvailabilityEntry_Date."Item No. 2";
            ToAvailabilityEntry_Date.Colour := FromAvailabilityEntry_Date.Colour;
            ToAvailabilityEntry_Date."Size Run" := FromAvailabilityEntry_Date."Size Run";
            ToAvailabilityEntry_Date."Location Code" := FromAvailabilityEntry_Date."Location Code";
            ToAvailabilityEntry_Date.Insert();

            Availability_Items.Reset();
            Availability_Items.SetRange("Item No.", ToAvailabilityEntry_Date."Item No.");
            Availability_Items.SetRange(Colour, ToAvailabilityEntry_Date.Colour);
            Availability_Items.SetRange("Size Run", ToAvailabilityEntry_Date."Size Run");
            OnAfterFilterAvailabilityItems(Availability_Items, ToAvailabilityEntry_Date);
            if Availability_Items.IsEmpty() then begin
                Availability_Items.Init();
                Availability_Items := ToAvailabilityEntry_Date;
                Availability_Items.Insert();
            end;

            repeat
                ToAvailabilityEntry_Date.Init();
                ToAvailabilityEntry_Date := FromAvailabilityEntry_Date;
                ToAvailabilityEntry_Date."Entry No." := NextEntryNo_Date;
                NextEntryNo_Date += 1;
                ToAvailabilityEntry_Date."Line Type" := FromAvailabilityEntry_Date."Line Type"::Available;
                ToAvailabilityEntry_Date.Insert();
            until FromAvailabilityEntry_Date.Next() = 0;
        end;

        // 1.2. Empty line
        ToAvailabilityEntry_Date.Init();
        ToAvailabilityEntry_Date."Entry No." := NextEntryNo_Date;
        NextEntryNo_Date += 1;
        ToAvailabilityEntry_Date."Line Type" := FromAvailabilityEntry_Date."Line Type"::Separator;
        ToAvailabilityEntry_Date.Insert();

        // 2. Write entries in the availability entries
        SizeSequence := 0;
        AvailabilityEntry_Variant.Reset();
        if AvailabilityEntry_Variant.FindSet(false) then
            repeat
                SizeSequence += 1;
                if not ItemVariant.Get(AvailabilityEntry_Variant."Item No.", AvailabilityEntry_Variant."Variant Code") then begin
                    ItemVariant.Init();
                    ItemVariant."Item No." := AvailabilityEntry_Variant."Item No.";
                    ItemVariant."Code" := AvailabilityEntry_Variant."Variant Code";
                    ItemVariant."BET FN Colour" := AvailabilityEntry_Variant.Colour;
                    ItemVariant."BET FN Size Run" := AvailabilityEntry_Variant."Size Run";
                    ItemVariant."BET FN Size" := AvailabilityEntry_Variant.Size;
                    ItemVariant."BET FN Sequence Size" := SizeSequence;
                    ItemVariant.Insert();
                end;

                CumulativeAvailability := 0;

                FromAvailabilityEntry_Date.Reset();
                if FromAvailabilityEntry_Date.FindSet(false) then
                    repeat
                        FromAvailabilityEntry.Reset();
                        FromAvailabilityEntry.SetRange("Item No.", AvailabilityEntry_Variant."Item No.");
                        FromAvailabilityEntry.SetRange("Variant Code", AvailabilityEntry_Variant."Variant Code");
                        FromAvailabilityEntry.SetRange(Date, FromAvailabilityEntry_Date."Date");
                        if FromAvailabilityEntry.FindSet(false) then
                            repeat
                                CumulativeAvailability += FromAvailabilityEntry."Available Qty. (actual)";

                                ToAvailabilityEntry.Init();
                                ToAvailabilityEntry := FromAvailabilityEntry;
                                ToAvailabilityEntry."Entry No." := NextEntryNo_Entry;
                                NextEntryNo_Entry += 1;
                                ToAvailabilityEntry."Available Qty. (cumulative)" := CumulativeAvailability;
                                ToAvailabilityEntry.Insert();

                                FromAvailabilityApplyEntry.Reset();
                                if not ToAvailabilityEntry.Positive then
                                    FromAvailabilityApplyEntry.SetRange("Avail. Entry No.", FromAvailabilityEntry."Entry No.")
                                else
                                    FromAvailabilityApplyEntry.SetRange("Avail. Entry No. (Apply)", FromAvailabilityEntry."Entry No.");
                                if not FromAvailabilityApplyEntry.IsEmpty() then
                                    if not ToAvailabilityEntry.Positive then
                                        FromAvailabilityApplyEntry.ModifyAll("Avail. Entry No. to", ToAvailabilityEntry."Entry No.")
                                    else
                                        FromAvailabilityApplyEntry.ModifyAll("Avail. Entry No. (Apply) to", ToAvailabilityEntry."Entry No.");
                            until FromAvailabilityEntry.Next() = 0;
                    until FromAvailabilityEntry_Date.Next() = 0;
            until AvailabilityEntry_Variant.Next() = 0;

        // 3. Write entries in the availability apply entries
        FromAvailabilityApplyEntry.Reset();
        if FromAvailabilityApplyEntry.FindSet(false) then
            repeat
                ToAvailabilityApplyEntry.Init();
                ToAvailabilityApplyEntry := FromAvailabilityApplyEntry;
                ToAvailabilityApplyEntry."Entry No." := NextEntryNo_ApplEntry;
                NextEntryNo_ApplEntry += 1;
                ToAvailabilityApplyEntry."Avail. Entry No." := FromAvailabilityApplyEntry."Avail. Entry No. to";
                ToAvailabilityApplyEntry."Avail. Entry No. (Apply)" := FromAvailabilityApplyEntry."Avail. Entry No. (Apply) to";
                ToAvailabilityApplyEntry.Insert();
            until FromAvailabilityApplyEntry.Next() = 0;
    end;


    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterAvailabilityItems(var Availability_Items: Record "Availability Entry"; var AvailabilityEntry_Date: Record "Availability Entry")
    begin
    end;
}
