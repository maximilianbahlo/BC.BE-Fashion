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
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum10001Tok()) then
            exit(CustomerLabels.GetCustomerNum10001Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10001Tok(), CustomerNameLabels.GetCustomerNameFashionXpressLbl(), AllAddressLabels.GetAddressBachstrae123Lbl(), '', AllAddressLabels.GetCityDuesseldorfLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE123456789Tok(), '', '', '', '', '', SharedLabelProvider.GetInlandLbl(), SharedLabelProvider.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10001Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrendyWaysGmbH(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum10200Tok()) then
            exit(CustomerLabels.GetCustomerNum10200Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10200Tok(), CustomerNameLabels.GetCustomerNameTrendyWaysGmbHLbl(), AllAddressLabels.GetAddressKarlLiebknechtStrae456Lbl(), AllAddressLabels.GetPostCodeNum81243Tok(), AllAddressLabels.GetCityMuenchenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), LocationModule.CreateLocationCentralWarehouseWholesale(), CustomerLabels.GetVATDE123456780Tok(), '', '', CustomerLabels.GetGLNNum9012345000004Tok(), '', CustomerNameLabels.GetContactMartinPeterLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10200Tok(), FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', CreateCustomerGroupSportsMajorCustomers(), Format(CreateAgent.CreateAgentMaximilianBahlo().Code), '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerActiveChicKG(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum10300Tok()) then
            exit(CustomerLabels.GetCustomerNum10300Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10300Tok(), CustomerNameLabels.GetCustomerNameActiveChicKGLbl(), AllAddressLabels.GetAddressGeorgSchwarzStrae789Lbl(), AllAddressLabels.GetPostCodeNum97070Tok(), AllAddressLabels.GetCityWrzburgLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE547562258Tok(), '', '', '', '', CustomerNameLabels.GetContactMarionSchferLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), CustomerLabels.GetCustomerDiscGroupGROSSKUNDETok(), '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10300Tok(), FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterTypeOfSendDocument(), CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSportSphereGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10400Tok(), CustomerNameLabels.GetCustomerNameSportSphereGmbHLbl(), AllAddressLabels.GetAddressGeorgSchumannStrae101Lbl(), AllAddressLabels.GetPostCodeNum60313Tok(), AllAddressLabels.GetCityFrankfurtMainLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE744512345Tok(), '', '', '', '', CustomerNameLabels.GetContactKarstenSchneiderLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms21TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10400Tok(), FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterMailTypeOfSendDocument(), CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerActiveWearGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11000Tok(), CustomerNameLabels.GetCustomerNameActiveWearGmbHLbl(), AllAddressLabels.GetAddressAugustBebelStrae201Lbl(), AllAddressLabels.GetPostCodeNum04228Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE974563215Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionHub(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11402Tok(), CustomerNameLabels.GetCustomerNameFashionHubLbl(), AllAddressLabels.GetAddressKurtEisnerStrae301Lbl(), '', AllAddressLabels.GetCityBuehlLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287019Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11402Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUrbanLifestyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11405Tok(), CustomerNameLabels.GetCustomerNameUrbanLifestyleLbl(), AllAddressLabels.GetAddressBrgerstrae85Lbl(), '', AllAddressLabels.GetCityAscherslebenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), LocationModule.CreateLocationCentralWarehouseWholesale(), CustomerLabels.GetVATDE852147963Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms7TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11405Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleFiesta(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11412Tok(), CustomerNameLabels.GetCustomerNameStyleFiestaLbl(), AllAddressLabels.GetAddressLutherplatz141Lbl(), '', AllAddressLabels.GetCityRoemhildLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11412Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionFusion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11438Tok(), CustomerNameLabels.GetCustomerNameFashionFusionLbl(), AllAddressLabels.GetAddressMozartweg24Lbl(), '', AllAddressLabels.GetCityFuldaLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11438Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeatherCrafts(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11440Tok(), CustomerNameLabels.GetCustomerNameLeatherCraftsLbl(), AllAddressLabels.GetAddressBeethovenstrae22Lbl(), '', AllAddressLabels.GetCityFriedlandLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11440Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleSynergyGmbHCo(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11465Tok(), CustomerNameLabels.GetCustomerNameStyleSynergyGmbHCoLbl(), AllAddressLabels.GetAddressSchlossstrae37Lbl(), '', AllAddressLabels.GetCityStuttgartLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11465Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUrbanEleganceGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11467Tok(), CustomerNameLabels.GetCustomerNameUrbanEleganceGmbHLbl(), AllAddressLabels.GetAddressBrgerplatz122Lbl(), '', AllAddressLabels.GetCityLuedinghausenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11467Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPassageStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11469Tok(), CustomerNameLabels.GetCustomerNamePassageStylesLbl(), AllAddressLabels.GetAddressSchillerweg81Lbl(), '', AllAddressLabels.GetCityWissenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11469Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKingCouture(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11477Tok(), CustomerNameLabels.GetCustomerNameKingCoutureLbl(), AllAddressLabels.GetAddressGoetheplatz30Lbl(), '', AllAddressLabels.GetCityMuensterLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11477Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerJeanDesigns(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11484Tok(), CustomerNameLabels.GetCustomerNameJeanDesignsLbl(), AllAddressLabels.GetAddressWettinerstrae181Lbl(), '', AllAddressLabels.GetCitySchweinfurtLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE456798321Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms7TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11484Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMontanaStyleMeidGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11492Tok(), CustomerNameLabels.GetCustomerNameMontanaStyleMeidGmbHLbl(), AllAddressLabels.GetAddressGoetheplatz157Lbl(), '', AllAddressLabels.GetCityGiessenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11492Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerProFashionLine(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11498Tok(), CustomerNameLabels.GetCustomerNameProFashionLineLbl(), AllAddressLabels.GetAddressKirchstrae80Lbl(), '', AllAddressLabels.GetCityUntergriesbachLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11498Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRackstyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11501Tok(), CustomerNameLabels.GetCustomerNameRackstyleLbl(), AllAddressLabels.GetAddressGartenstrae3Lbl(), '', AllAddressLabels.GetCityDarscheidLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11501Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRodeoFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11525Tok(), CustomerNameLabels.GetCustomerNameRodeoFashionLbl(), AllAddressLabels.GetAddressLindenstrae1Lbl(), '', AllAddressLabels.GetCityGoeppingenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287020Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11525Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPolsadoroStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11531Tok(), CustomerNameLabels.GetCustomerNamePolsadoroStylesLbl(), AllAddressLabels.GetAddressBergstrae78Lbl(), '', AllAddressLabels.GetCityHammLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11531Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPowerModeGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11538Tok(), CustomerNameLabels.GetCustomerNamePowerModeGmbHLbl(), AllAddressLabels.GetAddressFriedenstrae33Lbl(), '', AllAddressLabels.GetCityTuttlingenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11538Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPropaChicGroup(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11561Tok(), CustomerNameLabels.GetCustomerNamePropaChicGroupLbl(), AllAddressLabels.GetAddressNum10GGlamourStrNFashionLbl(), '', AllAddressLabels.GetCityAthenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGreece(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11561Tok(), '', '', CreateAgent.CreateAgentOrfanidisVasilios().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPuppelStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11566Tok(), CustomerNameLabels.GetCustomerNamePuppelStylesLbl(), AllAddressLabels.GetAddressPostfach1169Lbl(), '', AllAddressLabels.GetCityNeuWulmstorfLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11566Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDenimDestinyWiewel(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11626Tok(), CustomerNameLabels.GetCustomerNameDenimDestinyWiewelLbl(), AllAddressLabels.GetAddressHauptstrae1Lbl(), '', AllAddressLabels.GetCityOeldeLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11626Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeatherTrendsShop(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11629Tok(), CustomerNameLabels.GetCustomerNameLeatherTrendsShopLbl(), AllAddressLabels.GetAddressMarktstrae6aLbl(), '', AllAddressLabels.GetCitySiegburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11629Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPaulChicenkofer(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11630Tok(), CustomerNameLabels.GetCustomerNamePaulChicenkoferLbl(), AllAddressLabels.GetAddressMhlenweg1501Lbl(), '', AllAddressLabels.GetCityKenzingenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11630Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVogueDesignsLtd(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11633Tok(), CustomerNameLabels.GetCustomerNameVogueDesignsLtdLbl(), AllAddressLabels.GetAddressPlazaAve1101Lbl(), '', AllAddressLabels.GetCityLondonW86NALbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateUnitedKingdom(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11633Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEuroStylePoint(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11634Tok(), CustomerNameLabels.GetCustomerNameEuroStylePointLbl(), AllAddressLabels.GetAddressKruindersweg94Lbl(), '', AllAddressLabels.GetCityMaasmechelenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateBelgium(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11634Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDenimHubTradingHouse(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11635Tok(), CustomerNameLabels.GetCustomerNameDenimHubTradingHouseLbl(), AllAddressLabels.GetAddressBcsiu250Lbl(), '', 'Budapest', CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateHungary(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11635Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMaggies(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11662Tok(), CustomerNameLabels.GetCustomerNameMaggiesLbl(), AllAddressLabels.GetAddressBahnhofstrasse971Lbl(), '', AllAddressLabels.GetCityKrumbachLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11662Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFurStylePelzhaus(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11700Tok(), CustomerNameLabels.GetCustomerNameFurStylePelzhausLbl(), AllAddressLabels.GetAddressHauptstr17aLbl(), '', AllAddressLabels.GetCityTahlheimLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11700Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDaniel(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11705Tok(), CustomerNameLabels.GetCustomerNameDanielLbl(), AllAddressLabels.GetPostCodeMarktplatz27Tok(), '', 'Hennef', CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11705Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerWildWestShop(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11707Tok(), CustomerNameLabels.GetCustomerNameWildWestShopLbl(), AllAddressLabels.GetAddressMarienstr14Lbl(), '', AllAddressLabels.GetCityGelsenkirchenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11707Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerCityChicModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11708Tok(), CustomerNameLabels.GetCustomerNameCityChicModenLbl(), AllAddressLabels.GetAddressAeussereZwickauerStr41Lbl(), '', AllAddressLabels.GetCityZwickauLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE951753846Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11708Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerAmericanBase(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11712Tok(), CustomerNameLabels.GetCustomerNameAmericanBaseLbl(), AllAddressLabels.GetAddressHottingawei1aLbl(), '', AllAddressLabels.GetCityWommelsLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateNetherlands(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11712Tok(), '', '', CreateAgent.CreateAgentNikolaNikolic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerChicJeansMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11718Tok(), CustomerNameLabels.GetCustomerNameChicJeansModeLbl(), AllAddressLabels.GetAddressRosenstr25Lbl(), '', AllAddressLabels.GetCityPaderbornLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11718Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerWinklerMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11719Tok(), CustomerNameLabels.GetCustomerNameWinklerModeLbl(), AllAddressLabels.GetAddressMarkt5Lbl(), '', AllAddressLabels.GetCityGlauchauLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11719Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMeyerRoland(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11720Tok(), CustomerNameLabels.GetCustomerNameMeyerRolandLbl(), AllAddressLabels.GetAddressMuehlenkamp48Lbl(), '', AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11720Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGachTrachtenmoden(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11721Tok(), CustomerNameLabels.GetCustomerNameGachTrachtenmodenLbl(), AllAddressLabels.GetAddressKirchenstr2Lbl(), '', AllAddressLabels.GetCityBrannenburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11721Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUSStockJeansCamping(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11729Tok(), CustomerNameLabels.GetCustomerNameUSStockJeansCampingLbl(), AllAddressLabels.GetAddressImSommerfeld18Lbl(), '', AllAddressLabels.GetCityWolfenbuettelLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11729Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBoehmStreetwear(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11735Tok(), CustomerNameLabels.GetCustomerNameBoehmStreetwearLbl(), AllAddressLabels.GetAddressHolstenstr63Lbl(), '', AllAddressLabels.GetCitySchenefeldHolsteinLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11735Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMuellerTextilhaus(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11737Tok(), CustomerNameLabels.GetCustomerNameMuellerTextilhausLbl(), AllAddressLabels.GetAddressSteinstr11Lbl(), '', AllAddressLabels.GetCityRahdenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11737Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrendyModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12000Tok(), CustomerNameLabels.GetCustomerNameTrendyModenLbl(), AllAddressLabels.GetAddressJuedenstr6Lbl(), '', AllAddressLabels.GetCityGoettingenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE654367135Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms21TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12000Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSiegerWernbacherKEGN(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12523Tok(), CustomerNameLabels.GetCustomerNameSiegerWernbacherKEGNLbl(), AllAddressLabels.GetAddressVeitscherstr5Lbl(), '', AllAddressLabels.GetCityMitterdorfLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12523Tok(), '', '', CreateAgent.CreateAgentMaximilianBahlo().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionLandVasilios(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14455Tok(), CustomerNameLabels.GetCustomerNameFashionLandVasiliosLbl(), AllAddressLabels.GetAddressVogatsikouStr8Lbl(), '', AllAddressLabels.GetCityThessalonikiLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGreece(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14455Tok(), '', '', CreateAgent.CreateAgentOrfanidisVasilios().Code, Enum::"BET FN Customer Type"::Agent, '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKuzeLenkSPOLSRO(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14471Tok(), CustomerNameLabels.GetCustomerNameKuzeLenkSPOLSROLbl(), AllAddressLabels.GetAddressPresovsko5Lbl(), '', AllAddressLabels.GetCityPilsenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateCzechRepublic(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14471Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEsbjergSkindPelzNV(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14478Tok(), CustomerNameLabels.GetCustomerNameEsbjergSkindPelzNVLbl(), AllAddressLabels.GetAddressTorvegade37Lbl(), '', AllAddressLabels.GetCityEsbjergLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateDenmark(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14478Tok(), '', '', CreateAgent.CreateAgentEsbjergSkind().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerJungeModeAuer(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14528Tok(), CustomerNameLabels.GetCustomerNameJungeModeAuerLbl(), AllAddressLabels.GetAddressSalzburgerPlatz21CLbl(), '', AllAddressLabels.GetCityKaprunLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14528Tok(), '', '', CreateAgent.CreateAgentMaximilianBahlo().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVMCJeansSportswear(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14571Tok(), CustomerNameLabels.GetCustomerNameVMCJeansSportswearLbl(), AllAddressLabels.GetAddressRindermarkt8Lbl(), '', AllAddressLabels.GetCityZuerichLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateSwitzerland(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14571Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPoeschelModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16429Tok(), CustomerNameLabels.GetCustomerNamePoeschelModenLbl(), AllAddressLabels.GetAddressSchlossstr14Lbl(), '', AllAddressLabels.GetCityTraunLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16429Tok(), '', '', CreateAgent.CreateAgentMaximilianBahlo().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHuelshoffLeatherFurFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16820Tok(), CustomerNameLabels.GetCustomerNameHuelshoffLeatherFurFashionLbl(), AllAddressLabels.GetAddressNieuwestad93Lbl(), '', AllAddressLabels.GetCityCLLeewardenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateNetherlands(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16820Tok(), '', '', CreateAgent.CreateAgentNikolaNikolic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSwissStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16824Tok(), CustomerNameLabels.GetCustomerNameSwissStylesLbl(), AllAddressLabels.GetAddressEgerlandstr1Lbl(), '', AllAddressLabels.GetCityForchheimLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16824Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionistaCo(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16825Tok(), CustomerNameLabels.GetCustomerNameFashionistaCoLbl(), AllAddressLabels.GetAddressPoststrae123Lbl(), '', AllAddressLabels.GetCityAugsburgLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16825Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerChicTrendsLtd(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum20001Tok()) then
            exit(CustomerLabels.GetCustomerNum20001Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum20001Tok(), CustomerNameLabels.GetCustomerNameChicTrendsLtdLbl(), AllAddressLabels.GetAddressRosenstrae54Lbl(), AllAddressLabels.GetPostCodeNum49293Tok(), AllAddressLabels.GetCityBremenLbl(), CreateShipmentMethod.CreateWarehouseShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE254687456Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), InventoryLabelMgmt.GetHandelLbl(), '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum20001Tok(), FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterTypeOfSendDocument(), CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleHubDortmund(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52700Tok(), CustomerNameLabels.GetCustomerNameStyleHubDortmundLbl(), AllAddressLabels.GetAddressFeldweg2Lbl(), AllAddressLabels.GetPostCodeNum44137Tok(), AllAddressLabels.GetCityDortmundLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52700Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '232', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEliteCoutureKln(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52701Tok(), CustomerNameLabels.GetCustomerNameEliteCoutureKlnLbl(), AllAddressLabels.GetAddressTalstrae4Lbl(), AllAddressLabels.GetPostCodeNum50667Tok(), AllAddressLabels.GetCityKlnLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52701Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '162', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerCharmCityFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52702Tok(), CustomerNameLabels.GetCustomerNameCharmCityFashionLbl(), AllAddressLabels.GetAddressKnigstrae22Lbl(), AllAddressLabels.GetPostCodeNum77652Tok(), AllAddressLabels.GetCityOffenburgLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52702Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '317', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEleganceEmporiumWiesbaden(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52703Tok(), CustomerNameLabels.GetCustomerNameEleganceEmporiumWiesbadenLbl(), AllAddressLabels.GetAddressWaldweg35Lbl(), AllAddressLabels.GetPostCodeNum65183Tok(), AllAddressLabels.GetCityWiesbadenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52703Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '196', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRunwayRendezvousLbeck(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53604Tok(), CustomerNameLabels.GetCustomerNameRunwayRendezvousLbeckLbl(), AllAddressLabels.GetAddressRingstrae54Lbl(), AllAddressLabels.GetPostCodeNum23552Tok(), AllAddressLabels.GetCityLbeckLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53604Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '165', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerAugsburgAllure(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53606Tok(), CustomerNameLabels.GetCustomerNameAugsburgAllureLbl(), AllAddressLabels.GetAddressBrckenstrae6Lbl(), AllAddressLabels.GetPostCodeNum86150Tok(), AllAddressLabels.GetCityAugsburgLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53606Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '247', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDresdenDiva(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53607Tok(), CustomerNameLabels.GetCustomerNameDresdenDivaLbl(), AllAddressLabels.GetAddressHintergasse12Lbl(), AllAddressLabels.GetPostCodeNum01069Tok(), AllAddressLabels.GetCityDresdenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53607Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '271', CreateCustomerGroupBuyerRemainingGoods(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeipzigLuxe(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53608Tok(), CustomerNameLabels.GetCustomerNameLeipzigLuxeLbl(), AllAddressLabels.GetAddressDorfstrae38Lbl(), AllAddressLabels.GetPostCodeNum04109Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53608Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '300', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinBoutique(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53609Tok(), CustomerNameLabels.GetCustomerNameBerlinBoutiqueLbl(), AllAddressLabels.GetAddressSchillerstrae7Lbl(), AllAddressLabels.GetPostCodeNum12163Tok(), AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53609Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '112', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBremenVogue(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53611Tok(), CustomerNameLabels.GetCustomerNameBremenVogueLbl(), AllAddressLabels.GetAddressMozartweg5Lbl(), AllAddressLabels.GetPostCodeNum28195Tok(), AllAddressLabels.GetCityBremenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53611Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '107', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHalleHaute(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53612Tok(), CustomerNameLabels.GetCustomerNameHalleHauteLbl(), AllAddressLabels.GetAddressLessingstrae14Lbl(), AllAddressLabels.GetPostCodeNum06108Tok(), AllAddressLabels.GetCityHalleLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53612Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '253', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinChic(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53613Tok(), CustomerNameLabels.GetCustomerNameBerlinChicLbl(), AllAddressLabels.GetAddressHerrmannplatz1Lbl(), AllAddressLabels.GetPostCodeNum10967Tok(), AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53613Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '101', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53614Tok(), CustomerNameLabels.GetCustomerNameEssenEleganceLbl(), AllAddressLabels.GetAddressSchumannstrae6Lbl(), AllAddressLabels.GetPostCodeNum45127Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53614Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '129', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHaute(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53615Tok(), CustomerNameLabels.GetCustomerNameHamburgHauteLbl(), AllAddressLabels.GetAddressBismarckstrae4cLbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53615Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '149', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDortmundDiva(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53617Tok(), CustomerNameLabels.GetCustomerNameDortmundDivaLbl(), AllAddressLabels.GetAddressEinsteinstrae30Lbl(), AllAddressLabels.GetPostCodeNum44137Tok(), AllAddressLabels.GetCityDortmundLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53617Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '119', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerNrnbergNouveau(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53626Tok(), CustomerNameLabels.GetCustomerNameNrnbergNouveauLbl(), AllAddressLabels.GetAddressTalstrae3Lbl(), AllAddressLabels.GetPostCodeNum90402Tok(), AllAddressLabels.GetCityNrnbergLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53626Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '176', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinBoutiquePostCode10967(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53627Tok(), CustomerNameLabels.GetCustomerNameBerlinBoutiqueLbl(), AllAddressLabels.GetAddressHerrmanplatz7Lbl(), AllAddressLabels.GetPostCodeNum10967Tok(), AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53627Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '101', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKarlsruheChic(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53631Tok(), CustomerNameLabels.GetCustomerNameKarlsruheChicLbl(), AllAddressLabels.GetAddressRosenheimerstrasse147Lbl(), AllAddressLabels.GetPostCodeNum76133Tok(), AllAddressLabels.GetCityKarlsruheLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53631Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '158', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHautePostCode76133(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53635Tok(), CustomerNameLabels.GetCustomerNameHamburgHauteLbl(), AllAddressLabels.GetAddressWeselplatz2Lbl(), AllAddressLabels.GetPostCodeNum21073Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53635Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '148', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHaven(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53636Tok(), CustomerNameLabels.GetCustomerNameHamburgHavenLbl(), AllAddressLabels.GetAddressOldenburgerweg23Lbl(), AllAddressLabels.GetPostCodeNum22041Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53636Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '150', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance1(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53637Tok(), CustomerNameLabels.GetCustomerNameEssenElegance1Lbl(), AllAddressLabels.GetAddressLudwigsburgerstrasse2Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53637Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStuttgartStyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53639Tok(), CustomerNameLabels.GetCustomerNameStuttgartStyleLbl(), AllAddressLabels.GetAddressChemnitzerplatz27Lbl(), AllAddressLabels.GetPostCodeNum70173Tok(), AllAddressLabels.GetCityStuttgartLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53639Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '320', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrierTrend(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53641Tok(), CustomerNameLabels.GetCustomerNameTrierTrendLbl(), AllAddressLabels.GetAddressRheinlandweg46Lbl(), AllAddressLabels.GetPostCodeNum54290Tok(), AllAddressLabels.GetCityTrierLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53641Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '261', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGttingenGlam(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53643Tok(), CustomerNameLabels.GetCustomerNameGttingenGlamLbl(), AllAddressLabels.GetAddressJlichplatz43Lbl(), AllAddressLabels.GetPostCodeNum37073Tok(), AllAddressLabels.GetCityGttingenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53643Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '141', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRosenheimRunway(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53645Tok(), CustomerNameLabels.GetCustomerNameRosenheimRunwayLbl(), AllAddressLabels.GetAddressHolsteinring12Lbl(), AllAddressLabels.GetPostCodeNum83022Tok(), AllAddressLabels.GetCityRosenheimLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53645Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '184', CreateCustomerGroupBuyerRemainingGoods(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGieenGlam(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53646Tok(), CustomerNameLabels.GetCustomerNameGieenGlamLbl(), AllAddressLabels.GetAddressNeukllnerstrasse64Lbl(), AllAddressLabels.GetPostCodeNum35390Tok(), AllAddressLabels.GetCityGieenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53646Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '139', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSaarbrckenStyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53650Tok(), CustomerNameLabels.GetCustomerNameSaarbrckenStyleLbl(), AllAddressLabels.GetAddressDortmundplatz15Lbl(), AllAddressLabels.GetPostCodeNum66111Tok(), AllAddressLabels.GetCitySaarbrckenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53650Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '186', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMagdeburgMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53658Tok(), CustomerNameLabels.GetCustomerNameMagdeburgModeLbl(), AllAddressLabels.GetAddressHavelallee128Lbl(), AllAddressLabels.GetPostCodeNum39104Tok(), AllAddressLabels.GetCityMagdeburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53658Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '301', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBielefeldBoutique(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53660Tok(), CustomerNameLabels.GetCustomerNameBielefeldBoutiqueLbl(), AllAddressLabels.GetAddressWrzburgerstrasse15Lbl(), AllAddressLabels.GetPostCodeNum33602Tok(), AllAddressLabels.GetCityBielefeldLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53660Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '103', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegancePostCodeNum45127(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53661Tok(), CustomerNameLabels.GetCustomerNameEssenEleganceLbl(), AllAddressLabels.GetAddressMannheimerweg147Lbl(), AllAddressLabels.GetPostCodeNum45127Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMnsterMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53662Tok(), CustomerNameLabels.GetCustomerNameMnsterModeLbl(), AllAddressLabels.GetAddressNeustrelitzplatz47Lbl(), AllAddressLabels.GetPostCodeNum48143Tok(), AllAddressLabels.GetCityMnsterLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53662Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '174', '', 'BETERNA', '', true);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance2(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum54781Tok()) then
            exit(CustomerLabels.GetCustomerNum54781Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum54781Tok(), CustomerNameLabels.GetCustomerNameEssenElegance2Lbl(), AllAddressLabels.GetAddressSauerlandring2Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), CustomerNameLabels.GetContactJoachimStengerLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum54781Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance3(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum54782Tok()) then
            exit(CustomerLabels.GetCustomerNum54782Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum54782Tok(), CustomerNameLabels.GetCustomerNameEssenElegance3Lbl(), AllAddressLabels.GetAddressKielstrasse3Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum54782Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90000(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum90000Tok()) then
            exit(CustomerLabels.GetCustomerNum90000Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90000Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHessenweg6Lbl(), AllAddressLabels.GetPostCodeNum40764Tok(), AllAddressLabels.GetCityLangenfeldLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', AllAddressLabels.GetAddress2Postfach104142Lbl(), '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90000Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90001(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum90001Tok()) then
            exit(CustomerLabels.GetCustomerNum90001Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90001Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBonnerplatz4Lbl(), AllAddressLabels.GetPostCodeNum40212Tok(), AllAddressLabels.GetCityDsseldorfLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', '');
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90002(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum90002Tok()) then
            exit(CustomerLabels.GetCustomerNum90002Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90002Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressEmslandallee77Lbl(), AllAddressLabels.GetPostCodeNum40764Tok(), AllAddressLabels.GetCityLangenfeldLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90002Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90003(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum90003Tok()) then
            exit(CustomerLabels.GetCustomerNum90003Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90003Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBadenWrttembergstrasse101Lbl(), '', AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90003Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90004(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum90004Tok()) then
            exit(CustomerLabels.GetCustomerNum90004Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90004Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressLahnplatz202Lbl(), '', AllAddressLabels.GetCityLangenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90004Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90005(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum90005Tok()) then
            exit(CustomerLabels.GetCustomerNum90005Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90005Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressPaderbornerweg303Lbl(), '', AllAddressLabels.GetCityHomburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90005Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90006(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum90006Tok()) then
            exit(CustomerLabels.GetCustomerNum90006Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90006Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMnchnerstrasse404Lbl(), '', AllAddressLabels.GetCityDornstadtLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90006Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKGNord94000(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum94000Tok()) then
            exit(CustomerLabels.GetCustomerNum94000Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94000Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGNordLbl(), AllAddressLabels.GetAddressMagdeburgerplatz116Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94000Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKGNord94001(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum94001Tok()) then
            exit(CustomerLabels.GetCustomerNum94001Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94001Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGNordLbl(), AllAddressLabels.GetAddressMagdeburgerplatz116Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94001Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00070(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00070Tok(), CustomerNameLabels.GetCustomerNameBEDAVLbl(), AllAddressLabels.GetAddressHauptbahnhof1Lbl(), AllAddressLabels.GetPostCodeNum04315Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00070Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00120(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00120Tok(), CustomerNameLabels.GetCustomerNameAlpineCoutureGmbHLbl(), AllAddressLabels.GetAddressBergstrae42Lbl(), AllAddressLabels.GetPostCodeNum6020Tok(), AllAddressLabels.GetCityInnsbruckLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00130(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00130Tok(), CustomerNameLabels.GetCustomerNameVividSportswearLbl(), AllAddressLabels.GetAddressSportplatz10Lbl(), AllAddressLabels.GetPostCodeNum5020Tok(), AllAddressLabels.GetCitySalzburgLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00140(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00140Tok(), CustomerNameLabels.GetCustomerNameFashionFootwearZaisenbergerLbl(), AllAddressLabels.GetAddressSchuhgasse3Lbl(), AllAddressLabels.GetPostCodeNum4020Tok(), AllAddressLabels.GetCityLinzLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00160(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00160Tok(), CustomerNameLabels.GetCustomerNameHelmutMllerLbl(), AllAddressLabels.GetAddressHauptstrae5Lbl(), AllAddressLabels.GetPostCodeNum04315Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00160Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00180(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00180Tok(), CustomerNameLabels.GetCustomerNameMllerStyleHubGmbHLbl(), AllAddressLabels.GetAddressModestrae12Lbl(), AllAddressLabels.GetPostCodeNum10115Tok(), AllAddressLabels.GetCityBerlinLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00180Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00190(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00190Tok(), CustomerNameLabels.GetCustomerNameTrendyModehausMllerLbl(), AllAddressLabels.GetAddressTextilweg8Lbl(), AllAddressLabels.GetPostCodeNum50667Tok(), AllAddressLabels.GetCityKlnLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00190Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00200(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00200Tok(), CustomerNameLabels.GetCustomerNameFischersFashionHouseLbl(), AllAddressLabels.GetAddressEleganzstrae15Lbl(), AllAddressLabels.GetPostCodeNum60311Tok(), AllAddressLabels.GetCityFrankfurtLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00200Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00220(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00220Tok(), CustomerNameLabels.GetCustomerNameMaxMustermannLbl(), AllAddressLabels.GetAddressMusterstrae1Lbl(), AllAddressLabels.GetPostCodeNum12345Tok(), AllAddressLabels.GetCityMusterstadtLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00220Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00230(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00230Tok(), CustomerNameLabels.GetCustomerNameFashionistaPeterLustigLbl(), AllAddressLabels.GetAddressGrneStraе99Lbl(), AllAddressLabels.GetPostCodeNum98765Tok(), AllAddressLabels.GetCityBrstadtLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00230Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00310(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00310Tok(), CustomerNameLabels.GetCustomerNameVelvetVogueCreationsGmbHLbl(), AllAddressLabels.GetAddressSamtweg7Lbl(), AllAddressLabels.GetPostCodeNum80331Tok(), AllAddressLabels.GetCityMnchenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00310Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDEBI(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumDEBITok(), CustomerNameLabels.GetCustomerNameSapphireSilhouettesCoutureLbl(), AllAddressLabels.GetAddressEdelsteinweg22Lbl(), AllAddressLabels.GetPostCodeNum40211Tok(), AllAddressLabels.GetCityDsseldorfLbl(), CreateShipmentMethod.GetPickupShipmentMethodCode(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumDEBITok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerIC1020(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumIC1020Tok(), CustomerNameLabels.GetCustomerNameLuxeThreadsEmporiumSalesLbl(), AllAddressLabels.GetAddressSilkevej44Lbl(), AllAddressLabels.GetPostCodeNum2100Tok(), AllAddressLabels.GetCityKbenhavnLbl(), CreateShipmentMethod.GetFreeCarrierShipmentMethodCode(), '', '', CountryRegion.CreateDenmark(), '', '', '', '', '', CustomerLabels.GetLanguageCodeDANTok(), '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumIC1020Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerIC1030(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumIC1030Tok(), CustomerNameLabels.GetCustomerNameSilkSymphonyDesignsLbl(), AllAddressLabels.GetAddressHafenCity88Lbl(), AllAddressLabels.GetPostCodeNum20457Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', '', '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumIC1030Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVAS01(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumVAS01Tok(), CustomerNameLabels.GetCustomerNameVas01Lbl(), AllAddressLabels.GetAddressBismarckstrae4cLbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE974563215Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), CustomerNameLabels.GetContactKarstenSchneiderLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumVAS01Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVASG01(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumVASG01Tok(), CustomerNameLabels.GetCustomerNameVasG01Lbl(), AllAddressLabels.GetAddressDortmundplatz15Lbl(), AllAddressLabels.GetPostCodeNum44137Tok(), AllAddressLabels.GetCityDortmundLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), CustomerNameLabels.GetContactMarionSchferLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), CustomerLabels.GetCustomerDiscGroupGROSSKUNDETok(), SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumVASG01Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        CreateShippingAgentModule.AssignToCustomer(FashionCustomerGlobal);
        exit(FashionCustomerGlobal."No.")
    end;


    procedure IsHeadEstablishmentAndOrganizationUnitTrendyWays()
    begin
        if not FashionCustomerGlobal.Get('10200') then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEssenElegance1()
    begin
        if not FashionCustomerGlobal.Get('53637') then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEssenElegance3()
    begin
        if not FashionCustomerGlobal.Get('54782') then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG00()
    begin
        if not FashionCustomerGlobal.Get('90000') then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKG01()
    begin
        if not FashionCustomerGlobal.Get('90001') then
            exit;
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure AssignHeadEstablishmentAndOrganizationUnitEtherealEleganceKGNord()
    begin
        if not FashionCustomerGlobal.Get('94000') then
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

        if FashionCustomerGlobal.Get('54781') then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);
            // First set Is Organization Unit to true, so the customer is marked as Organization Unit
            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;
        // Now validate Organization Unit No (TableRelation check will pass because customer is now an Organization Unit)
        if FashionCustomerGlobal.Get('54781') then begin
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

        if FashionCustomerGlobal.Get('90002') then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get('90002') then begin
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

        if FashionCustomerGlobal.Get('90003') then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get('90003') then begin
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

        if FashionCustomerGlobal.Get('90004') then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get('90004') then begin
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

        if FashionCustomerGlobal.Get('90005') then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get('90005') then begin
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

        if FashionCustomerGlobal.Get('90006') then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get('90006') then begin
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

        if FashionCustomerGlobal.Get('94001') then begin
            FashionCustomerGlobal.Validate("BET FN Head Establishment No", HeadEstablishmentNo);
            FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

            FashionCustomerGlobal."BET FN Organization Unit No" := OrganizationUnitNo;
            FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
            FashionCustomerGlobal.Modify(true);
        end;

        if FashionCustomerGlobal.Get('94001') then begin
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


    local procedure InsertStandardData(var Customer: Record "Customer"; CustomerNo: Code[20]; Name: Text[100]; Address: Text[100];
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
        if Customer.Get(CustomerNo) then
            exit;

        Customer.Init();
        Customer.Validate("No.", CustomerNo);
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
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11412Tok(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerPowerModeGmbHBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11538Tok(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerMeyerRolandBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11720Tok(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerSiegerWernbacherKEGNBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12523Tok(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerEsbjergSkindPelzNVBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14478Tok(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerJungeModeAuerBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14528Tok(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerMaxMustermannBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00220Tok(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;

    procedure AddCustomerVelvetVogueCreationsGmbHBlockReasonCodes() Result: List of [Code[20]]
    begin
        Clear(FashionCustomerGlobal);
        AddCustomerBlockReasonCode(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00310Tok(), CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock());

        Result.Add(FashionCustomerGlobal."No.");
        Result.Add(FashionCustomerGlobal."BET FN Customer Block Rsn Code");
    end;
}


