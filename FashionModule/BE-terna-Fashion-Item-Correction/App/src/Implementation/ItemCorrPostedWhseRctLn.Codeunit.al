namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Warehouse.History;

codeunit 5594276 "ItemCorrPostedWhseRctLn" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Posted Whse. Receipt Line" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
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

        if not CheckDataToChange(PostedWhseReceiptLine, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(PostedWhseReceiptLine);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PostedWhseReceiptLine.FieldNo("BET FN Vendor No"), RecordRefItem, Item.FieldNo("Vendor No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PostedWhseReceiptLine.FieldNo("BET FN Vendor Item No 50"), RecordRefItem, Item.FieldNo("Vendor Item No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PostedWhseReceiptLine.FieldNo("BET FN Item No 2"), RecordRefItem, Item.FieldNo("No. 2"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until PostedWhseReceiptLine.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter := Format(Item.FieldNo("Vendor No.")) + '|' +
                       Format(Item.FieldNo("Vendor Item No.")) + '|' +
                       Format(Item.FieldNo("No. 2"))
                       ;

        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure CheckDataToChange(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; Item: Record Item): Boolean
    begin
        PostedWhseReceiptLine.SetCurrentKey("Item No.");
        PostedWhseReceiptLine.SetRange("Item No.", Item."No.");
        exit(PostedWhseReceiptLine.FindSet(false));
    end;
}



