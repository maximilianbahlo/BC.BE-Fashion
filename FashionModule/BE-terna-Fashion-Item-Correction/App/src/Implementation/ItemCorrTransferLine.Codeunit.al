namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Transfer;

codeunit 5594292 "ItemCorrTransferLine" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Transfer Line" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        TransferLine: Record "Transfer Line";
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

        if not CheckDataToChange(TransferLine, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(TransferLine);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, TransferLine.FieldNo("BET FN Item No 2"), RecordRefItem, Item.FieldNo("No. 2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, TransferLine.FieldNo("Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until TransferLine.Next() = 0;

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

    local procedure CheckDataToChange(var TransferLine: Record "Transfer Line"; Item: Record Item): Boolean
    begin
        TransferLine.SetCurrentKey("Item No.");
        TransferLine.SetRange("Item No.", Item."No.");
        exit(TransferLine.FindSet(false));
    end;
}



