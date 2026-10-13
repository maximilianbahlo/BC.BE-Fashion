namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Finance;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Purchases.Vendor;

codeunit 5594486 "Create Vendor"
{
    Access = Internal;
    Permissions = tabledata Vendor = rim;

    var
        DemoDataSetup: Record "Fashion Demo Data Setup";
        VendorGlobal: Record Vendor;
        InventoryLabelMgmt: Codeunit "Inventory General Label Mgmt";
        ContactLabels: Codeunit "Contact Labels";
        VendorNameLabels: Codeunit "Vendor Name Labels";
        AddressLabels: Codeunit "All Address Labels";
        VendorNoLabels: Codeunit "Vendor No/Colour Labels";
        VendorCommonLabels: Codeunit "Vendor Common Labels";
        CreateShipmentMethod: Codeunit "Create Shipment Method";
        ShipmentModule: Codeunit "Create Shipment Method";
        CurrencyModule: Codeunit "Create Curr. Exch. Rate";
        CountryRegionModule: Codeunit "Country/Region";
        LocationModule: Codeunit "Create Fashion Location";
        SalesPnPurchaserModule: Codeunit "Create Sales Pn/Purch";
        Counter: Integer;
        PreviousCurrencyCode: Code[10];


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        // CreateVendors
        // Germany - Leipzig
        CreateVendorStilvollModeGmbH();
        CreateVendorGlanzUndGlamourAG();
        CreateVendorModehausMllerKG();
        CreateVendorSchickSchnGmbH();
        CreateVendorFashionistaAG();
        CreateVendorHereihaTextilGmbH();
        CreateVendorFashionistasHavenKG();
        CreateVendorModehausZuberGmbH();
        CreateVendorFashionistasParadiseAG();

        // Germany - Chemnitz
        CreateVendorEleganzBoutiqueGmbH();
        CreateVendorTrendsetterKG();
        CreateVendorModekenigAG();
        CreateVendorFashionQueenGmbH();
        CreateVendorStilvollCoutureAG();
        CreateVendorModehausZwlferGmbH();
        CreateVendorFashionistasStyleAG();

        // Germany - Erfurt
        CreateVendorFashionEmpireGmbH();
        CreateVendorModeguruAG();
        CreateVendorFashionistaBoutiqueKG();

        // Germany - Munich
        CreateVendorFashionistaCoutureAG();
        CreateVendorModehausBeckerKG();
        CreateVendorFashionistaCollectionGmbH();
        CreateVendorModehausBraunAG();
        CreateVendorFashionistaStyleKG();
        CreateVendorHarmonySA();

        // Germany - Essen
        CreateVendorModehausSchneiderGmbH();
        CreateVendorFashionistaTrendsAG();
        CreateVendorModehausFischerKG();
        CreateVendorModehausWeberAG();

        // Germany - Hamburg
        CreateVendorFashionistaZoneKG();
        CreateVendorModehausZimmermannGmbH();
        CreateVendorModehausZieglerKG();

        // Germany - Cologne
        CreateVendorModehausZinkGmbH();
        CreateVendorFashionistasEmporiumAG();
        CreateVendorModehausZornAG();

        // Germany - Berlin
        CreateVendorEPIC();
        CreateVendorFashionEmpireKG();
        CreateVendorOUTDOOR();
        CreateVendorHempelSportschuheGmbH();

        // Germany - Sindelfingen
        CreateVendorTrendSportschuheGmbH();
        CreateVendorHerrenhemdGmbHCoKG();

        // EU
        CreateVendorStyleImportExport();
        CreateVendorFashionEuropeInternational();
        CreateVendorStyleSocksDOO();
        CreateVendorAlpinesSPA();
        CreateVendorIceBearGmbH();
        CreateVendorFashionTextileAG();
        CreateVendorChicCoutureSpA();

        // International
        CreateVendorKlassyBM();
        CreateVendorGlamourTextileLtd();
        CreateVendorGlobalInternationalLtd();
        CreateVendorChicTextilesLtd();
        CreateVendorFashionFocusGroup();
        CreateVendorChicCreationsLtd();
        CreateVendorStyleEssenceCoLtd();
        CreateVendorEliteApparelExchangeLtd();
        CreateVendorPhoenixCouture();
        CreateVendorFashionLeatherProducts();
        CreateVendorDashingTextileCoLtd();
        CreateVendorHauteHassan();
        CreateVendorEleganceGMBHPakistan();
        CreateVendorFashionCraftCoLtd();
        CreateVendorChicGlam();
        CreateVendorMaxTrendCo();
        CreateVendorFashionJetDistributionConcept();
        CreateVendorClassyTrendsGMBH();
        AddVendorTypes();
        AddUseVendorColours();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // Germany - Leipzig Extended
        CreateVendorModehausZwickKG();

        // Germany - Chemnitz Extended
        CreateVendorFashionistasPlaceGmbH();
        CreateVendorModehausZwirnerAG();
        CreateVendorFashionistasSelectionKG();

        // Germany - Erfurt Extended
        CreateVendorModehausSchmidtKG();
        CreateVendorModehausWagnerGmbH();

        // Germany - Munich Extended
        CreateVendorFashionistaWorldGmbH();

        // Germany - Hamburg Extended
        CreateVendorFashionistasClosetAG();
        CreateVendorFashionistasCollectionGmbH();

        // Germany - Cologne Extended
        CreateVendorModehausZollerKG();
        CreateVendorFashionistasGalleryGmbH();

        // Germany - Berlin Extended
        CreateVendorEleganzBoutiqueAG();
        CreateVendorFashionQueenKG();
        CreateVendorHerrenausstattungKG();
        CreateVendorAccessoireKG();
        CreateVendorTRENDY();
        CreateVendorModeAgenturKnig();

        // Intercompany Extended
        CreateVendorFashionAG();
        CreateVendorFashionGmbH();

        // EU Extended
        CreateVendorFashionTrendsGmbH();
        CreateVendorChicGMBH();
        CreateVendorEleganceDOO();
        CreateVendorEleganceGMBH();
        CreateVendorEleganceAGSpA();
        CreateVendorVogueAG();

        // International Extended
        CreateVendorEliteElegance();
        CreateVendorZaneZephyr();
        CreateVendorOpulent();
        CreateVendorElegantThreadsCo();
        CreateVendorDazzlingDermaDesigns();
        CreateVendorVogueVisions();
        CreateVendorTrendyThreads();
        CreateVendorStyleSculptExports();
        CreateVendorBelleLady();
    end;

    //Germany-Leipzig Vendors
    procedure CreateVendorStilvollModeGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70001Tok(), VendorNameLabels.GetStilvollModeGmbHLbl(), AddressLabels.GetAddressBachstrasse21Tok(), AddressLabels.GetPostCode04109Tok(), AddressLabels.GetCityLeipzigLbl(), '', ContactLabels.GetSophieMüllerLbl(), '', CountryRegionModule.CreateGermany(), VendorCommonLabels.GetVATRegNoDE999999999Tok(), '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodDeliveredDutyPaid(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), VendorCommonLabels.GetEDIPartnerCode001Tok());
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorGlanzUndGlamourAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70002Tok(), VendorNameLabels.GetGlanzUndGlamourAGLbl(), AddressLabels.GetAddressKarlLiebknechtStrasse141Tok(), AddressLabels.GetPostCode04275Tok(), AddressLabels.GetCityLeipzigLbl(), '', ContactLabels.GetLauraSchneiderLbl(), '', CountryRegionModule.CreateGermany(), VendorCommonLabels.GetVATRegNoDE999999999Tok(), '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), ShipmentModule.CreateShipmentMethodDeliveredDutyPaid(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausMllerKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70003Tok(), VendorNameLabels.GetModehausMllerKGLbl(), AddressLabels.GetAddressGeorgSchwarzStrasse140Tok(), AddressLabels.GetPostCode04179Tok(), AddressLabels.GetCityLeipzigLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorSchickSchnGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70005Tok(), VendorNameLabels.GetSchickSchnGmbHLbl(), AddressLabels.GetAddressGeorgSchumannStrasse150Tok(), AddressLabels.GetPostCode04159Tok(), AddressLabels.GetCityLeipzigLbl(), '', ContactLabels.GetVanessaKleinLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistaAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70007Tok(), VendorNameLabels.GetFashionistaAGLbl(), AddressLabels.GetAddressAugustBebelStrasseTok(), AddressLabels.GetPostCode04275Tok(), AddressLabels.GetCityLeipzigLbl(), '', ContactLabels.GetSimoneGärtnerLbl(), '', CountryRegionModule.CreateGermany(), VendorCommonLabels.GetVATRegNoDE999999999Tok(), '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), CreateShipmentMethod.CreateWarehouseShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), VendorCommonLabels.GetEDIPartnerCodeBEDAVTok());
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorHereihaTextilGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70301Tok(), VendorNameLabels.GetHereihaTextilGmbHLbl(), AddressLabels.GetAddressKurtEisnerStrasseTok(), AddressLabels.GetPostCode04275SpaceTok(), AddressLabels.GetCityLeipzigLbl(), '', ContactLabels.GetFrThomäLbl(), '', '', '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasHavenKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70302Tok(), VendorNameLabels.GetFashionistasHavenKGLbl(), AddressLabels.GetAddressBuergerstrasse8Tok(), AddressLabels.GetPostCode04277SpaceTok(), AddressLabels.GetCityLeipzigLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausZuberGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70303Tok(), VendorNameLabels.GetModehausZuberGmbHLbl(), AddressLabels.GetAddressLutherplatz14Tok(), AddressLabels.GetPostCode04318SpaceTok(), AddressLabels.GetCityLeipzigLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', '', '', '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasParadiseAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70304Tok(), VendorNameLabels.GetFashionistasParadiseAGLbl(), AddressLabels.GetAddressMozartweg20Tok(), AddressLabels.GetPostCode04158SpaceTok(), AddressLabels.GetCityLeipzigLbl(), '', '', '', '', '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausZwickKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70309Tok(), VendorNameLabels.GetModehausZwickKGLbl(), AddressLabels.GetAddressBeethovenstrasse22Tok(), AddressLabels.GetPostCode04347SpaceTok(), AddressLabels.GetCityLeipzigLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', CountryRegionModule.CreateNorway(), '', '', '', '', '', '', '', '', VendorCommonLabels.GetEDIPartnerCodeDEUTok());
        exit(VendorGlobal."No.");
    end;

    // Germany - Chemnitz Vendors
    procedure CreateVendorEleganzBoutiqueGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70008Tok(), VendorNameLabels.GetEleganzBoutiqueGmbHLbl(), AddressLabels.GetAddressSchlossstrasse30Tok(), AddressLabels.GetPostCode09111Tok(), AddressLabels.GetCityChemnitzLbl(), '', ContactLabels.GetBarbaraSchneiderLbl(), '', CountryRegionModule.CreateGermany(), VendorCommonLabels.GetVATRegNoDE999999999Tok(), '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorTrendsetterKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70009Tok(), VendorNameLabels.GetTrendsetterKGLbl(), AddressLabels.GetAddressBuergerplatz12Tok(), AddressLabels.GetPostCode09247SpaceTok(), AddressLabels.GetCityChemnitzLbl(), '', ContactLabels.GetVincentGroßeLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModekenigAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70010Tok(), VendorNameLabels.GetModekenigAGLbl(), AddressLabels.GetAddressSchillerweg8Tok(), AddressLabels.GetPostCode09123SpaceTok(), AddressLabels.GetCityChemnitzLbl(), '', ContactLabels.GetWolfgangKruseLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionQueenGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70011Tok(), VendorNameLabels.GetFashionQueenGmbHLbl(), AddressLabels.GetAddressGoetheplatz3Tok(), AddressLabels.GetPostCode09235SpaceTok(), AddressLabels.GetCityChemnitzLbl(), '', ContactLabels.GetEmmaMayerLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorStilvollCoutureAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70012Tok(), VendorNameLabels.GetStilvollCoutureAGLbl(), AddressLabels.GetAddressWettinerstrasse18Tok(), AddressLabels.GetPostCode09116SpaceTok(), AddressLabels.GetCityChemnitzLbl(), '', ContactLabels.GetMarieWachmannLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasPlaceGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70314Tok(), VendorNameLabels.GetFashionistasPlaceGmbHLbl(), AddressLabels.GetAddressGoetheplatz15Tok(), AddressLabels.GetPostCode09114SpaceTok(), AddressLabels.GetCityChemnitzLbl(), '', ContactLabels.GetHerrMustermannLbl(), '', CountryRegionModule.CreateGermany(), VendorCommonLabels.GetVATRegNoDE355234345Tok(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausZwirnerAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70318Tok(), VendorNameLabels.GetModehausZwirnerAGLbl(), AddressLabels.GetAddressStrDerNationen62Tok(), AddressLabels.GetPostCode09111Tok(), AddressLabels.GetCityChemnitzLbl(), '', '', '', '', '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasSelectionKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71000Tok(), VendorNameLabels.GetFashionistasSelectionKGLbl(), AddressLabels.GetAddressSchlossplatz9Tok(), AddressLabels.GetPostCode09113SpaceTok(), AddressLabels.GetCityChemnitzLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausZwlferGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71001Tok(), VendorNameLabels.GetModehausZwlferGmbHLbl(), AddressLabels.GetAddressBuergerweg18Tok(), AddressLabels.GetPostCode09235SpaceTok(), AddressLabels.GetCityChemnitzLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasStyleAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71002Tok(), VendorNameLabels.GetFashionistasStyleAGLbl(), AddressLabels.GetAddressLutherallee12Tok(), AddressLabels.GetPostCode09116SpaceTok(), AddressLabels.GetCityChemnitzLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    // Germany - Erfurt Vendors
    procedure CreateVendorModehausSchmidtKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70013Tok(), VendorNameLabels.GetModehausSchmidtKGLbl(), AddressLabels.GetAddressGutenbergstrasse5Tok(), AddressLabels.GetPostCode99089SpaceTok(), AddressLabels.GetCityErfurtLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionEmpireGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70014Tok(), VendorNameLabels.GetFashionEmpireGmbHLbl(), AddressLabels.GetAddressMozartweg14Tok(), AddressLabels.GetPostCode99094SpaceTok(), AddressLabels.GetCityErfurtLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), VendorCommonLabels.GetEDIPartnerCodeBEDAVTok());
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModeguruAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70015Tok(), VendorNameLabels.GetModeguruAGLbl(), AddressLabels.GetAddressLutherplatz9Tok(), AddressLabels.GetPostCode99096SpaceTok(), AddressLabels.GetCityErfurtLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), ShipmentModule.CreateShipmentMethodCostInsuranceFreight(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistaBoutiqueKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70016Tok(), VendorNameLabels.GetFashionistaBoutiqueKGLbl(), AddressLabels.GetAddressJuriGagarinRing1Tok(), AddressLabels.GetPostCode99084SpaceTok(), AddressLabels.GetCityErfurtLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausWagnerGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70020Tok(), VendorNameLabels.GetModehausWagnerGmbHLbl(), AddressLabels.GetAddressHumboldtstrasse32Tok(), AddressLabels.GetPostCode99085SpaceTok(), AddressLabels.GetCityErfurtLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    // Germany - Munich Vendors
    procedure CreateVendorFashionistaCoutureAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70021Tok(), VendorNameLabels.GetFashionistaCoutureAGLbl(), AddressLabels.GetAddressMozartstrasse8Tok(), AddressLabels.GetPostCode80336Tok(), AddressLabels.GetCityMnchenLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms7DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausBeckerKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70022Tok(), VendorNameLabels.GetModehausBeckerKGLbl(), AddressLabels.GetAddressBeethovenweg16Tok(), AddressLabels.GetPostCode80802Tok(), AddressLabels.GetCityMnchenLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistaCollectionGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70023Tok(), VendorNameLabels.GetFashionistaCollectionGmbHLbl(), AddressLabels.GetAddressSchillerplatz7Tok(), AddressLabels.GetPostCode80539Tok(), AddressLabels.GetCityMnchenLbl(), '', ContactLabels.GetFranziskaLorenzLbl(), '', '', '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms7DaysTok(), ShipmentModule.CreateShipmentMethodDeliveredDutyPaid(), '', '', '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausBraunAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70025Tok(), VendorNameLabels.GetModehausBraunAGLbl(), AddressLabels.GetAddressGoetheallee33Tok(), AddressLabels.GetPostCode80798Tok(), AddressLabels.GetCityMnchenLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistaStyleKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70026Tok(), VendorNameLabels.GetFashionistaStyleKGLbl(), AddressLabels.GetAddressWettinerstrasse25Tok(), AddressLabels.GetPostCode81667Tok(), AddressLabels.GetCityMnchenLbl(), '', ContactLabels.GetChristianeMeuserLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    // Germany - Essen Vendors
    procedure CreateVendorModehausSchneiderGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70027Tok(), VendorNameLabels.GetModehausSchneiderGmbHLbl(), AddressLabels.GetAddressBeethovenstrasse11Tok(), AddressLabels.GetPostCode45128Tok(), AddressLabels.GetCityEssenLbl(), '', ContactLabels.GetAndreasBaumannLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), ShipmentModule.CreateShipmentMethodCostInsuranceFreight(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistaTrendsAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70028Tok(), VendorNameLabels.GetFashionistaTrendsAGLbl(), AddressLabels.GetAddressSchlossplatz14Tok(), AddressLabels.GetPostCode45219Tok(), AddressLabels.GetCityEssenLbl(), '', ContactLabels.GetMonikaBüscherLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausFischerKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70029Tok(), VendorNameLabels.GetModehausFischerKGLbl(), AddressLabels.GetAddressGutenbergweg6Tok(), AddressLabels.GetPostCode45307Tok(), AddressLabels.GetCityEssenLbl(), '', ContactLabels.GetReinerGrathwohlLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistaWorldGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70030Tok(), VendorNameLabels.GetFashionistaWorldGmbHLbl(), AddressLabels.GetAddressGoethestrasse25Tok(), AddressLabels.GetPostCode45130Tok(), AddressLabels.GetCityEssenLbl(), '', ContactLabels.GetDanielHartmannLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausWeberAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70031Tok(), VendorNameLabels.GetModehausWeberAGLbl(), AddressLabels.GetAddressBismarckplatz3Tok(), AddressLabels.GetPostCode45476Tok(), AddressLabels.GetCityEssenLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms7DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    // Germany - Hamburg Vendors
    procedure CreateVendorFashionistaZoneKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70032Tok(), VendorNameLabels.GetFashionistaZoneKGLbl(), AddressLabels.GetAddressHumboldtstrasse11Tok(), AddressLabels.GetPostCode20095Tok(), AddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausZimmermannGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70033Tok(), VendorNameLabels.GetModehausZimmermannGmbHLbl(), AddressLabels.GetAddressBuergerplatz17Tok(), AddressLabels.GetPostCode20144Tok(), AddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasClosetAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70034Tok(), VendorNameLabels.GetFashionistasClosetAGLbl(), AddressLabels.GetAddressSchlossplatz22Tok(), AddressLabels.GetPostCode20251Tok(), AddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausZieglerKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70035Tok(), VendorNameLabels.GetModehausZieglerKGLbl(), AddressLabels.GetAddressGutenbergweg9Tok(), AddressLabels.GetPostCode20354Tok(), AddressLabels.GetCityHamburgLbl(), '', ContactLabels.GetWinfriedWeberLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasCollectionGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70036Tok(), VendorNameLabels.GetFashionistasCollectionGmbHLbl(), AddressLabels.GetAddressSchillerweg14Tok(), AddressLabels.GetPostCode20457Tok(), AddressLabels.GetCityHamburgLbl(), '', ContactLabels.GetClaudiaPetersLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    // Germany - Cologne Vendors
    procedure CreateVendorModehausZinkGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70048Tok(), VendorNameLabels.GetModehausZinkGmbHLbl(), AddressLabels.GetAddressGoethestrasse19Tok(), AddressLabels.GetPostCode50667Tok(), AddressLabels.GetCityKlnLbl(), '', ContactLabels.GetMarkusKranzLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasEmporiumAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70049Tok(), VendorNameLabels.GetFashionistasEmporiumAGLbl(), AddressLabels.GetAddressBeethovenweg28Tok(), AddressLabels.GetPostCode50823Tok(), AddressLabels.GetCityKlnLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms7DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausZollerKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70100Tok(), VendorNameLabels.GetModehausZollerKGLbl(), AddressLabels.GetAddressHumboldtstrasse14Tok(), AddressLabels.GetPostCode51105Tok(), AddressLabels.GetCityKlnLbl(), '', ContactLabels.GetSebastianPrankeLbl(), '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms7DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionistasGalleryGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70102Tok(), VendorNameLabels.GetFashionistasGalleryGmbHLbl(), AddressLabels.GetAddressWettinerstrasse35Tok(), AddressLabels.GetPostCode50931Tok(), AddressLabels.GetCityKlnLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModehausZornAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70200Tok(), VendorNameLabels.GetModehausZornAGLbl(), AddressLabels.GetAddressGutenbergplatz6Tok(), AddressLabels.GetPostCode50672Tok(), AddressLabels.GetCityKlnLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), AddressLabels.GetAddress2GutenbergPlatz6Lbl(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    // Germany - Berlin Vendors
    procedure CreateVendorEleganzBoutiqueAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71003Tok(), VendorNameLabels.GetEleganzBoutiqueAGLbl(), AddressLabels.GetAddressAlexanderplatz15Tok(), AddressLabels.GetPostCode10178Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionQueenKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71004Tok(), VendorNameLabels.GetFashionQueenKGLbl(), AddressLabels.GetAddressFriedrichstrasse28Tok(), AddressLabels.GetPostCode10969Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorEPIC(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71005Tok(), VendorNameLabels.GetEPICLbl(), AddressLabels.GetAddressPrenzlauerAllee9Tok(), AddressLabels.GetPostCode10405Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorHerrenausstattungKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71006Tok(), VendorNameLabels.GetHerrenausstattungKGLbl(), AddressLabels.GetAddressKurfuerstendamm22Tok(), AddressLabels.GetPostCode10719Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionEmpireKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71007Tok(), VendorNameLabels.GetFashionEmpireKGLbl(), AddressLabels.GetAddressWarschauerStrasse33Tok(), AddressLabels.GetPostCode10243Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorAccessoireKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71008Tok(), VendorNameLabels.GetAccessoireKGLbl(), AddressLabels.GetAddressTiergartenstrasse12Tok(), AddressLabels.GetPostCode10785Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorTRENDY(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo71009Tok(), VendorNameLabels.GetTRENDYLbl(), AddressLabels.GetAddressSchoenhauserAllee18Tok(), AddressLabels.GetPostCode10435Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', AddressLabels.GetAddress2SchoenHauserAllee18Lbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorOUTDOOR(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo80400Tok(), VendorNameLabels.GetOUTDOORLbl(), AddressLabels.GetAddressKarlMarxStrasse25Tok(), AddressLabels.GetPostCode12043Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorModeAgenturKnig(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo90000Tok(), VendorNameLabels.GetModeAgenturKnigLbl(), AddressLabels.GetAddressSpandauerStrasse7Tok(), AddressLabels.GetPostCode10178Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorHempelSportschuheGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoK00040Tok(), VendorNameLabels.GetHempelSportschuheGmbHLbl(), AddressLabels.GetAddressWilmersdorferStrasse14Tok(), AddressLabels.GetPostCode10629Tok(), AddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegionModule.CreateGermany(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    // Germany - Sindelfingen Vendors
    procedure CreateVendorTrendSportschuheGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoK00060Tok(), VendorNameLabels.GetTrendSportschuheGmbHLbl(), AddressLabels.GetAddressHohenstaufenstrasse27Tok(), AddressLabels.GetPostCode71063Tok(), AddressLabels.GetCitySindelfingenLbl(), '', '', '', '', '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorHerrenhemdGmbHCoKG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoK00100Tok(), VendorNameLabels.GetHerrenhemdGmbHCoKGLbl(), AddressLabels.GetAddressMarktplatz14Tok(), AddressLabels.GetPostCode71065Tok(), AddressLabels.GetCitySindelfingenLbl(), '', ContactLabels.GetJohannesSchwarzLbl(), '', CountryRegionModule.CreateGermany(), VendorCommonLabels.GetVATRegNoDE302889580Tok(), '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), VendorCommonLabels.GetEDIPartnerCodeMYTIKASTok());
        exit(VendorGlobal."No.");
    end;

    // Intercompany Vendors
    procedure CreateVendorFashionAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoICFNAGTok(), VendorNameLabels.GetFashionAGLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoICFNGMBHTok(), VendorNameLabels.GetFashionGmbHLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    // EU Vendors
    procedure CreateVendorFashionTrendsGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo80300Tok(), VendorNameLabels.GetFashionTrendsGmbHLbl(), AddressLabels.GetAddressLadestr210Tok(), AddressLabels.GetPostCodeAT6330Tok(), AddressLabels.GetCityKufsteinLbl(), '', '', '', CountryRegionModule.CreateAustria(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorStyleImportExport(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81142Tok(), VendorNameLabels.GetStyleImportExportLbl(), AddressLabels.GetAddressPostfach49Tok(), '', AddressLabels.GetCityLichtenvoordeLbl(), '', '', '', CountryRegionModule.CreateNetherlands(), '', '', '', AddressLabels.GetAddress2GalileiStraat10Lbl(), '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorChicGMBH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81211Tok(), VendorNameLabels.GetChicGMBHLbl(), AddressLabels.GetAddressPostfach106Tok(), AddressLabels.GetPostCode7600Tok(), AddressLabels.GetCityAlmeloLbl(), '', '', '', CountryRegionModule.CreateNetherlands(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorEleganceDOO(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70315Tok(), VendorNameLabels.GetEleganceDOOLbl(), AddressLabels.GetAddressBuchungsweg2Tok(), AddressLabels.GetPostCode04229Tok(), AddressLabels.GetCityLeipzigLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateGermany(), '', '', '', '', '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), '', InventoryLabelMgmt.GetEULbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorEleganceGMBH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70017Tok(), VendorNameLabels.GetEleganceGMBHLbl(), AddressLabels.GetAddressElisabethinergasse22Tok(), AddressLabels.GetPostCodeA8020Tok(), AddressLabels.GetCityGrazLbl(), '', '', '', CountryRegionModule.CreateAustria(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms7DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorEleganceAGSpA(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70018Tok(), VendorNameLabels.GetEleganceAGSpALbl(), AddressLabels.GetAddressViaNegrelli6Tok(), AddressLabels.GetPostCode39100Tok(), AddressLabels.GetCityBozenBolzanoLbl(), '', '', '', CountryRegionModule.CreateItaly(), '', '', LocationModule.CreateLocationCentralWarehouseBinManaged(), '', '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionEuropeInternational(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70004Tok(), VendorNameLabels.GetFashionEuropeInternationalLbl(), AddressLabels.GetAddressFountainBusinessParkBuilding3Tok(), AddressLabels.GetPostCodeBE2880Tok(), AddressLabels.GetCityBornemLbl(), '', '', '', CountryRegionModule.CreateBelgium(), '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), AddressLabels.GetAddress2CVanKerckhovenLbl(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorVogueAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoK00030Tok(), VendorNameLabels.GetVogueAGLbl(), AddressLabels.GetAddressSirupminenstrasse3Tok(), AddressLabels.GetPostCode03131Tok(), AddressLabels.GetCityAnkhMorporkLbl(), '', '', '', CountryRegionModule.CreateBangladesh(), '', '', '', '', '', '', '', '', '', '', '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorStyleSocksDOO(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoK00050Tok(), VendorNameLabels.GetStyleSocksDOOLbl(), AddressLabels.GetAddressReskaCesta14Tok(), AddressLabels.GetPostCode1330Tok(), AddressLabels.GetCityKocevjeLbl(), '', '', '', CountryRegionModule.CreateSlovenia(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetEULbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorAlpinesSPA(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoK00070Tok(), VendorNameLabels.GetAlpinesSPALbl(), AddressLabels.GetAddressVialeEFermi5Tok(), AddressLabels.GetPostCode31011Tok(), AddressLabels.GetCityAsoloTVLbl(), '', '', '', CountryRegionModule.CreateItaly(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetEULbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorIceBearGmbH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70300Tok(), VendorNameLabels.GetIceBearGmbHLbl(), AddressLabels.GetAddressHauptstrasse15Tok(), AddressLabels.GetPostCodeA4101Tok(), AddressLabels.GetCityFeldkirchenDonauLbl(), '', ContactLabels.GetBertGrimmigLbl(), '', '', '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), InventoryLabelMgmt.GetEULbl(), InventoryLabelMgmt.GetEULbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionTextileAG(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoK00080Tok(), VendorNameLabels.GetFashionTextileAGLbl(), AddressLabels.GetAddressImBoesch104Tok(), AddressLabels.GetPostCode6331Tok(), AddressLabels.GetCityHunenbergLbl(), '', '', '', CountryRegionModule.CreateSwitzerland(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorChicCoutureSpA(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70305Tok(), VendorNameLabels.GetChicCoutureSpALbl(), AddressLabels.GetAddressViaRoma23Tok(), AddressLabels.GetPostCode59013Tok(), AddressLabels.GetCityMontemurloPoLbl(), '', '', '', CountryRegionModule.CreateItaly(), '', '', '', '', '', '', '', '', '', '', '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    // International Vendors
    procedure CreateVendorEliteElegance(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70308Tok(), VendorNameLabels.GetEliteEleganceLbl(), '', '', '', '', '', '', '', '', '', '', LocationModule.CreateLocationCentralWarehouseWholesale(), '', SalesPnPurchaserModule.CreateSalespersonPurchaserMaximilianBahlo(), VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodCostInsuranceFreight(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), VendorCommonLabels.GetEDIPartnerCodeDEUTok());
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorZaneZephyr(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81332Tok(), VendorNameLabels.GetZaneZephyrLbl(), '', '', AddressLabels.GetCityKarachiLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreatePakistan(), '', '', '', AddressLabels.GetAddress2PlotNo46Sector78Lbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorHarmonySA(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70024Tok(), VendorNameLabels.GetHarmonySALbl(), AddressLabels.GetAddressViaSantApolonia32Tok(), AddressLabels.GetPostCodeCH6877Tok(), AddressLabels.GetCityColdrerioLbl(), '', '', '', CountryRegionModule.CreateSwitzerland(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms7DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorKlassyBM(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70310Tok(), VendorNameLabels.GetKlassyBMLbl(), '', '', AddressLabels.GetCityShenZhenLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorGlamourTextileLtd(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70311Tok(), VendorNameLabels.GetGlamourTextileLtdLbl(), AddressLabels.GetAddressNingboRoad231cTok(), '', AddressLabels.GetCityZhuhaiLbl(), '', '', '', CountryRegionModule.CreateChina(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorGlobalInternationalLtd(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70312Tok(), VendorNameLabels.GetGlobalInternationalLtdLbl(), AddressLabels.GetAddressHouse36Road18Sector7Tok(), AddressLabels.GetPostCode1230Tok(), AddressLabels.GetCityDhakaLbl(), '', '', '', CountryRegionModule.CreateBangladesh(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorChicTextilesLtd(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70313Tok(), VendorNameLabels.GetChicTextilesLtdLbl(), AddressLabels.GetAddress23AJinrunBuildingNo6019Tok(), '', AddressLabels.GetCityShenZhenLbl(), '', '', '', CountryRegionModule.CreateChina(), '', '', '', AddressLabels.GetAddress2ShennanRoadLbl(), '', '', '', '', '', '', '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorOpulent(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo80553Tok(), VendorNameLabels.GetOpulentLbl(), AddressLabels.GetAddressGuenesliBaglarMahTok(), AddressLabels.GetPostCode34540Tok(), AddressLabels.GetCityIstanbulLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateTurkey(), '', '', '', AddressLabels.GetAddress2YalcinKoresCadLbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorElegantThreadsCo(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo80663Tok(), VendorNameLabels.GetElegantThreadsCoLbl(), AddressLabels.GetAddressPlot47Sector7ATok(), '', AddressLabels.GetCityKarachiLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreatePakistan(), '', '', '', AddressLabels.GetAddress2TanneryZoneKorangiLbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionFocusGroup(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo80679Tok(), VendorNameLabels.GetFashionFocusGroupLbl(), AddressLabels.GetAddressTeypuraCrowkMubarikPuTok(), '', AddressLabels.GetCitySialkotLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreatePakistan(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorChicCreationsLtd(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo80717Tok(), VendorNameLabels.GetChicCreationsLtdLbl(), AddressLabels.GetAddressDobongGuTok(), '', AddressLabels.GetCityKarachiLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreatePakistan(), '', '', '', AddressLabels.GetAddress2Postfach4524Lbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorDazzlingDermaDesigns(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo80771Tok(), VendorNameLabels.GetDazzlingDermaDesignsLbl(), '', '', AddressLabels.GetCityBornovaIzmirLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateTurkey(), '', '', '', AddressLabels.GetAddress2UniversiteCad3741Lbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorStyleEssenceCoLtd(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo80814Tok(), VendorNameLabels.GetStyleEssenceCoLtdLbl(), AddressLabels.GetAddress14339ShinIIBuildTok(), '', AddressLabels.GetCitySeoulLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateKorea(), '', '', '', AddressLabels.GetAddress2SamsungDongKangLbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorVogueVisions(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81049Tok(), VendorNameLabels.GetVogueVisionsLbl(), AddressLabels.GetAddressA292OkhlaIndlTok(), AddressLabels.GetPostCode110020Tok(), AddressLabels.GetCityNeuDelhiLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateIndia(), '', '', '', AddressLabels.GetAddress2AreaPhase1Lbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorEliteApparelExchangeLtd(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81116Tok(), VendorNameLabels.GetEliteApparelExchangeLtdLbl(), AddressLabels.GetAddress22848JayangDongTok(), '', AddressLabels.GetCitySeoulLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateKorea(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorPhoenixCouture(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81174Tok(), VendorNameLabels.GetPhoenixCoutureLbl(), AddressLabels.GetAddressCivicCenterTok(), AddressLabels.GetPostCode00000Tok(), AddressLabels.GetCityLahoreLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreatePakistan(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionLeatherProducts(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81253Tok(), VendorNameLabels.GetFashionLeatherProductsLbl(), AddressLabels.GetAddressXiguoTangnanTok(), '', AddressLabels.GetCityZhejiangLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateChina(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorTrendyThreads(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81267Tok(), VendorNameLabels.GetTrendyThreadsLbl(), AddressLabels.GetAddressBaishiqiaoRoadTok(), '', AddressLabels.GetCityBeijingLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateChina(), '', '', '', AddressLabels.GetAddress2HaidanDistrictLbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorDashingTextileCoLtd(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81275Tok(), VendorNameLabels.GetDashingTextileCoLtdLbl(), '', '', '', '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreatePakistan(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorHauteHassan(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81288Tok(), VendorNameLabels.GetHauteHassanLbl(), AddressLabels.GetAddressPostfachPOBTok(), AddressLabels.GetPostCode600001Tok(), AddressLabels.GetCityChennaiLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateIndia(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorEleganceGMBHPakistan(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81301Tok(), VendorNameLabels.GetEleganceGMBHLbl(), AddressLabels.GetAddressDarHouseJinnahStreetTok(), AddressLabels.GetPostCode51310Tok(), AddressLabels.GetCitySialkotLbl(), '', ContactLabels.GetHerrJuHuLbl(), CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreatePakistan(), '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), AddressLabels.GetAddress2MuradiaRoadModelTownLbl(), '', SalesPnPurchaserModule.CreateSalespersonPurchaserMaximilianBahlo(), VendorCommonLabels.GetVendorPaymentTerms1Month8DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), VendorCommonLabels.GetEDIPartnerCodeBEDAVTok());
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionCraftCoLtd(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81307Tok(), VendorNameLabels.GetFashionCraftCoLtdLbl(), AddressLabels.GetAddressConstructionBuildingTok(), AddressLabels.GetPostCode314400Tok(), AddressLabels.GetCityZhejiangLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateChina(), '', '', '', AddressLabels.GetAddress26FloorHainingLbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorStyleSculptExports(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81313Tok(), VendorNameLabels.GetStyleSculptExportsLbl(), AddressLabels.GetAddress1467ARoadNo13Tok(), AddressLabels.GetPostCode110019Tok(), AddressLabels.GetCityNeuDelhiLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateIndia(), '', '', '', AddressLabels.GetAddress2GovindpuriLbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorChicGlam(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81319Tok(), VendorNameLabels.GetChicGlamLbl(), '', '', AddressLabels.GetCitySeoulLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateKorea(), '', '', '', AddressLabels.GetAddress2YangJae2DongLbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorMaxTrendCo(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81328Tok(), VendorNameLabels.GetMaxTrendCoLbl(), AddressLabels.GetAddressYatapDongPundangKuTok(), '', AddressLabels.GetCityKyungkiDoLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateKorea(), '', '', '', AddressLabels.GetAddress2SeongNamCityLbl(), '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        AddProdComponentLocationCodes(VendorGlobal, VendorGlobal."No.");
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorFashionJetDistributionConcept(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo70019Tok(), VendorNameLabels.GetFashionJetDistributionConceptLbl(), AddressLabels.GetAddressHauptstrasseTok(), AddressLabels.GetPostCodeCH75Tok(), AddressLabels.GetCityStMoritzLbl(), '', '', '', CountryRegionModule.CreateSwitzerland(), '', '', '', LocationModule.CreateLocationFloatingGoodsCentralWarehouse(), '', '', VendorCommonLabels.GetVendorPaymentTerms14DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorBelleLady(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNo81335Tok(), VendorNameLabels.GetBelleLadyLbl(), AddressLabels.GetAddressA165PreetViharTok(), AddressLabels.GetPostCode110092Tok(), AddressLabels.GetCityNeuDelhiLbl(), '', '', CurrencyModule.CreateCurrencyExchangeRatesfromUSD(), CountryRegionModule.CreateIndia(), '', '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '');
        exit(VendorGlobal."No.");
    end;

    procedure CreateVendorClassyTrendsGMBH(): Code[20]
    begin
        Clear(VendorGlobal);
        InsertData(VendorGlobal, VendorNoLabels.GetVendorNoK00110Tok(), VendorNameLabels.GetClassyTrendsGMBHLbl(), AddressLabels.GetAddressXuangLu568Tok(), AddressLabels.GetPostCode785641Tok(), AddressLabels.GetCityShanghaiLbl(), '', '', '', CountryRegionModule.CreateChina(), '', '', '', LocationModule.CreateLocationFloatingGoodsForWarehouse03(), '', '', VendorCommonLabels.GetVendorPaymentTerms21DaysTok(), ShipmentModule.CreateShipmentMethodFreeOnBoard(), InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetInlandLbl(), '');
        exit(VendorGlobal."No.");
    end;

    local procedure InsertData(var Vendor: Record Vendor; No: Code[20]; Name: Text[100]; Address: Text[100];
    PostCode: Code[20]; City: Text[30]; County: Text[30]; Contact: Text[100];
    CurrencyCode: Code[10]; CountryRegionCode: Code[10];
    VATRegistrationNo: Text[20]; TerritoryCode: Code[10];
    LocationCode: Code[10]; Address2: Text[50]; GLN: Code[13];
    PurchaserCode: Code[20]; PaymentTermsCode: Code[10];
    ShipmentMethodCode: Code[10]; VendorPostingGroup: Code[20];
    GenBusPostingGroup: Code[20]; EDIPartnerCode: Code[10])
    var

    begin

        if VendorGlobal.Get(No) then
            exit;
        if CurrencyCode = DemoDataSetup."Currency Code" then
            CurrencyCode := '';

        Vendor.Init();
        Vendor.Validate("No.", No);
        Vendor.Validate(Name, Name);
        Vendor.Validate(Address, Address);
        if CountryRegionCode = DemoDataSetup."Country/Region Code" then
            Vendor.Validate("Country/Region Code", '')
        else
            Vendor.Validate("Country/Region Code", CountryRegionCode);
        Vendor.Validate("Post Code", PostCode);
        Vendor.Validate(City, City);
        Vendor.Validate("Currency Code", CurrencyCode);
        Vendor."VAT Registration No." := VATRegistrationNo; //don' validate --> annoying information question popup
        Vendor.Validate(GLN, GLN);
        Vendor.Validate("Purchaser Code", PurchaserCode);
        Vendor.Validate("Payment Terms Code", PaymentTermsCode);
        Vendor.Validate("Shipment Method Code", ShipmentMethodCode);
        Vendor.Validate("Location Code", LocationCode);
        Vendor.Validate("Address 2", Address2);
        Vendor.Validate(County, County);

        if PreviousCurrencyCode = CurrencyCode then
            Counter := Counter + 1
        else begin
            PreviousCurrencyCode := CurrencyCode;
            Counter := 1;
        end;
        Vendor.Priority := Counter;

        Vendor.Validate("Vendor Posting Group", VendorPostingGroup);
        Vendor.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);

        Vendor."BET FN EDI Partner Code" := EDIPartnerCode; //TODO--> Edi Module not created yet, so direct assignment --> after edi module create change to validate
        Vendor.Validate("Territory Code", TerritoryCode);
        Vendor.Insert(true);

        Vendor.Validate(Contact, Contact);
        Vendor.Modify(true);
    end;

    local procedure AddVendorType(var Vendor: Record Vendor; VendorNo: Code[20]; FactoryType: Enum "BET FN Vendor Type")
    begin
        if not Vendor.Get(VendorNo) then
            exit;
        Vendor.Validate("BET FN Vendor Type", FactoryType);
        Vendor.Modify(true);
    end;

    local procedure AddVendorTypes()
    begin
        Clear(VendorGlobal);
        AddVendorType(VendorGlobal, '70313', VendorGlobal."BET FN Vendor Type"::Factory);
        Clear(VendorGlobal);
        AddVendorType(VendorGlobal, '70310', VendorGlobal."BET FN Vendor Type"::Agency);
        Clear(VendorGlobal);
        AddVendorType(VendorGlobal, '70311', VendorGlobal."BET FN Vendor Type"::Agency);
        Clear(VendorGlobal);
        AddVendorType(VendorGlobal, '70312', VendorGlobal."BET FN Vendor Type"::Agency);
    end;

    local procedure AddUseVendorColours(var Vendor: Record Vendor; VendorNo: Code[20])
    begin
        if not Vendor.Get(VendorNo) then
            exit;
        Vendor.Validate("BET FN Use Vendor Colours", true);
        Vendor.Modify(true);
    end;

    local procedure AddUseVendorColours()
    begin
        Clear(VendorGlobal);
        AddUseVendorColours(VendorGlobal, '70014');
    end;

    local procedure AddProdComponentLocationCodes(var Vendor: Record Vendor; VendorNo: Code[20])
    var
        FashionLocation: Codeunit "Create Fashion Location";
    begin
        if not Vendor.Get(VendorNo) then
            exit;
        Vendor.Validate("BET FN Prodctn Comp Loc Code", FashionLocation.CreateLocationComponentWarehouse());
        Vendor.Modify(true);
    end;
}




