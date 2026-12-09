namespace BeTerna.Fashion.Demo.Manufacturing;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Inventory.Item;
using Microsoft.Manufacturing.ProductionBOM;
using Microsoft.Manufacturing.Setup;

/// <summary>
/// Creates the production BOMs the same way as in BE-terna Fashion ("Use FN Production Handling"):
/// a base BOM (lines without variants, model no. on the header) is created first and the detail BOM
/// (lines with model and component variants) is derived from it via
/// colour variants -> colour matrix -> size matrix -> size consumption -> create production BOM variant.
/// Only the BOM with its derived detail lines is certified.
/// </summary>
codeunit 5399184 "Create Fashion BOM Production"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Prod BOM Size Mtx" = ri,
        tabledata Item = r,
        tabledata "Item Variant" = r,
        tabledata "Production BOM Header" = rim,
        tabledata "Production BOM Line" = ri;

    var
        ItemGlobal: Record Item;
        FashionItem: Codeunit "Create Fashion Item";
        ManufacturingLabel: Codeunit "Manufacturing Labels";
        ModelColoursGlobal: List of [Code[35]];

    trigger OnRun()
    begin
        CreateProductionList_For_ItemPantsSlimRift();
        CreateProductionList_For_ItemPantPerfectSlimQuasar();
        CreateProductionList_For_ItemSkirtSapporoCrest();
        CreateProductionList_For_ItemSkirtAlinaMirage();
        CreateProductionList_For_ItemBlousePeggyNebula();
        CreateProductionList_For_ItemShirtPatternedMytikas();
        CreateProductionList_For_ItemShirtElvioZephyr();
        CreateProductionList_For_ItemFrehUpVervo();
        CreateProductionList_For_ItemRunnersJacketMen();
        CreateProductionList_For_ItemSkirtMirage();
        CreateProductionList_For_SkirtSapporo_With_VAS();
    end;

    // "Will Be Provided" differs per BOM to demonstrate the different component providing scenarios

    // Fabric and yarn are provided to the vendor
    local procedure CreateProductionList_For_ItemPantsSlimRift()
    begin
        LoadItem(FashionItem.CreateItemPantsSlimRift());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.8, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn75Crest(), 0.2, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperBandElastic(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, false);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Full package: nothing is provided
    local procedure CreateProductionList_For_ItemPantPerfectSlimQuasar()
    begin
        LoadItem(FashionItem.CreateItemPantPerfectSlimQuasar());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.7, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn75Crest(), 0.2, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperBandElastic(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, false);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Cut, make and trim: all components are provided
    local procedure CreateProductionList_For_ItemSkirtSapporoCrest()
    begin
        LoadItem(FashionItem.CreateItemSkirtSapporoCrest());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.2, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn50Crest(), 0.1, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperCrest(), 1.0, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, true);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Only the labels are provided
    local procedure CreateProductionList_For_ItemSkirtAlinaMirage()
    begin
        LoadItem(FashionItem.CreateItemSkirtAlinaMirage());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.1, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn50Crest(), 0.1, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperCrest(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, true);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Only the fabric is provided
    local procedure CreateProductionList_For_ItemBlousePeggyNebula()
    begin
        LoadItem(FashionItem.CreateItemBlousePeggyNebula());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.4, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn30Crest(), 0.1, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSizelabelDetail(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, false);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Full package: nothing is provided
    local procedure CreateProductionList_For_ItemShirtPatternedMytikas()
    begin
        LoadItem(FashionItem.CreateItemShirtPatternedMytikas());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.6, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn30Crest(), 0.1, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSizelabelDetail(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, false);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Only the labels are provided
    local procedure CreateProductionList_For_ItemShirtElvioZephyr()
    begin
        LoadItem(FashionItem.CreateItemShirtElvioZephyr());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.6, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn30Crest(), 0.1, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSizelabelDetail(), 1.0, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, true);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Only the yarns are provided
    local procedure CreateProductionList_For_ItemFrehUpVervo()
    begin
        LoadItem(FashionItem.CreateItemFrehUpVervo());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn30Crest(), 0.4, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn50Crest(), 0.2, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSizelabelDetail(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, false);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Fabric and buttons are provided
    local procedure CreateProductionList_For_ItemRunnersJacketMen()
    begin
        LoadItem(FashionItem.CreateItemRunnersJacketMen());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabric67130Cerulean(), 2.5, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemIronOnFleeceG813(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemNetLiningForBags(), 1.5, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemMetalButton(), 6.0, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperCenterConicGrip(), 1.0, false);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Full package: nothing is provided
    local procedure CreateProductionList_For_ItemSkirtMirage()
    begin
        LoadItem(FashionItem.CreateItemSkirtMirage());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.2, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn50Crest(), 0.1, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperCrest(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, false);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    // Finishing (VAS): the skirt and the patch are provided
    local procedure CreateProductionList_For_SkirtSapporo_With_VAS()
    begin
        LoadItem(FashionItem.CreateRockSapporo_With_VAS());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSkirtSapporoCrest(), 1.0, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPatchCouture(), 1.0, true);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0, false);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0, false);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionBomLine(ProductionBOMNo: Code[20]; ComponentItemNo: Code[20]; QuantityPer: Decimal; WillBeProvided: Boolean)
    var
        ComponentItem: Record Item;
        ProductionBOMLine: Record "Production BOM Line";
    begin
        if ProductionBOMNo = '' then
            exit;

        ProductionBOMLine.SetRange("Production BOM No.", ProductionBOMNo);
        ProductionBOMLine.SetRange("BET FN Base BOM", true);
        ProductionBOMLine.SetRange("No.", ComponentItemNo);
        if not ProductionBOMLine.IsEmpty() then
            exit;

        ComponentItem.SetLoadFields("Base Unit of Measure");
        if not ComponentItem.Get(ComponentItemNo) then
            ManufacturingLabel.ErrorItemNotFound(ComponentItemNo);

        // Same steps as "New line" on the Production BOM page: subpage link, field input, then OnInsertRecord.
        // The base BOM line has no variant, the variants are derived into the detail BOM lines.
        Clear(ProductionBOMLine);
        ProductionBOMLine.Init();
        ProductionBOMLine."Production BOM No." := ProductionBOMNo;
        ProductionBOMLine."Version Code" := '';
        ProductionBOMLine."Line No." := GetNextProductionBomLineNo(ProductionBOMNo);
        ProductionBOMLine.Validate(Type, ProductionBOMLine.Type::Item);
        ProductionBOMLine.Validate("No.", ComponentItemNo);
        ProductionBOMLine.Validate("Unit of Measure Code", ComponentItem."Base Unit of Measure");
        ProductionBOMLine.Validate("Quantity per", QuantityPer);
        ProductionBOMLine.Validate("BET FN Will Be Provided", WillBeProvided);
        // Must be set after Validate(Type), because the Type trigger re-initializes the line (like OnInsertRecord of the page)
        ProductionBOMLine."BET FN Base BOM" := true;
        ProductionBOMLine.Insert(true);
    end;

    local procedure GetNextProductionBomLineNo(ProductionBOMNo: Code[20]): Integer
    var
        ProductionBOMLine: Record "Production BOM Line";
    begin
        ProductionBOMLine.SetLoadFields("Line No.");
        ProductionBOMLine.SetRange("Production BOM No.", ProductionBOMNo);
        if ProductionBOMLine.FindLast() then
            exit(ProductionBOMLine."Line No." + 10000);

        exit(10000);
    end;

    local procedure LoadItem(ItemNo: Code[20])
    begin
        if not ItemGlobal.Get(ItemNo) then
            ManufacturingLabel.ErrorItemNotFound(ItemNo);

        LoadModelColours();

        if ItemGlobal."Production BOM No." <> '' then
            exit;

        ItemGlobal."Production BOM No." := CreateProductionBom(ItemGlobal."No.");
    end;

    // Same steps as "New" on the Production BOM List: the number comes from the number series on insert, then the model no. is entered
    local procedure CreateProductionBom(ModelNo: Code[20]): Code[20]
    var
        ManufacturingSetup: Record "Manufacturing Setup";
        ProductionBOM: Record "Production BOM Header";
    begin
        if not ManufacturingSetup.Get() then
            ManufacturingLabel.ErrorManufacturingSetupNotFound();

        ProductionBOM.Init();
        ProductionBOM.Insert(true);
        // Sets description, unit of measure, season and vendor from the model
        ProductionBOM.Validate("BET FN Model No", ModelNo);
        ProductionBOM.Modify(true);

        exit(ProductionBOM."No.");
    end;

    local procedure CertifyProductionBom(ProductionBOMNo: Code[20])
    var
        ProductionBOM: Record "Production BOM Header";
    begin
        if ProductionBOMNo = '' then
            exit;

        if not ProductionBOM.Get(ProductionBOMNo) then
            ManufacturingLabel.ErrorProductionBOMNotFound(ProductionBOMNo);

        if ProductionBOM.Status <> ProductionBOM.Status::Certified then begin
            CreateDetailProductionBom(ProductionBOM);

            ProductionBOM.Validate(Status, ProductionBOM.Status::Certified);
            ProductionBOM.Modify(true);
        end;

        FashionItem.AssignProductionBOM(ItemGlobal."No.", ProductionBOMNo);
    end;

    // Reproduces the FN flow: colour matrix -> size matrix -> size consumption -> create production BOM variant
    local procedure CreateDetailProductionBom(ProductionBOM: Record "Production BOM Header")
    var
        BaseProductionBOMLine: Record "Production BOM Line";
        ProdBOMMgt: Codeunit "BET FN Prod BOM Mgt";
        IngredientColour: Code[35];
        ModelColour: Code[35];
    begin
        if ModelColoursGlobal.Count() = 0 then
            ManufacturingLabel.ErrorModelHasNoVariants(ItemGlobal."No.");

        BaseProductionBOMLine.SetRange("Production BOM No.", ProductionBOM."No.");
        BaseProductionBOMLine.SetRange("BET FN Base BOM", true);
        BaseProductionBOMLine.SetRange(Type, BaseProductionBOMLine.Type::Item);
        if BaseProductionBOMLine.FindSet() then
            repeat
                CreateSizeMatrix(BaseProductionBOMLine);
                foreach ModelColour in ModelColoursGlobal do
                    if FindIngredientColour(BaseProductionBOMLine."No.", ModelColour, IngredientColour) then
                        ProdBOMMgt.MatrixColourInsertColour(BaseProductionBOMLine, IngredientColour, ItemGlobal."No.", ModelColour, '');
            until BaseProductionBOMLine.Next() = 0;

        foreach ModelColour in ModelColoursGlobal do
            ProdBOMMgt.InitConsumptionFromBaseBOM(ProductionBOM."No.", ItemGlobal."No.", ModelColour);

        ProdBOMMgt.CreateProdBOMVariant(ProductionBOM);
    end;

    local procedure LoadModelColours()
    var
        ModelVariant: Record "Item Variant";
    begin
        Clear(ModelColoursGlobal);
        ModelVariant.SetRange("Item No.", ItemGlobal."No.");
        ModelVariant.SetFilter("BET FN Colour", '<>%1', '');
        ModelVariant.SetLoadFields("BET FN Colour");
        if ModelVariant.FindSet() then
            repeat
                if not ModelColoursGlobal.Contains(ModelVariant."BET FN Colour") then
                    ModelColoursGlobal.Add(ModelVariant."BET FN Colour");
            until ModelVariant.Next() = 0;
    end;

    local procedure CreateSizeMatrix(BaseProductionBOMLine: Record "Production BOM Line")
    var
        ModelVariant: Record "Item Variant";
        ProdBOMSizeMatrix: Record "BET FN Prod BOM Size Mtx";
        IngredientSize: Code[10];
        IngredientSizeRun: Code[10];
    begin
        ModelVariant.SetRange("Item No.", ItemGlobal."No.");
        ModelVariant.SetLoadFields("BET FN Size Run", "BET FN Size");
        if ModelVariant.FindSet() then
            repeat
                ProdBOMSizeMatrix.SetRange("Production BOM No.", BaseProductionBOMLine."Production BOM No.");
                ProdBOMSizeMatrix.SetRange("Prod. BOM Line No. Base", BaseProductionBOMLine."Line No.");
                ProdBOMSizeMatrix.SetRange("Model Size Run", ModelVariant."BET FN Size Run");
                ProdBOMSizeMatrix.SetRange("Model Size", ModelVariant."BET FN Size");
                if ProdBOMSizeMatrix.IsEmpty() then
                    if GetIngredientSize(BaseProductionBOMLine."No.", ModelVariant."BET FN Size Run", ModelVariant."BET FN Size", IngredientSizeRun, IngredientSize) then begin
                        ProdBOMSizeMatrix.Init();
                        ProdBOMSizeMatrix."Production BOM No." := BaseProductionBOMLine."Production BOM No.";
                        ProdBOMSizeMatrix."Line No." := GetNextSizeMatrixLineNo(BaseProductionBOMLine."Production BOM No.");
                        ProdBOMSizeMatrix."Model No." := ItemGlobal."No.";
                        ProdBOMSizeMatrix."Model Size Run" := ModelVariant."BET FN Size Run";
                        ProdBOMSizeMatrix."Model Size" := ModelVariant."BET FN Size";
                        ProdBOMSizeMatrix."Ingredient No." := BaseProductionBOMLine."No.";
                        ProdBOMSizeMatrix."Ingredient Size Run" := IngredientSizeRun;
                        ProdBOMSizeMatrix."Ingredient Size" := IngredientSize;
                        ProdBOMSizeMatrix."Prod. BOM Line No. Base" := BaseProductionBOMLine."Line No.";
                        ProdBOMSizeMatrix.Insert(true);
                    end;
            until ModelVariant.Next() = 0;
    end;

    local procedure GetNextSizeMatrixLineNo(ProductionBOMNo: Code[20]): Integer
    var
        ProdBOMSizeMatrix: Record "BET FN Prod BOM Size Mtx";
    begin
        ProdBOMSizeMatrix.SetLoadFields("Line No.");
        ProdBOMSizeMatrix.SetRange("Production BOM No.", ProductionBOMNo);
        if ProdBOMSizeMatrix.FindLast() then
            exit(ProdBOMSizeMatrix."Line No." + 1);

        exit(1);
    end;

    // Uses the model size if the ingredient has it, otherwise the size of the first ingredient variant in a model colour,
    // otherwise the size of the first ingredient variant
    local procedure GetIngredientSize(IngredientNo: Code[20]; ModelSizeRun: Code[10]; ModelSize: Code[10]; var IngredientSizeRun: Code[10]; var IngredientSize: Code[10]): Boolean
    var
        IngredientVariant: Record "Item Variant";
        ModelColour: Code[35];
    begin
        IngredientVariant.SetRange("Item No.", IngredientNo);
        IngredientVariant.SetRange("BET FN Size Run", ModelSizeRun);
        IngredientVariant.SetRange("BET FN Size", ModelSize);
        if not IngredientVariant.IsEmpty() then begin
            IngredientSizeRun := ModelSizeRun;
            IngredientSize := ModelSize;
            exit(true);
        end;

        IngredientVariant.SetRange("BET FN Size Run");
        IngredientVariant.SetRange("BET FN Size");
        IngredientVariant.SetLoadFields("BET FN Size Run", "BET FN Size");
        foreach ModelColour in ModelColoursGlobal do begin
            IngredientVariant.SetRange("BET FN Colour", ModelColour);
            if IngredientVariant.FindFirst() then begin
                IngredientSizeRun := IngredientVariant."BET FN Size Run";
                IngredientSize := IngredientVariant."BET FN Size";
                exit(true);
            end;
        end;

        IngredientVariant.SetRange("BET FN Colour");
        if not IngredientVariant.FindFirst() then
            exit(false);

        IngredientSizeRun := IngredientVariant."BET FN Size Run";
        IngredientSize := IngredientVariant."BET FN Size";
        exit(true);
    end;

    // Prefers the model colour, otherwise the first ingredient colour available for all sizes of the model colour
    local procedure FindIngredientColour(IngredientNo: Code[20]; ModelColour: Code[35]; var IngredientColour: Code[35]): Boolean
    var
        IngredientVariant: Record "Item Variant";
    begin
        if IsValidIngredientColour(IngredientNo, ModelColour, ModelColour) then begin
            IngredientColour := ModelColour;
            exit(true);
        end;

        IngredientVariant.SetRange("Item No.", IngredientNo);
        IngredientVariant.SetFilter("BET FN Colour", '<>%1&<>%2', '', ModelColour);
        IngredientVariant.SetLoadFields("BET FN Colour");
        if IngredientVariant.FindSet() then
            repeat
                if IsValidIngredientColour(IngredientNo, ModelColour, IngredientVariant."BET FN Colour") then begin
                    IngredientColour := IngredientVariant."BET FN Colour";
                    exit(true);
                end;
            until IngredientVariant.Next() = 0;

        exit(false);
    end;

    local procedure IsValidIngredientColour(IngredientNo: Code[20]; ModelColour: Code[35]; IngredientColour: Code[35]): Boolean
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
        IngredientVariant: Record "Item Variant";
        ModelVariant: Record "Item Variant";
        IngredientSize: Code[10];
        IngredientSizeRun: Code[10];
    begin
        ColoursAssigned.SetRange("Item No.", IngredientNo);
        ColoursAssigned.SetRange("Colour Code", IngredientColour);
        if ColoursAssigned.IsEmpty() then
            exit(false);

        ModelVariant.SetRange("Item No.", ItemGlobal."No.");
        ModelVariant.SetRange("BET FN Colour", ModelColour);
        ModelVariant.SetLoadFields("BET FN Size Run", "BET FN Size");
        if ModelVariant.FindSet() then
            repeat
                if not GetIngredientSize(IngredientNo, ModelVariant."BET FN Size Run", ModelVariant."BET FN Size", IngredientSizeRun, IngredientSize) then
                    exit(false);

                IngredientVariant.SetRange("Item No.", IngredientNo);
                IngredientVariant.SetRange("BET FN Size Run", IngredientSizeRun);
                IngredientVariant.SetRange("BET FN Size", IngredientSize);
                IngredientVariant.SetRange("BET FN Colour", IngredientColour);
                if IngredientVariant.IsEmpty() then
                    exit(false);
            until ModelVariant.Next() = 0;

        exit(true);
    end;
}
