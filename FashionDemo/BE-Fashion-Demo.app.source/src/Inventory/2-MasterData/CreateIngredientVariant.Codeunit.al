namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Item;

codeunit 5399185 "Create Ingredient Variant"
{
    Access = Internal;

    var
        ItemVariantGlobal: Record "Item Variant";
        ColourModule: Codeunit "Create Colour";
        FashionItem: Codeunit "Create Fashion Item";
        FashionVariant: Codeunit "Create Item Variant";
        SizeModule: Codeunit "Create Size";
        SizeRunsAssigned: Codeunit "Create SizeRuns Assigned";
        SizeRunModule: Codeunit "Create Size Run";
        VariantCodeModule: Codeunit "Inventory Variant Code Labels";

    trigger OnRun()
    begin
        CreateIngredientsSizeRunsAssigned();
        CreateIngredientsColoursAssigned();

        CreateItemOuterFabricD51963CrestVariants();
        CreateItemPremiumYarn30CrestVariants();
        CreateItemPremiumYarn50CrestVariants();
        CreateItemPremiumYarn75CrestVariants();
        CreateItemZipperBandElasticVariants();
        CreateItemSizelabelDetailVariants();
        CreateItemCareLabelVariants();
        CreateItemHangtagVariants();
        CreateItemZipperCrestVariants();
        CreateItemOuterFabric67130CeruleanVariants();
        CreateItemIronOnFleeceG813Variants();
        CreateItemNetLiningForBagsVariants();
        CreateItemKragenfleeceVariants();
        CreateItemMetalButtonVariants();
        CreateItemZipperCenterConicGripVariants();
        CreateItemPatchCoutureVariants();
    end;

    local procedure CreateIngredientsSizeRunsAssigned()
    begin
        SizeRunsAssigned.CreateSizeRunNSAssignedtoOuterFabricD51963Crest();
        SizeRunsAssigned.CreateSizeRunLengthAssignedtoPremiumYarn30Crest();
        SizeRunsAssigned.CreateSizeRunLengthAssignedtoPremiumYarn50Crest();
        SizeRunsAssigned.CreateSizeRunNSAssignedtoPremiumYarn75Crest();
        SizeRunsAssigned.CreateSizeRunLengthAssignedtoZipperBandElastic();
        SizeRunsAssigned.CreateSizeRunOneSizeAssignedtoSizelabelDetail();
        SizeRunsAssigned.CreateSizeRunOneSizeAssignedtoCareLabel();
        SizeRunsAssigned.CreateSizeRunOneSizeAssignedtoHangtag();
        SizeRunsAssigned.CreateSizeRunZIPPERLblAssignedtoZipperCrest();
        SizeRunsAssigned.CreateSizeRunLengthAssignedtoOuterFabric67130Cerulean();
        SizeRunsAssigned.CreateSizeRunLengthAssignedtoIronOnFleeceG813();
        SizeRunsAssigned.CreateSizeRunLengthAssignedtoNetLiningForBags();
        SizeRunsAssigned.CreateSizeRunLengthAssignedtoKragenfleece();
        SizeRunsAssigned.CreateSizeRunOneSizeAssignedtoMetalButton();
        SizeRunsAssigned.CreateSizeRunZipperAssignedtoZipperCenterConicGrip();
        SizeRunsAssigned.CreateSizeRunOneSizeAssignedtoPatchCouture();
    end;

    local procedure CreateIngredientsColoursAssigned()
    begin
        ColourModule.CreateColoursAssignedtoOuterFabricD51963Crest();
        ColourModule.CreateColoursAssignedtoPremiumYarn30Crest();
        ColourModule.CreateColoursAssignedtoPremiumYarn50Crest();
        ColourModule.CreateColoursAssignedtoPremiumYarn75Crest();
        ColourModule.CreateColoursAssignedtoZipperBandElastic();
        ColourModule.CreateColoursAssignedtoSizelabelDetail();
        ColourModule.CreateColoursAssignedtoCareLabel();
        ColourModule.CreateColoursAssignedtoHangtag();
        ColourModule.CreateColoursAssignedtoZipperCrest();
        ColourModule.CreateColoursAssignedtoOuterFabric67130Cerulean();
        ColourModule.CreateColoursAssignedtoIronOnFleeceG813();
        ColourModule.CreateColoursAssignedtoNetLiningForBags();
        ColourModule.CreateColoursAssignedtoKragenfleece();
        ColourModule.CreateColoursAssignedtoMetalButton();
        ColourModule.CreateColoursAssignedtoZipperCenterConicGrip();
        ColourModule.CreateColoursAssignedtoPatchCouture();
    end;

    local procedure CreateItemOuterFabricD51963CrestVariants()
    begin
        CreateNoSizeRedIngredientVariant(FashionItem.CreateItemOuterFabricD51963Crest(), VariantCodeModule.GetVariantCode1Tok(), 1);
    end;

    local procedure CreateItemPremiumYarn30CrestVariants()
    begin
        CreateLengthIngredientVariants(FashionItem.CreateItemPremiumYarn30Crest());
    end;

    local procedure CreateItemPremiumYarn50CrestVariants()
    begin
        CreateLengthIngredientVariants(FashionItem.CreateItemPremiumYarn50Crest());
    end;

    local procedure CreateItemPremiumYarn75CrestVariants()
    begin
        CreateNoSizeRedIngredientVariant(FashionItem.CreateItemPremiumYarn75Crest(), VariantCodeModule.GetVariantCode3Tok(), 3);
    end;

    local procedure CreateItemZipperBandElasticVariants()
    begin
        CreateLengthIngredientVariants(FashionItem.CreateItemZipperBandElastic());
    end;

    local procedure CreateItemSizelabelDetailVariants()
    begin
        CreateOneSizeIngredientVariants(FashionItem.CreateItemSizelabelDetail());
    end;

    local procedure CreateItemCareLabelVariants()
    begin
        CreateOneSizeIngredientVariants(FashionItem.CreateItemCareLabel());
    end;

    local procedure CreateItemHangtagVariants()
    begin
        CreateOneSizeIngredientVariants(FashionItem.CreateItemHangtag());
    end;

    local procedure CreateItemZipperCrestVariants()
    begin
        CreateZipperRedIngredientVariants(FashionItem.CreateItemZipperCrest());
    end;

    local procedure CreateItemOuterFabric67130CeruleanVariants()
    begin
        CreateLengthIngredientVariants(FashionItem.CreateItemOuterFabric67130Cerulean());
    end;

    local procedure CreateItemIronOnFleeceG813Variants()
    begin
        CreateLengthIngredientVariants(FashionItem.CreateItemIronOnFleeceG813());
    end;

    local procedure CreateItemNetLiningForBagsVariants()
    begin
        CreateLengthIngredientVariants(FashionItem.CreateItemNetLiningForBags());
    end;

    local procedure CreateItemKragenfleeceVariants()
    begin
        CreateLengthIngredientVariants(FashionItem.CreateItemKragenfleece());
    end;

    local procedure CreateItemMetalButtonVariants()
    begin
        CreateOneSizeIngredientVariants(FashionItem.CreateItemMetalButton());
    end;

    local procedure CreateItemZipperCenterConicGripVariants()
    begin
        CreateZipperIngredientVariants(FashionItem.CreateItemZipperCenterConicGrip());
    end;

    local procedure CreateItemPatchCoutureVariants()
    begin
        CreateOneSizeIngredientVariants(FashionItem.CreateItemPatchCouture());
    end;

    local procedure CreateLengthIngredientVariants(ItemNo: Code[20])
    begin
        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemNo, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize10(), 10, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemNo, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize12(), 20, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemNo, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize14(), 30, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 3);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemNo, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize16(), 40, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 4);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemNo, SizeRunModule.CreateSizeRunLengthIngredients(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 5);
    end;

    local procedure CreateOneSizeIngredientVariants(ItemNo: Code[20])
    begin
        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemNo, SizeRunModule.CreateSizeRunOneSize(), SizeModule.CreateNoSize(), 0, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemNo, SizeRunModule.CreateSizeRunOneSize(), SizeModule.CreateNoSize(), 0, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemNo, SizeRunModule.CreateSizeRunOneSize(), SizeModule.CreateNoSize(), 0, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 3);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemNo, SizeRunModule.CreateSizeRunOneSize(), SizeModule.CreateNoSize(), 0, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 4);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemNo, SizeRunModule.CreateSizeRunOneSize(), SizeModule.CreateNoSize(), 0, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 5);
    end;

    local procedure CreateNoSizeRedIngredientVariant(ItemNo: Code[20]; VariantCode: Code[10]; Sequence: Integer)
    begin
        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCode, ItemNo, SizeRunModule.CreateSizeRunNoSizeSmall(), SizeModule.CreateNoSize(), 0, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), Sequence);
    end;

    local procedure CreateZipperRedIngredientVariants(ItemNo: Code[20])
    begin
        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemNo, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize12(), 20, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 2);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemNo, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize14(), 30, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 3);
    end;

    local procedure CreateZipperIngredientVariants(ItemNo: Code[20])
    begin
        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode1Tok(), ItemNo, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize10(), 10, ColourModule.CreateColourWhite(), ColourModule.CreateStatisticColourWhite(), 1);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode2Tok(), ItemNo, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize12(), 20, ColourModule.CreateColourBlack(), ColourModule.CreateStatisticColourBlack(), 2);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode3Tok(), ItemNo, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize14(), 30, ColourModule.CreateColourGray(), ColourModule.CreateStatisticColourGray(), 3);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode4Tok(), ItemNo, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize16(), 40, ColourModule.CreateColourBlue(), ColourModule.CreateStatisticColourBlue(), 4);

        Clear(ItemVariantGlobal);
        FashionVariant.CreateItemVariant(ItemVariantGlobal, VariantCodeModule.GetVariantCode5Tok(), ItemNo, SizeRunModule.CreateSizeRunZipper(), SizeModule.CreateSize18(), 50, ColourModule.CreateColourRed(), ColourModule.CreateStatisticColourRed(), 5);
    end;

}
