namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Pricing;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Sales.Customer;

codeunit 5241266 "Create Fashion Customer"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Customer Group" = ri,
        tabledata Customer = rim,
        tabledata "Fashion Demo Data Setup" = r;


    var
        FashionCustomerGlobal: Record Customer;
        BETFNCustomerGroupGlobal: Record "BET FN Customer Group";
        DemoDataSetup: Record "Fashion Demo Data Setup";
        CustomerLabels: Codeunit "Customer Labels";
        AllAddressLabels: Codeunit "All Address Labels";
        CustomerNameLabels: Codeunit "Customer Name Labels";
        CreateAgent: Codeunit "Create Agent";
        SalespnPurchaserModule: Codeunit "Create Sales Pn/Purch";
        CreateShipmentMethod: Codeunit "Create Shipment Method";
        CountryRegion: Codeunit "Country/Region";
        CreateCustBlockRsn: Codeunit "Create Cust Block Rsn";
        InventoryLabelMgmt: Codeunit "Inventory General Label Mgmt";
        LocationModule: Codeunit "Create Fashion Location";
        FashionDocumentModule: Codeunit "Create Fashion Document";
        CustomerPriceGroupModule: Codeunit "Create Customer Price Group";
        SharedLabelProvider: Codeunit "Shared Label Provider";
        CreateShippingAgentModule: Codeunit "Create Shipping Agent";
        Counter: Integer;
        PreviousCurrencyCode: Code[10];


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        //CreateStandardData and FashionData combined
        CreateCustomerFashionExpress();
        CreateCustomerTrendyWaysGmbH();
        CreateCustomerSportSphereGmbH();
        CreateCustomerActiveChicKG();
        CreateCustomerChicTrendsLtd();
        CreateCustomerActiveWearGmbH();
        CreateCustomerEtherealEleganceKG90000();
        CreateCustomerEssenElegance2();
        CreateCustomerVAS01();
        CreateCustomerVASG01();

        //Customer Groups
        CreateCustomerGroupSportsMajorCustomers();
        CreateCustomerGroupFranchiseStores();
        CreateCustomerGroupBuyerRemainingGoods();


        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateCustomerFashionHub();
        CreateCustomerUrbanLifestyle();
        CreateCustomerStyleFiesta();
        CreateCustomerFashionFusion();
        CreateCustomerLeatherCrafts();
        CreateCustomerStyleSynergyGmbHCo();
        CreateCustomerUrbanEleganceGmbH();
        CreateCustomerPassageStyles();
        CreateCustomerKingCouture();
        CreateCustomerJeanDesigns();
        CreateCustomerMontanaStyleMeidGmbH();
        CreateCustomerProFashionLine();
        CreateCustomerRackstyle();
        CreateCustomerRodeoFashion();
        CreateCustomerPolsadoroStyles();
        CreateCustomerPowerModeGmbH();
        CreateCustomerPropaChicGroup();
        CreateCustomerPuppelStyles();
        CreateCustomerDenimDestinyWiewel();
        CreateCustomerLeatherTrendsShop();
        CreateCustomerPaulChicenkofer();
        CreateCustomerVogueDesignsLtd();
        CreateCustomerEuroStylePoint();
        CreateCustomerDenimHubTradingHouse();
        CreateCustomerMaggies();
        CreateCustomerFurStylePelzhaus();
        CreateCustomerDaniel();
        CreateCustomerWildWestShop();
        CreateCustomerCityChicModen();
        CreateCustomerAmericanBase();
        CreateCustomerChicJeansMode();
        CreateCustomerWinklerMode();
        CreateCustomerMeyerRoland();
        CreateCustomerGachTrachtenmoden();
        CreateCustomerUSStockJeansCamping();
        CreateCustomerBoehmStreetwear();
        CreateCustomerMuellerTextilhaus();
        CreateCustomerTrendyModen();
        CreateCustomerSiegerWernbacherKEGN();
        CreateCustomerFashionLandVasilios();
        CreateCustomerKuzeLenkSPOLSRO();
        CreateCustomerEsbjergSkindPelzNV();
        CreateCustomerJungeModeAuer();
        CreateCustomerVMCJeansSportswear();
        CreateCustomerPoeschelModen();
        CreateCustomerHuelshoffLeatherFurFashion();
        CreateCustomerSwissStyles();
        CreateCustomerFashionistaCo();
        CreateCustomerStyleHubDortmund();
        CreateCustomerEliteCoutureKln();
        CreateCustomerCharmCityFashion();
        CreateCustomerEleganceEmporiumWiesbaden();
        CreateCustomerRunwayRendezvousLbeck();
        CreateCustomerAugsburgAllure();
        CreateCustomerDresdenDiva();
        CreateCustomerLeipzigLuxe();
        CreateCustomerBerlinBoutique();
        CreateCustomerBremenVogue();
        CreateCustomerHalleHaute();
        CreateCustomerBerlinChic();
        CreateCustomerEssenElegance();
        CreateCustomerHamburgHaute();
        CreateCustomerDortmundDiva();
        CreateCustomerNrnbergNouveau();
        CreateCustomerBerlinBoutiquePostCode10967();
        CreateCustomerKarlsruheChic();
        CreateCustomerHamburgHautePostCode76133();
        CreateCustomerHamburgHaven();
        CreateCustomerEssenElegance1();
        CreateCustomerStuttgartStyle();
        CreateCustomerTrierTrend();
        CreateCustomerGttingenGlam();
        CreateCustomerRosenheimRunway();
        CreateCustomerGieenGlam();
        CreateCustomerSaarbrckenStyle();
        CreateCustomerMagdeburgMode();
        CreateCustomerBielefeldBoutique();
        CreateCustomerEssenElegancePostCodeNum45127();
        CreateCustomerMnsterMode();
        CreateCustomerEssenElegance3();
        CreateCustomerEtherealEleganceKG90001();
        CreateCustomerEtherealEleganceKG90002();
        CreateCustomerEtherealEleganceKG90003();
        CreateCustomerEtherealEleganceKG90004();
        CreateCustomerEtherealEleganceKG90005();
        CreateCustomerEtherealEleganceKG90006();
        CreateCustomerEtherealEleganceKGNord94000();
        CreateCustomerEtherealEleganceKGNord94001();
        CreateCustomerD00070();
        CreateCustomerD00120();
        CreateCustomerD00130();
        CreateCustomerD00140();
        CreateCustomerD00160();
        CreateCustomerD00180();
        CreateCustomerD00190();
        CreateCustomerD00200();
        CreateCustomerD00220();
        CreateCustomerD00230();
        CreateCustomerD00310();
        CreateCustomerDEBI();
        CreateCustomerIC1020();
        CreateCustomerIC1030();

        //CreateCustomerGroups Extended
        CreateCustomerGroup004();
        CreateCustomerGroupMultilabel();
        CreateCustomerGroupBoutiques();
        CreateCustomerGroupShopInShopSystem();
        CreateCustomerGroupMarketplace();
        CreateCustomerGroupOutlet();

        //IsHeadEstablishmentAndOrganizationUnit
        IsHeadEstablishmentAndOrganizationUnitTrendyWays();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKGNord();
        IsHeadEstablishmentAndOrganizationUnitEssenElegance1();
        IsHeadEstablishmentAndOrganizationUnitEssenElegance3();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG00();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG01();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKGNord();
        AssignHeadEstablishmentAndOrganizationUnitEssenElegance2();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG02();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG03();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG04();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG05();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG06();
        AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG();

        //AddCustomerBlockReasonCodes
        AddCustomerStyleFiestaBlockReasonCodes();
        AddCustomerPowerModeGmbHBlockReasonCodes();
        AddCustomerMeyerRolandBlockReasonCodes();
        AddCustomerSiegerWernbacherKEGNBlockReasonCodes();
        AddCustomerEsbjergSkindPelzNVBlockReasonCodes();
        AddCustomerJungeModeAuerBlockReasonCodes();
        AddCustomerMaxMustermannBlockReasonCodes();
        AddCustomerVelvetVogueCreationsGmbHBlockReasonCodes();
    end;


    procedure CreateCustomerFashionExpress(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFashionXpressLbl(), AllAddressLabels.GetAddressBachstrae123Lbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFashionXpressLbl(), AllAddressLabels.GetAddressBachstrae123Lbl(), '', AllAddressLabels.GetCityDuesseldorfLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE123456789Tok(), '', '', '', '', '', SharedLabelProvider.GetInlandLbl(), SharedLabelProvider.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrendyWaysGmbH(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameTrendyWaysGmbHLbl(), AllAddressLabels.GetAddressKarlLiebknechtStrae456Lbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameTrendyWaysGmbHLbl(), AllAddressLabels.GetAddressKarlLiebknechtStrae456Lbl(), AllAddressLabels.GetPostCodeNum81243Tok(), AllAddressLabels.GetCityMuenchenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), LocationModule.CreateLocationCentralWarehouseWholesale(), CustomerLabels.GetVATDE123456780Tok(), '', '', CustomerLabels.GetGLNNum9012345000004Tok(), '', CustomerNameLabels.GetContactMartinPeterLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', CreateCustomerGroupSportsMajorCustomers(), Format(CreateAgent.CreateAgentMaximilianBahlo().Code), '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerActiveChicKG(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameActiveChicKGLbl(), AllAddressLabels.GetAddressGeorgSchwarzStrae789Lbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameActiveChicKGLbl(), AllAddressLabels.GetAddressGeorgSchwarzStrae789Lbl(), AllAddressLabels.GetPostCodeNum97070Tok(), AllAddressLabels.GetCityWrzburgLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE547562258Tok(), '', '', '', '', CustomerNameLabels.GetContactMarionSchferLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), CustomerLabels.GetCustomerDiscGroupGROSSKUNDETok(), '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterTypeOfSendDocument(), CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSportSphereGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameSportSphereGmbHLbl(), AllAddressLabels.GetAddressGeorgSchumannStrae101Lbl(), AllAddressLabels.GetPostCodeNum60313Tok(), AllAddressLabels.GetCityFrankfurtMainLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE744512345Tok(), '', '', '', '', CustomerNameLabels.GetContactKarstenSchneiderLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms21TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterMailTypeOfSendDocument(), CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerActiveWearGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameActiveWearGmbHLbl(), AllAddressLabels.GetAddressAugustBebelStrae201Lbl(), AllAddressLabels.GetPostCodeNum04228Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE974563215Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionHub(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFashionHubLbl(), AllAddressLabels.GetAddressKurtEisnerStrae301Lbl(), '', AllAddressLabels.GetCityBuehlLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287019Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUrbanLifestyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameUrbanLifestyleLbl(), AllAddressLabels.GetAddressBrgerstrae85Lbl(), '', AllAddressLabels.GetCityAscherslebenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), LocationModule.CreateLocationCentralWarehouseWholesale(), CustomerLabels.GetVATDE852147963Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms7TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleFiesta(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameStyleFiestaLbl(), AllAddressLabels.GetAddressLutherplatz141Lbl(), '', AllAddressLabels.GetCityRoemhildLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionFusion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFashionFusionLbl(), AllAddressLabels.GetAddressMozartweg24Lbl(), '', AllAddressLabels.GetCityFuldaLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeatherCrafts(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameLeatherCraftsLbl(), AllAddressLabels.GetAddressBeethovenstrae22Lbl(), '', AllAddressLabels.GetCityFriedlandLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleSynergyGmbHCo(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameStyleSynergyGmbHCoLbl(), AllAddressLabels.GetAddressSchlossstrae37Lbl(), '', AllAddressLabels.GetCityStuttgartLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUrbanEleganceGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameUrbanEleganceGmbHLbl(), AllAddressLabels.GetAddressBrgerplatz122Lbl(), '', AllAddressLabels.GetCityLuedinghausenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPassageStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNamePassageStylesLbl(), AllAddressLabels.GetAddressSchillerweg81Lbl(), '', AllAddressLabels.GetCityWissenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKingCouture(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameKingCoutureLbl(), AllAddressLabels.GetAddressGoetheplatz30Lbl(), '', AllAddressLabels.GetCityMuensterLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerJeanDesigns(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameJeanDesignsLbl(), AllAddressLabels.GetAddressWettinerstrae181Lbl(), '', AllAddressLabels.GetCitySchweinfurtLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE456798321Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms7TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMontanaStyleMeidGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameMontanaStyleMeidGmbHLbl(), AllAddressLabels.GetAddressGoetheplatz157Lbl(), '', AllAddressLabels.GetCityGiessenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerProFashionLine(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameProFashionLineLbl(), AllAddressLabels.GetAddressKirchstrae80Lbl(), '', AllAddressLabels.GetCityUntergriesbachLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRackstyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameRackstyleLbl(), AllAddressLabels.GetAddressGartenstrae3Lbl(), '', AllAddressLabels.GetCityDarscheidLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRodeoFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameRodeoFashionLbl(), AllAddressLabels.GetAddressLindenstrae1Lbl(), '', AllAddressLabels.GetCityGoeppingenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287020Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPolsadoroStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNamePolsadoroStylesLbl(), AllAddressLabels.GetAddressBergstrae78Lbl(), '', AllAddressLabels.GetCityHammLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPowerModeGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNamePowerModeGmbHLbl(), AllAddressLabels.GetAddressFriedenstrae33Lbl(), '', AllAddressLabels.GetCityTuttlingenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPropaChicGroup(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNamePropaChicGroupLbl(), AllAddressLabels.GetAddressNum10GGlamourStrNFashionLbl(), '', AllAddressLabels.GetCityAthenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGreece(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentOrfanidisVasilios().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPuppelStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNamePuppelStylesLbl(), AllAddressLabels.GetAddressPostfach1169Lbl(), '', AllAddressLabels.GetCityNeuWulmstorfLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDenimDestinyWiewel(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameDenimDestinyWiewelLbl(), AllAddressLabels.GetAddressHauptstrae1Lbl(), '', AllAddressLabels.GetCityOeldeLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeatherTrendsShop(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameLeatherTrendsShopLbl(), AllAddressLabels.GetAddressMarktstrae6aLbl(), '', AllAddressLabels.GetCitySiegburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPaulChicenkofer(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNamePaulChicenkoferLbl(), AllAddressLabels.GetAddressMhlenweg1501Lbl(), '', AllAddressLabels.GetCityKenzingenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVogueDesignsLtd(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameVogueDesignsLtdLbl(), AllAddressLabels.GetAddressPlazaAve1101Lbl(), '', AllAddressLabels.GetCityLondonW86NALbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateUnitedKingdom(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEuroStylePoint(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEuroStylePointLbl(), AllAddressLabels.GetAddressKruindersweg94Lbl(), '', AllAddressLabels.GetCityMaasmechelenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateBelgium(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDenimHubTradingHouse(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameDenimHubTradingHouseLbl(), AllAddressLabels.GetAddressBcsiu250Lbl(), '', 'Budapest', CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateHungary(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMaggies(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameMaggiesLbl(), AllAddressLabels.GetAddressBahnhofstrasse971Lbl(), '', AllAddressLabels.GetCityKrumbachLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFurStylePelzhaus(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFurStylePelzhausLbl(), AllAddressLabels.GetAddressHauptstr17aLbl(), '', AllAddressLabels.GetCityTahlheimLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDaniel(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameDanielLbl(), AllAddressLabels.GetPostCodeMarktplatz27Tok(), '', 'Hennef', CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerWildWestShop(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameWildWestShopLbl(), AllAddressLabels.GetAddressMarienstr14Lbl(), '', AllAddressLabels.GetCityGelsenkirchenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerCityChicModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameCityChicModenLbl(), AllAddressLabels.GetAddressAeussereZwickauerStr41Lbl(), '', AllAddressLabels.GetCityZwickauLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE951753846Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerAmericanBase(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameAmericanBaseLbl(), AllAddressLabels.GetAddressHottingawei1aLbl(), '', AllAddressLabels.GetCityWommelsLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateNetherlands(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentNikolaNikolic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerChicJeansMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameChicJeansModeLbl(), AllAddressLabels.GetAddressRosenstr25Lbl(), '', AllAddressLabels.GetCityPaderbornLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerWinklerMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameWinklerModeLbl(), AllAddressLabels.GetAddressMarkt5Lbl(), '', AllAddressLabels.GetCityGlauchauLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMeyerRoland(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameMeyerRolandLbl(), AllAddressLabels.GetAddressMuehlenkamp48Lbl(), '', AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGachTrachtenmoden(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameGachTrachtenmodenLbl(), AllAddressLabels.GetAddressKirchenstr2Lbl(), '', AllAddressLabels.GetCityBrannenburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUSStockJeansCamping(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameUSStockJeansCampingLbl(), AllAddressLabels.GetAddressImSommerfeld18Lbl(), '', AllAddressLabels.GetCityWolfenbuettelLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBoehmStreetwear(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameBoehmStreetwearLbl(), AllAddressLabels.GetAddressHolstenstr63Lbl(), '', AllAddressLabels.GetCitySchenefeldHolsteinLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMuellerTextilhaus(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameMuellerTextilhausLbl(), AllAddressLabels.GetAddressSteinstr11Lbl(), '', AllAddressLabels.GetCityRahdenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrendyModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameTrendyModenLbl(), AllAddressLabels.GetAddressJuedenstr6Lbl(), '', AllAddressLabels.GetCityGoettingenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE654367135Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms21TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSiegerWernbacherKEGN(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameSiegerWernbacherKEGNLbl(), AllAddressLabels.GetAddressVeitscherstr5Lbl(), '', AllAddressLabels.GetCityMitterdorfLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMaximilianBahlo().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionLandVasilios(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFashionLandVasiliosLbl(), AllAddressLabels.GetAddressVogatsikouStr8Lbl(), '', AllAddressLabels.GetCityThessalonikiLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGreece(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentOrfanidisVasilios().Code, Enum::"BET FN Customer Type"::Agent, '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKuzeLenkSPOLSRO(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameKuzeLenkSPOLSROLbl(), AllAddressLabels.GetAddressPresovsko5Lbl(), '', AllAddressLabels.GetCityPilsenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateCzechRepublic(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEsbjergSkindPelzNV(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEsbjergSkindPelzNVLbl(), AllAddressLabels.GetAddressTorvegade37Lbl(), '', AllAddressLabels.GetCityEsbjergLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateDenmark(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentEsbjergSkind().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerJungeModeAuer(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameJungeModeAuerLbl(), AllAddressLabels.GetAddressSalzburgerPlatz21CLbl(), '', AllAddressLabels.GetCityKaprunLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMaximilianBahlo().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVMCJeansSportswear(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameVMCJeansSportswearLbl(), AllAddressLabels.GetAddressRindermarkt8Lbl(), '', AllAddressLabels.GetCityZuerichLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateSwitzerland(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPoeschelModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNamePoeschelModenLbl(), AllAddressLabels.GetAddressSchlossstr14Lbl(), '', AllAddressLabels.GetCityTraunLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMaximilianBahlo().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHuelshoffLeatherFurFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameHuelshoffLeatherFurFashionLbl(), AllAddressLabels.GetAddressNieuwestad93Lbl(), '', AllAddressLabels.GetCityCLLeewardenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateNetherlands(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentNikolaNikolic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSwissStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameSwissStylesLbl(), AllAddressLabels.GetAddressEgerlandstr1Lbl(), '', AllAddressLabels.GetCityForchheimLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionistaCo(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFashionistaCoLbl(), AllAddressLabels.GetAddressPoststrae123Lbl(), '', AllAddressLabels.GetCityAugsburgLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerChicTrendsLtd(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameChicTrendsLtdLbl(), AllAddressLabels.GetAddressRosenstrae54Lbl(), CreateShipmentMethod.CreateWarehouseShipmentMethod()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameChicTrendsLtdLbl(), AllAddressLabels.GetAddressRosenstrae54Lbl(), AllAddressLabels.GetPostCodeNum49293Tok(), AllAddressLabels.GetCityBremenLbl(), CreateShipmentMethod.CreateWarehouseShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE254687456Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), InventoryLabelMgmt.GetHandelLbl(), '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterTypeOfSendDocument(), CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleHubDortmund(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameStyleHubDortmundLbl(), AllAddressLabels.GetAddressFeldweg2Lbl(), AllAddressLabels.GetPostCodeNum44137Tok(), AllAddressLabels.GetCityDortmundLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '232', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEliteCoutureKln(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEliteCoutureKlnLbl(), AllAddressLabels.GetAddressTalstrae4Lbl(), AllAddressLabels.GetPostCodeNum50667Tok(), AllAddressLabels.GetCityKlnLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '162', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerCharmCityFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameCharmCityFashionLbl(), AllAddressLabels.GetAddressKnigstrae22Lbl(), AllAddressLabels.GetPostCodeNum77652Tok(), AllAddressLabels.GetCityOffenburgLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '317', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEleganceEmporiumWiesbaden(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEleganceEmporiumWiesbadenLbl(), AllAddressLabels.GetAddressWaldweg35Lbl(), AllAddressLabels.GetPostCodeNum65183Tok(), AllAddressLabels.GetCityWiesbadenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '196', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRunwayRendezvousLbeck(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameRunwayRendezvousLbeckLbl(), AllAddressLabels.GetAddressRingstrae54Lbl(), AllAddressLabels.GetPostCodeNum23552Tok(), AllAddressLabels.GetCityLbeckLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '165', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerAugsburgAllure(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameAugsburgAllureLbl(), AllAddressLabels.GetAddressBrckenstrae6Lbl(), AllAddressLabels.GetPostCodeNum86150Tok(), AllAddressLabels.GetCityAugsburgLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '247', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDresdenDiva(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameDresdenDivaLbl(), AllAddressLabels.GetAddressHintergasse12Lbl(), AllAddressLabels.GetPostCodeNum01069Tok(), AllAddressLabels.GetCityDresdenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '271', CreateCustomerGroupBuyerRemainingGoods(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeipzigLuxe(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameLeipzigLuxeLbl(), AllAddressLabels.GetAddressDorfstrae38Lbl(), AllAddressLabels.GetPostCodeNum04109Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '300', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinBoutique(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameBerlinBoutiqueLbl(), AllAddressLabels.GetAddressSchillerstrae7Lbl(), AllAddressLabels.GetPostCodeNum12163Tok(), AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '112', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBremenVogue(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameBremenVogueLbl(), AllAddressLabels.GetAddressMozartweg5Lbl(), AllAddressLabels.GetPostCodeNum28195Tok(), AllAddressLabels.GetCityBremenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '107', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHalleHaute(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameHalleHauteLbl(), AllAddressLabels.GetAddressLessingstrae14Lbl(), AllAddressLabels.GetPostCodeNum06108Tok(), AllAddressLabels.GetCityHalleLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '253', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinChic(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameBerlinChicLbl(), AllAddressLabels.GetAddressHerrmannplatz1Lbl(), AllAddressLabels.GetPostCodeNum10967Tok(), AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '101', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEssenEleganceLbl(), AllAddressLabels.GetAddressSchumannstrae6Lbl(), AllAddressLabels.GetPostCodeNum45127Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '129', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHaute(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameHamburgHauteLbl(), AllAddressLabels.GetAddressBismarckstrae4cLbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '149', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDortmundDiva(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameDortmundDivaLbl(), AllAddressLabels.GetAddressEinsteinstrae30Lbl(), AllAddressLabels.GetPostCodeNum44137Tok(), AllAddressLabels.GetCityDortmundLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '119', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerNrnbergNouveau(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameNrnbergNouveauLbl(), AllAddressLabels.GetAddressTalstrae3Lbl(), AllAddressLabels.GetPostCodeNum90402Tok(), AllAddressLabels.GetCityNrnbergLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '176', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinBoutiquePostCode10967(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameBerlinBoutiqueLbl(), AllAddressLabels.GetAddressHerrmanplatz7Lbl(), AllAddressLabels.GetPostCodeNum10967Tok(), AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '101', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKarlsruheChic(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameKarlsruheChicLbl(), AllAddressLabels.GetAddressRosenheimerstrasse147Lbl(), AllAddressLabels.GetPostCodeNum76133Tok(), AllAddressLabels.GetCityKarlsruheLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '158', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHautePostCode76133(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameHamburgHauteLbl(), AllAddressLabels.GetAddressWeselplatz2Lbl(), AllAddressLabels.GetPostCodeNum21073Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '148', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHaven(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameHamburgHavenLbl(), AllAddressLabels.GetAddressOldenburgerweg23Lbl(), AllAddressLabels.GetPostCodeNum22041Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '150', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance1(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEssenElegance1Lbl(), AllAddressLabels.GetAddressLudwigsburgerstrasse2Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStuttgartStyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameStuttgartStyleLbl(), AllAddressLabels.GetAddressChemnitzerplatz27Lbl(), AllAddressLabels.GetPostCodeNum70173Tok(), AllAddressLabels.GetCityStuttgartLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '320', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrierTrend(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameTrierTrendLbl(), AllAddressLabels.GetAddressRheinlandweg46Lbl(), AllAddressLabels.GetPostCodeNum54290Tok(), AllAddressLabels.GetCityTrierLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '261', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGttingenGlam(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameGttingenGlamLbl(), AllAddressLabels.GetAddressJlichplatz43Lbl(), AllAddressLabels.GetPostCodeNum37073Tok(), AllAddressLabels.GetCityGttingenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '141', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRosenheimRunway(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameRosenheimRunwayLbl(), AllAddressLabels.GetAddressHolsteinring12Lbl(), AllAddressLabels.GetPostCodeNum83022Tok(), AllAddressLabels.GetCityRosenheimLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '184', CreateCustomerGroupBuyerRemainingGoods(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGieenGlam(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameGieenGlamLbl(), AllAddressLabels.GetAddressNeukllnerstrasse64Lbl(), AllAddressLabels.GetPostCodeNum35390Tok(), AllAddressLabels.GetCityGieenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '139', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSaarbrckenStyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameSaarbrckenStyleLbl(), AllAddressLabels.GetAddressDortmundplatz15Lbl(), AllAddressLabels.GetPostCodeNum66111Tok(), AllAddressLabels.GetCitySaarbrckenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '186', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMagdeburgMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameMagdeburgModeLbl(), AllAddressLabels.GetAddressHavelallee128Lbl(), AllAddressLabels.GetPostCodeNum39104Tok(), AllAddressLabels.GetCityMagdeburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '301', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBielefeldBoutique(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameBielefeldBoutiqueLbl(), AllAddressLabels.GetAddressWrzburgerstrasse15Lbl(), AllAddressLabels.GetPostCodeNum33602Tok(), AllAddressLabels.GetCityBielefeldLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '103', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegancePostCodeNum45127(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEssenEleganceLbl(), AllAddressLabels.GetAddressMannheimerweg147Lbl(), AllAddressLabels.GetPostCodeNum45127Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMnsterMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameMnsterModeLbl(), AllAddressLabels.GetAddressNeustrelitzplatz47Lbl(), AllAddressLabels.GetPostCodeNum48143Tok(), AllAddressLabels.GetCityMnsterLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '174', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance2(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEssenElegance2Lbl(), AllAddressLabels.GetAddressSauerlandring2Lbl(), CreateShipmentMethod.GetPickupShipmentMethodCode()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEssenElegance2Lbl(), AllAddressLabels.GetAddressSauerlandring2Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), CustomerNameLabels.GetContactJoachimStengerLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance3(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEssenElegance3Lbl(), AllAddressLabels.GetAddressKielstrasse3Lbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEssenElegance3Lbl(), AllAddressLabels.GetAddressKielstrasse3Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90000(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHessenweg6Lbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHessenweg6Lbl(), AllAddressLabels.GetPostCodeNum40764Tok(), AllAddressLabels.GetCityLangenfeldLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', AllAddressLabels.GetAddress2Postfach104142Lbl(), '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90001(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBonnerplatz4Lbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBonnerplatz4Lbl(), AllAddressLabels.GetPostCodeNum40212Tok(), AllAddressLabels.GetCityDsseldorfLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', '');
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90002(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressEmslandallee77Lbl(), CreateShipmentMethod.GetPickupShipmentMethodCode()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressEmslandallee77Lbl(), AllAddressLabels.GetPostCodeNum40764Tok(), AllAddressLabels.GetCityLangenfeldLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90003(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBadenWrttembergstrasse101Lbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBadenWrttembergstrasse101Lbl(), '', AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90004(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressLahnplatz202Lbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressLahnplatz202Lbl(), '', AllAddressLabels.GetCityLangenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90005(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressPaderbornerweg303Lbl(), CreateShipmentMethod.GetPickupShipmentMethodCode()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressPaderbornerweg303Lbl(), '', AllAddressLabels.GetCityHomburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90006(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMnchnerstrasse404Lbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMnchnerstrasse404Lbl(), '', AllAddressLabels.GetCityDornstadtLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKGNord94000(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGNordLbl(), AllAddressLabels.GetAddressMagdeburgerplatz116Lbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGNordLbl(), AllAddressLabels.GetAddressMagdeburgerplatz116Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKGNord94001(): Code[20]
    begin
        if FindCustomer(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGNordLbl(), AllAddressLabels.GetAddressMagdeburgerplatz116Lbl(), CreateShipmentMethod.GetPickupShipmentMethodCode()) then
            exit(FashionCustomerGlobal."No.");

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameEtherealEleganceKGNordLbl(), AllAddressLabels.GetAddressMagdeburgerplatz116Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00070(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameBEDAVLbl(), AllAddressLabels.GetAddressHauptbahnhof1Lbl(), AllAddressLabels.GetPostCodeNum04315Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00120(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameAlpineCoutureGmbHLbl(), AllAddressLabels.GetAddressBergstrae42Lbl(), AllAddressLabels.GetPostCodeNum6020Tok(), AllAddressLabels.GetCityInnsbruckLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00130(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameVividSportswearLbl(), AllAddressLabels.GetAddressSportplatz10Lbl(), AllAddressLabels.GetPostCodeNum5020Tok(), AllAddressLabels.GetCitySalzburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00140(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFashionFootwearZaisenbergerLbl(), AllAddressLabels.GetAddressSchuhgasse3Lbl(), AllAddressLabels.GetPostCodeNum4020Tok(), AllAddressLabels.GetCityLinzLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00160(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameHelmutMllerLbl(), AllAddressLabels.GetAddressHauptstrae5Lbl(), AllAddressLabels.GetPostCodeNum04315Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00180(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameMllerStyleHubGmbHLbl(), AllAddressLabels.GetAddressModestrae12Lbl(), AllAddressLabels.GetPostCodeNum10115Tok(), AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00190(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameTrendyModehausMllerLbl(), AllAddressLabels.GetAddressTextilweg8Lbl(), AllAddressLabels.GetPostCodeNum50667Tok(), AllAddressLabels.GetCityKlnLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00200(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFischersFashionHouseLbl(), AllAddressLabels.GetAddressEleganzstrae15Lbl(), AllAddressLabels.GetPostCodeNum60311Tok(), AllAddressLabels.GetCityFrankfurtLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00220(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameMaxMustermannLbl(), AllAddressLabels.GetAddressMusterstrae1Lbl(), AllAddressLabels.GetPostCodeNum12345Tok(), AllAddressLabels.GetCityMusterstadtLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00230(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameFashionistaPeterLustigLbl(), AllAddressLabels.GetAddressGrneStraе99Lbl(), AllAddressLabels.GetPostCodeNum98765Tok(), AllAddressLabels.GetCityBrstadtLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00310(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameVelvetVogueCreationsGmbHLbl(), AllAddressLabels.GetAddressSamtweg7Lbl(), AllAddressLabels.GetPostCodeNum80331Tok(), AllAddressLabels.GetCityMnchenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDEBI(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameSapphireSilhouettesCoutureLbl(), AllAddressLabels.GetAddressEdelsteinweg22Lbl(), AllAddressLabels.GetPostCodeNum40211Tok(), AllAddressLabels.GetCityDsseldorfLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerIC1020(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameLuxeThreadsEmporiumSalesLbl(), AllAddressLabels.GetAddressSilkevej44Lbl(), AllAddressLabels.GetPostCodeNum2100Tok(), AllAddressLabels.GetCityKbenhavnLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateDenmark(), '', '', '', '', '', CustomerLabels.GetLanguageCodeDANTok(), '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerIC1030(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameSilkSymphonyDesignsLbl(), AllAddressLabels.GetAddressHafenCity88Lbl(), AllAddressLabels.GetPostCodeNum20457Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVAS01(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameVas01Lbl(), AllAddressLabels.GetAddressBismarckstrae4cLbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE974563215Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), CustomerNameLabels.GetContactKarstenSchneiderLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVASG01(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerNameLabels.GetCustomerNameVasG01Lbl(), AllAddressLabels.GetAddressDortmundplatz15Lbl(), AllAddressLabels.GetPostCodeNum44137Tok(), AllAddressLabels.GetCityDortmundLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), CustomerNameLabels.GetContactMarionSchferLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), CustomerLabels.GetCustomerDiscGroupGROSSKUNDETok(), SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, FashionCustomerGlobal."No.", '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;


    procedure IsHeadEstablishmentAndOrganizationUnitTrendyWays()
    begin
        if not FashionCustomerGlobal.Get(CreateCustomerTrendyWaysGmbH()) then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEssenElegance1()
    begin
        if not FashionCustomerGlobal.Get(CreateCustomerEssenElegance1()) then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEssenElegance3()
    begin
        if not FashionCustomerGlobal.Get(CreateCustomerEssenElegance3()) then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG00()
    begin
        if not FashionCustomerGlobal.Get(CreateCustomerEtherealEleganceKG90000()) then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG01()
    begin
        if not FashionCustomerGlobal.Get(CreateCustomerEtherealEleganceKG90001()) then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKGNord()
    begin
        if not FashionCustomerGlobal.Get(CreateCustomerEtherealEleganceKGNord94000()) then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEssenElegance2()
    var
        HeadEstablishmentNo: Code[20];
        OrganizationUnitNo: Code[20];
    begin
        HeadEstablishmentNo := CreateCustomerEssenElegance3();
        OrganizationUnitNo := CreateCustomerEssenElegance2();

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);
            // First set Is Organization Unit to true, so the customer is marked as Organization Unit
            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;
        // Now validate Organization Unit No (TableRelation check will pass because customer is now an Organization Unit)
        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Organization Unit No", OrganizationUnitNo);
            FashionCustomerGlobal.Validate("BET FN Is Customer", true);
            FashionCustomerGlobal.Modify(true);
        end;
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG02()
    var
        HeadEstablishmentNo: Code[20];
        OrganizationUnitNo: Code[20];
    begin
        HeadEstablishmentNo := CreateCustomerEtherealEleganceKG90001();
        OrganizationUnitNo := CreateCustomerEtherealEleganceKG90002();

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Organization Unit No", OrganizationUnitNo);
            FashionCustomerGlobal.Validate("BET FN Is Customer", true);
            FashionCustomerGlobal.Modify(true);
        end;
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG03()
    var
        HeadEstablishmentNo: Code[20];
        OrganizationUnitNo: Code[20];
    begin
        HeadEstablishmentNo := CreateCustomerEtherealEleganceKG90001();
        OrganizationUnitNo := CreateCustomerEtherealEleganceKG90003();

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Organization Unit No", OrganizationUnitNo);
            FashionCustomerGlobal.Validate("BET FN Is Customer", true);
            FashionCustomerGlobal.Modify(true);
        end;
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG04()
    var
        HeadEstablishmentNo: Code[20];
        OrganizationUnitNo: Code[20];
    begin
        HeadEstablishmentNo := CreateCustomerEtherealEleganceKG90001();
        OrganizationUnitNo := CreateCustomerEtherealEleganceKG90004();

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Organization Unit No", OrganizationUnitNo);
            FashionCustomerGlobal.Validate("BET FN Is Customer", true);
            FashionCustomerGlobal.Modify(true);
        end;
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG05()
    var
        HeadEstablishmentNo: Code[20];
        OrganizationUnitNo: Code[20];
    begin
        HeadEstablishmentNo := CreateCustomerEtherealEleganceKG90001();
        OrganizationUnitNo := CreateCustomerEtherealEleganceKG90005();

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Organization Unit No", OrganizationUnitNo);
            FashionCustomerGlobal.Validate("BET FN Is Customer", true);
            FashionCustomerGlobal.Modify(true);
        end;
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG06()
    var
        HeadEstablishmentNo: Code[20];
        OrganizationUnitNo: Code[20];
    begin
        HeadEstablishmentNo := CreateCustomerEtherealEleganceKG90001();
        OrganizationUnitNo := CreateCustomerEtherealEleganceKG90006();

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Organization Unit No", OrganizationUnitNo);
            FashionCustomerGlobal.Validate("BET FN Is Customer", true);
            FashionCustomerGlobal.Modify(true);
        end;
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG()
    var
        HeadEstablishmentNo: Code[20];
        OrganizationUnitNo: Code[20];
    begin
        HeadEstablishmentNo := CreateCustomerEtherealEleganceKGNord94000();
        OrganizationUnitNo := CreateCustomerEtherealEleganceKGNord94001();

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get(OrganizationUnitNo) then begin
            FashionCustomerGlobal.Validate("BET FN Organization Unit No", OrganizationUnitNo);
            FashionCustomerGlobal.Validate("BET FN Is Customer", true);
            FashionCustomerGlobal.Modify(true);
        end;
    end;

    local procedure CreateCustomerGroup(var BETFNCustomerGroup: Record "BET FN Customer Group"; Code: Code[10]; Description: Text[50])
    begin
        if BETFNCustomerGroup.Get(Code) then
            exit;

        BETFNCustomerGroup.Init();
        BETFNCustomerGroup.Validate("Code", Code);
        BETFNCustomerGroup.Validate("Description", Description);
        BETFNCustomerGroup.Insert(true);
    end;

    procedure CreateCustomerGroup004(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup004Tok(), '');
        exit(BETFNCustomerGroupGlobal.Code)
    end;

    procedure CreateCustomerGroupSportsMajorCustomers(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup01Tok(), CustomerLabels.GetSportsMajorCustomersLbl());
        exit(BETFNCustomerGroupGlobal.Code)
    end;

    procedure CreateCustomerGroupFranchiseStores(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup02Tok(), CustomerLabels.GetFranchiseStoresLbl());
        exit(BETFNCustomerGroupGlobal.Code)
    end;

    procedure CreateCustomerGroupMultilabel(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup03Tok(), CustomerLabels.GetMultilabelLbl());
        exit(BETFNCustomerGroupGlobal.Code)
    end;

    procedure CreateCustomerGroupBoutiques(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup05Tok(), CustomerLabels.GetBoutiquesLbl());
        exit(BETFNCustomerGroupGlobal.Code)
    end;

    procedure CreateCustomerGroupShopInShopSystem(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup05Tok(), CustomerLabels.GetShopInShopSystemLbl());
        exit(BETFNCustomerGroupGlobal.Code)
    end;

    procedure CreateCustomerGroupMarketplace(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup06Tok(), CustomerLabels.GetMarketplaceLbl());
        exit(BETFNCustomerGroupGlobal.Code)
    end;

    procedure CreateCustomerGroupBuyerRemainingGoods(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup07Tok(), CustomerLabels.GetBuyerRemainingGoodsLbl());
        exit(BETFNCustomerGroupGlobal.Code)
    end;

    procedure CreateCustomerGroupOutlet(): Code[20]
    begin
        Clear(BETFNCustomerGroupGlobal);
        CreateCustomerGroup(BETFNCustomerGroupGlobal, CustomerLabels.GetCustomerGroup08Tok(), CustomerLabels.GetOutletLbl());
        exit(BETFNCustomerGroupGlobal.Code)
    end;


    local procedure InsertStandardData(var Customer: Record "Customer"; Name: Text[100]; Address: Text[100];
    PostCode: Code[20]; City: Text[30]; ShipmentMethodCode: Code[10]; County: Text[30];
    CurrencyCode: Code[10]; CountryRegionCode: Code[10];
    LocationCode: Code[10]; VATRegistrationNo: Text[20]; TerritoryCode: Code[10];
    Address2: Text[50]; GLN: Text[13]; LanguageCode: Code[10]; Contact: Text[100];
    CustomerPostingGroup: Code[20]; GenBusPostingGroup: Code[20];
    PaymentTermsCode: Code[10]; CustomerDiscGroup: Code[20]; SalespersonCode: Code[20])
    var
        CustomerPriceGroup: Codeunit "Create Customer Price Group";

    begin
        if not DemoDataSetup.Get() then
            DemoDataSetup.Init();

        if CurrencyCode = DemoDataSetup."Currency Code" then
            CurrencyCode := '';

        // Check if customer already exists to avoid duplicate contact business relations
        if FindCustomer(Customer, Name, Address, ShipmentMethodCode) then
            exit;

        Customer.Init();
        Customer.Validate(Name, Name);
        Customer.Validate(Address, Address);
        if CountryRegionCode = DemoDataSetup."Country/Region Code" then
            Customer.Validate("Country/Region Code", '')
        else
            Customer.Validate("Country/Region Code", CountryRegionCode);
        Customer.Validate("Post Code", PostCode);
        Customer.Validate(City, City);
        Customer.Validate("Currency Code", CurrencyCode);
        Customer.Validate("Shipment Method Code", ShipmentMethodCode);
        Customer.Validate("Combine Shipments", true);
        Customer.Validate("Print Statements", true);
        Customer.Validate("Address 2", Address2);
        Customer.Validate(County, County);
        Customer.Validate("Customer Price Group", CustomerPriceGroup.CreateWholesaleGermany());

        case PreviousCurrencyCode of
            CurrencyCode:
                Counter := Counter + 1;
            else begin
                PreviousCurrencyCode := CurrencyCode;
                Counter := 1;
            end;
        end;

        AssignPaymentAndDiscountGroup(Customer, PaymentTermsCode, CustomerDiscGroup);

        Customer.Validate("Location Code", LocationCode);
        // Avoid duplicate VAT info dialog during demo data generation.
        Customer."VAT Registration No." := VATRegistrationNo;
        Customer.Validate(GLN, GLN);

        Customer.Validate("Salesperson Code", SalespersonCode);

        Customer.Validate("Customer Posting Group", CustomerPostingGroup);
        Customer.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
        Customer.Validate("Language Code", LanguageCode);
        Customer.Validate("Territory Code", TerritoryCode);
        Customer.Insert(true);

        Customer.Validate(Contact, Contact);
        Customer.Modify(true);
    end;

    // Customer numbers come from the number series; Post Code/City are not part of the key because their validation may normalize them
    local procedure FindCustomer(var Customer: Record Customer; Name: Text[100]; Address: Text[100]; ShipmentMethodCode: Code[10]) Found: Boolean
    begin
        Customer.Reset();
        Customer.SetRange(Name, Name);
        Customer.SetRange(Address, Address);
        Customer.SetRange("Shipment Method Code", ShipmentMethodCode);
        Found := Customer.FindFirst();
        Customer.Reset();
    end;

    local procedure AssignPaymentAndDiscountGroup(var Customer: Record Customer; PaymentTermsCode: Code[10]; CustomerDiscGroup: Code[20])
    begin
        case (Counter - 1) mod 3 of
            0:
                Customer.Validate("Payment Terms Code", PaymentTermsCode);
            1:
                begin
                    Customer.Validate("Customer Disc. Group", CustomerPriceGroupModule.CreateCustomerDiscountGroupRetailDisc());
                    Customer.Validate("Payment Terms Code", PaymentTermsCode);
                end;
            2:
                begin
                    Customer.Validate("Customer Disc. Group", CustomerDiscGroup);
                    Customer.Validate("Payment Terms Code", PaymentTermsCode);
                end;
        end;
    end;

    local procedure InsertFashionData(
        var Customer: Record Customer;
        No: Code[20];
        TypeOfSendCrMemo: Code[10];
        TypeOfSendInvoice: Code[10];
        AgentNo: Code[20];
        CustomerType: Enum "BET FN Customer Type";
        BranchNo: Code[10];
        CustomerGroup: Code[20];
        EDIPartnerCode: Code[10];
        CustomerBlockRsnCode: Code[10];
        IsCustomer: Boolean
    )
    begin
        if not Customer.Get(No) then
            exit;
        Customer.Validate("BET FN Type Of Send Cr Memo", TypeOfSendCrMemo);
        Customer.Validate("BET FN Type Of Send Invoice", TypeOfSendInvoice);
        Customer.Validate("BET FN Agent No", AgentNo);
        Customer.Validate("BET FN Customer Type", CustomerType);
        Customer.Validate("BET FN Branch No", BranchNo);
        Customer.Validate("BET FN Customer Group", CustomerGroup);
        Customer."BET FN EDI Partner Code" := EDIPartnerCode; //TODO --> Edi Module not create yet --> Customer.Validate("BET FN EDI Partner Code", EDIPartnerCode);
        Customer."BET FN Customer Block Rsn Code" := CustomerBlockRsnCode; //don't validate --> Question: Do you want to use the Customer Block Reason --> unnecessary validation
        Customer."BET FN Is Customer" := IsCustomer; // get error when validating #47919
        // The OnValidate trigger for "BET FN Is Customer" currently raises an error in this batch-creation
        // scenario because required preconditions are not met (see issue #47919). Until the validation
        // logic is adjusted to support this creation flow, we bypass the trigger here to avoid blocking
        // customer creation while accepting the risk that related validation logic will not run.
        Customer.Modify(true);
    end;

    // Customer Block Reason Codes

    local procedure AddCustomerBlockReasonCode(var Customer: Record Customer; No: Code[20]; CustomerBlockRsnCode: Code[10])
    begin
        if not Customer.Get(No) then
            exit;
        Customer."BET FN Customer Block Rsn Code" := CustomerBlockRsnCode; //don't validate --> Question: Do you want to use the Customer Block Reason --> unnecessary validation
        Customer.Modify(true);
    end;

    procedure AddCustomerStyleFiestaBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CreateCustomerStyleFiesta(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerPowerModeGmbHBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CreateCustomerPowerModeGmbH(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerMeyerRolandBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CreateCustomerMeyerRoland(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerSiegerWernbacherKEGNBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CreateCustomerSiegerWernbacherKEGN(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerEsbjergSkindPelzNVBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CreateCustomerEsbjergSkindPelzNV(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerJungeModeAuerBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CreateCustomerJungeModeAuer(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerMaxMustermannBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CreateCustomerD00220(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerVelvetVogueCreationsGmbHBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CreateCustomerD00310(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;
}


