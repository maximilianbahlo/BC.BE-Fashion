namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;

codeunit 5594295 "ItemCorrValueEntry" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Value Entry" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        ValueEntry: Record "Value Entry";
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

        if not CheckDataToChange(ValueEntry, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(ValueEntry);


            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ValueEntry.FieldNo("BET FN Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ValueEntry.FieldNo("BET FN Season"), RecordRefItem, Item.FieldNo("BET FN Season"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until ValueEntry.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter := Format(Item.FieldNo("Item Category Code")) + '|' +
                       Format(Item.FieldNo("BET FN Season"))
                       ;

        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure CheckDataToChange(var ValueEntry: Record "Value Entry"; Item: Record Item): Boolean
    begin
        ValueEntry.SetCurrentKey("Item No.");
        ValueEntry.SetRange("Item No.", Item."No.");
        exit(ValueEntry.FindSet(false));
    end;
}



