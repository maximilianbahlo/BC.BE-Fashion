namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Purchases.Archive;

codeunit 5594281 "ItemCorrPurchLnArchive" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Purchase Line Archive" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        PurchaseLineArchive: Record "Purchase Line Archive";
        RecordRefTarget: RecordRef;
        RecordRefItem: RecordRef;
        VariantTarget: Variant;
        VariantSource: Variant;
        FieldFilter: Text;
        Changed: Boolean;
    begin
        BuildFieldFilter(FieldFilter, Item);
        if not ItemCorrectionMgt.CheckThingsToDo(FieldFilter, CorrectionEntryItem) then
            exit(true);

        if not CheckDataToChange(PurchaseLineArchive, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(PurchaseLineArchive);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("Vendor Item No."), RecordRefItem, Item.FieldNo("Vendor Item No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN No 2"), RecordRefItem, Item.FieldNo("No. 2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN Brand"), RecordRefItem, Item.FieldNo("BET FN Brand"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN Main Waregroup"), RecordRefItem, Item.FieldNo("BET FN Main Waregroup"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN Division"), RecordRefItem, Item.FieldNo("BET FN Division"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim1"), RecordRefItem, Item.FieldNo("BET FN FDim1"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim2"), RecordRefItem, Item.FieldNo("BET FN FDim2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim3"), RecordRefItem, Item.FieldNo("BET FN FDim3"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim4"), RecordRefItem, Item.FieldNo("BET FN FDim4"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim5"), RecordRefItem, Item.FieldNo("BET FN FDim5"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim6"), RecordRefItem, Item.FieldNo("BET FN FDim6"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim7"), RecordRefItem, Item.FieldNo("BET FN FDim7"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim8"), RecordRefItem, Item.FieldNo("BET FN FDim8"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim9"), RecordRefItem, Item.FieldNo("BET FN FDim9"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN FDim10"), RecordRefItem, Item.FieldNo("BET FN FDim10"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLineArchive.FieldNo("BET FN Season"), RecordRefItem, Item.FieldNo("BET FN Season"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until PurchaseLineArchive.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter := Format(Item.FieldNo("Vendor Item No.")) + '|' +
                       Format(Item.FieldNo("No. 2")) + '|' +
                       Format(Item.FieldNo("BET FN Brand")) + '|' +
                       Format(Item.FieldNo("Item Category Code")) + '|' +
                       Format(Item.FieldNo("BET FN Main Waregroup")) + '|' +
                       Format(Item.FieldNo("BET FN Division")) + '|' +
                       Format(Item.FieldNo("BET FN FDim1")) + '|' +
                       Format(Item.FieldNo("BET FN FDim2")) + '|' +
                       Format(Item.FieldNo("BET FN FDim3")) + '|' +
                       Format(Item.FieldNo("BET FN FDim4")) + '|' +
                       Format(Item.FieldNo("BET FN FDim5")) + '|' +
                       Format(Item.FieldNo("BET FN FDim6")) + '|' +
                       Format(Item.FieldNo("BET FN FDim7")) + '|' +
                       Format(Item.FieldNo("BET FN FDim8")) + '|' +
                       Format(Item.FieldNo("BET FN FDim9")) + '|' +
                       Format(Item.FieldNo("BET FN FDim10")) + '|' +
                       Format(Item.FieldNo("BET FN Season"))
                       ;

        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure CheckDataToChange(var PurchaseLineArchive: Record "Purchase Line Archive"; Item: Record Item): Boolean
    begin
        PurchaseLineArchive.SetCurrentKey("No.");
        PurchaseLineArchive.SetRange("No.", Item."No.");
        PurchaseLineArchive.SetRange(Type, PurchaseLineArchive.Type::Item);
        exit(PurchaseLineArchive.FindSet(false));
    end;
}



