namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

codeunit 5594270 "ItemCorrIdentCard" implements "Item Correction Document"
{
    Access = Internal;
    Permissions = tabledata "Item Correction Entry" = r, tabledata "BET FN Identification Card" = rm, tabledata "Item Variant" = ri;

    var
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        EventBridge: Codeunit "Event Bridge";

    procedure ModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        ItemVariant: Record "Item Variant";
        IdentificationCard: Record "BET FN Identification Card";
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

        if not CheckDataToChange(IdentificationCard, Item) then
            exit(true);

        RecordRefItem.GetTable(Item);
        VariantSource := Item;

        repeat
            Changed := false;
            RecordRefTarget.GetTable(IdentificationCard);

            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo("Vendor No."), RecordRefItem, Item.FieldNo("Vendor No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo("Vendor Item No. 50"), RecordRefItem, Item.FieldNo("Vendor Item No."), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(Brand), RecordRefItem, Item.FieldNo("BET FN Brand"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo("Item Category Code"), RecordRefItem, Item.FieldNo("Item Category Code"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim1), RecordRefItem, Item.FieldNo("BET FN FDim1"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim2), RecordRefItem, Item.FieldNo("BET FN FDim2"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim3), RecordRefItem, Item.FieldNo("BET FN FDim3"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim4), RecordRefItem, Item.FieldNo("BET FN FDim4"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim5), RecordRefItem, Item.FieldNo("BET FN FDim5"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim6), RecordRefItem, Item.FieldNo("BET FN FDim6"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim7), RecordRefItem, Item.FieldNo("BET FN FDim7"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim8), RecordRefItem, Item.FieldNo("BET FN FDim8"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim9), RecordRefItem, Item.FieldNo("BET FN FDim9"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(FDim10), RecordRefItem, Item.FieldNo("BET FN FDim10"), CorrectionEntryItem, Changed);
            ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(Season), RecordRefItem, Item.FieldNo("BET FN Season"), CorrectionEntryItem, Changed);

            if TempItemVariant.Get(Item."No.", IdentificationCard."Variant Code") then begin
                RecordRefItemVariant.GetTable(TempItemVariant);
                ItemCorrectionMgt.ChangeDataPerFieldInTables(RecordRefTarget, IdentificationCard.FieldNo(Description), RecordRefItemVariant, ItemVariant.FieldNo(Description), CorrectionEntryItem, Changed);
            end;

            VariantTarget := RecordRefTarget;
            EventBridge.OnBeforeModifyData(CorrectionEntryItem, VariantTarget, VariantSource, Changed);

            if Changed then begin
                RecordRefTarget.Modify(false);
                Commit(); //performance
            end;
            if not ItemCorrectionMgt.GoOnPossible() then
                exit(false);
        until IdentificationCard.Next() = 0;

        exit(true);
    end;

    local procedure BuildFieldFilter(var FieldFilter: Text; Item: Record Item)
    var
        ItemVariant: Record "Item Variant";
        VariantSource: Variant;


    begin
        FieldFilter := Format(ItemVariant.FieldNo(Description)) + '|' +
                       Format(Item.FieldNo("Vendor No.")) + '|' +
                       Format(Item.FieldNo("Vendor Item No.")) + '|' +
                       Format(Item.FieldNo("BET FN Brand")) + '|' +
                       Format(Item.FieldNo("Item Category Code")) + '|' +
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
                       Format(Item.FieldNo("BET FN Season"))
                       ;

        VariantSource := Item;
        EventBridge.OnBuildFieldFilter(FieldFilter, VariantSource);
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

    local procedure CheckDataToChange(var IdentificationCard: Record "BET FN Identification Card"; Item: Record Item): Boolean
    begin
        IdentificationCard.SetCurrentKey("Item No.");
        IdentificationCard.SetRange("Item No.", Item."No.");
        exit(IdentificationCard.FindSet(false));
    end;
}



