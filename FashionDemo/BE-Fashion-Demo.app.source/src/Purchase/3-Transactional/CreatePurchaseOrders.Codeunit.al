namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Vendor;

codeunit 5399166 "Create Purchase Orders"
{
    Access = Internal;
#pragma warning disable AC0032
    Permissions =
        tabledata "BET FN Vendor Consgt Condition" = rim,
        tabledata "BET FN Order Type" = r,
        tabledata "Purchase Header" = rim,
        tabledata "Purchase Line" = ri,
        tabledata Vendor = rm;
#pragma warning restore AC0032

    var
        LibraryUtility: Codeunit "Library - Utility";
        VendorModule: Codeunit "Create Vendor";
        FashionItem: Codeunit "Create Fashion Item";
        VariantModule: Codeunit "Create Item Variant";
        LocationModule: Codeunit "Create Fashion Location";
        SeasonModule: Codeunit "Create Season";
        PurchaserModule: Codeunit "Create Sales Pn/Purch";
        OrderTypeModule: Codeunit "Create Order Type";
        Labels: Codeunit "PurchOrder WhseRcpt Labels";

    trigger OnRun()
    begin
        // Standard Purchase Orders with diverse vendors, items, and settings
        CreatePO_FashionEuropeIntl_Reorder();
        CreatePO_StilvollMode_Preorder();
        CreatePO_EleganzBoutique_Reorder();
        CreatePO_FashionistaCouture_Reorder();
        CreatePO_GlamourTextile_Preorder();
        CreatePO_FashionistaAG_Preorder();
        CreatePO_ClassyTrends_Reorder();

        // 6 Purchase Orders for Retail Shop Locations (2 per location)
        CreatePO_Leipzig_FashionEuropeIntl();
        CreatePO_Leipzig_StilvollMode();
        CreatePO_Vienna_EleganzBoutique();
        CreatePO_Vienna_FashionEmpire();
        CreatePO_Munich_FashionistaCouture();
        CreatePO_Munich_GlamourTextile();
    end;

    procedure CreateConsignmentPurchaseOrders()
    begin
        // Consignment Purchase Orders require Consignment master data first.
        CreatePO_FashionEmpire_Preorder();
        CreatePO_GlobalIntl_Reorder();
        CreatePO_FashionistaStyle_Preorder();
        CreatePO_CentralWH03_EleganceAGSpA();
    end;

    local procedure CreatePO_FashionEuropeIntl_Reorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorFashionEuropeInternational();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemPantsSlimRift()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonSpringSummerInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserMaximilianBahlo(),
            Labels.GetVendInvNo001Tok(), Labels.GetVendShipNo001Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+30D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPantsSlimRift(),
            CopyStr(VariantModule.CreateItemPantsSlimRiftVariant100().Code, 1, 10), 50);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPantsSlimRift(),
            CopyStr(VariantModule.CreateItemPantsSlimRiftVariant101().Code, 1, 10), 40);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemSkirtSapporoCrest(),
            CopyStr(VariantModule.CreateItemSkirtSapporoCrestVariant100().Code, 1, 10), 30);
    end;

    local procedure CreatePO_StilvollMode_Preorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorStilvollModeGmbH();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemSkirtAlinaMirage()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreatePreOrder(), SeasonModule.CreateSeasonAutumnWinterInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserJoachimRichter(),
            Labels.GetVendInvNo002Tok(), Labels.GetVendShipNo002Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+45D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemSkirtAlinaMirage(),
            CopyStr(VariantModule.CreateItemSkirtAlinaMirageVariant1().Code, 1, 10), 60);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemSkirtAlinaMirage(),
            CopyStr(VariantModule.CreateItemSkirtAlinaMirageVariant10().Code, 1, 10), 45);
    end;

    local procedure CreatePO_EleganzBoutique_Reorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorEleganzBoutiqueGmbH();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemBlousePeruVerve()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonSpringSummerInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserLindaMartin(),
            Labels.GetVendInvNo003Tok(), Labels.GetVendShipNo003Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+25D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemBlousePeruVerve(),
            CopyStr(VariantModule.CreateItemBlousePeruVerveVariant1().Code, 1, 10), 35);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemBlousePeruVerve(),
            CopyStr(VariantModule.CreateItemBlousePeruVerveVariant2().Code, 1, 10), 35);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemJeggingsSlimFitEnigma(),
            CopyStr(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant1().Code, 1, 10), 25);
    end;

    local procedure CreatePO_FashionEmpire_Preorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorFashionEmpireGmbH();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemPulloverEthereal()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreatePreOrder(), SeasonModule.CreateSeasonAutumnWinterInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserLisaGonzalez(),
            Labels.GetVendInvNo004Tok(), Labels.GetVendShipNo004Tok(),
            PurchaseHeader."BET FN Purchase Type"::"Consigned Goods", '<+60D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPulloverEthereal(),
            CopyStr(VariantModule.CreateItemPulloverEtherealVariant1().Code, 1, 10), 80);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPulloverDrapes(),
            CopyStr(VariantModule.CreateItemPulloverDrapesVariant1().Code, 1, 10), 70);
    end;

    local procedure CreatePO_FashionistaCouture_Reorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorFashionistaCoutureAG();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemSkirtPeggNebula()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonSpringSummerInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserSamuelSmith(),
            Labels.GetVendInvNo005Tok(), Labels.GetVendShipNo005Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+20D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemSkirtPeggNebula(),
            CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant1().Code, 1, 10), 45);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemSkirtPeggNebula(),
            CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant10().Code, 1, 10), 45);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemBodyZest(),
            CopyStr(VariantModule.CreateItemBodyZestVariant1().Code, 1, 10), 30);
    end;

    local procedure CreatePO_GlamourTextile_Preorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorGlamourTextileLtd();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemTshirtShirtRift()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreatePreOrder(), SeasonModule.CreateSeasonSpringSummerInYear2027(),
            PurchaserModule.CreateSalespersonPurchaserMaximilianBahlo(),
            Labels.GetVendInvNo006Tok(), Labels.GetVendShipNo006Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+90D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemTshirtShirtRift(),
            CopyStr(VariantModule.CreateItemTshirtShirtRiftVariant1().Code, 1, 10), 100);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemTshirtShirtRift(),
            CopyStr(VariantModule.CreateItemTshirtShirtRiftVariant2().Code, 1, 10), 100);
    end;

    local procedure CreatePO_GlobalIntl_Reorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorGlobalInternationalLtd();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemJacketNoir()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonAutumnWinterInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserJoachimRichter(),
            Labels.GetVendInvNo007Tok(), Labels.GetVendShipNo007Tok(),
            PurchaseHeader."BET FN Purchase Type"::"Consigned Goods", '<+35D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemJacketNoir(),
            CopyStr(VariantModule.CreateItemJacketNoirVariant1().Code, 1, 10), 25);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemJacketNoir(),
            CopyStr(VariantModule.CreateItemJacketNoirVariant2().Code, 1, 10), 25);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemVestRadiant(),
            CopyStr(VariantModule.CreateItemVestRadiantVariant1().Code, 1, 10), 40);
    end;

    local procedure CreatePO_FashionistaAG_Preorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorFashionistaAG();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemPantQuasar()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreatePreOrder(), SeasonModule.CreateSeasonSpringSummerInYear2027(),
            PurchaserModule.CreateSalespersonPurchaserLindaMartin(),
            Labels.GetVendInvNo008Tok(), Labels.GetVendShipNo008Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+50D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPantQuasar(),
            CopyStr(VariantModule.CreateItemPantQuasarVariant1().Code, 1, 10), 55);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPantQuasar(),
            CopyStr(VariantModule.CreateItemPantQuasarVariant2().Code, 1, 10), 55);
    end;

    local procedure CreatePO_ClassyTrends_Reorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorClassyTrendsGMBH();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemHikingBootCrimson()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonAutumnWinterInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserLisaGonzalez(),
            Labels.GetVendInvNo009Tok(), Labels.GetVendShipNo009Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+40D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemHikingBootCrimson(),
            CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant1().Code, 1, 10), 20);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemHikingBootCrimson(),
            CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant2().Code, 1, 10), 20);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPumpsStellar(),
            CopyStr(VariantModule.CreateItemPumpsStellarVariant1().Code, 1, 10), 15);
    end;

    local procedure CreatePO_FashionistaStyle_Preorder()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorFashionistaStyleKG();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemBlousePeggyNebula()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreatePreOrder(), SeasonModule.CreateSeasonSpringSummerInYear2027(),
            PurchaserModule.CreateSalespersonPurchaserSamuelSmith(),
            Labels.GetVendInvNo010Tok(), Labels.GetVendShipNo010Tok(),
            PurchaseHeader."BET FN Purchase Type"::"Consigned Goods", '<+55D>');

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemBlousePeggyNebula(),
            CopyStr(VariantModule.CreateItemBlousePeggyNebulaVariant1().Code, 1, 10), 65);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemBlousePeggyNebula(),
            CopyStr(VariantModule.CreateItemBlousePeggyNebulaVariant2().Code, 1, 10), 65);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemSatinLook20Vervo(),
            CopyStr(VariantModule.CreateItemSatinLook20VervoVariant1().Code, 1, 10), 50);
    end;

    // --- Retail Shop POs (Locations 101, 102, 103) ---

    local procedure CreatePO_Leipzig_FashionEuropeIntl()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorFashionEuropeInternational();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemPantPerfectSlimQuasar()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonSpringSummerInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserMaximilianBahlo(),
            Labels.GetVendInvNo011Tok(), Labels.GetVendShipNo011Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+14D>',
            LocationModule.CreateLocationLeipzig());

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPantPerfectSlimQuasar(),
            CopyStr(VariantModule.CreateItemPantPerfectSlimQuasarVariant1().Code, 1, 10), 20);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPantPerfectSlimQuasar(),
            CopyStr(VariantModule.CreateItemPantPerfectSlimQuasarVariant2().Code, 1, 10), 15);
    end;

    local procedure CreatePO_Leipzig_StilvollMode()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorStilvollModeGmbH();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemPantCarolinePulse()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreatePreOrder(), SeasonModule.CreateSeasonAutumnWinterInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserJoachimRichter(),
            Labels.GetVendInvNo012Tok(), Labels.GetVendShipNo012Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+21D>',
            LocationModule.CreateLocationLeipzig());

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPantCarolinePulse(),
            CopyStr(VariantModule.CreateItemPantCarolinePulseVariant1().Code, 1, 10), 25);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPantCarolinePulse(),
            CopyStr(VariantModule.CreateItemPantCarolinePulseVariant2().Code, 1, 10), 20);
    end;

    local procedure CreatePO_Vienna_EleganzBoutique()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorEleganzBoutiqueGmbH();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemDressWhimsy()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonSpringSummerInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserLindaMartin(),
            Labels.GetVendInvNo013Tok(), Labels.GetVendShipNo013Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+18D>',
            LocationModule.CreateLocationVienna());

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemDressWhimsy(),
            CopyStr(VariantModule.CreateItemDressWhimsyVariant1().Code, 1, 10), 15);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemDressWhimsy(),
            CopyStr(VariantModule.CreateItemDressWhimsyVariant2().Code, 1, 10), 15);
    end;

    local procedure CreatePO_Vienna_FashionEmpire()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorFashionEmpireGmbH();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemRingDream()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreatePreOrder(), SeasonModule.CreateSeasonAutumnWinterInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserLisaGonzalez(),
            Labels.GetVendInvNo014Tok(), Labels.GetVendShipNo014Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+28D>',
            LocationModule.CreateLocationVienna());

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemRingDream(),
            CopyStr(VariantModule.CreateItemRingDreamVariant1().Code, 1, 10), 30);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemRingDream(),
            CopyStr(VariantModule.CreateItemRingDreamVariant2().Code, 1, 10), 25);
    end;

    local procedure CreatePO_Munich_FashionistaCouture()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorFashionistaCoutureAG();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemShirtMytikas()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonSpringSummerInYear2027(),
            PurchaserModule.CreateSalespersonPurchaserSamuelSmith(),
            Labels.GetVendInvNo015Tok(), Labels.GetVendShipNo015Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+10D>',
            LocationModule.CreateLocationMunich());

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemShirtMytikas(),
            CopyStr(VariantModule.CreateItemShirtMytikasVariant1().Code, 1, 10), 18);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemShirtMytikas(),
            CopyStr(VariantModule.CreateItemShirtMytikasVariant2().Code, 1, 10), 18);
    end;

    local procedure CreatePO_Munich_GlamourTextile()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorGlamourTextileLtd();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemMensSuitFlintZephyr()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreatePreOrder(), SeasonModule.CreateSeasonAutumnWinterInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserMaximilianBahlo(),
            Labels.GetVendInvNo016Tok(), Labels.GetVendShipNo016Tok(),
            PurchaseHeader."BET FN Purchase Type"::Default, '<+25D>',
            LocationModule.CreateLocationMunich());

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemMensSuitFlintZephyr(),
            CopyStr(VariantModule.CreateItemMensSuitFlintZephyrVariant1().Code, 1, 10), 12);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemMensSuitFlintZephyr(),
            CopyStr(VariantModule.CreateItemMensSuitFlintZephyrVariant2().Code, 1, 10), 12);
    end;

    // --- Central Warehouse Bin Managed (Location 03) ---

    local procedure CreatePO_CentralWH03_EleganceAGSpA()
    var
        PurchaseHeader: Record "Purchase Header";
        VendorNo: Code[20];
    begin
        VendorNo := VendorModule.CreateVendorEleganceAGSpA();
        if ExistsPurchOrderForScenario(VendorNo, FashionItem.CreateItemPulloverDrapes()) then
            exit;

        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeModule.CreateReorder(), SeasonModule.CreateSeasonSpringSummerInYear2026(),
            PurchaserModule.CreateSalespersonPurchaserMaximilianBahlo(),
            Labels.GetVendInvNo017Tok(), Labels.GetVendShipNo017Tok(),
            PurchaseHeader."BET FN Purchase Type"::"Consigned Goods", '<+20D>',
            LocationModule.CreateLocationCentralWarehouseBinManaged());

        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPulloverDrapes(),
            CopyStr(VariantModule.CreateItemPulloverDrapesVariant1().Code, 1, 10), 30);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemPulloverDrapes(),
            CopyStr(VariantModule.CreateItemPulloverDrapesVariant2().Code, 1, 10), 25);
        CreatePurchaseLine(PurchaseHeader, FashionItem.CreateItemVestRadiant(),
            CopyStr(VariantModule.CreateItemVestRadiantVariant1().Code, 1, 10), 20);
    end;

    // TODO: Replace Option with Enum once "Purchase Header"."BET FN Purchase Type" is migrated to Enum in the main app (LC0088)
#pragma warning disable LC0088
    local procedure CreatePurchaseOrderHeader(VendorNo: Code[20]; OrderTypeCode: Code[10]; SeasonCode: Code[10];
        PurchaserCode: Code[20]; VendorInvoiceNo: Code[35]; VendorShipmentNo: Code[35];
        PurchaseType: Option Default,"Consigned Goods"; ExpectedReceiptDateFormula: Text) PurchaseHeader: Record "Purchase Header"
#pragma warning restore LC0088
    begin
        PurchaseHeader := CreatePurchaseOrderHeader(VendorNo, OrderTypeCode, SeasonCode, PurchaserCode, VendorInvoiceNo, VendorShipmentNo,
            PurchaseType, ExpectedReceiptDateFormula, LocationModule.CreateLocationCentralWarehouseWholesale());
    end;

    // TODO: Replace Option with Enum once "Purchase Header"."BET FN Purchase Type" is migrated to Enum in the main app (LC0088)
#pragma warning disable LC0088
    local procedure CreatePurchaseOrderHeader(VendorNo: Code[20]; OrderTypeCode: Code[10]; SeasonCode: Code[10];
        PurchaserCode: Code[20]; VendorInvoiceNo: Code[35]; VendorShipmentNo: Code[35];
        PurchaseType: Option Default,"Consigned Goods"; ExpectedReceiptDateFormula: Text; LocationCode: Code[10]) PurchaseHeader: Record "Purchase Header"
#pragma warning restore LC0088
    var
        BETFNOrderType: Record "BET FN Order Type";
        DateFormula: DateFormula;
    begin
        Evaluate(DateFormula, ExpectedReceiptDateFormula);

        if PurchaseType = PurchaseType::"Consigned Goods" then
            EnsureConsignmentVendorSetup(VendorNo);

        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
        PurchaseHeader.Insert(true);
        PurchaseHeader.Validate("Buy-from Vendor No.", VendorNo);
        PurchaseHeader.Modify(true);

        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Purchase);
        BETFNOrderType.SetRange(Code, OrderTypeCode);
        BETFNOrderType.SetLoadFields("Code");
        if BETFNOrderType.FindFirst() then
            PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;

        PurchaseHeader."BET FN Order Season" := SeasonCode;
        PurchaseHeader."BET FN Purchase Type" := PurchaseType;
        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Purchaser Code", PurchaserCode);
        PurchaseHeader.Validate("Vendor Invoice No.", VendorInvoiceNo);
        PurchaseHeader.Validate("Vendor Shipment No.", VendorShipmentNo);
        PurchaseHeader.Validate("Expected Receipt Date", CalcDate(DateFormula, WorkDate()));
        PurchaseHeader.Modify(true);
    end;

    local procedure EnsureConsignmentVendorSetup(VendorNo: Code[20])
    var
        Vendor: Record Vendor;
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        ExistingCondition: Record "BET FN Vendor Consgt Condition";
        ConditionRecordRef: RecordRef;
    begin
        if not Vendor.Get(VendorNo) then
            exit;

        if Vendor."BET FN Retail Consignment Type" = Vendor."BET FN Retail Consignment Type"::" " then begin
            Vendor."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)";
            Vendor.Modify(false);
        end;

        ExistingCondition.SetRange("Vendor No.", VendorNo);
        ExistingCondition.SetFilter("Starting Date", '<=%1|%2', WorkDate(), 0D);
        ExistingCondition.SetFilter("Ending Date", '>=%1|%2', WorkDate(), 0D);
        if not ExistingCondition.IsEmpty() then
            exit;

        BETFNVendorConsgtCondition.Init();
        BETFNVendorConsgtCondition.Validate("Vendor No.", VendorNo);
        ConditionRecordRef.GetTable(BETFNVendorConsgtCondition);
        BETFNVendorConsgtCondition.Validate("Line No.", LibraryUtility.GetNewLineNo(ConditionRecordRef, BETFNVendorConsgtCondition.FieldNo("Line No.")));
        BETFNVendorConsgtCondition.Validate("Starting Date", WorkDate());
        BETFNVendorConsgtCondition.Validate("Ending Date", CalcDate('<+CW>', WorkDate()));
        BETFNVendorConsgtCondition.Validate("Margin  %", 0.3);
        BETFNVendorConsgtCondition.Insert(true);
    end;

    local procedure CreatePurchaseLine(PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20]; VariantCode: Code[10]; Qty: Decimal)
    var
        PurchaseLine: Record "Purchase Line";
        TempPurchaseLine: Record "Purchase Line" temporary;
        RecordRef: RecordRef;
    begin
        PurchaseLine.Init();
        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
        PurchaseLine."Document No." := PurchaseHeader."No.";
        RecordRef.GetTable(PurchaseLine);
        PurchaseLine."Line No." := LibraryUtility.GetNewLineNo(RecordRef, PurchaseLine.FieldNo("Line No."));
        PurchaseLine.InitHeaderDefaults(PurchaseHeader, TempPurchaseLine);
        PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
        PurchaseLine.Validate("No.", ItemNo);
        PurchaseLine.Validate("Variant Code", VariantCode);
        PurchaseLine.Validate(Quantity, Qty);
        PurchaseLine.Insert(true);
    end;

    local procedure ExistsPurchOrderForScenario(VendorNo: Code[20]; ItemNo: Code[20]): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.SetRange("Buy-from Vendor No.", VendorNo);
        PurchaseHeader.SetLoadFields("No.");
        if not PurchaseHeader.FindSet() then
            exit(false);

        repeat
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
            PurchaseLine.SetRange("No.", ItemNo);
            if not PurchaseLine.IsEmpty() then
                exit(true);
            PurchaseLine.Reset();
        until PurchaseHeader.Next() = 0;

        exit(false);
    end;
}
