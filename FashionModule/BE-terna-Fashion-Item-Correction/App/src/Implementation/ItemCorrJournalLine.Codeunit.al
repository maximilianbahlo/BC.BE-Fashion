namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;

codeunit 5594272 "ItemCorrJournalLine" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Item Journal Line" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        ItemJournalLine: Record "Item Journal Line";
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

        if not CheckDataToChange(ItemJournalLine, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(ItemJournalLine);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN Vendor No"), RecordRefItem, Item.FieldNo("Vendor No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN Vendor Item No 50"), RecordRefItem, Item.FieldNo("Vendor Item No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN Item No 2"), RecordRefItem, Item.FieldNo("No. 2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN Brand"), RecordRefItem, Item.FieldNo("BET FN Brand"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN Main Waregroup"), RecordRefItem, Item.FieldNo("BET FN Main Waregroup"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN Division"), RecordRefItem, Item.FieldNo("BET FN Division"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim1"), RecordRefItem, Item.FieldNo("BET FN FDim1"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim2"), RecordRefItem, Item.FieldNo("BET FN FDim2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim3"), RecordRefItem, Item.FieldNo("BET FN FDim3"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim4"), RecordRefItem, Item.FieldNo("BET FN FDim4"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim5"), RecordRefItem, Item.FieldNo("BET FN FDim5"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim6"), RecordRefItem, Item.FieldNo("BET FN FDim6"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim7"), RecordRefItem, Item.FieldNo("BET FN FDim7"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim8"), RecordRefItem, Item.FieldNo("BET FN FDim8"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim9"), RecordRefItem, Item.FieldNo("BET FN FDim9"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN FDim10"), RecordRefItem, Item.FieldNo("BET FN FDim10"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN Season"), RecordRefItem, Item.FieldNo("BET FN Season"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, ItemJournalLine.FieldNo("BET FN SeasonType"), RecordRefItem, Item.FieldNo("BET FN SeasonType"), CorrectionEntryItem, Changed);
#pragma warning disable AL0432
            SynchronizeSeasonTypeLegacy(RecordRefTarget, RecordRefItem, CorrectionEntryItem, Item."BET FN SeasonType", ItemJournalLine.FieldNo("BET FN SeasonType"), Item.FieldNo("BET FN SeasonType"), ItemJournalLine.FieldNo("BET FN Season Type"), Item.FieldNo("BET FN Season Type"), Changed);
#pragma warning restore AL0432

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until ItemJournalLine.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        VariantSource: Variant;
    begin
        FieldFilter := Format(Item.FieldNo("Vendor No.")) + '|' +
                       Format(Item.FieldNo("Vendor Item No.")) + '|' +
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
                       Format(Item.FieldNo("BET FN Season")) + '|' +
                       Format(Item.FieldNo("BET FN SeasonType"))
                       ;

        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
    end;

    local procedure SynchronizeSeasonTypeLegacy(var RecordRefTarget: RecordRef; var RecordRefItem: RecordRef; var CorrectionEntryItem: Record "Item Correction Entry"; SourceSeasonType: Enum "BET FN Season Type"; TargetFieldNo: Integer; ItemFieldNo: Integer; TargetLegacyFieldNo: Integer; ItemLegacyFieldNo: Integer; var Changed: Boolean)
    begin
        if CorrectionEntryItem.IsEmpty() or (SourceSeasonType = Enum::"BET FN Season Type"::" ") then
            exit;

        if (RecordRefTarget.Field(TargetFieldNo).Value() <> RecordRefItem.Field(ItemFieldNo).Value()) or
           (RecordRefTarget.Field(TargetLegacyFieldNo).Value() <> RecordRefItem.Field(ItemLegacyFieldNo).Value())
        then begin
            RecordRefTarget.Field(TargetFieldNo).Validate(RecordRefItem.Field(ItemFieldNo).Value());
            Changed := true;
        end;
    end;

    local procedure CheckDataToChange(var ItemJournalLine: Record "Item Journal Line"; Item: Record Item): Boolean
    begin
        ItemJournalLine.SetCurrentKey("Item No.");
        ItemJournalLine.SetRange("Item No.", Item."No.");
        exit(ItemJournalLine.FindSet(false));
    end;
}


