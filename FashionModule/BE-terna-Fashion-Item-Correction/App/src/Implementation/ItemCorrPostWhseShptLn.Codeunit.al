namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Warehouse.History;

codeunit 5594277 "ItemCorrPostWhseShptLn" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Posted Whse. Shipment Line" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        RecordRefTarget: RecordRef;
        RecordRefItem: RecordRef;
        VariantTarget: Variant;
        VariantSource: Variant;
        FieldFilter: Text;
        Changed: Boolean;
    begin
        this.BuildFieldFilter(FieldFilter, Item);
        if not this.ItemCorrectionMgt.CheckThingsToDo(FieldFilter, CorrectionEntryItem) then
            exit(true);

        if not this.CheckDataToChange(PostedWhseShipmentLine, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(PostedWhseShipmentLine);

            this.ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PostedWhseShipmentLine.FieldNo("BET FN Item No 2"), RecordRefItem, Item.FieldNo("No. 2"), CorrectionEntryItem, Changed);
            this.ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PostedWhseShipmentLine.FieldNo("BET FN Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            this.EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not this.ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until PostedWhseShipmentLine.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter :=
                       Format(Item.FieldNo("No. 2")) + '|' +
                       Format(Item.FieldNo("Item Category Code"))
                       ;

        VariantSource := Item;
        this.EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure CheckDataToChange(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; Item: Record Item): Boolean
    begin
        PostedWhseShipmentLine.SetCurrentKey("Item No.");
        PostedWhseShipmentLine.SetRange("Item No.", Item."No.");
        exit(PostedWhseShipmentLine.FindSet(false));
    end;
}



