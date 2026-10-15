namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Inventory.Availability.Entry;

codeunit 5241277 "Create Availability Entries"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Entry" = ri;

    trigger OnRun()
    begin
        CreateData();
    end;

    local procedure CreateData()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
        CreateFashionItem: Codeunit "Create Fashion Item";
        ColourLabels: Codeunit "Inventory Colour Labels";
        SizeRunLabels: Codeunit "Inventory Label Size Runs";
        SizeLabels: Codeunit "Inventory Size Labels";
        GeneralLabels: Codeunit "Inventory General Label Mgmt";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        InsertEntry(Enum::"Availability Line Type"::Size,
            CreateFashionItem.CreateItemPantsSlimRift(), ColourLabels.GetZeroZeroOneTok(), SizeRunLabels.GetDgTok(), SizeLabels.GetSize38Tok(),
            GeneralLabels.GetLoc01Tok(), Today(), 50, 120);
        InsertEntry(Enum::"Availability Line Type"::Size,
            CreateFashionItem.CreateItemPantsSlimRift(), ColourLabels.GetZeroZeroOneTok(), SizeRunLabels.GetDgTok(), SizeLabels.GetSize40Tok(),
            GeneralLabels.GetLoc01Tok(), Today(), 35, 80);
        InsertEntry(Enum::"Availability Line Type"::Size,
            CreateFashionItem.CreateItemPantPerfectSlimQuasar(), ColourLabels.GetZeroZeroTwoTok(), SizeRunLabels.GetDgTok(), SizeLabels.GetSize36Tok(),
            GeneralLabels.GetLoc01Tok(), Today(), 100, 200);
        InsertEntry(Enum::"Availability Line Type"::Available,
            CreateFashionItem.CreateItemPantPerfectSlimQuasar(), ColourLabels.GetZeroZeroTwoTok(), SizeRunLabels.GetDgTok(), SizeLabels.GetSize38Tok(),
            GeneralLabels.GetLoc02Tok(), Today(), 75, 150);
        InsertEntry(Enum::"Availability Line Type"::Size,
            CreateFashionItem.CreateItemSkirtSapporoCrest(), ColourLabels.GetZeroZeroThreeTok(), SizeRunLabels.GetHakaTok(), SizeLabels.GetSize50Tok(),
            GeneralLabels.GetLoc01Tok(), Today(), 60, 90);
    end;

    local procedure InsertEntry(
        LineType: Enum "Availability Line Type";
        ItemNo: Code[20];
        Colour: Code[35];
        SizeRun: Code[10];
        Size: Code[10];
        LocationCode: Code[10];
        EntryDate: Date;
        AvailQtyExpected: Decimal;
        InventoryQty: Decimal)
    var
        AvailabilityEntry: Record "Availability Entry";
        LastEntryNo: Integer;
    begin
        AvailabilityEntry.SetRange("Item No.", ItemNo);
        AvailabilityEntry.SetRange(Colour, Colour);
        AvailabilityEntry.SetRange(Size, Size);
        AvailabilityEntry.SetRange("Location Code", LocationCode);
        if not AvailabilityEntry.IsEmpty() then
            exit;

        AvailabilityEntry.Reset();
        if AvailabilityEntry.FindLast() then
            LastEntryNo := AvailabilityEntry."Entry No.";

        AvailabilityEntry.Init();
        AvailabilityEntry."Entry No." := LastEntryNo + 1;
        AvailabilityEntry."Line Type" := LineType;
        AvailabilityEntry."Item No." := ItemNo;
        AvailabilityEntry.Colour := Colour;
        AvailabilityEntry."Size Run" := SizeRun;
        AvailabilityEntry.Size := Size;
        AvailabilityEntry."Location Code" := LocationCode;
        AvailabilityEntry."Date" := EntryDate;
        AvailabilityEntry."Available Qty. (expected)" := AvailQtyExpected;
        AvailabilityEntry."Inventory Qty." := InventoryQty;
        AvailabilityEntry.Positive := (AvailQtyExpected > 0);
        AvailabilityEntry."Qty. per Unit of Measure" := 1;
        AvailabilityEntry.Insert(true);
    end;
}