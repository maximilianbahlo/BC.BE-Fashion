namespace BeTerna.Fashion.Demo.Manufacturing;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Manufacturing.ProductionBOM;
using Microsoft.Manufacturing.Setup;

codeunit 5399184 "Create Fashion BOM Production"
{
    Access = Internal;
    Permissions =
        tabledata Item = r,
        tabledata "Production BOM Header" = rim,
        tabledata "Production BOM Line" = ri;

    var
        ItemGlobal: Record Item;
        FashionItem: Codeunit "Create Fashion Item";
        ManufacturingLabel: Codeunit "Manufacturing Labels";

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
        CreateProductionList_For_ItemEPTestMirage();
        CreateProductionList_For_SkirtSapporo_With_VAS();
    end;

    local procedure CreateProductionList_For_ItemPantsSlimRift()
    begin
        LoadItem(FashionItem.CreateItemPantsSlimRift());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.8);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn75Crest(), 0.2);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperBandElastic(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemPantPerfectSlimQuasar()
    begin
        LoadItem(FashionItem.CreateItemPantPerfectSlimQuasar());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.7);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn75Crest(), 0.2);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperBandElastic(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemSkirtSapporoCrest()
    begin
        LoadItem(FashionItem.CreateItemSkirtSapporoCrest());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.2);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn50Crest(), 0.1);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperCrest(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemSkirtAlinaMirage()
    begin
        LoadItem(FashionItem.CreateItemSkirtAlinaMirage());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.1);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn50Crest(), 0.1);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperCrest(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemBlousePeggyNebula()
    begin
        LoadItem(FashionItem.CreateItemBlousePeggyNebula());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.4);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn30Crest(), 0.1);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSizelabelDetail(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemShirtPatternedMytikas()
    begin
        LoadItem(FashionItem.CreateItemShirtPatternedMytikas());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.6);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn30Crest(), 0.1);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSizelabelDetail(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemShirtElvioZephyr()
    begin
        LoadItem(FashionItem.CreateItemShirtElvioZephyr());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.6);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn30Crest(), 0.1);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSizelabelDetail(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemFrehUpVervo()
    begin
        LoadItem(FashionItem.CreateItemFrehUpVervo());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn30Crest(), 0.4);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn50Crest(), 0.2);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSizelabelDetail(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemRunnersJacketMen()
    begin
        LoadItem(FashionItem.CreateItemRunnersJacketMen());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabric67130Cerulean(), 2.5);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemIronOnFleeceG813(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemNetLiningForBags(), 1.5);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemMetalButton(), 6.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperCenterConicGrip(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_ItemEPTestMirage()
    begin
        LoadItem(FashionItem.CreateItemEPTestMirage());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemOuterFabricD51963Crest(), 1.2);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemPremiumYarn50Crest(), 0.1);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemZipperCrest(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionList_For_SkirtSapporo_With_VAS()
    begin
        LoadItem(FashionItem.CreateRockSapporo_With_VAS());

        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemSkirtSapporoCrest(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemAufstickerCouture(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemCareLabel(), 1.0);
        CreateProductionBomLine(ItemGlobal."Production BOM No.", FashionItem.CreateItemHangtag(), 1.0);

        CertifyProductionBom(ItemGlobal."Production BOM No.");
    end;

    local procedure CreateProductionBomLine(ProductionBOMNo: Code[20]; ComponentItemNo: Code[20]; QuantityPer: Decimal)
    var
        ComponentItem: Record Item;
        ProductionBOMLine: Record "Production BOM Line";
    begin
        if ProductionBOMNo = '' then
            exit;

        ProductionBOMLine.SetRange("Production BOM No.", ProductionBOMNo);
        ProductionBOMLine.SetRange("No.", ComponentItemNo);
        if ProductionBOMLine.FindFirst() then
            exit;

        ComponentItem.SetLoadFields("Base Unit of Measure");
        if not ComponentItem.Get(ComponentItemNo) then
            ManufacturingLabel.ErrorItemNotFound(ComponentItemNo);

        ProductionBOMLine.Init();
        ProductionBOMLine.Validate("Production BOM No.", ProductionBOMNo);
        ProductionBOMLine.Validate("Line No.", GetNextProductionBomLineNo(ProductionBOMNo));
        ProductionBOMLine.Validate(Type, ProductionBOMLine.Type::Item);
        ProductionBOMLine.Validate("No.", ComponentItemNo);
        ProductionBOMLine.Validate("Unit of Measure Code", ComponentItem."Base Unit of Measure");
        ProductionBOMLine.Validate("Quantity per", QuantityPer);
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

        if ItemGlobal."Production BOM No." <> '' then
            exit;

        ItemGlobal."Production BOM No." := CreateProductionBom(ItemGlobal.Description, ItemGlobal."Base Unit of Measure");
    end;

    local procedure CreateProductionBom(Description: Text[100]; UnitOfMeasureCode: Code[10]): Code[20]
    var
        ManufacturingSetup: Record "Manufacturing Setup";
        ProductionBOM: Record "Production BOM Header";
        NoSeries: Codeunit "No. Series";
        ProductionBOMNo: Code[20];
    begin
        if not ManufacturingSetup.Get() then
            ManufacturingLabel.ErrorManufacturingSetupNotFound();

        ProductionBOMNo := NoSeries.GetNextNo(ManufacturingSetup."Production BOM Nos.", WorkDate());

        ProductionBOM.Init();
        ProductionBOM.Validate("No.", ProductionBOMNo);
        ProductionBOM.Validate(Description, Description);
        ProductionBOM.Validate("Unit of Measure Code", UnitOfMeasureCode);
        ProductionBOM.Insert(true);

        exit(ProductionBOMNo);
    end;

    local procedure CertifyProductionBom(ProductionBOMNo: Code[20])
    var
        ProductionBOM: Record "Production BOM Header";
    begin
        if ProductionBOMNo = '' then
            exit;

        if not ProductionBOM.Get(ProductionBOMNo) then
            ManufacturingLabel.ErrorProductionBOMNotFound(ProductionBOMNo);
        ProductionBOM.Validate(Status, ProductionBOM.Status::Certified);
        ProductionBOM.Modify(true);

        FashionItem.AssignProductionBOM(ItemGlobal."No.", ProductionBOMNo);
    end;
}
