namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

codeunit 5594275 "ItemCorrPostedPriceMgtLine" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "BET FN Posted Price Mgt Ln" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        BETFNPostedPriceMgtLn: Record "BET FN Posted Price Mgt Ln";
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

        if not CheckDataToChange(BETFNPostedPriceMgtLn, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(BETFNPostedPriceMgtLn);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, BETFNPostedPriceMgtLn.FieldNo("Item No. 2"), RecordRefItem, Item.FieldNo("No. 2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, BETFNPostedPriceMgtLn.FieldNo("Description"), RecordRefItem, Item.FieldNo("Description"), CorrectionEntryItem, Changed);

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until BETFNPostedPriceMgtLn.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter := Format(Item.FieldNo("No. 2")) + '|' +
                       Format(Item.FieldNo(Description))
                       ;


        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure CheckDataToChange(var BETFNPostedPriceMgtLn: Record "BET FN Posted Price Mgt Ln"; Item: Record Item): Boolean
    begin
        BETFNPostedPriceMgtLn.SetRange("Item No.", Item."No.");
        exit(BETFNPostedPriceMgtLn.FindSet(false));
    end;
}



