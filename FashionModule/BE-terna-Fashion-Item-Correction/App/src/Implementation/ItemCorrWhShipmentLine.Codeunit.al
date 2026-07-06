namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Warehouse.Document;

codeunit 5594298 "ItemCorrWhShipmentLine" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Warehouse Shipment Line" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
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

        if not CheckDataToChange(WarehouseShipmentLine, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(WarehouseShipmentLine);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, WarehouseShipmentLine.FieldNo("BET FN Item No 2"), RecordRefItem, Item.FieldNo("No. 2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, WarehouseShipmentLine.FieldNo("BET FN Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until WarehouseShipmentLine.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter := Format(Item.FieldNo("No. 2")) + '|' +
                       Format(Item.FieldNo("Item Category Code"))
                       ;

        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure CheckDataToChange(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; Item: Record Item): Boolean
    begin
        WarehouseShipmentLine.SetCurrentKey("Item No.");
        WarehouseShipmentLine.SetRange("Item No.", Item."No.");
        exit(WarehouseShipmentLine.FindSet(false));
    end;
}



