namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

codeunit 5594297 "ItemCorrWhRecLineMatrix" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "BET FN Warehouse Rcpt Ln Mtx" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        WarehouseReceiptLineMatrix: Record "BET FN Warehouse Rcpt Ln Mtx";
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

        if not CheckDataToChange(WarehouseReceiptLineMatrix, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(WarehouseReceiptLineMatrix);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, WarehouseReceiptLineMatrix.FieldNo("Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until WarehouseReceiptLineMatrix.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter := Format(Item.FieldNo("Item Category Code"))
                       ;

        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure CheckDataToChange(var WarehouseReceiptLineMatrix: Record "BET FN Warehouse Rcpt Ln Mtx"; Item: Record Item): Boolean
    begin
        WarehouseReceiptLineMatrix.SetCurrentKey("Item No.");
        WarehouseReceiptLineMatrix.SetRange("Item No.", Item."No.");
        exit(WarehouseReceiptLineMatrix.FindSet(false));
    end;
}



