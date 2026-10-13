
namespace BeTerna.Fashion.Demo.Manufacturing;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Inventory.BOM;

codeunit 5399187 "Create Fashion Assembly BOM"
{
    Access = Internal;
    Permissions =
        tabledata "BOM Component" = ri;

    var
        ColourModule: Codeunit "Create Colour";
        FashionItem: Codeunit "Create Fashion Item";
        SizeModule: Codeunit "Create Size";
        SizeRunModule: Codeunit "Create Size Run";
        VariantCodeModule: Codeunit "Inventory Variant Code Labels";

    trigger OnRun()
    begin
        CreateAssemblyBOMForItemPantsSlimRift();
        CreateAssemblyBOMForItemJeggingsSlimFitEnigma();
        CreateAssemblyBOMForItemSkirtSapporoCrest();
        CreateAssemblyBOMForItemBlousePeggyNebula();
        CreateAssemblyBOMForItemTshirtBasicRaiment();
        CreateAssemblyBOMForItemVestKopenhagen();
    end;

    local procedure CreateAssemblyBOMForItemPantsSlimRift()
    var
        ParentItemNo: Code[20];
    begin
        ParentItemNo := FashionItem.CreateItemPantsSlimRift();

        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode1Tok(), ColourModule.CreateColourRed(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1.5, VariantCodeModule.GetVariantCode2Tok(), SizeModule.CreateSize12(), 3, 4);
        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode2Tok(), ColourModule.CreateColourRed(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 1.5, VariantCodeModule.GetVariantCode2Tok(), SizeModule.CreateSize12(), 3.25, 4.25);
        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode3Tok(), ColourModule.CreateColourRed(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 2, VariantCodeModule.GetVariantCode3Tok(), SizeModule.CreateSize14(), 3.5, 4.5);
    end;

    local procedure CreateAssemblyBOMForItemJeggingsSlimFitEnigma()
    var
        ParentItemNo: Code[20];
    begin
        ParentItemNo := FashionItem.CreateItemJeggingsSlimFitEnigma();

        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode1Tok(), ColourModule.CreateColourGreen(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 2.5, 3.5);
        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode2Tok(), ColourModule.CreateColourGreen(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 2.75, 3.75);
        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode3Tok(), ColourModule.CreateColourGreen(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 3, 4);
    end;

    local procedure CreateAssemblyBOMForItemSkirtSapporoCrest()
    var
        ParentItemNo: Code[20];
    begin
        ParentItemNo := FashionItem.CreateItemSkirtSapporoCrest();

        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode11Tok(), ColourModule.CreateColourWhite(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1, VariantCodeModule.GetVariantCode2Tok(), SizeModule.CreateSize12(), 1.75, 2.75);
        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode1Tok(), ColourModule.CreateColourWhite(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 1, VariantCodeModule.GetVariantCode2Tok(), SizeModule.CreateSize12(), 2, 3);
        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode2Tok(), ColourModule.CreateColourWhite(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 1.5, VariantCodeModule.GetVariantCode2Tok(), SizeModule.CreateSize12(), 2.25, 3.25);
    end;

    local procedure CreateAssemblyBOMForItemBlousePeggyNebula()
    var
        ParentItemNo: Code[20];
    begin
        ParentItemNo := FashionItem.CreateItemBlousePeggyNebula();

        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode1Tok(), ColourModule.CreateColourYellow(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 1.5, 2.5);
        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode2Tok(), ColourModule.CreateColourYellow(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize40(), 1.75, 2.75);
        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode3Tok(), ColourModule.CreateColourYellow(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize42(), 2, 3);
    end;

    local procedure CreateAssemblyBOMForItemTshirtBasicRaiment()
    var
        ParentItemNo: Code[20];
    begin
        ParentItemNo := FashionItem.CreateItemTshirtBasicRaiment();

        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode1Tok(), ColourModule.CreateColourWhite(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateSizeXS(), 1, 1.5);
        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode2Tok(), ColourModule.CreateColourWhite(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateS(), 1.25, 1.75);
        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode3Tok(), ColourModule.CreateColourWhite(), SizeRunModule.CreateSizeRunUnisexXxsToXxxl(), SizeModule.CreateM(), 1.5, 2);
    end;

    local procedure CreateAssemblyBOMForItemVestKopenhagen()
    var
        ParentItemNo: Code[20];
    begin
        ParentItemNo := FashionItem.CreateItemVestKopenhagenCrest();

        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode11Tok(), ColourModule.CreateColourRedThird(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize34(), 1.5, VariantCodeModule.GetVariantCode2Tok(), SizeModule.CreateSize12(), 2.25, 3.5);
        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode12Tok(), ColourModule.CreateColourRedThird(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize36(), 1.5, VariantCodeModule.GetVariantCode2Tok(), SizeModule.CreateSize12(), 3, 4);
        CreateAssemblyBOMLinesForVariant(ParentItemNo, VariantCodeModule.GetVariantCode1Tok(), ColourModule.CreateColourRedThird(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize38(), 2, VariantCodeModule.GetVariantCode3Tok(), SizeModule.CreateSize14(), 3.5, 4.2);
    end;

    local procedure CreateAssemblyBOMLinesForVariant(ParentItemNo: Code[20]; ParentVariantCode: Code[10]; ParentColour: Code[35]; ParentSizeRun: Code[10]; ParentSize: Code[10]; ZipperQuantity: Decimal; ZipperVariantCode: Code[10]; ZipperSize: Code[10]; YarnQuantity: Decimal; OuterFabricQuantity: Decimal)
    begin
        CreateAssemblyBOM(ParentItemNo, ParentVariantCode, ParentColour, ParentSizeRun, ParentSize, FashionItem.CreateItemZipperCrest(), ZipperQuantity, ZipperVariantCode, SizeRunModule.CreateSizeRunZipper(), ZipperSize);
        CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo, ParentVariantCode, ParentColour, ParentSizeRun, ParentSize, YarnQuantity, OuterFabricQuantity);
    end;

    local procedure CreateMaterialAssemblyBOMLinesForVariant(ParentItemNo: Code[20]; ParentVariantCode: Code[10]; ParentColour: Code[35]; ParentSizeRun: Code[10]; ParentSize: Code[10]; YarnQuantity: Decimal; OuterFabricQuantity: Decimal)
    begin
        CreateAssemblyBOM(ParentItemNo, ParentVariantCode, ParentColour, ParentSizeRun, ParentSize, FashionItem.CreateItemPremiumYarn75Crest(), YarnQuantity, VariantCodeModule.GetVariantCode3Tok(), SizeRunModule.CreateSizeRunNoSizeSmall(), SizeModule.CreateNoSize());
        CreateAssemblyBOM(ParentItemNo, ParentVariantCode, ParentColour, ParentSizeRun, ParentSize, FashionItem.CreateItemOuterFabricD51963Crest(), OuterFabricQuantity, VariantCodeModule.GetVariantCode1Tok(), SizeRunModule.CreateSizeRunNoSizeSmall(), SizeModule.CreateNoSize());
    end;

    local procedure CreateAssemblyBOM(ParentItemNo: Code[20]; ParentVariantCode: Code[10]; ParentColour: Code[35]; ParentSizeRun: Code[10]; ParentSize: Code[10]; ComponentNo: Code[20]; Quantity: Decimal; ComponentVariantCode: Code[10]; ComponentSizeRun: Code[10]; ComponentSize: Code[10])
    var
        BOMComponent: Record "BOM Component";
    begin
        BOMComponent.SetRange("Parent Item No.", ParentItemNo);
        BOMComponent.SetRange("BET FN Parent Variant Code", ParentVariantCode);
        BOMComponent.SetRange(Type, BOMComponent.Type::Item);
        BOMComponent.SetRange("No.", ComponentNo);
        if not BOMComponent.IsEmpty() then
            exit;

        BOMComponent.Init();
        BOMComponent.Validate("Parent Item No.", ParentItemNo);
        BOMComponent.Validate("Line No.", GetNextAssemblyBOMLineNo(ParentItemNo));
        BOMComponent.Validate(Type, BOMComponent.Type::Item);
        BOMComponent.Validate("No.", ComponentNo);
        BOMComponent.Validate("Quantity per", Quantity);
        BOMComponent.Validate("Variant Code", ComponentVariantCode);
        BOMComponent.Validate("BET FN Parent Variant Code", ParentVariantCode);
        BOMComponent.Validate("BET FN Parent Colour", ParentColour);
        BOMComponent.Validate("BET FN Parent Size Run", ParentSizeRun);
        BOMComponent.Validate("BET FN Parent Size", ParentSize);
        BOMComponent.Validate("BET FN Component Colour", ColourModule.CreateColourRed());
        BOMComponent.Validate("BET FN Component Size Run", ComponentSizeRun);
        BOMComponent.Validate("BET FN Component Size", ComponentSize);
        BOMComponent.Insert(true);
    end;

    local procedure GetNextAssemblyBOMLineNo(ParentItemNo: Code[20]): Integer
    var
        BOMComponent: Record "BOM Component";
    begin
        BOMComponent.SetLoadFields("Line No.");
        BOMComponent.SetRange("Parent Item No.", ParentItemNo);
        if BOMComponent.FindLast() then
            exit(BOMComponent."Line No." + 10000);

        exit(10000);
    end;
}