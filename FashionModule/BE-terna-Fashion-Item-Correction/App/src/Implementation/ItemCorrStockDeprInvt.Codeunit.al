namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

codeunit 5594291 "ItemCorrStockDeprInvt" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "BET FN Stocktaking Depr Invt" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        StocktDeprInventory: Record "BET FN Stocktaking Depr Invt";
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

        if not CheckDataToChange(StocktDeprInventory, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(StocktDeprInventory);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, StocktDeprInventory.FieldNo("Vendor No."), RecordRefItem, Item.FieldNo("Vendor No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, StocktDeprInventory.FieldNo("Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, StocktDeprInventory.FieldNo(Division), RecordRefItem, Item.FieldNo("BET FN Division"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until StocktDeprInventory.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter := Format(Item.FieldNo("Vendor No.")) + '|' +
                       Format(Item.FieldNo("Item Category Code")) + '|' +
                       Format(Item.FieldNo("BET FN Division"))
                       ;

        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure CheckDataToChange(var StocktDeprInventory: Record "BET FN Stocktaking Depr Invt"; Item: Record Item): Boolean
    begin
        StocktDeprInventory.SetCurrentKey("Item No.");
        StocktDeprInventory.SetRange("Item No.", Item."No.");
        exit(StocktDeprInventory.FindSet(false));
    end;
}



