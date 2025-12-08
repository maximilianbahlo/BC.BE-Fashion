namespace BeTerna.Fashion.Inventory.Lib;

using BeTerna.Fashion.Inventory.Lot.Document;
using Microsoft.Inventory.Item;

codeunit 92114 "Library Default Lot"
{
    Access = Internal;

    procedure DeleteDefaultLots()
    var
        DefaultLotHeader: Record "Default Lot Header";
    begin
        DefaultLotHeader.Reset();
        if not DefaultLotHeader.IsEmpty() then
            DefaultLotHeader.DeleteAll(true);
    end;

    procedure CreateDefaultLotsForItem(Item: Record Item)
    var
        DefaultLotHeader: Record "Default Lot Header";
        DefaultLotDetailLine: Record "Default Lot Detail Line";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        DefaultLotSetupDescriptionLbl: Label 'Default Lot %1.', Comment = '%1 is the code of the created Default Lot', Locked = true;
    begin
        DefaultLotHeader.Init();
        DefaultLotHeader."No." := '';
        DefaultLotHeader.Insert(true);

        DefaultLotHeader."Description" := StrSubstNo(DefaultLotSetupDescriptionLbl, DefaultLotHeader."No.");
        DefaultLotHeader."Source Type" := DefaultLotHeader."Source Type"::"Size Run";
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        BETFNSizeRunsAssigned.FindFirst();
        DefaultLotHeader.Validate("Source Code", BETFNSizeRunsAssigned."Size Run");
        DefaultLotHeader."Vendor No." := Item."Vendor No.";
        DefaultLotHeader.Validate("Item Category Code", Item."Item Category Code");
        DefaultLotHeader.Brand := Item."BET FN Brand";
        DefaultLotHeader.Season := Item."BET FN Season";
        DefaultLotHeader.Modify(true);

        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetRange("Size Run", BETFNSizeRunsAssigned."Size Run");
        if BETFNSizesAssigned.Find('-') then
            repeat
                DefaultLotDetailLine.Init();
                DefaultLotDetailLine."Default Lot No." := DefaultLotHeader."No.";
                DefaultLotDetailLine."Size Run" := BETFNSizesAssigned."Size Run";
                DefaultLotDetailLine.Validate(Size, BETFNSizesAssigned.Size);
                DefaultLotDetailLine.Quantity := Random(2);
                DefaultLotDetailLine.Insert(true);
            until BETFNSizesAssigned.Next() = 0;
    end;
}
