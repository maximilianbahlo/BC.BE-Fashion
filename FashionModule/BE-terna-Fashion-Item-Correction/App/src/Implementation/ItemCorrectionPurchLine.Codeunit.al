namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;

codeunit 5594268 "ItemCorrectionPurchLine" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Item Correction Entry" = r, tabledata "Item Variant" = ri, tabledata "Purchase Line" = rm;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        TempItemVariant: Record "Item Variant" temporary;
        RecordRefTarget: RecordRef;
        RecordRefItem: RecordRef;
        RecordRefItemVariant: RecordRef;
        VariantTarget: Variant;
        VariantSource: Variant;
        FieldFilter: Text;
        Changed: Boolean;
    begin
        BuildFieldFilter(FieldFilter, Item);

        GetVariantsForDescriptionChange(CorrectionEntryItem, Item, TempItemVariant);

        if not ItemCorrectionMgt.CheckThingsToDo(FieldFilter, CorrectionEntryItem) then
            exit(true);

        if not CheckDataToChange(PurchaseLine, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(PurchaseLine);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("Vendor Item No."), RecordRefItem, Item.FieldNo("Vendor Item No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN No 2"), RecordRefItem, Item.FieldNo("No. 2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN Brand"), RecordRefItem, Item.FieldNo("BET FN Brand"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN Main Waregroup"), RecordRefItem, Item.FieldNo("BET FN Main Waregroup"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN Division"), RecordRefItem, Item.FieldNo("BET FN Division"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim1"), RecordRefItem, Item.FieldNo("BET FN FDim1"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim2"), RecordRefItem, Item.FieldNo("BET FN FDim2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim3"), RecordRefItem, Item.FieldNo("BET FN FDim3"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim4"), RecordRefItem, Item.FieldNo("BET FN FDim4"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim5"), RecordRefItem, Item.FieldNo("BET FN FDim5"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim6"), RecordRefItem, Item.FieldNo("BET FN FDim6"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim7"), RecordRefItem, Item.FieldNo("BET FN FDim7"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim8"), RecordRefItem, Item.FieldNo("BET FN FDim8"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim9"), RecordRefItem, Item.FieldNo("BET FN FDim9"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN FDim10"), RecordRefItem, Item.FieldNo("BET FN FDim10"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN Season"), RecordRefItem, Item.FieldNo("BET FN Season"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("BET FN SeasonType"), RecordRefItem, Item.FieldNo("BET FN SeasonType"), CorrectionEntryItem, Changed);
#pragma warning disable AL0432
            SynchronizeSeasonTypeLegacy(RecordRefTarget, RecordRefItem, CorrectionEntryItem, Item."BET FN SeasonType", PurchaseLine.FieldNo("BET FN SeasonType"), Item.FieldNo("BET FN SeasonType"), PurchaseLine.FieldNo("BET FN Season Type"), Item.FieldNo("BET FN Season Type"), Changed);
#pragma warning restore AL0432

            if TempItemVariant.Get(Item."No.", PurchaseLine."Variant Code") then begin
                RecordRefItemVariant.GetTable(TempItemVariant);
                ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo(Description), RecordRefItemVariant, ItemVariant.FieldNo(Description), CorrectionEntryItem, Changed);
                ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, PurchaseLine.FieldNo("Description 2"), RecordRefItemVariant, ItemVariant.FieldNo("Description 2"), CorrectionEntryItem, Changed);
            end;

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until PurchaseLine.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        ItemVariant: Record "Item Variant";
        VariantSource: Variant;
    begin
        FieldFilter := Format(ItemVariant.FieldNo(Description)) + '|' +
                       Format(ItemVariant.FieldNo("Description 2")) + '|' +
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

    local procedure GetVariantsForDescriptionChange(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item; var TempItemVariant: Record "Item Variant")
    var
        ItemVariant: Record "Item Variant";
    begin
        CorrectionEntryItem.SetFilter("Variant Code", '<>%1', '');
        CorrectionEntryItem.SetFilter("Change Field", '%1|%2', ItemVariant.FieldNo(Description), ItemVariant.FieldNo("Description 2"));
        ItemVariant.SetLoadFields(ItemVariant."Item No.", ItemVariant.Code);
        if CorrectionEntryItem.FindSet() then
            repeat
                if not TempItemVariant.Get(Item."No.", CorrectionEntryItem."Variant Code") then
                    if ItemVariant.Get(Item."No.", CorrectionEntryItem."Variant Code") then begin
                        TempItemVariant := ItemVariant;
                        TempItemVariant.Insert(false);
                    end;
            until CorrectionEntryItem.Next() = 0;
        CorrectionEntryItem.SetRange("Variant Code");
        CorrectionEntryItem.SetRange("Change Field");
    end;

    local procedure CheckDataToChange(var PurchaseLine: Record "Purchase Line"; Item: Record Item): Boolean
    begin
        PurchaseLine.SetCurrentKey("No.");
        PurchaseLine.SetRange("No.", Item."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        exit(PurchaseLine.FindSet(false));
    end;
}


