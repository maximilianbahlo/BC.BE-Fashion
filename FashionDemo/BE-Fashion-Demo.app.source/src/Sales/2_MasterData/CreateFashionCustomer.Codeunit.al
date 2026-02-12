namespace BeTerna.Fashion.Demo.Sales;

using Microsoft.Sales.Customer;
using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Demo.Pricing;

codeunit 5240966 "Create Fashion Customer"
{
    Access = Internal;
    Permissions =
                    tabledata Customer = rimd,
                    tabledata "BET FN Customer Group" = rimd,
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
        InventoryLabelMgmt: Codeunit "Inventory Label Mgmt";
        LocationModule: Codeunit "Create Fashion Location";
        FashionDocumentModule: Codeunit "Create Fashion Document";
        CustomerPriceGroupModule: Codeunit "Create Customer Price Group";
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
        CreateCustomerEtherealEleganceKG93000();
        CreateCustomerEtherealEleganceKG93001();
        CreateCustomerEtherealEleganceKG93002();
        CreateCustomerEtherealEleganceKG93005();
        CreateCustomerEtherealEleganceKG93006();
        CreateCustomerEtherealEleganceKG93007();
        CreateCustomerEtherealEleganceKG93008();
        CreateCustomerEtherealEleganceKG93009();
        CreateCustomerEtherealEleganceKG93010();
        CreateCustomerEtherealEleganceKG93011();
        CreateCustomerEtherealEleganceKG93012();
        CreateCustomerEtherealEleganceKG93013();
        CreateCustomerEtherealEleganceKG93014();
        CreateCustomerEtherealEleganceKG93015();
        CreateCustomerEtherealEleganceKG93016();
        CreateCustomerEtherealEleganceKG93017();
        CreateCustomerEtherealEleganceKG93018();
        CreateCustomerEtherealEleganceKG93019();
        CreateCustomerEtherealEleganceKG93020();
        CreateCustomerEtherealEleganceKG93021();
        CreateCustomerEtherealEleganceKG93022();
        CreateCustomerEtherealEleganceKG93023();
        CreateCustomerEtherealEleganceKG93024();
        CreateCustomerEtherealEleganceKG93025();
        CreateCustomerEtherealEleganceKG93026();
        CreateCustomerEtherealEleganceKG93027();
        CreateCustomerEtherealEleganceKG93028();
        CreateCustomerEtherealEleganceKG93029();
        CreateCustomerEtherealEleganceKG93030();
        CreateCustomerEtherealEleganceKG93031();
        CreateCustomerEtherealEleganceKG93032();
        CreateCustomerEtherealEleganceKG93033();
        CreateCustomerEtherealEleganceKG93034();
        CreateCustomerEtherealEleganceKG93035();
        CreateCustomerEtherealEleganceKG93036();
        CreateCustomerEtherealEleganceKG93037();
        CreateCustomerEtherealEleganceKG93038();
        CreateCustomerEtherealEleganceKG93039();
        CreateCustomerEtherealEleganceKG93040();
        CreateCustomerEtherealEleganceKG93041();
        CreateCustomerEtherealEleganceKG93042();
        CreateCustomerEtherealEleganceKG93044();
        CreateCustomerEtherealEleganceKG93045();
        CreateCustomerEtherealEleganceKG93046();
        CreateCustomerEtherealEleganceKG93047();
        CreateCustomerEtherealEleganceKG93048();
        CreateCustomerEtherealEleganceKG93049();
        CreateCustomerEtherealEleganceKG93050();
        CreateCustomerEtherealEleganceKG93051();
        CreateCustomerEtherealEleganceKG93052();
        CreateCustomerEtherealEleganceKG93053();
        CreateCustomerEtherealEleganceKG93054();
        CreateCustomerEtherealEleganceKG93055();
        CreateCustomerEtherealEleganceKG93056();
        CreateCustomerEtherealEleganceKG93057();
        CreateCustomerEtherealEleganceKG93058();
        CreateCustomerEtherealEleganceKG93059();
        CreateCustomerEtherealEleganceKG93060();
        CreateCustomerEtherealEleganceKG93061();
        CreateCustomerEtherealEleganceKG93064();
        CreateCustomerEtherealEleganceKG93079();
        CreateCustomerEtherealEleganceKG93080();
        CreateCustomerEtherealEleganceKG93081();
        CreateCustomerEtherealEleganceKG93082();
        CreateCustomerEtherealEleganceKG93083();
        CreateCustomerEtherealEleganceKG93084();
        CreateCustomerEtherealEleganceKG93085();
        CreateCustomerEtherealEleganceKG93156();
        CreateCustomerEtherealEleganceKG93792();
        CreateCustomerEtherealEleganceKG93793();
        CreateCustomerEtherealEleganceKG93794();
        CreateCustomerEtherealEleganceKG93795();
        CreateCustomerEtherealEleganceKG93796();
        CreateCustomerEtherealEleganceKG93797();
        CreateCustomerEtherealEleganceKG93798();
        CreateCustomerEtherealEleganceKG93800();
        CreateCustomerEtherealEleganceKGNord94000();
        CreateCustomerEtherealEleganceKG94001();
        CreateCustomerEtherealEleganceKG94002();
        CreateCustomerEtherealEleganceKG94050();
        CreateCustomerEtherealEleganceKG94100();
        CreateCustomerEtherealEleganceKG94101();
        CreateCustomerEtherealEleganceKG94102();
        CreateCustomerEtherealEleganceKG94103();
        CreateCustomerEtherealEleganceKG94104();
        CreateCustomerEtherealEleganceKG94105();
        CreateCustomerEtherealEleganceKG94106();
        CreateCustomerEtherealEleganceKG94107();
        CreateCustomerEtherealEleganceKG94108();
        CreateCustomerEtherealEleganceKG94109();
        CreateCustomerEtherealEleganceKG94110();
        CreateCustomerEtherealEleganceKG94112();
        CreateCustomerEtherealEleganceKG94113();
        CreateCustomerEtherealEleganceKG94114();
        CreateCustomerEtherealEleganceKG94115();
        CreateCustomerEtherealEleganceKG94116();
        CreateCustomerEtherealEleganceKG94117();
        CreateCustomerEtherealEleganceKG94118();
        CreateCustomerEtherealEleganceKG94119();
        CreateCustomerEtherealEleganceKG94120();
        CreateCustomerEtherealEleganceKG94121();
        CreateCustomerEtherealEleganceKG94122();
        CreateCustomerEtherealEleganceKG94123();
        CreateCustomerEtherealEleganceKG94124();
        CreateCustomerEtherealEleganceKG94125();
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
        IsHeadEstablishmentAndOrganizationUnitEssenElegance1();
        IsHeadEstablishmentAndOrganizationUnitEssenElegance3();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG00();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG01();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKGNord();
        IsHeadEstablishmentAndOrganizationUnitEssenElegance2();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG02();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG03();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG04();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG05();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG06();
        IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG();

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
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10001Tok(), CustomerNameLabels.GetCustomerNameFashionXpressLbl(), AllAddressLabels.GetAddressBachstrae123Lbl(), '', AllAddressLabels.GetCityDuesseldorfLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE123456789Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10001Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrendyWaysGmbH(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum10200Tok()) then
            exit(CustomerLabels.GetCustomerNum10200Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10200Tok(), CustomerNameLabels.GetCustomerNameTrendyWaysGmbHLbl(), AllAddressLabels.GetAddressKarlLiebknechtStrae456Lbl(), AllAddressLabels.GetPostCodeNum81243Tok(), AllAddressLabels.GetCityMuenchenLbl(), CreateShipmentMethod.CreateCostAndFreightShipmentMethod(), '', '', CountryRegion.CreateGermany(), LocationModule.CreateLocationCentralWarehouseWholesale(), CustomerLabels.GetVATDE123456780Tok(), '', '', CustomerLabels.GetGLNNum9012345000004Tok(), '', CustomerNameLabels.GetContactMartinPeterLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10200Tok(), FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', CreateCustomerGroupSportsMajorCustomers(), Format(CreateAgent.CreateAgentKatarinaCvetkovic().Code), '', true);

        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerActiveChicKG(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum10300Tok()) then
            exit(CustomerLabels.GetCustomerNum10300Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10300Tok(), CustomerNameLabels.GetCustomerNameActiveChicKGLbl(), AllAddressLabels.GetAddressGeorgSchwarzStrae789Lbl(), AllAddressLabels.GetPostCodeNum97070Tok(), AllAddressLabels.GetCityWrzburgLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE547562258Tok(), '', '', '', '', CustomerNameLabels.GetContactMarionSchferLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), CustomerLabels.GetCustomerDiscGroupGROSSKUNDETok(), '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10300Tok(), FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterTypeOfSendDocument(), CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSportSphereGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10400Tok(), CustomerNameLabels.GetCustomerNameSportSphereGmbHLbl(), AllAddressLabels.GetAddressGeorgSchumannStrae101Lbl(), AllAddressLabels.GetPostCodeNum60313Tok(), AllAddressLabels.GetCityFrankfurtMainLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE744512345Tok(), '', '', '', '', CustomerNameLabels.GetContactKarstenSchneiderLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms21TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum10400Tok(), FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterMailTypeOfSendDocument(), CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerActiveWearGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11000Tok(), CustomerNameLabels.GetCustomerNameActiveWearGmbHLbl(), AllAddressLabels.GetAddressAugustBebelStrae201Lbl(), AllAddressLabels.GetPostCodeNum04228Tok(), AllAddressLabels.GetCityLeipzigLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE974563215Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserJoachimRichter());
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionHub(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11402Tok(), CustomerNameLabels.GetCustomerNameFashionHubLbl(), AllAddressLabels.GetAddressKurtEisnerStrae301Lbl(), '', AllAddressLabels.GetCityBuehlLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATasdfsadfTok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11402Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUrbanLifestyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11405Tok(), CustomerNameLabels.GetCustomerNameUrbanLifestyleLbl(), AllAddressLabels.GetAddressBrgerstrae85Lbl(), '', AllAddressLabels.GetCityAscherslebenLbl(), '', '', '', CountryRegion.CreateGermany(), LocationModule.CreateLocationCentralWarehouseWholesale(), CustomerLabels.GetVATDE852147963Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms7TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11405Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleFiesta(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11412Tok(), CustomerNameLabels.GetCustomerNameStyleFiestaLbl(), AllAddressLabels.GetAddressLutherplatz141Lbl(), '', AllAddressLabels.GetCityRoemhildLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11412Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionFusion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11438Tok(), CustomerNameLabels.GetCustomerNameFashionFusionLbl(), AllAddressLabels.GetAddressMozartweg24Lbl(), '', AllAddressLabels.GetCityFuldaLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11438Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeatherCrafts(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11440Tok(), CustomerNameLabels.GetCustomerNameLeatherCraftsLbl(), AllAddressLabels.GetAddressBeethovenstrae22Lbl(), '', AllAddressLabels.GetCityFriedlandLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11440Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleSynergyGmbHCo(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11465Tok(), CustomerNameLabels.GetCustomerNameStyleSynergyGmbHCoLbl(), AllAddressLabels.GetAddressSchlossstrae37Lbl(), '', AllAddressLabels.GetCityStuttgartLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11465Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUrbanEleganceGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11467Tok(), CustomerNameLabels.GetCustomerNameUrbanEleganceGmbHLbl(), AllAddressLabels.GetAddressBrgerplatz122Lbl(), '', AllAddressLabels.GetCityLuedinghausenLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11467Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPassageStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11469Tok(), CustomerNameLabels.GetCustomerNamePassageStylesLbl(), AllAddressLabels.GetAddressSchillerweg81Lbl(), '', AllAddressLabels.GetCityWissenLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11469Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKingCouture(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11477Tok(), CustomerNameLabels.GetCustomerNameKingCoutureLbl(), AllAddressLabels.GetAddressGoetheplatz30Lbl(), '', AllAddressLabels.GetCityMuensterLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11477Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerJeanDesigns(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11484Tok(), CustomerNameLabels.GetCustomerNameJeanDesignsLbl(), AllAddressLabels.GetAddressWettinerstrae181Lbl(), '', AllAddressLabels.GetCitySchweinfurtLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE456798321Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms7TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11484Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMontanaStyleMeidGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11492Tok(), CustomerNameLabels.GetCustomerNameMontanaStyleMeidGmbHLbl(), AllAddressLabels.GetAddressGoetheplatz157Lbl(), '', AllAddressLabels.GetCityGiessenLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11492Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerProFashionLine(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11498Tok(), CustomerNameLabels.GetCustomerNameProFashionLineLbl(), AllAddressLabels.GetAddressKirchstrae80Lbl(), '', AllAddressLabels.GetCityUntergriesbachLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11498Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRackstyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11501Tok(), CustomerNameLabels.GetCustomerNameRackstyleLbl(), AllAddressLabels.GetAddressGartenstrae3Lbl(), '', AllAddressLabels.GetCityDarscheidLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11501Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRodeoFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11525Tok(), CustomerNameLabels.GetCustomerNameRodeoFashionLbl(), AllAddressLabels.GetAddressLindenstrae1Lbl(), '', AllAddressLabels.GetCityGoeppingenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATxxxTok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11525Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPolsadoroStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11531Tok(), CustomerNameLabels.GetCustomerNamePolsadoroStylesLbl(), AllAddressLabels.GetAddressBergstrae78Lbl(), '', AllAddressLabels.GetCityHammLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11531Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPowerModeGmbH(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11538Tok(), CustomerNameLabels.GetCustomerNamePowerModeGmbHLbl(), AllAddressLabels.GetAddressFriedenstrae33Lbl(), '', AllAddressLabels.GetCityTuttlingenLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11538Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPropaChicGroup(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11561Tok(), CustomerNameLabels.GetCustomerNamePropaChicGroupLbl(), AllAddressLabels.GetAddressNum10GGlamourStrNFashionLbl(), '', AllAddressLabels.GetCityAthenLbl(), '', '', '', CountryRegion.CreateGreece(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11561Tok(), '', '', CreateAgent.CreateAgentOrfanidisVasilios().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPuppelStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11566Tok(), CustomerNameLabels.GetCustomerNamePuppelStylesLbl(), AllAddressLabels.GetAddressPostfach1169Lbl(), '', AllAddressLabels.GetCityNeuWulmstorfLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11566Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDenimDestinyWiewel(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11626Tok(), CustomerNameLabels.GetCustomerNameDenimDestinyWiewelLbl(), AllAddressLabels.GetAddressHauptstrae1Lbl(), '', AllAddressLabels.GetCityOeldeLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11626Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeatherTrendsShop(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11629Tok(), CustomerNameLabels.GetCustomerNameLeatherTrendsShopLbl(), AllAddressLabels.GetAddressMarktstrae6aLbl(), '', AllAddressLabels.GetCitySiegburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11629Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPaulChicenkofer(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11630Tok(), CustomerNameLabels.GetCustomerNamePaulChicenkoferLbl(), AllAddressLabels.GetAddressMhlenweg1501Lbl(), '', AllAddressLabels.GetCityKenzingenLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11630Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVogueDesignsLtd(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11633Tok(), CustomerNameLabels.GetCustomerNameVogueDesignsLtdLbl(), AllAddressLabels.GetAddressPlazaAve1101Lbl(), '', AllAddressLabels.GetCityLondonW86NALbl(), '', '', '', CountryRegion.CreateUnitedKingdom(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11633Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEuroStylePoint(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11634Tok(), CustomerNameLabels.GetCustomerNameEuroStylePointLbl(), AllAddressLabels.GetAddressKruindersweg94Lbl(), '', AllAddressLabels.GetCityMaasmechelenLbl(), '', '', '', CountryRegion.CreateBelgium(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11634Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDenimHubTradingHouse(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11635Tok(), CustomerNameLabels.GetCustomerNameDenimHubTradingHouseLbl(), AllAddressLabels.GetAddressBcsiu250Lbl(), '', 'Budapest', '', '', '', CountryRegion.CreateHungary(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11635Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMaggies(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11662Tok(), CustomerNameLabels.GetCustomerNameMaggiesLbl(), AllAddressLabels.GetAddressBahnhofstrasse971Lbl(), '', AllAddressLabels.GetCityKrumbachLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11662Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFurStylePelzhaus(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11700Tok(), CustomerNameLabels.GetCustomerNameFurStylePelzhausLbl(), AllAddressLabels.GetAddressHauptstr17aLbl(), '', AllAddressLabels.GetCityTahlheimLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11700Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDaniel(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11705Tok(), CustomerNameLabels.GetCustomerNameDanielLbl(), AllAddressLabels.GetPostCodeMarktplatz27Tok(), '', 'Hennef', '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11705Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerWildWestShop(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11707Tok(), CustomerNameLabels.GetCustomerNameWildWestShopLbl(), AllAddressLabels.GetAddressMarienstr14Lbl(), '', AllAddressLabels.GetCityGelsenkirchenLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11707Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerCityChicModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11708Tok(), CustomerNameLabels.GetCustomerNameCityChicModenLbl(), AllAddressLabels.GetAddressAeussereZwickauerStr41Lbl(), '', AllAddressLabels.GetCityZwickauLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE951753846Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11708Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerAmericanBase(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11712Tok(), CustomerNameLabels.GetCustomerNameAmericanBaseLbl(), AllAddressLabels.GetAddressHottingawei1aLbl(), '', AllAddressLabels.GetCityWommelsLbl(), '', '', '', CountryRegion.CreateNetherlands(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11712Tok(), '', '', CreateAgent.CreateAgentNikolaNikolic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerChicJeansMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11718Tok(), CustomerNameLabels.GetCustomerNameChicJeansModeLbl(), AllAddressLabels.GetAddressRosenstr25Lbl(), '', AllAddressLabels.GetCityPaderbornLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11718Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerWinklerMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11719Tok(), CustomerNameLabels.GetCustomerNameWinklerModeLbl(), AllAddressLabels.GetAddressMarkt5Lbl(), '', AllAddressLabels.GetCityGlauchauLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11719Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMeyerRoland(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11720Tok(), CustomerNameLabels.GetCustomerNameMeyerRolandLbl(), AllAddressLabels.GetAddressMuehlenkamp48Lbl(), '', AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11720Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGachTrachtenmoden(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11721Tok(), CustomerNameLabels.GetCustomerNameGachTrachtenmodenLbl(), AllAddressLabels.GetAddressKirchenstr2Lbl(), '', AllAddressLabels.GetCityBrannenburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11721Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerUSStockJeansCamping(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11729Tok(), CustomerNameLabels.GetCustomerNameUSStockJeansCampingLbl(), AllAddressLabels.GetAddressImSommerfeld18Lbl(), '', AllAddressLabels.GetCityWolfenbuettelLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11729Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBoehmStreetwear(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11735Tok(), CustomerNameLabels.GetCustomerNameBoehmStreetwearLbl(), AllAddressLabels.GetAddressHolstenstr63Lbl(), '', AllAddressLabels.GetCitySchenefeldHolsteinLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11735Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMuellerTextilhaus(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11737Tok(), CustomerNameLabels.GetCustomerNameMuellerTextilhausLbl(), AllAddressLabels.GetAddressSteinstr11Lbl(), '', AllAddressLabels.GetCityRahdenLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum11737Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrendyModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12000Tok(), CustomerNameLabels.GetCustomerNameTrendyModenLbl(), AllAddressLabels.GetAddressJuedenstr6Lbl(), '', AllAddressLabels.GetCityGoettingenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE654367135Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms21TageTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12000Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSiegerWernbacherKEGN(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12523Tok(), CustomerNameLabels.GetCustomerNameSiegerWernbacherKEGNLbl(), AllAddressLabels.GetAddressVeitscherstr5Lbl(), '', AllAddressLabels.GetCityMitterdorfLbl(), '', '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum12523Tok(), '', '', CreateAgent.CreateAgentKatarinaCvetkovic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionLandVasilios(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14455Tok(), CustomerNameLabels.GetCustomerNameFashionLandVasiliosLbl(), AllAddressLabels.GetAddressVogatsikouStr8Lbl(), '', AllAddressLabels.GetCityThessalonikiLbl(), '', '', '', CountryRegion.CreateGreece(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14455Tok(), '', '', CreateAgent.CreateAgentOrfanidisVasilios().Code, Enum::"BET FN Customer Type"::Agent, '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKuzeLenkSPOLSRO(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14471Tok(), CustomerNameLabels.GetCustomerNameKuzeLenkSPOLSROLbl(), AllAddressLabels.GetAddressPresovsko5Lbl(), '', AllAddressLabels.GetCityPilsenLbl(), '', '', '', CountryRegion.CreateCzechRepublic(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14471Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEsbjergSkindPelzNV(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14478Tok(), CustomerNameLabels.GetCustomerNameEsbjergSkindPelzNVLbl(), AllAddressLabels.GetAddressTorvegade37Lbl(), '', AllAddressLabels.GetCityEsbjergLbl(), '', '', '', CountryRegion.CreateDenmark(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14478Tok(), '', '', CreateAgent.CreateAgentEsbjergSkind().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerJungeModeAuer(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14528Tok(), CustomerNameLabels.GetCustomerNameJungeModeAuerLbl(), AllAddressLabels.GetAddressSalzburgerPlatz21CLbl(), '', AllAddressLabels.GetCityKaprunLbl(), '', '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14528Tok(), '', '', CreateAgent.CreateAgentKatarinaCvetkovic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerVMCJeansSportswear(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14571Tok(), CustomerNameLabels.GetCustomerNameVMCJeansSportswearLbl(), AllAddressLabels.GetAddressRindermarkt8Lbl(), '', AllAddressLabels.GetCityZuerichLbl(), '', '', '', CountryRegion.CreateSwitzerland(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum14571Tok(), '', '', CreateAgent.CreateAgentZentralbearbeitung().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerPoeschelModen(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16429Tok(), CustomerNameLabels.GetCustomerNamePoeschelModenLbl(), AllAddressLabels.GetAddressSchlossstr14Lbl(), '', AllAddressLabels.GetCityTraunLbl(), '', '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16429Tok(), '', '', CreateAgent.CreateAgentKatarinaCvetkovic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHuelshoffLeatherFurFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16820Tok(), CustomerNameLabels.GetCustomerNameHuelshoffLeatherFurFashionLbl(), AllAddressLabels.GetAddressNieuwestad93Lbl(), '', AllAddressLabels.GetCityCLLeewardenLbl(), '', '', '', CountryRegion.CreateNetherlands(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16820Tok(), '', '', CreateAgent.CreateAgentNikolaNikolic().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSwissStyles(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16824Tok(), CustomerNameLabels.GetCustomerNameSwissStylesLbl(), AllAddressLabels.GetAddressEgerlandstr1Lbl(), '', AllAddressLabels.GetCityForchheimLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16824Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerFashionistaCo(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16825Tok(), CustomerNameLabels.GetCustomerNameFashionistaCoLbl(), AllAddressLabels.GetAddressPoststrae123Lbl(), '', AllAddressLabels.GetCityAugsburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum16825Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerChicTrendsLtd(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum20001Tok()) then
            exit(CustomerLabels.GetCustomerNum20001Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum20001Tok(), CustomerNameLabels.GetCustomerNameChicTrendsLtdLbl(), AllAddressLabels.GetAddressRosenstrae54Lbl(), AllAddressLabels.GetPostCodeNum49293Tok(), AllAddressLabels.GetCityBremenLbl(), CreateShipmentMethod.CreateWarehouseShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE254687456Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms14TageTok(), InventoryLabelMgmt.GetHandelLbl(), '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum20001Tok(), FashionDocumentModule.CreateLetterSalesCrMemoTypeOfSendDocument(), FashionDocumentModule.CreateLetterTypeOfSendDocument(), CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStyleHubDortmund(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52700Tok(), CustomerNameLabels.GetCustomerNameStyleHubDortmundLbl(), AllAddressLabels.GetAddressFeldweg2Lbl(), AllAddressLabels.GetPostCodeNum44137Tok(), AllAddressLabels.GetCityDortmundLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52700Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '232', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEliteCoutureKln(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52701Tok(), CustomerNameLabels.GetCustomerNameEliteCoutureKlnLbl(), AllAddressLabels.GetAddressTalstrae4Lbl(), AllAddressLabels.GetPostCodeNum50667Tok(), AllAddressLabels.GetCityKlnLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52701Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '162', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerCharmCityFashion(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52702Tok(), CustomerNameLabels.GetCustomerNameCharmCityFashionLbl(), AllAddressLabels.GetAddressKnigstrae22Lbl(), AllAddressLabels.GetPostCodeNum77652Tok(), AllAddressLabels.GetCityOffenburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52702Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '317', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEleganceEmporiumWiesbaden(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52703Tok(), CustomerNameLabels.GetCustomerNameEleganceEmporiumWiesbadenLbl(), AllAddressLabels.GetAddressWaldweg35Lbl(), AllAddressLabels.GetPostCodeNum65183Tok(), AllAddressLabels.GetCityWiesbadenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum52703Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '196', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRunwayRendezvousLbeck(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53604Tok(), CustomerNameLabels.GetCustomerNameRunwayRendezvousLbeckLbl(), AllAddressLabels.GetAddressRingstrae54Lbl(), AllAddressLabels.GetPostCodeNum23552Tok(), AllAddressLabels.GetCityLbeckLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53604Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '165', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerAugsburgAllure(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53606Tok(), CustomerNameLabels.GetCustomerNameAugsburgAllureLbl(), AllAddressLabels.GetAddressBrckenstrae6Lbl(), AllAddressLabels.GetPostCodeNum86150Tok(), AllAddressLabels.GetCityAugsburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53606Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '247', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDresdenDiva(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53607Tok(), CustomerNameLabels.GetCustomerNameDresdenDivaLbl(), AllAddressLabels.GetAddressHintergasse12Lbl(), AllAddressLabels.GetPostCodeNum01069Tok(), AllAddressLabels.GetCityDresdenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53607Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '271', CreateCustomerGroupBuyerRemainingGoods(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerLeipzigLuxe(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53608Tok(), CustomerNameLabels.GetCustomerNameLeipzigLuxeLbl(), AllAddressLabels.GetAddressDorfstrae38Lbl(), AllAddressLabels.GetPostCodeNum04109Tok(), AllAddressLabels.GetCityLeipzigLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53608Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '300', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinBoutique(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53609Tok(), CustomerNameLabels.GetCustomerNameBerlinBoutiqueLbl(), AllAddressLabels.GetAddressSchillerstrae7Lbl(), AllAddressLabels.GetPostCodeNum12163Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53609Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '112', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBremenVogue(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53611Tok(), CustomerNameLabels.GetCustomerNameBremenVogueLbl(), AllAddressLabels.GetAddressMozartweg5Lbl(), AllAddressLabels.GetPostCodeNum28195Tok(), AllAddressLabels.GetCityBremenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53611Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '107', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHalleHaute(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53612Tok(), CustomerNameLabels.GetCustomerNameHalleHauteLbl(), AllAddressLabels.GetAddressLessingstrae14Lbl(), AllAddressLabels.GetPostCodeNum06108Tok(), AllAddressLabels.GetCityHalleLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53612Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '253', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinChic(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53613Tok(), CustomerNameLabels.GetCustomerNameBerlinChicLbl(), AllAddressLabels.GetAddressHerrmannplatz1Lbl(), AllAddressLabels.GetPostCodeNum10967Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53613Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '101', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53614Tok(), CustomerNameLabels.GetCustomerNameEssenEleganceLbl(), AllAddressLabels.GetAddressSchumannstrae6Lbl(), AllAddressLabels.GetPostCodeNum45127Tok(), AllAddressLabels.GetCityEssenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53614Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '129', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHaute(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53615Tok(), CustomerNameLabels.GetCustomerNameHamburgHauteLbl(), AllAddressLabels.GetAddressBismarckstrae4cLbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53615Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '149', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDortmundDiva(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53617Tok(), CustomerNameLabels.GetCustomerNameDortmundDivaLbl(), AllAddressLabels.GetAddressEinsteinstrae30Lbl(), AllAddressLabels.GetPostCodeNum44137Tok(), AllAddressLabels.GetCityDortmundLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53617Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '119', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerNrnbergNouveau(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53626Tok(), CustomerNameLabels.GetCustomerNameNrnbergNouveauLbl(), AllAddressLabels.GetAddressTalstrae3Lbl(), AllAddressLabels.GetPostCodeNum90402Tok(), AllAddressLabels.GetCityNrnbergLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53626Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '176', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBerlinBoutiquePostCode10967(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53627Tok(), CustomerNameLabels.GetCustomerNameBerlinBoutiqueLbl(), AllAddressLabels.GetAddressHerrmanplatz7Lbl(), AllAddressLabels.GetPostCodeNum10967Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53627Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '101', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerKarlsruheChic(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53631Tok(), CustomerNameLabels.GetCustomerNameKarlsruheChicLbl(), AllAddressLabels.GetAddressRosenheimerstrasse147Lbl(), AllAddressLabels.GetPostCodeNum76133Tok(), AllAddressLabels.GetCityKarlsruheLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53631Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '158', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHautePostCode76133(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53635Tok(), CustomerNameLabels.GetCustomerNameHamburgHauteLbl(), AllAddressLabels.GetAddressWeselplatz2Lbl(), AllAddressLabels.GetPostCodeNum21073Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53635Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '148', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerHamburgHaven(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53636Tok(), CustomerNameLabels.GetCustomerNameHamburgHavenLbl(), AllAddressLabels.GetAddressOldenburgerweg23Lbl(), AllAddressLabels.GetPostCodeNum22041Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53636Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '150', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance1(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53637Tok(), CustomerNameLabels.GetCustomerNameEssenElegance1Lbl(), AllAddressLabels.GetAddressLudwigsburgerstrasse2Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53637Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerStuttgartStyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53639Tok(), CustomerNameLabels.GetCustomerNameStuttgartStyleLbl(), AllAddressLabels.GetAddressChemnitzerplatz27Lbl(), AllAddressLabels.GetPostCodeNum70173Tok(), AllAddressLabels.GetCityStuttgartLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53639Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '320', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerTrierTrend(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53641Tok(), CustomerNameLabels.GetCustomerNameTrierTrendLbl(), AllAddressLabels.GetAddressRheinlandweg46Lbl(), AllAddressLabels.GetPostCodeNum54290Tok(), AllAddressLabels.GetCityTrierLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53641Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '261', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGttingenGlam(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53643Tok(), CustomerNameLabels.GetCustomerNameGttingenGlamLbl(), AllAddressLabels.GetAddressJlichplatz43Lbl(), AllAddressLabels.GetPostCodeNum37073Tok(), AllAddressLabels.GetCityGttingenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53643Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '141', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerRosenheimRunway(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53645Tok(), CustomerNameLabels.GetCustomerNameRosenheimRunwayLbl(), AllAddressLabels.GetAddressHolsteinring12Lbl(), AllAddressLabels.GetPostCodeNum83022Tok(), AllAddressLabels.GetCityRosenheimLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53645Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '184', CreateCustomerGroupBuyerRemainingGoods(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerGieenGlam(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53646Tok(), CustomerNameLabels.GetCustomerNameGieenGlamLbl(), AllAddressLabels.GetAddressNeukllnerstrasse64Lbl(), AllAddressLabels.GetPostCodeNum35390Tok(), AllAddressLabels.GetCityGieenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53646Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '139', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerSaarbrckenStyle(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53650Tok(), CustomerNameLabels.GetCustomerNameSaarbrckenStyleLbl(), AllAddressLabels.GetAddressDortmundplatz15Lbl(), AllAddressLabels.GetPostCodeNum66111Tok(), AllAddressLabels.GetCitySaarbrckenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53650Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '186', CreateCustomerGroupFranchiseStores(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMagdeburgMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53658Tok(), CustomerNameLabels.GetCustomerNameMagdeburgModeLbl(), AllAddressLabels.GetAddressHavelallee128Lbl(), AllAddressLabels.GetPostCodeNum39104Tok(), AllAddressLabels.GetCityMagdeburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53658Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '301', CreateCustomerGroupSportsMajorCustomers(), 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerBielefeldBoutique(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53660Tok(), CustomerNameLabels.GetCustomerNameBielefeldBoutiqueLbl(), AllAddressLabels.GetAddressWrzburgerstrasse15Lbl(), AllAddressLabels.GetPostCodeNum33602Tok(), AllAddressLabels.GetCityBielefeldLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53660Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '103', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegancePostCodeNum45127(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53661Tok(), CustomerNameLabels.GetCustomerNameEssenEleganceLbl(), AllAddressLabels.GetAddressMannheimerweg147Lbl(), AllAddressLabels.GetPostCodeNum45127Tok(), AllAddressLabels.GetCityEssenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerMnsterMode(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53662Tok(), CustomerNameLabels.GetCustomerNameMnsterModeLbl(), AllAddressLabels.GetAddressNeustrelitzplatz47Lbl(), AllAddressLabels.GetPostCodeNum48143Tok(), AllAddressLabels.GetCityMnsterLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum53662Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '174', '', 'BETERNA', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance2(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum54781Tok(), CustomerNameLabels.GetCustomerNameEssenElegance2Lbl(), AllAddressLabels.GetAddressSauerlandring2Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), CustomerNameLabels.GetContactJoachimStengerLbl(), InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum54781Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEssenElegance3(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum54782Tok(), CustomerNameLabels.GetCustomerNameEssenElegance3Lbl(), AllAddressLabels.GetAddressKielstrasse3Lbl(), AllAddressLabels.GetPostCodeNum45133Tok(), AllAddressLabels.GetCityEssenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE811167998Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', SalespnPurchaserModule.CreateSalespersonPurchaserLindaMartin());
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum54782Tok(), '', '', '', Enum::"BET FN Customer Type"::"Retail Customer", '', '', 'BETERNA', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90000(): Code[20]
    begin
        if FashionCustomerGlobal.Get(CustomerLabels.GetCustomerNum90000Tok()) then
            exit(CustomerLabels.GetCustomerNum90000Tok());

        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90000Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHessenweg6Lbl(), AllAddressLabels.GetPostCodeNum40764Tok(), AllAddressLabels.GetCityLangenfeldLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', AllAddressLabels.GetAddress2Postfach104142Lbl(), '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90000Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90001(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90001Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBonnerplatz4Lbl(), AllAddressLabels.GetPostCodeNum40212Tok(), AllAddressLabels.GetCityDsseldorfLbl(), CreateShipmentMethod.CreateDeliveryShipmentMethod(), '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), CustomerLabels.GetPaymentTerms1M8TTok(), '', '');
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90002(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90002Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressEmslandallee77Lbl(), AllAddressLabels.GetPostCodeNum40764Tok(), AllAddressLabels.GetCityLangenfeldLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90002Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90003(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90003Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBadenWrttembergstrasse101Lbl(), '', AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90003Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90004(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90004Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressLahnplatz202Lbl(), '', AllAddressLabels.GetCityLangenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90004Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90005(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90005Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressPaderbornerweg303Lbl(), '', AllAddressLabels.GetCityHomburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90005Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG90006(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90006Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMnchnerstrasse404Lbl(), '', AllAddressLabels.GetCityDornstadtLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum90006Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93000(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93000Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressWuppertalerplatz505Lbl(), AllAddressLabels.GetPostCodeNum40212Tok(), AllAddressLabels.GetCityDsseldorfLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93000Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93001(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93001Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressFlensburgerring66Lbl(), AllAddressLabels.GetPostCodeNum41061Tok(), AllAddressLabels.GetCityMnchengladbachLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93001Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '071', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93002(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93002Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMagdeburgerstrasse78Lbl(), AllAddressLabels.GetPostCodeNum41460Tok(), AllAddressLabels.GetCityNeussLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93002Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '122', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93005(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93005Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressOberstdorfallee3Lbl(), AllAddressLabels.GetPostCodeNum45127Tok(), AllAddressLabels.GetCityEssenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93005Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93006(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93006Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressLneburgerweg15Lbl(), AllAddressLabels.GetPostCodeNum45657Tok(), AllAddressLabels.GetCityRecklinghausenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93006Tok(), '', FashionDocumentModule.CreateMailTypeOfSendDocument(), CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '012', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93007(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93007Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMecklenburgerplatz22Lbl(), AllAddressLabels.GetPostCodeNum42103Tok(), AllAddressLabels.GetCityWuppertalLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93007Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '018', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93008(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93008Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSaalestrasse4Lbl(), AllAddressLabels.GetPostCodeNum40244Tok(), AllAddressLabels.GetCityLangenfeldLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93008Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '100', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93009(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93009Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressErfurtallee1Lbl(), AllAddressLabels.GetPostCodeNum58585Tok(), AllAddressLabels.GetCityHagenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93009Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '185', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93010(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93010Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressChemnitzerstrasse7Lbl(), AllAddressLabels.GetPostCodeNum43383Tok(), AllAddressLabels.GetCityDortmundLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93010Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '040', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93011(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93011Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBremerplatz44Lbl(), AllAddressLabels.GetPostCodeNum44532Tok(), AllAddressLabels.GetCityLnenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93011Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '052', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93012(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93012Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressWiesbadenerstrasse12Lbl(), AllAddressLabels.GetPostCodeNum59423Tok(), AllAddressLabels.GetCityUnnaLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93012Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '069', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93013(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93013Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKarlsruherweg77Lbl(), AllAddressLabels.GetPostCodeNum40244Tok(), AllAddressLabels.GetCityLangenfeldLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93013Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '041', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93014(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93014Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressStuttgarterplatz88Lbl(), AllAddressLabels.GetPostCodeNum45472Tok(), AllAddressLabels.GetCityMhlheimLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93014Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '028', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93015(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93015Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressGttingenallee909Lbl(), AllAddressLabels.GetPostCodeNum46395Tok(), AllAddressLabels.GetCityBocholtLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93015Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '044', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93016(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93016Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHeilbronnerstrasse11Lbl(), AllAddressLabels.GetPostCodeNum46047Tok(), AllAddressLabels.GetCityOberhausenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93016Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '065', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93017(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93017Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressOdenwaldweg19Lbl(), AllAddressLabels.GetPostCodeNum60388Tok(), AllAddressLabels.GetCityFrankfurtLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93017Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '022', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93018(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93018Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressJenaerplatz20Lbl(), AllAddressLabels.GetPostCodeNum63263Tok(), AllAddressLabels.GetCityNeuIsenburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93018Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '024', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93019(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93019Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressNeuschwansteinring23Lbl(), AllAddressLabels.GetPostCodeNum65843Tok(), AllAddressLabels.GetCitySulzbachTaunusLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93019Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '049', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93020(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93020Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressJenaerplatz31Lbl(), AllAddressLabels.GetPostCodeNum35390Tok(), AllAddressLabels.GetCityGieenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93020Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '027', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93021(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93021Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressNeuschwansteinring7Lbl(), AllAddressLabels.GetPostCodeNum55116Tok(), AllAddressLabels.GetCityMainzLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93021Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '035', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93022(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93022Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKasselstrasse27Lbl(), AllAddressLabels.GetPostCodeNum65185Tok(), AllAddressLabels.GetCityWiesbadenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93022Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '062', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93023(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93023Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressRostockerplatz58Lbl(), AllAddressLabels.GetPostCodeNum63739Tok(), AllAddressLabels.GetCityAschaffenburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93023Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '109', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93024(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93024Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressTrierweg78Lbl(), AllAddressLabels.GetPostCodeNum68519Tok(), AllAddressLabels.GetCityViernheimLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93024Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '037', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93025(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93025Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBonnerstrasse46Lbl(), AllAddressLabels.GetPostCodeNum67061Tok(), AllAddressLabels.GetCityLudwigshafenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', AllAddressLabels.GetAddress2RheinGalerieLbl(), '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93025Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '050', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93026(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93026Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressFuldastrasse11Lbl(), AllAddressLabels.GetPostCodeNum12163Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93026Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '009', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93027(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93027Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSchwerinerweg50Lbl(), AllAddressLabels.GetPostCodeNum10789Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93027Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '010', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93028(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93028Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressFuldastrasse49Lbl(), AllAddressLabels.GetPostCodeNum15745Tok(), AllAddressLabels.GetCityWildauLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93028Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '201', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93029(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93029Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressOberhausenplatz74Lbl(), AllAddressLabels.GetPostCodeNum04109Tok(), AllAddressLabels.GetCityLeipzigLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93029Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '046', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93030(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93030Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressGoethestrasse66Lbl(), AllAddressLabels.GetPostCodeNum06844Tok(), AllAddressLabels.GetCityDessauLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93030Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '148', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93031(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93031Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSchillerplatz84Lbl(), AllAddressLabels.GetPostCodeNum60313Tok(), AllAddressLabels.GetCityFrankfurtLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93031Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '007', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93032(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93032Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMozartweg56Lbl(), AllAddressLabels.GetPostCodeNum68161Tok(), AllAddressLabels.GetCityMannheimLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93032Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '020', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93033(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93033Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBeethovenallee95Lbl(), AllAddressLabels.GetPostCodeNum76133Tok(), AllAddressLabels.GetCityKarlsruheLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93033Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '026', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93034(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93034Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBrandenburgerstrasse12Lbl(), AllAddressLabels.GetPostCodeNum66111Tok(), AllAddressLabels.GetCitySaarbrckenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93034Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '054', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93035(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93035Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressGutenbergplatz22Lbl(), AllAddressLabels.GetPostCodeNum66740Tok(), AllAddressLabels.GetCitySaarlouisLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93035Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '060', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93036(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93036Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBismarckallee67Lbl(), AllAddressLabels.GetPostCodeNum66424Tok(), AllAddressLabels.GetCityHomburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93036Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '061', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93037(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93037Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressEinsteinweg4Lbl(), AllAddressLabels.GetPostCodeNum89073Tok(), AllAddressLabels.GetCityUlmLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93037Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '056', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93038(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93038Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHumboldtstrasse123Lbl(), AllAddressLabels.GetPostCodeNum86150Tok(), AllAddressLabels.GetCityAugsburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93038Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '057', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93039(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93039Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressWagnerplatz456Lbl(), AllAddressLabels.GetPostCodeNum83022Tok(), AllAddressLabels.GetCityRosenheimLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93039Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '053', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93040(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93040Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressFriedrichstrasse789Lbl(), AllAddressLabels.GetPostCodeNum91052Tok(), AllAddressLabels.GetCityErlangenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93040Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '073', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93041(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93041Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHeidelbergweg321Lbl(), AllAddressLabels.GetPostCodeNum06254Tok(), AllAddressLabels.GetCityGnthersdorfLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93041Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '047', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93042(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93042Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressFriedrichstrasse555Lbl(), AllAddressLabels.GetPostCodeNum13364Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93042Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '134', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93044(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93044Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSchlossallee987Lbl(), AllAddressLabels.GetPostCodeNum51373Tok(), AllAddressLabels.GetCityLeverkusenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93044Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '101', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93045(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93045Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressGoebbelsplatz246Lbl(), AllAddressLabels.GetPostCodeNum52249Tok(), AllAddressLabels.GetCityEschweilerLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93045Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '139', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93046(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93046Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHansestrasse789Lbl(), AllAddressLabels.GetPostCodeNum50354Tok(), AllAddressLabels.GetCityHrthLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93046Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '141', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93047(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93047Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressRhinestrasse101Lbl(), AllAddressLabels.GetPostCodeNum40244Tok(), AllAddressLabels.GetCityLangenfeldLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93047Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '114', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93048(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93048Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBayernring555Lbl(), AllAddressLabels.GetPostCodeNum42651Tok(), AllAddressLabels.GetCitySolingenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93048Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '058', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93049(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93049Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSchwarzwaldweg789Lbl(), AllAddressLabels.GetPostCodeNum40721Tok(), AllAddressLabels.GetCityHildenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93049Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '072', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93050(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93050Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBerlinerplatz333Lbl(), AllAddressLabels.GetPostCodeNum10627Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93050Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '208', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93051(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93051Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressGutenbergstrasse567Lbl(), AllAddressLabels.GetPostCodeNum67655Tok(), AllAddressLabels.GetCityKaiserslauternLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93051Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '213', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93052(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93052Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKurfrstendamm111Lbl(), AllAddressLabels.GetPostCodeNum94242Tok(), AllAddressLabels.GetCityRegensburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93052Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '214', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93053(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93053Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKarlMarxAllee789Lbl(), AllAddressLabels.GetPostCodeNum51465Tok(), AllAddressLabels.GetCityBergischGladbachLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93053Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '202', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93054(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93054Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBrechtgasse555Lbl(), AllAddressLabels.GetPostCodeNum40244Tok(), AllAddressLabels.GetCityLangenfeldLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93054Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '203', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93055(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93055Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressRmerstrasse123Lbl(), AllAddressLabels.GetPostCodeNum53840Tok(), AllAddressLabels.GetCityTroisdorfLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93055Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '207', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93056(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93056Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSchlossplatz789Lbl(), AllAddressLabels.GetPostCodeNum63450Tok(), AllAddressLabels.GetCityHanauLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93056Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '104', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93057(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93057Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressRathausallee555Lbl(), AllAddressLabels.GetPostCodeNum60439Tok(), AllAddressLabels.GetCityFrankfurtLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93057Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '210', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93058(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93058Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressThringenweg789Lbl(), AllAddressLabels.GetPostCodeNum63205Tok(), AllAddressLabels.GetCityLangenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93058Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '212', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93059(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93059Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMainzerstrasse789Lbl(), AllAddressLabels.GetPostCodeNum59065Tok(), AllAddressLabels.GetCityHammLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93059Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '206', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93060(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93060Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressElbepromenade246Lbl(), AllAddressLabels.GetPostCodeNum14480Tok(), AllAddressLabels.GetCityPotsdamLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93060Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '224', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93061(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93061Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressReichenbachstrasse789Lbl(), AllAddressLabels.GetPostCodeNum80997Tok(), AllAddressLabels.GetCityMnchenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93061Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '225', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93064(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93064Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSchleswigHolsteinring55Lbl(), AllAddressLabels.GetPostCodeNum13364Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93064Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '228', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93079(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93079Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBodenseepromenade5Lbl(), AllAddressLabels.GetPostCodeNum12679Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93079Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '233', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93080(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93080Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressLindenallee456Lbl(), AllAddressLabels.GetPostCodeNum56068Tok(), AllAddressLabels.GetCityKoblenzLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93080Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '235', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93081(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93081Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressDresdenerstrasse90Lbl(), AllAddressLabels.GetPostCodeNum57072Tok(), AllAddressLabels.GetCitySiegenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93081Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '236', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93082(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93082Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressNrnbergerplatz341Lbl(), AllAddressLabels.GetPostCodeNum64331Tok(), AllAddressLabels.GetCityWeiterstadtLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93082Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '239', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93083(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93083Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressWeimarweg56Lbl(), AllAddressLabels.GetPostCodeNum52349Tok(), AllAddressLabels.GetCityDrenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93083Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '242', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93084(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93084Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKnigsallee9Lbl(), AllAddressLabels.GetPostCodeNum60327Tok(), AllAddressLabels.GetCityFrankfurtLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93084Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '248', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93085(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93085Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressWeserstrasse5Lbl(), AllAddressLabels.GetPostCodeNum70173Tok(), AllAddressLabels.GetCityStuttgartLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93085Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '227', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93156(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93156Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressRhinelandplatz124Lbl(), AllAddressLabels.GetPostCodeNum50667Tok(), AllAddressLabels.GetCityKlnLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93156Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '226', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93792(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93792Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSaarbrckenweg123Lbl(), AllAddressLabels.GetPostCodeNum12351Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93792Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '211', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93793(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93793Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMannheimerstrasse56Lbl(), AllAddressLabels.GetPostCodeNum66538Tok(), AllAddressLabels.GetCityNeunkirchenLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93793Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '223', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93794(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93794Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressLbeckerring6Lbl(), AllAddressLabels.GetPostCodeNum61348Tok(), AllAddressLabels.GetCityBadHomburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93794Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '209', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93795(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93795Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressFrankfurterplatz4Lbl(), AllAddressLabels.GetPostCodeNum13364Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93795Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '222', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93796(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93796Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressPotsdamerstrasse1Lbl(), AllAddressLabels.GetPostCodeNum10117Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93796Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '266', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93797(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93797Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSchwarzwaldallee763Lbl(), AllAddressLabels.GetPostCodeNum06108Tok(), AllAddressLabels.GetCityHalleSaaleLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93797Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '229', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93798(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93798Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKoblenzerweg71Lbl(), AllAddressLabels.GetPostCodeNum13581Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93798Tok(), '', '', CreateAgent.CreateAgentJeanDrescher().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '230', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG93800(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93800Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressTeutoburgerstrasse5Lbl(), AllAddressLabels.GetPostCodeNum2723RTTok(), AllAddressLabels.GetCityZoetermeerLbl(), '', '', '', CountryRegion.CreateNetherlands(), '', CustomerLabels.GetVATDE121287018Tok(), '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum93800Tok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKGNord94000(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94000Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGNordLbl(), AllAddressLabels.GetAddressMagdeburgerplatz116Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94000Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94001(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94001Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHanauweg16Lbl(), AllAddressLabels.GetPostCodeNum22609Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94001Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94002(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94002Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressRgenstrasse99Lbl(), AllAddressLabels.GetPostCodeNum21465Tok(), AllAddressLabels.GetCityReinbekLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94002Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94050(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94050Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressAugsburgallee8Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94050Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '401', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94100(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94100Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressElsassring8Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94100Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '601', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94101(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94101Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHarzring7Lbl(), AllAddressLabels.GetPostCodeNum23552Tok(), AllAddressLabels.GetCityLbeckLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94101Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '611', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94102(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94102Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSpeyerplatz4bLbl(), AllAddressLabels.GetPostCodeNum01069Tok(), AllAddressLabels.GetCityDresdenLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94102Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '621', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94103(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94103Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMnckebergStr123Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94103Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '631', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94104(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94104Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKirchstrae456Lbl(), AllAddressLabels.GetPostCodeNum21335Tok(), AllAddressLabels.GetCityLneburgLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94104Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '641', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94105(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94105Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressMnckebergStreet1Lbl(), AllAddressLabels.GetPostCodeNum20095Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94105Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '651', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94106(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94106Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressOsdorferLane2Lbl(), AllAddressLabels.GetPostCodeNum22609Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94106Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '691', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94107(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94107Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSophienblatt3Lbl(), AllAddressLabels.GetPostCodeNum24103Tok(), AllAddressLabels.GetCityKielLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94107Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '721', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94108(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94108Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBahnhofLane4Lbl(), AllAddressLabels.GetPostCodeNum33602Tok(), AllAddressLabels.GetCityBielefeldLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94108Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '731', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94109(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94109Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressOssenreyerstr5Lbl(), AllAddressLabels.GetPostCodeNum18439Tok(), AllAddressLabels.GetCityStralsundLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94109Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '761', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94110(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94110Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHeegbarg17Lbl(), AllAddressLabels.GetPostCodeNum22391Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94110Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '781', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94112(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94112Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressBerlinerAllee5aLbl(), AllAddressLabels.GetPostCodeNum22850Tok(), AllAddressLabels.GetCityNorderstedtLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94112Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '811', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94113(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94113Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHolm76Lbl(), AllAddressLabels.GetPostCodeNum24937Tok(), AllAddressLabels.GetCityFlensburgLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94113Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '821', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94114(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94114Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKupferhof90Lbl(), AllAddressLabels.GetPostCodeNum21029Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94114Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '831', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94115(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94115Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressLudgeristr56Lbl(), AllAddressLabels.GetPostCodeNum48143Tok(), AllAddressLabels.GetCityMnsterLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94115Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '841', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94116(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94116Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressNeumarkt113Lbl(), AllAddressLabels.GetPostCodeNum09111Tok(), AllAddressLabels.GetCityChemnitzLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94116Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '851', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94117(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94117Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKarmarschstr5Lbl(), AllAddressLabels.GetPostCodeNum30159Tok(), AllAddressLabels.GetCityHannoverLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94117Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '861', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94118(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94118Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKrpelinerStr7Lbl(), AllAddressLabels.GetPostCodeNum18055Tok(), AllAddressLabels.GetCityRostockLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94118Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '871', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94119(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94119Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressHansBredowStr8Lbl(), AllAddressLabels.GetPostCodeNum29292Tok(), AllAddressLabels.GetCityBremenLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94119Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '891', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94120(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94120Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressObernstrLbl(), AllAddressLabels.GetPostCodeNum292929Tok(), AllAddressLabels.GetCityBremenLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94120Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '901', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94121(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94121Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressAlterDorfweg44Lbl(), AllAddressLabels.GetPostCodeNum29292Tok(), AllAddressLabels.GetCityBremenLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94121Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '931', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94122(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94122Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressNikolaiort56Lbl(), AllAddressLabels.GetPostCodeNum49074Tok(), AllAddressLabels.GetCityOsnabrckLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94122Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '941', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94123(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94123Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressSchuhstr77Lbl(), AllAddressLabels.GetPostCodeNum38100Tok(), AllAddressLabels.GetCityBraunschweigLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94123Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '951', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94124(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94124Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressWesternstr120Lbl(), AllAddressLabels.GetPostCodeNum33098Tok(), AllAddressLabels.GetCityPaderbornLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94124Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '961', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerEtherealEleganceKG94125(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94125Tok(), CustomerNameLabels.GetCustomerNameEtherealEleganceKGLbl(), AllAddressLabels.GetAddressKnigsplatz789Lbl(), AllAddressLabels.GetPostCodeNum34117Tok(), AllAddressLabels.GetCityKasselLbl(), '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNum94125Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '971', '', '', '', true);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00070(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00070Tok(), CustomerNameLabels.GetCustomerNameBEDAVLbl(), AllAddressLabels.GetAddressHauptbahnhof1Lbl(), AllAddressLabels.GetPostCodeNum04315Tok(), AllAddressLabels.GetCityLeipzigLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00070Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00120(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00120Tok(), CustomerNameLabels.GetCustomerNameAlpineCoutureGmbHLbl(), AllAddressLabels.GetAddressBergstrae42Lbl(), AllAddressLabels.GetPostCodeNum6020Tok(), AllAddressLabels.GetCityInnsbruckLbl(), '', '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00130(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00130Tok(), CustomerNameLabels.GetCustomerNameVividSportswearLbl(), AllAddressLabels.GetAddressSportplatz10Lbl(), AllAddressLabels.GetPostCodeNum5020Tok(), AllAddressLabels.GetCitySalzburgLbl(), '', '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00140(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00140Tok(), CustomerNameLabels.GetCustomerNameFashionFootwearZaisenbergerLbl(), AllAddressLabels.GetAddressSchuhgasse3Lbl(), AllAddressLabels.GetPostCodeNum4020Tok(), AllAddressLabels.GetCityLinzLbl(), '', '', '', CountryRegion.CreateAustria(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetPostingGroupEXPORTLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00160(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00160Tok(), CustomerNameLabels.GetCustomerNameHelmutMllerLbl(), AllAddressLabels.GetAddressHauptstrae5Lbl(), AllAddressLabels.GetPostCodeNum04315Tok(), AllAddressLabels.GetCityLeipzigLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00160Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00180(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00180Tok(), CustomerNameLabels.GetCustomerNameMllerStyleHubGmbHLbl(), AllAddressLabels.GetAddressModestrae12Lbl(), AllAddressLabels.GetPostCodeNum10115Tok(), AllAddressLabels.GetCityBerlinLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00180Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00190(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00190Tok(), CustomerNameLabels.GetCustomerNameTrendyModehausMllerLbl(), AllAddressLabels.GetAddressTextilweg8Lbl(), AllAddressLabels.GetPostCodeNum50667Tok(), AllAddressLabels.GetCityKlnLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00190Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00200(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00200Tok(), CustomerNameLabels.GetCustomerNameFischersFashionHouseLbl(), AllAddressLabels.GetAddressEleganzstrae15Lbl(), AllAddressLabels.GetPostCodeNum60311Tok(), AllAddressLabels.GetCityFrankfurtLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00200Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00220(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00220Tok(), CustomerNameLabels.GetCustomerNameMaxMustermannLbl(), AllAddressLabels.GetAddressMusterstrae1Lbl(), AllAddressLabels.GetPostCodeNum12345Tok(), AllAddressLabels.GetCityMusterstadtLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00220Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00230(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00230Tok(), CustomerNameLabels.GetCustomerNameFashionistaPeterLustigLbl(), AllAddressLabels.GetAddressGrneStraе99Lbl(), AllAddressLabels.GetPostCodeNum98765Tok(), AllAddressLabels.GetCityBrstadtLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00230Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerD00310(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00310Tok(), CustomerNameLabels.GetCustomerNameVelvetVogueCreationsGmbHLbl(), AllAddressLabels.GetAddressSamtweg7Lbl(), AllAddressLabels.GetPostCodeNum80331Tok(), AllAddressLabels.GetCityMnchenLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumD00310Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', CreateCustBlockRsn.CreateCustomerBlockReasonNoBlock(), false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerDEBI(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumDEBITok(), CustomerNameLabels.GetCustomerNameSapphireSilhouettesCoutureLbl(), AllAddressLabels.GetAddressEdelsteinweg22Lbl(), AllAddressLabels.GetPostCodeNum40211Tok(), AllAddressLabels.GetCityDsseldorfLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', '', '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumDEBITok(), '', '', CreateAgent.CreateAgentMeyerRoland().Code, Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerIC1020(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumIC1020Tok(), CustomerNameLabels.GetCustomerNameLuxeThreadsEmporiumSalesLbl(), AllAddressLabels.GetAddressSilkevej44Lbl(), AllAddressLabels.GetPostCodeNum2100Tok(), AllAddressLabels.GetCityKbenhavnLbl(), '', '', '', CountryRegion.CreateDenmark(), '', '', '', '', '', CustomerLabels.GetLanguageCodeDANTok(), '', InventoryLabelMgmt.GetPostingGroupAUSLANDLbl(), InventoryLabelMgmt.GetEULbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumIC1020Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;

    procedure CreateCustomerIC1030(): Code[20]
    begin
        Clear(FashionCustomerGlobal);
        InsertStandardData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumIC1030Tok(), CustomerNameLabels.GetCustomerNameSilkSymphonyDesignsLbl(), AllAddressLabels.GetAddressHafenCity88Lbl(), AllAddressLabels.GetPostCodeNum20457Tok(), AllAddressLabels.GetCityHamburgLbl(), '', '', '', CountryRegion.CreateGermany(), '', '', '', '', '', CustomerLabels.GetLanguageCodeDEUTok(), '', InventoryLabelMgmt.GetInlandLbl(), InventoryLabelMgmt.GetInlandLbl(), '', '', '');
        InsertFashionData(FashionCustomerGlobal, CustomerLabels.GetCustomerNumIC1030Tok(), '', '', '', Enum::"BET FN Customer Type"::"Whole Sale Customer", '', '', '', '', false);
        exit(FashionCustomerGlobal."No.")
    end;


    procedure IsHeadEstablishmentAndOrganizationUnitTrendyWays()
    begin
        FashionCustomerGlobal.Get(10200);
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEssenElegance1()
    begin
        FashionCustomerGlobal.Get(53637);
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEssenElegance3()
    begin
        FashionCustomerGlobal.Get(54782);
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG00()
    begin
        FashionCustomerGlobal.Get(90000);
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG01()
    begin
        FashionCustomerGlobal.Get(90001);
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKGNord()
    begin
        FashionCustomerGlobal.Get(94000);
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", true);
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEssenElegance2()
    begin
        FashionCustomerGlobal.Get(54781);
        FashionCustomerGlobal.Validate("BET FN Head Establishment No", CreateCustomerEssenElegance3());
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);
        // First set Is Organization Unit to true, so the customer is marked as Organization Unit
        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEssenElegance2());
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Modify(true);
        // Now validate Organization Unit No (TableRelation check will pass because customer is now an Organization Unit)
        FashionCustomerGlobal.Get(54781);
        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEssenElegance2());
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG02()
    begin
        FashionCustomerGlobal.Get(90002);
        FashionCustomerGlobal.Validate("BET FN Head Establishment No", CreateCustomerEtherealEleganceKG90001());
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90002());
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Modify(true);

        FashionCustomerGlobal.Get(90002);
        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90002());
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG03()
    begin
        FashionCustomerGlobal.Get(90003);
        FashionCustomerGlobal.Validate("BET FN Head Establishment No", CreateCustomerEtherealEleganceKG90001());
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90003());
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Modify(true);

        FashionCustomerGlobal.Get(90003);
        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90003());
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG04()
    begin
        FashionCustomerGlobal.Get(90004);
        FashionCustomerGlobal.Validate("BET FN Head Establishment No", CreateCustomerEtherealEleganceKG90001());
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90004());
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Modify(true);

        FashionCustomerGlobal.Get(90004);
        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90004());
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG05()
    begin
        FashionCustomerGlobal.Get(90005);
        FashionCustomerGlobal.Validate("BET FN Head Establishment No", CreateCustomerEtherealEleganceKG90001());
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90005());
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Modify(true);

        FashionCustomerGlobal.Get(90005);
        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90005());
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG06()
    begin
        FashionCustomerGlobal.Get(90006);
        FashionCustomerGlobal.Validate("BET FN Head Establishment No", CreateCustomerEtherealEleganceKG90001());
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90006());
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Modify(true);

        FashionCustomerGlobal.Get(90006);
        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CreateCustomerEtherealEleganceKG90006());
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
    end;

    procedure IsHeadEstablishmentAndOrganizationUnitEtherealEleganceKG()
    begin
        FashionCustomerGlobal.Get(94001);
        FashionCustomerGlobal.Validate("BET FN Head Establishment No", CustomerLabels.GetCustomerNum94000Tok());
        FashionCustomerGlobal.Validate("BET FN Is Head Establishment", false);

        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CustomerLabels.GetCustomerNum94001Tok());
        FashionCustomerGlobal.Validate("BET FN Is Organization Unit", true);
        FashionCustomerGlobal.Modify(true);

        FashionCustomerGlobal.Get(94001);
        FashionCustomerGlobal.Validate("BET FN Organization Unit No", CustomerLabels.GetCustomerNum94001Tok());
        FashionCustomerGlobal.Validate("BET FN Is Customer", true);
        FashionCustomerGlobal.Modify(true);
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

        case PreviousCurrencyCode of
            CurrencyCode:
                Counter := Counter + 1;
            else begin
                PreviousCurrencyCode := CurrencyCode;
                Counter := 1;
            end;
        end;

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

        Customer.Validate("Location Code", LocationCode);
        Customer.Validate("VAT Registration No.", VATRegistrationNo);
        Customer.Validate(GLN, GLN);

        if CurrencyCode = '' then
            Customer.Validate("Salesperson Code", SalespersonCode)
        else
            Customer.Validate("Salesperson Code", SalespersonCode);

        Customer.Validate("Customer Posting Group", CustomerPostingGroup);
        Customer.Validate("Gen. Bus. Posting Group", GenBusPostingGroup);
        Customer.Validate("Language Code", LanguageCode);
        Customer.Validate("Territory Code", TerritoryCode);
        Customer.Insert(true);

        Customer.Validate(Contact, Contact);
        Customer.Modify(true);
    end;

    local procedure InsertFashionData(
        var Customer: Record Customer; No: Code[20];
        TypeOfSendCrMemo: Code[10]; TypeOfSendInvoice: Code[10]; AgentNo: Code[20];
        CustomerType: Enum "BET FN Customer Type";
        BranchNo: Code[10];
        CustomerGroup: Code[20];
        EDIPartnerCode: Code[10];
        CustomerBlockRsnCode: Code[10];
        IsCustomer: Boolean
    )
    begin
        Customer.Get(No);
        Customer.Validate("BET FN Type Of Send Cr Memo", TypeOfSendCrMemo);
        Customer.Validate("BET FN Type Of Send Invoice", TypeOfSendInvoice);
        Customer.Validate("BET FN Agent No", AgentNo);
        Customer.Validate("BET FN Customer Type", CustomerType);
        Customer.Validate("BET FN Branch No", BranchNo);
        Customer.Validate("BET FN Customer Group", CustomerGroup);
        Customer."BET FN EDI Partner Code" := EDIPartnerCode; //TODO --> Edi Module not create yet --> Customer.Validate("BET FN EDI Partner Code", EDIPartnerCode);
        Customer."BET FN Customer Block Rsn Code" := CustomerBlockRsnCode; //don't validate --> Question: Do you want to use the Customer Block Reason --> unnecessary validation
        Customer.Validate("BET FN Is Customer", IsCustomer);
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

