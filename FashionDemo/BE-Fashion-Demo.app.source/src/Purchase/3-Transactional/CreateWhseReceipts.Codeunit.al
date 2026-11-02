namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Setup;

codeunit 5399167 "Create Whse Receipts"
{
    Access = Internal;
    Permissions =
        tabledata "Warehouse Employee" = ri,
        tabledata "Warehouse Receipt Header" = rim,
        tabledata "Warehouse Receipt Line" = i;

    var
        VendorModule: Codeunit "Create Vendor";
        LocationModule: Codeunit "Create Fashion Location";
        FashionItem: Codeunit "Create Fashion Item";
        VariantModule: Codeunit "Create Item Variant";
        ContainerModule: Codeunit "Create Container Types";
        TransportModule: Codeunit "Create Transport Mthds";
        EntryExitModule: Codeunit "Create Entry/Exit Paths";
        Labels: Codeunit "PurchOrder WhseRcpt Labels";

    trigger OnRun()
    begin
        EnsureWarehouseEmployee(LocationModule.CreateLocationCentralWarehouseWholesale());
        EnsureWarehouseEmployee(LocationModule.CreateLocationFloatingGoodsCentralWarehouse());
        EnsureWarehouseEmployee(LocationModule.CreateLocationCentralWarehouseBinManaged());
        EnsureWarehouseEmployee(LocationModule.CreateLocationLeipzig());
        EnsureWarehouseEmployee(LocationModule.CreateLocationVienna());
        EnsureWarehouseEmployee(LocationModule.CreateLocationMunich());

        // 5 Open Warehouse Receipts
        CreateWhseReceipt_01_Open();
        CreateWhseReceipt_02_Open();
        CreateWhseReceipt_03_Open();
        CreateWhseReceipt_04_Open();
        CreateWhseReceipt_05_Open();

        // 5 Released Warehouse Receipts
        CreateWhseReceipt_06_Released();
        CreateWhseReceipt_07_Released();
        CreateWhseReceipt_08_Released();
        CreateWhseReceipt_09_Released();
        CreateWhseReceipt_10_Released();

        // 6 Warehouse Receipts for Retail Shop Locations (2 per location)
        CreateWhseReceipt_11_Leipzig_Open();
        CreateWhseReceipt_12_Leipzig_Open();
        CreateWhseReceipt_13_Vienna_Open();
        CreateWhseReceipt_14_Vienna_Open();
        CreateWhseReceipt_15_Munich_Open();
        CreateWhseReceipt_16_Munich_Open();

        // 1 Warehouse Receipt for Central Warehouse Bin Managed (Location 03)
        CreateWhseReceipt_17_CentralWH03_Open();
    end;

    local procedure CreateWhseReceipt_01_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationCentralWarehouseWholesale();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorFashionEuropeInternational(),
            Labels.GetVendInvNo001Tok(),
            CalcDate('<+30D>', WorkDate()),
            TransportModule.CreateSeaTransportMethod(), EntryExitModule.CreateShanghaiEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo001Tok(), ContainerModule.CreateContainerType20FT(),
            Labels.GetContNo001Tok(), 150, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            28.5, 4500, Labels.GetCustomsRegNo001Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPantsSlimRift(),
            CopyStr(VariantModule.CreateItemPantsSlimRiftVariant100().Code, 1, 10), 50);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPantsSlimRift(),
            CopyStr(VariantModule.CreateItemPantsSlimRiftVariant101().Code, 1, 10), 40);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemSkirtSapporoCrest(),
            CopyStr(VariantModule.CreateItemSkirtSapporoCrestVariant100().Code, 1, 10), 30);
    end;

    local procedure CreateWhseReceipt_02_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationFloatingGoodsCentralWarehouse();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorStilvollModeGmbH(),
            Labels.GetVendInvNo002Tok(),
            CalcDate('<+45D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateHamburgEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo002Tok(), ContainerModule.CreateContainerTypeLCL(),
            Labels.GetContNo002Tok(), 85, Enum::"BET FN Whse Rcpt Type of Shpt."::Palette,
            12.3, 2100, Labels.GetCustomsRegNo002Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemSkirtAlinaMirage(),
            CopyStr(VariantModule.CreateItemSkirtAlinaMirageVariant1().Code, 1, 10), 60);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemSkirtAlinaMirage(),
            CopyStr(VariantModule.CreateItemSkirtAlinaMirageVariant10().Code, 1, 10), 45);
    end;

    local procedure CreateWhseReceipt_03_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationCentralWarehouseWholesale();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorEleganzBoutiqueGmbH(),
            Labels.GetVendInvNo003Tok(),
            CalcDate('<+25D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateAntwerpEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo003Tok(), ContainerModule.CreateContainerType40FT(),
            Labels.GetContNo003Tok(), 220, Enum::"BET FN Whse Rcpt Type of Shpt."::Palette,
            55.8, 8200, Labels.GetCustomsRegNo003Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemBlousePeruVerve(),
            CopyStr(VariantModule.CreateItemBlousePeruVerveVariant1().Code, 1, 10), 35);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemBlousePeruVerve(),
            CopyStr(VariantModule.CreateItemBlousePeruVerveVariant2().Code, 1, 10), 35);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemJeggingsSlimFitEnigma(),
            CopyStr(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant1().Code, 1, 10), 25);
    end;

    local procedure CreateWhseReceipt_04_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationFloatingGoodsCentralWarehouse();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorFashionEmpireGmbH(),
            Labels.GetVendInvNo004Tok(),
            CalcDate('<+60D>', WorkDate()),
            TransportModule.CreateSeaTransportMethod(), EntryExitModule.CreateHongKongEntryExitPoint(), EntryExitModule.CreateRotterdamEntryExitPoint(),
            Labels.GetBolNo004Tok(), ContainerModule.CreateContainerType40HC(),
            Labels.GetContNo004Tok(), 310, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            67.2, 12500, Labels.GetCustomsRegNo004Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPulloverEthereal(),
            CopyStr(VariantModule.CreateItemPulloverEtherealVariant1().Code, 1, 10), 80);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPulloverDrapes(),
            CopyStr(VariantModule.CreateItemPulloverDrapesVariant1().Code, 1, 10), 70);
    end;

    local procedure CreateWhseReceipt_05_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationCentralWarehouseWholesale();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorFashionistaCoutureAG(),
            Labels.GetVendInvNo005Tok(),
            CalcDate('<+20D>', WorkDate()),
            TransportModule.CreateAirTransportMethod(), EntryExitModule.CreateFrankfurtAmMainEntryExitPoint(), EntryExitModule.CreateFrankfurtAmMainEntryExitPoint(),
            Labels.GetBolNo005Tok(), ContainerModule.CreateContainerTypeReefer(),
            Labels.GetContNo005Tok(), 45, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            8.1, 1350, Labels.GetCustomsRegNo005Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemSkirtPeggNebula(),
            CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant1().Code, 1, 10), 45);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemSkirtPeggNebula(),
            CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant10().Code, 1, 10), 45);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemBodyZest(),
            CopyStr(VariantModule.CreateItemBodyZestVariant1().Code, 1, 10), 30);
    end;

    local procedure CreateWhseReceipt_06_Released()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationCentralWarehouseWholesale();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorGlamourTextileLtd(),
            Labels.GetVendInvNo006Tok(),
            CalcDate('<+35D>', WorkDate()),
            TransportModule.CreateSeaTransportMethod(), EntryExitModule.CreateChittagongEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo006Tok(), ContainerModule.CreateContainerType20FT(),
            Labels.GetContNo006Tok(), 180, Enum::"BET FN Whse Rcpt Type of Shpt."::Palette,
            32.7, 5800, Labels.GetCustomsRegNo006Tok(), true);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemTshirtShirtRift(),
            CopyStr(VariantModule.CreateItemTshirtShirtRiftVariant1().Code, 1, 10), 100);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemTshirtShirtRift(),
            CopyStr(VariantModule.CreateItemTshirtShirtRiftVariant2().Code, 1, 10), 100);
    end;

    local procedure CreateWhseReceipt_07_Released()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationFloatingGoodsCentralWarehouse();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorGlobalInternationalLtd(),
            Labels.GetVendInvNo007Tok(),
            CalcDate('<+40D>', WorkDate()),
            TransportModule.CreateSeaAirTransportMethod(), EntryExitModule.CreateChennaiEntryExitPoint(), EntryExitModule.CreateRotterdamEntryExitPoint(),
            Labels.GetBolNo007Tok(), ContainerModule.CreateContainerType40FT(),
            Labels.GetContNo007Tok(), 260, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            58.4, 9700, Labels.GetCustomsRegNo007Tok(), true);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemJacketNoir(),
            CopyStr(VariantModule.CreateItemJacketNoirVariant1().Code, 1, 10), 25);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemJacketNoir(),
            CopyStr(VariantModule.CreateItemJacketNoirVariant2().Code, 1, 10), 25);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemVestRadiant(),
            CopyStr(VariantModule.CreateItemVestRadiantVariant1().Code, 1, 10), 40);
    end;

    local procedure CreateWhseReceipt_08_Released()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationCentralWarehouseWholesale();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorFashionistaAG(),
            Labels.GetVendInvNo008Tok(),
            CalcDate('<+50D>', WorkDate()),
            TransportModule.CreateSeaTransportMethod(), EntryExitModule.CreateNingboEntryExitPoint(), EntryExitModule.CreateBremerhavenEntryExitPoint(),
            Labels.GetBolNo008Tok(), ContainerModule.CreateContainerType40HC(),
            Labels.GetContNo008Tok(), 290, Enum::"BET FN Whse Rcpt Type of Shpt."::Palette,
            64.1, 11200, Labels.GetCustomsRegNo008Tok(), true);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPantQuasar(),
            CopyStr(VariantModule.CreateItemPantQuasarVariant1().Code, 1, 10), 55);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPantQuasar(),
            CopyStr(VariantModule.CreateItemPantQuasarVariant2().Code, 1, 10), 55);
    end;

    local procedure CreateWhseReceipt_09_Released()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationFloatingGoodsCentralWarehouse();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorClassyTrendsGMBH(),
            Labels.GetVendInvNo009Tok(),
            CalcDate('<+55D>', WorkDate()),
            TransportModule.CreateSeaTransportMethod(), EntryExitModule.CreateShanghaiEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo009Tok(), ContainerModule.CreateContainerType20FT(),
            Labels.GetContNo009Tok(), 170, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            30.9, 5200, Labels.GetCustomsRegNo009Tok(), true);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemHikingBootCrimson(),
            CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant1().Code, 1, 10), 20);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemHikingBootCrimson(),
            CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant2().Code, 1, 10), 20);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPumpsStellar(),
            CopyStr(VariantModule.CreateItemPumpsStellarVariant1().Code, 1, 10), 15);
    end;

    local procedure CreateWhseReceipt_10_Released()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationCentralWarehouseWholesale();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorFashionistaStyleKG(),
            Labels.GetVendInvNo010Tok(),
            CalcDate('<+22D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateAntwerpEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo010Tok(), ContainerModule.CreateContainerTypeLCL(),
            Labels.GetContNo010Tok(), 95, Enum::"BET FN Whse Rcpt Type of Shpt."::Palette,
            15.6, 2800, Labels.GetCustomsRegNo010Tok(), true);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemBlousePeggyNebula(),
            CopyStr(VariantModule.CreateItemBlousePeggyNebulaVariant1().Code, 1, 10), 65);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemBlousePeggyNebula(),
            CopyStr(VariantModule.CreateItemBlousePeggyNebulaVariant2().Code, 1, 10), 65);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemSatinLook20Vervo(),
            CopyStr(VariantModule.CreateItemSatinLook20VervoVariant1().Code, 1, 10), 50);
    end;

    // --- Retail Shop WHRcpts (Locations 101, 102, 103) ---

    local procedure CreateWhseReceipt_11_Leipzig_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationLeipzig();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorFashionEuropeInternational(),
            Labels.GetVendInvNo011Tok(),
            CalcDate('<+14D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateHamburgEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo011Tok(), ContainerModule.CreateContainerTypeLCL(),
            Labels.GetContNo011Tok(), 35, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            5.2, 850, Labels.GetCustomsRegNo011Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPantPerfectSlimQuasar(),
            CopyStr(VariantModule.CreateItemPantPerfectSlimQuasarVariant1().Code, 1, 10), 20);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPantPerfectSlimQuasar(),
            CopyStr(VariantModule.CreateItemPantPerfectSlimQuasarVariant2().Code, 1, 10), 15);
    end;

    local procedure CreateWhseReceipt_12_Leipzig_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationLeipzig();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorStilvollModeGmbH(),
            Labels.GetVendInvNo012Tok(),
            CalcDate('<+21D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateHamburgEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo012Tok(), ContainerModule.CreateContainerTypeLCL(),
            Labels.GetContNo012Tok(), 45, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            6.8, 1100, Labels.GetCustomsRegNo012Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPantCarolinePulse(),
            CopyStr(VariantModule.CreateItemPantCarolinePulseVariant1().Code, 1, 10), 25);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPantCarolinePulse(),
            CopyStr(VariantModule.CreateItemPantCarolinePulseVariant2().Code, 1, 10), 20);
    end;

    local procedure CreateWhseReceipt_13_Vienna_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationVienna();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorEleganzBoutiqueGmbH(),
            Labels.GetVendInvNo013Tok(),
            CalcDate('<+18D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateAntwerpEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo013Tok(), ContainerModule.CreateContainerTypeLCL(),
            Labels.GetContNo013Tok(), 30, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            4.5, 720, Labels.GetCustomsRegNo013Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemDressWhimsy(),
            CopyStr(VariantModule.CreateItemDressWhimsyVariant1().Code, 1, 10), 15);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemDressWhimsy(),
            CopyStr(VariantModule.CreateItemDressWhimsyVariant2().Code, 1, 10), 15);
    end;

    local procedure CreateWhseReceipt_14_Vienna_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationVienna();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorFashionEmpireGmbH(),
            Labels.GetVendInvNo014Tok(),
            CalcDate('<+28D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateAntwerpEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo014Tok(), ContainerModule.CreateContainerTypeLCL(),
            Labels.GetContNo014Tok(), 55, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            8.3, 1400, Labels.GetCustomsRegNo014Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemRingDream(),
            CopyStr(VariantModule.CreateItemRingDreamVariant1().Code, 1, 10), 30);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemRingDream(),
            CopyStr(VariantModule.CreateItemRingDreamVariant2().Code, 1, 10), 25);
    end;

    local procedure CreateWhseReceipt_15_Munich_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationMunich();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorFashionistaCoutureAG(),
            Labels.GetVendInvNo015Tok(),
            CalcDate('<+10D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateFrankfurtAmMainEntryExitPoint(), EntryExitModule.CreateFrankfurtAmMainEntryExitPoint(),
            Labels.GetBolNo015Tok(), ContainerModule.CreateContainerTypeLCL(),
            Labels.GetContNo015Tok(), 36, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            5.4, 900, Labels.GetCustomsRegNo015Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemShirtMytikas(),
            CopyStr(VariantModule.CreateItemShirtMytikasVariant1().Code, 1, 10), 18);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemShirtMytikas(),
            CopyStr(VariantModule.CreateItemShirtMytikasVariant2().Code, 1, 10), 18);
    end;

    local procedure CreateWhseReceipt_16_Munich_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationMunich();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorGlamourTextileLtd(),
            Labels.GetVendInvNo016Tok(),
            CalcDate('<+25D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateFrankfurtAmMainEntryExitPoint(), EntryExitModule.CreateFrankfurtAmMainEntryExitPoint(),
            Labels.GetBolNo016Tok(), ContainerModule.CreateContainerTypeLCL(),
            Labels.GetContNo016Tok(), 24, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            3.6, 600, Labels.GetCustomsRegNo016Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemMensSuitFlintZephyr(),
            CopyStr(VariantModule.CreateItemMensSuitFlintZephyrVariant1().Code, 1, 10), 12);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemMensSuitFlintZephyr(),
            CopyStr(VariantModule.CreateItemMensSuitFlintZephyrVariant2().Code, 1, 10), 12);
    end;

    // --- Central Warehouse Bin Managed (Location 03) ---

    local procedure CreateWhseReceipt_17_CentralWH03_Open()
    var
        WhseReceiptNo: Code[20];
        LocationCode: Code[10];
        LineNo: Integer;
    begin
        LocationCode := LocationModule.CreateLocationCentralWarehouseBinManaged();
        WhseReceiptNo := InsertWhseReceipt(
            LocationCode,
            VendorModule.CreateVendorEleganceAGSpA(),
            Labels.GetVendInvNo017Tok(),
            CalcDate('<+20D>', WorkDate()),
            TransportModule.CreateTruckTransportMethod(), EntryExitModule.CreateAntwerpEntryExitPoint(), EntryExitModule.CreateHamburgEntryExitPoint(),
            Labels.GetBolNo017Tok(), ContainerModule.CreateContainerType40FT(),
            Labels.GetContNo017Tok(), 75, Enum::"BET FN Whse Rcpt Type of Shpt."::Package,
            18.4, 3200, Labels.GetCustomsRegNo017Tok(), false);

        if WhseReceiptNo = '' then
            exit;

        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPulloverDrapes(),
            CopyStr(VariantModule.CreateItemPulloverDrapesVariant1().Code, 1, 10), 30);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemPulloverDrapes(),
            CopyStr(VariantModule.CreateItemPulloverDrapesVariant2().Code, 1, 10), 25);
        InsertWhseReceiptLine(WhseReceiptNo, LineNo, LocationCode, FashionItem.CreateItemVestRadiant(),
            CopyStr(VariantModule.CreateItemVestRadiantVariant1().Code, 1, 10), 20);
    end;

    local procedure InsertWhseReceipt(
        LocationCode: Code[10]; VendorNo: Code[20];
        VendorInvoiceNo: Code[35];
        ExpectedReceiptDate: Date;
        TransportMethodCode: Code[10]; PortOfDepartureCode: Code[10]; PortOfArrivalCode: Code[10];
        BillOfLadingNo: Code[50]; ContainerTypeCode: Code[20];
        ContainerNo: Code[20]; NoOfBoxes: Decimal; TypeOfShipment: Enum "BET FN Whse Rcpt Type of Shpt.";
        Volume: Decimal; Weight: Decimal; CustomsRegNo: Text[30];
        Released: Boolean): Code[20]
    var
        WhseReceiptHdr: Record "Warehouse Receipt Header";
    begin
        if WhseReceiptExistsForVendor(VendorNo, LocationCode) then
            exit('');

        WhseReceiptHdr.Init();
        WhseReceiptHdr."Location Code" := LocationCode;
        WhseReceiptHdr.Insert(true);

        // Vendor info
        WhseReceiptHdr."BET FN Vendor No" := VendorNo;
        WhseReceiptHdr."BET FN Vendor Invoice No" := VendorInvoiceNo;

        // Expected Receipt Date
        WhseReceiptHdr."BET FN Expected Receipt Date" := ExpectedReceiptDate;

        // Transport info
        WhseReceiptHdr."BET FN Transport Method" := TransportMethodCode;
        WhseReceiptHdr."BET FN Port Of Departure" := PortOfDepartureCode;
        WhseReceiptHdr."BET FN Port Of Arrival" := PortOfArrivalCode;
        WhseReceiptHdr."BET FN Bill of Lading No." := BillOfLadingNo;

        // Container info
        WhseReceiptHdr."BET FN Container Type 2" := ContainerTypeCode;
        WhseReceiptHdr."BET FN Container No" := ContainerNo;
        WhseReceiptHdr."BET FN No Of Boxes" := NoOfBoxes;
        WhseReceiptHdr."BET FN Type Of Shipment" := TypeOfShipment;

        // Volume & Weight
        WhseReceiptHdr."BET FN Unit Volume" := Volume;
        WhseReceiptHdr."BET FN Weight" := Weight;

        // Customs
        WhseReceiptHdr."BET FN Customers Regn No" := CustomsRegNo;

        // Sorting Method (Item = 1, Document = 2)
        WhseReceiptHdr."Sorting Method" := WhseReceiptHdr."Sorting Method"::Item;

        if Released then
            WhseReceiptHdr."Document Status" := 1; // Released

        WhseReceiptHdr.Modify(true);

        exit(WhseReceiptHdr."No.");
    end;

    local procedure InsertWhseReceiptLine(WhseReceiptNo: Code[20]; var LineNo: Integer; LocationCode: Code[10]; ItemNo: Code[20]; VariantCode: Code[10]; Qty: Decimal)
    var
        WhseReceiptLine: Record "Warehouse Receipt Line";
    begin
        LineNo += 10000;
        WhseReceiptLine.Init();
        WhseReceiptLine."No." := WhseReceiptNo;
        WhseReceiptLine."Line No." := LineNo;
        WhseReceiptLine."Location Code" := LocationCode;
        WhseReceiptLine.Validate("Item No.", ItemNo);
        WhseReceiptLine.Validate("Variant Code", VariantCode);
        WhseReceiptLine.Validate(Quantity, Qty);
        WhseReceiptLine.Insert(true);
    end;

    local procedure WhseReceiptExistsForVendor(VendorNo: Code[20]; LocationCode: Code[10]): Boolean
    var
        WhseReceiptHdr: Record "Warehouse Receipt Header";
    begin
        WhseReceiptHdr.SetRange("Location Code", LocationCode);
        WhseReceiptHdr.SetRange("BET FN Vendor No", VendorNo);
        exit(not WhseReceiptHdr.IsEmpty());
    end;

    local procedure EnsureWarehouseEmployee(LocationCode: Code[10])
    var
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if WarehouseEmployee.Get(UserId(), LocationCode) then
            exit;

        WarehouseEmployee.Init();
        WarehouseEmployee."User ID" := CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID"));
        WarehouseEmployee."Location Code" := LocationCode;
        WarehouseEmployee.Insert(true);
    end;
}
