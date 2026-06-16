namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Pricing;
using BeTerna.Fashion.Demo.Purchase;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Transfer;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Structure;

codeunit 5594425 "Create Fashion Location"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = RM,
        tabledata "BET FN Location Assigned" = RI,
        tabledata "BET FN Location Group" = RI,
        tabledata "BET FN Zone Assigned" = RI,
        tabledata "BET FN Zone Group" = RI,
        tabledata Bin = rim,
        tabledata "Bin Type" = ri,
        tabledata Location = rim,
        tabledata "Put-away Template Header" = ri,
        tabledata "Put-away Template Line" = ri,
        tabledata "Transfer Route" = id,
        tabledata Zone = ri;

    var
        // Record variables
        TransLocationGlobal: Record Location;
        NoTransitLocationGlobal: Record Location;
        TransferRouteGlobal: Record "Transfer Route";
        BinTypeGlobal: Record "Bin Type";
        BinGlobal: Record Bin;
        PutAwayTemplateHeaderGlobal: Record "Put-away Template Header";
        PutAwayTemplateLineGlobal: Record "Put-away Template Line";
        ZoneGlobal: Record Zone;
        BETFNFashionSetupGlobal: Record "BET FN Fashion Setup";
        LocationGlobal: Record Location;
        BETFNLocationGroupGlobal: Record "BET FN Location Group";
        BETFNLocationAssignedGlobal: Record "BET FN Location Assigned";
        BETFNZoneGroupGlobal: Record "BET FN Zone Group";
        BETFNZoneAssignedGlobal: Record "BET FN Zone Assigned";

        // Codeunit variables
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        AddressLabels: Codeunit "All Address Labels";
        ItemModule: Codeunit "Inventory Item Labels";
        LibraryUtility: Codeunit "Library - Utility";
        ContactLabels: Codeunit "Contact Labels";
        CountryRegionModule: Codeunit "Country/Region";
        PricingLabels: Codeunit "Pricing Labels";

        // Function variables
        RecordRef: RecordRef;
        TransLocationString: Code[10];
        i: Integer;
        ExistingBinCount: Integer;
        BuildWarehouseStructuresGlobal: Boolean;
        LocationNotFoundErr: Label 'Location %1 does not exist.', Comment = '%1 = Location Code';
        AllocationZoneDescriptionLbl: Label 'Allocation %1', Comment = '%1 = Location Code';


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        BuildWarehouseStructuresGlobal := true;
        UpdateFashionLocationSetup();
        //CreateLocations
        CreateLocationCentralWarehouseWholesale();
        CreateLocationFloatingGoodsCentralWarehouse();
        CreateLocationCentralWarehouseBinManaged();
        CreateLocationFloatingGoodsForWarehouse03();
        CreateLocationLeipzig();
        CreateLocationVienna();
        CreateLocationMunich();

        //Location Groups
        CreateLocationGroupNOSBranches();
        CreateLocationGroupAvailableInventory();
        CreateLocationGroupAvailablePurchase();
        CreateLocationGroupAvailableSales();

        //AssignLocationsToLocationGroups
        AssignLocationLeipzigtoLocationGroupNOS();
        AssignLocationViennatoLocationGroupNOS();
        AssignLocationMunichtoLocationGroupNOS();
        UpdateAssignLocations();

        //Transfer Routes
        Codeunit.Run(Codeunit::"Create Transfer Route");

        if DemoToolHelper.IsDataCreationTypeMinimal() then begin
            BuildWarehouseStructuresGlobal := false;
            exit;
        end;

        //Locations Extended
        CreateLocationCentralWarehouseRetail();
        CreateLocationSampleWarehouseBinManaged();
        CreateLocationSampleWarehouseFloatingGoods();
        CreateLocationQAWarehouse();
        CreateLocationReturnsWarehouse();
        CreateLocationStuttgart();
        CreateLocationHeidelberg();
        CreateLocationMunster();
        CreateLocationOldenburg();
        CreateLocationKöln();
        CreateLocationDarmstadt();
        CreateLocationHalleSaale();
        CreateLocationBerlin();
        CreateLocationDresden();
        CreateLocationVendorWarehouse();
        CreateLocationRawMaterialWarehouse();

        //AssignLocationsToLocationGroups Extended
        AssignLocationCentralWarehouseWholesaletoLocationGroupVBS();
        AssignLocationCentralWarehouseWholesaletoLocationGroupVEK();
        AssignLocationFloatingGoodsCentralWarehousetoLocationGroupVEK();
        AssignLocationCentralWarehouseWholesaletoLocationGroupVVK();

        BuildWarehouseStructuresGlobal := false;
    end;

    procedure UpdateFashionLocationSetup(): Boolean
    begin
        exit(BETFNFashionSetupGlobal.Get());
    end;
    //CreateLocations
    procedure CreateLocationCentralWarehouseWholesale(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc01Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc01Tok(), LabelMgmt.GetCentralWarehouseWholesaleLbl(), false, false, false, false, true); //WE/WA
            CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), ContactLabels.GetContactBevadDavonTok(), ItemModule.GetPhoneTok(), LabelMgmt.GetEmailLbl());
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::"Whole Sale", true, true, false, false, PricingLabels.GetRetailLbl());
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescCentralWHWholesaleLbl();
            LocationGlobal.Modify(false);
            BETFNFashionSetupGlobal.Validate("Central Warehouse Whole Sale", LocationGlobal.Code);
            BETFNFashionSetupGlobal.Modify(false);
        end else
            if not LocationGlobal."Require Shipment" then begin
                LocationGlobal.Validate("Require Shipment", true);
                LocationGlobal.Modify(false);
            end;

        if not LocationGlobal.Get(LabelMgmt.GetLoc01Tok()) then
            Error(LocationNotFoundErr, LabelMgmt.GetLoc01Tok());
        if BuildWarehouseStructuresGlobal then
            CreateFullWMSLocation(LocationGlobal, 2);
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationFloatingGoodsCentralWarehouse(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc01ATok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc01ATok(), LabelMgmt.GetFloatingGoodsCentralWarehouseLbl(), false, false, false, true, true);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), ContactLabels.GetContactBevadTok(), ItemModule.GetPhoneTok(), LabelMgmt.GetEmailLbl());
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::"Whole Sale", true, false, false, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescFloatingGoodsCWHSimpleLbl();
            LocationGlobal."BET FN Chk PJ Exist Whse Shpt" := true;
            LocationGlobal.Validate("BET FN Advice Def Target Loc", LabelMgmt.GetLoc01Tok());
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationCentralWarehouseRetail(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc02Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc02Tok(), LabelMgmt.GetCentralWarehouseRetailLbl(), true, false, false, true, true); //WE/WA
            CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), ContactLabels.GetContactBevadaVadinaTok(), ItemModule.GetPhoneTok(), LabelMgmt.GetEmailLbl());
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, true, false, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescCentralWHRetailLbl();
            LocationGlobal.Modify(false);
            BETFNFashionSetupGlobal.Validate("Central Warehouse Retail", LocationGlobal.Code);
            BETFNFashionSetupGlobal.Modify(false);
        end;

        if not LocationGlobal.Get(LabelMgmt.GetLoc02Tok()) then
            Error(LocationNotFoundErr, LabelMgmt.GetLoc02Tok());
        if BuildWarehouseStructuresGlobal then
            CreateFullWMSLocation(LocationGlobal, 2);
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationCentralWarehouseBinManaged(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc03Tok()) then
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc03Tok(), LabelMgmt.GetCentralWarehouseBinManagedLbl(), true, false, false, true, true);
        if not LocationGlobal.Get(LabelMgmt.GetLoc03Tok()) then
            Error(LocationNotFoundErr, LabelMgmt.GetLoc03Tok());
        CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), ContactLabels.GetContactBevadTok(), ItemModule.GetPhoneTok(), LabelMgmt.GetEmailLbl());
        CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::"Whole Sale", true, true, false, false, '');
        LocationGlobal."BET FN Description" := LabelMgmt.GetDescCentralWHBinManagedLbl();
        if not LocationGlobal."Directed Put-away and Pick" then
            LocationGlobal.Validate("Directed Put-away and Pick", true);
        CreateLocationCentralWarehouseBinManagedFixedWMSLayout(LocationGlobal);
        LocationGlobal.Modify(false);
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationFloatingGoodsForWarehouse03(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc03ATok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc03ATok(), LabelMgmt.GetFloatingGoodsForWarehouse03Lbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), ContactLabels.GetContactDevabaVadebaTok(), '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::"Whole Sale", true, false, false, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescFloatingGoodsCWHBinMgdLbl();
            LocationGlobal.Validate("BET FN Advice Def Target Loc", LabelMgmt.GetLoc03Tok());
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationSampleWarehouseBinManaged(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc04Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc04Tok(), LabelMgmt.GetSampleWarehouseBinManagedLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), ContactLabels.GetContactDevabaVadebaTok(), '', '');
            LocationGlobal."BET FN Active" := true;
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescSampleWHBinManagedLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationSampleWarehouseFloatingGoods(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc04ATok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc04ATok(), LabelMgmt.GetSampleWarehouseFloatingGoodsLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            LocationGlobal."BET FN Active" := true;
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescSampleWHFloatingGoodsLbl();
            LocationGlobal.Validate("BET FN Advice Def Target Loc", LabelMgmt.GetLoc04Tok());
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationQAWarehouse(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc05Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc05Tok(), LabelMgmt.GetQAWarehouseLbl(), false, false, false, false, false);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            LocationGlobal."BET FN Active" := true;
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescQAWarehouseLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationReturnsWarehouse(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc06Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc06Tok(), LabelMgmt.GetReturnsWarehouseLbl(), false, false, false, false, false);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetBornaerStrTok(), AddressLabels.GetPostCode04288Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            LocationGlobal."BET FN Active" := true;
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescReturnsWarehouseLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationLeipzig(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc101Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc101Tok(), AddressLabels.GetLeipzigLbl(), false, false, false, true, true);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetMarktTok(), AddressLabels.GetPostCode04109Tok(), AddressLabels.GetLeipzigLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, true, PricingLabels.GetRetailDETok());
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreLeipzigLbl();
            LocationGlobal.Modify(false);
            CreateTransitLocations(LocationGlobal);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationVienna(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc102Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc102Tok(), AddressLabels.GetViennaLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, '', AddressLabels.GetPostCode1100Tok(), AddressLabels.GetViennaLbl(), CountryRegionModule.CreateAustria(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, true, PricingLabels.GetRetailATTok());
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreViennaLbl();
            LocationGlobal.Modify(false);
            CreateTransitLocations(LocationGlobal);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationMunich(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc103Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc103Tok(), AddressLabels.GetMunichLbl(), false, true, false, true, false);
            CreateLocationInfo(LocationGlobal, '', AddressLabels.GetPostCode80997Tok(), AddressLabels.GetMunichLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, true, PricingLabels.GetOutletDETok());
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreMunichLbl();
            LocationGlobal."BET FN Direct Shipment" := true;
            LocationGlobal.Modify(false);
            CreateTransitLocations(LocationGlobal);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationStuttgart(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc104Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc104Tok(), AddressLabels.GetStuttgartLbl(), false, true, false, true, true);
            CreateLocationInfo(LocationGlobal, '', '', AddressLabels.GetStuttgartLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, true, PricingLabels.GetOutletDETok());
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreStuttgartLbl();
            LocationGlobal.Modify(false);
            CreateTransitLocations(LocationGlobal);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationHeidelberg(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc105Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc105Tok(), AddressLabels.GetHeidelbergLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, '', '', AddressLabels.GetHeidelbergLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreHeidelbergLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationMunster(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc106Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc106Tok(), AddressLabels.GetMunsterLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetPrinzipalmarktTok(), AddressLabels.GetPostCode48143Tok(), AddressLabels.GetMunsterLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreMunsterLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationOldenburg(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc107Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc107Tok(), AddressLabels.GetOldenburgLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, '', '', AddressLabels.GetOldenburgLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreOldenburgLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationKöln(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc108Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc108Tok(), AddressLabels.GetKolnLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, '', '', AddressLabels.GetKolnLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreCologneLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationDarmstadt(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc109Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc109Tok(), AddressLabels.GetDarmstadtLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, '', '', AddressLabels.GetDarmstadtLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreDarmstadtLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationHalleSaale(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc110Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc110Tok(), AddressLabels.GetHalleSaaleLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetMarktplatzTok(), AddressLabels.GetPostCode06108Tok(), AddressLabels.GetHalleSaaleLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, true, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreHalleSaaleLbl();
            LocationGlobal.Modify(false);
            CreateTransitLocations(LocationGlobal);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationBerlin(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc111Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc111Tok(), AddressLabels.GetBerlinLbl(), false, false, false, true, false);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetKoppenstrasseTok(), AddressLabels.GetPostCode10243Tok(), AddressLabels.GetBerlinLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreBerlinLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationDresden(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc112Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc112Tok(), AddressLabels.GetDresdenLbl(), false, false, false, true, true);
            CreateLocationInfo(LocationGlobal, AddressLabels.GetNeumarktTok(), AddressLabels.GetPostCode01067Tok(), AddressLabels.GetDresdenLbl(), CountryRegionModule.CreateGermany(), '', '', '');
            CreateLocationFashionInfo(LocationGlobal, LocationGlobal."BET FN Type"::Retail, true, false, true, false, '');
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescBranchStoreDresdenLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationVendorWarehouse(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc950Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc950Tok(), LabelMgmt.GetVendorWarehouseLbl(), false, false, false, false, false);
            LocationGlobal."BET FN Active" := true;
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescVendorWarehouseLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);
    end;

    procedure CreateLocationRawMaterialWarehouse(): Code[10]
    begin
        UpdateFashionLocationSetup();
        if not LocationGlobal.Get(LabelMgmt.GetLoc999Tok()) then begin
            CreateLocation(LocationGlobal, LabelMgmt.GetLoc999Tok(), LabelMgmt.GetRawMaterialWarehouseLbl(), false, false, false, true, false);
            LocationGlobal."BET FN Active" := true;
            LocationGlobal."BET FN Description" := LabelMgmt.GetDescRawMaterialWarehouseLbl();
            LocationGlobal.Modify(false);
        end;
        exit(LocationGlobal.Code);

    end;

    //Location Groups
    procedure CreateLocationGroupNOSBranches(): Code[10]
    begin
        Clear(BETFNLocationGroupGlobal);
        CreatetLocationGroup(BETFNLocationGroupGlobal, LabelMgmt.GetNOSTok(), LabelMgmt.GetNOSBranchesLbl());
        exit(BETFNLocationGroupGlobal.Code);
    end;

    procedure CreateLocationGroupAvailableInventory(): Code[10]
    begin
        Clear(BETFNLocationGroupGlobal);
        CreatetLocationGroup(BETFNLocationGroupGlobal, LabelMgmt.GetVBSTok(), LabelMgmt.GetAvailableInventoryLbl());
        exit(BETFNLocationGroupGlobal.Code);
    end;

    procedure CreateLocationGroupAvailablePurchase(): Code[10]
    begin
        Clear(BETFNLocationGroupGlobal);
        CreatetLocationGroup(BETFNLocationGroupGlobal, LabelMgmt.GetVEKTok(), LabelMgmt.GetAvailablePurchaseLbl());
        exit(BETFNLocationGroupGlobal.Code);
    end;

    procedure CreateLocationGroupAvailableSales(): Code[10]
    begin
        Clear(BETFNLocationGroupGlobal);
        CreatetLocationGroup(BETFNLocationGroupGlobal, LabelMgmt.GetVVKTok(), LabelMgmt.GetAvailableSalesLbl());
        exit(BETFNLocationGroupGlobal.Code);
    end;

    //AssignLocationsToLocationGroups
    procedure AssignLocationLeipzigtoLocationGroupNOS() Result: List of [Code[10]]
    begin
        Clear(BETFNLocationAssignedGlobal);
        AssignLocationToLocationGroup(BETFNLocationAssignedGlobal, CreateLocationGroupNOSBranches(), CreateLocationLeipzig());

        Result.Add(BETFNLocationAssignedGlobal."Location Group Code");
        Result.Add(BETFNLocationAssignedGlobal."Location Code");
    end;

    procedure AssignLocationViennatoLocationGroupNOS() Result: List of [Code[10]]
    begin
        Clear(BETFNLocationAssignedGlobal);
        AssignLocationToLocationGroup(BETFNLocationAssignedGlobal, CreateLocationGroupNOSBranches(), CreateLocationVienna());

        Result.Add(BETFNLocationAssignedGlobal."Location Group Code");
        Result.Add(BETFNLocationAssignedGlobal."Location Code");
    end;

    procedure AssignLocationMunichtoLocationGroupNOS() Result: List of [Code[10]]
    begin
        Clear(BETFNLocationAssignedGlobal);
        AssignLocationToLocationGroup(BETFNLocationAssignedGlobal, CreateLocationGroupNOSBranches(), CreateLocationMunich());

        Result.Add(BETFNLocationAssignedGlobal."Location Group Code");
        Result.Add(BETFNLocationAssignedGlobal."Location Code");
    end;

    procedure AssignLocationCentralWarehouseWholesaletoLocationGroupVBS() Result: List of [Code[10]]
    begin
        Clear(BETFNLocationAssignedGlobal);
        AssignLocationToLocationGroup(BETFNLocationAssignedGlobal, CreateLocationGroupAvailableInventory(), CreateLocationCentralWarehouseWholesale());

        Result.Add(BETFNLocationAssignedGlobal."Location Group Code");
        Result.Add(BETFNLocationAssignedGlobal."Location Code");
    end;

    procedure AssignLocationCentralWarehouseWholesaletoLocationGroupVEK() Result: List of [Code[10]]
    begin
        Clear(BETFNLocationAssignedGlobal);
        AssignLocationToLocationGroup(BETFNLocationAssignedGlobal, CreateLocationGroupAvailablePurchase(), CreateLocationCentralWarehouseWholesale());

        Result.Add(BETFNLocationAssignedGlobal."Location Group Code");
        Result.Add(BETFNLocationAssignedGlobal."Location Code");
    end;

    procedure AssignLocationFloatingGoodsCentralWarehousetoLocationGroupVEK() Result: List of [Code[10]]
    begin
        Clear(BETFNLocationAssignedGlobal);
        AssignLocationToLocationGroup(BETFNLocationAssignedGlobal, CreateLocationGroupAvailablePurchase(), CreateLocationFloatingGoodsCentralWarehouse());

        Result.Add(BETFNLocationAssignedGlobal."Location Group Code");
        Result.Add(BETFNLocationAssignedGlobal."Location Code");
    end;

    procedure AssignLocationCentralWarehouseWholesaletoLocationGroupVVK() Result: List of [Code[10]]
    begin
        Clear(BETFNLocationAssignedGlobal);
        AssignLocationToLocationGroup(BETFNLocationAssignedGlobal, CreateLocationGroupAvailableSales(), CreateLocationCentralWarehouseWholesale());

        Result.Add(BETFNLocationAssignedGlobal."Location Group Code");
        Result.Add(BETFNLocationAssignedGlobal."Location Code");
    end;

    procedure UpdateAssignLocations()
    begin
        if LocationGlobal.Get(CreateLocationCentralWarehouseWholesale()) then begin
            LocationGlobal."BET FN Available Loc Gr Purch" := CreateLocationGroupAvailablePurchase();
            LocationGlobal."BET FN Available Loc Gr Sales" := CreateLocationGroupAvailableSales();
            LocationGlobal."BET FN Available Loc Gr Invt" := CreateLocationGroupAvailableInventory();
            LocationGlobal.Modify(true);
        end;
    end;

    local procedure CreateLocation(var Location: Record Location; LocCode: Code[10]; Name: Text[50]; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    begin
        if Location.Get(LocCode) then
            exit;
        Location.Init();
        Location.Code := LocCode;
        Location.Name := Name;
        if RequirePutAway then
            Location.Validate("Require Put-away", true);
        if RequirePick then
            Location.Validate("Require Pick", true);
        if RequireReceive then
            Location.Validate("Require Receive", true);
        if RequireShipment then
            Location.Validate("Require Shipment", true);
        Location."Bin Mandatory" := BinMandatory;
        Location.Insert(false);
    end;

    local procedure CreateLocationInfo(var Location: Record Location; Adress: Text[100]; PostCode: Code[20]; City: Text[30]; CountryRegion: Code[10]; Contact: Text[100]; PhoneNo: Text[30]; Email: Text[80])
    begin
        Location."Address" := Adress;
        Location.Validate("Post Code", PostCode);
        Location.Validate("City", City);
        Location.Validate("Country/Region Code", CountryRegion);
        Location."Contact" := Contact;
        Location."Phone No." := PhoneNo;
        Location."E-Mail" := Email;
    end;

#pragma warning disable LC0088
    local procedure CreateLocationFashionInfo(var Location: Record Location; LocationType: Option; Active: Boolean; MainWarehouse: Boolean; Shop: Boolean; DeliverWithINTransit: Boolean; LocationPriceGroup: Code[10])
#pragma warning restore LC0088
    // TODO: Replace Option parameter with Enum once main app migrates "BET FN Type" field to Enum
    begin
        Location.Validate("BET FN Type", LocationType);
        Location."BET FN Active" := Active;
        Location."BET FN Main Warehouse" := MainWarehouse;
        Location."BET FN Shop" := Shop;
        Location."BET FN Deliver With IN Transt" := DeliverWithINTransit;
        if LocationPriceGroup <> '' then
            Location."BET FN Location Price Group" := LocationPriceGroup;
    end;

    local procedure CreateZone(var Zone: Record Zone; ZoneCode: Code[10]; LocationCode: Code[10]; BinTypeCode: Code[10]; WhseClassCode: Code[10]; SpecialEquip: Code[10]; ZoneRank: Integer; IsCrossDockZone: Boolean)
    begin
        if Zone.Get(LocationCode, ZoneCode) then
            exit;
        Clear(Zone);
        Zone.Init();

        if ZoneCode = '' then
            Zone.Code := LibraryUtility.GenerateRandomCode(Zone.FieldNo(Code), Database::Zone)
        else
            Zone.Code := ZoneCode;
        Zone."Location Code" := LocationCode;
        Zone.Description := Zone.Code;
        Zone."Bin Type Code" := BinTypeCode;
        Zone."Warehouse Class Code" := WhseClassCode;
        Zone."Special Equipment Code" := SpecialEquip;
        Zone."Zone Ranking" := ZoneRank;
        Zone."Cross-Dock Bin Zone" := IsCrossDockZone;

        Zone.Insert(true);
    end;

    local procedure SelectBinType(Receive: Boolean; Ship: Boolean; PutAway: Boolean; Pick: Boolean; BinTypeCode: Code[10]): Code[10]
    var
        ExistingBinType: Record "Bin Type";
    begin
        Clear(BinTypeGlobal);
        BinTypeGlobal.Init();

        if BinTypeGlobal.Get(BinTypeCode) then
            exit(BinTypeGlobal.Code);

        ExistingBinType.SetRange(Receive, Receive);
        ExistingBinType.SetRange(Ship, Ship);
        ExistingBinType.SetRange("Put Away", PutAway);
        ExistingBinType.SetRange(Pick, Pick);
        ExistingBinType.SetLoadFields(Code);
        if ExistingBinType.FindFirst() then
            exit(ExistingBinType.Code);

        BinTypeGlobal.SetRange(Receive, Receive);
        BinTypeGlobal.SetRange(Ship, Ship);
        BinTypeGlobal.SetRange("Put Away", PutAway);
        BinTypeGlobal.SetRange(Pick, Pick);
        BinTypeGlobal.SetRange(Code, BinTypeCode);
        if not BinTypeGlobal.FindFirst() then
            CreateBinType(BinTypeGlobal, BinTypeCode, Receive, Ship, PutAway, Pick);

        exit(BinTypeGlobal.Code);
    end;

    local procedure CreateBinType(var BinType: Record "Bin Type"; BinTypeCode: Code[10]; Receive: Boolean; Ship: Boolean; PutAway: Boolean; Pick: Boolean)
    var
        ExistingBinType: Record "Bin Type";
    begin
        if BinType.Get(BinTypeCode) then
            exit;

#pragma warning disable PC0030
        ExistingBinType.SetRange(Receive, Receive);
        ExistingBinType.SetRange(Ship, Ship);
        ExistingBinType.SetRange("Put Away", PutAway);
        ExistingBinType.SetRange(Pick, Pick);
        if ExistingBinType.FindFirst() then begin
            BinType := ExistingBinType;
            exit;
        end;
#pragma warning restore PC0030
        Clear(BinType);
        BinType.Init();

        BinType.Code := BinTypeCode;
        BinType.Description := BinType.Code;
        BinType.Receive := Receive;
        BinType.Ship := Ship;
        BinType."Put Away" := PutAway;
        BinType.Pick := Pick;
        BinType.Insert(true);
    end;

    local procedure CreateNumberOfBins(LocationCode: Code[10]; ZoneCode: Code[10]; BinTypeCode: Code[10]; NoOfBins: Integer; IsCrossDock: Boolean)
    begin
        Clear(BinGlobal);
        BinGlobal.Init();
        BinGlobal.SetRange("Location Code", LocationCode);
        ExistingBinCount := BinGlobal.Count() + 1;

        for i := 1 to NoOfBins do begin
            CreateBin(BinGlobal, LocationCode, LabelMgmt.GetBinNamePrefixTok() + Format(ExistingBinCount), ZoneCode, BinTypeCode);
            ExistingBinCount := ExistingBinCount + 1;
            if IsCrossDock then begin
                BinGlobal.Validate("Cross-Dock Bin", true);
                BinGlobal.Modify(true);
            end;
        end;
    end;

    local procedure CreateBin(var Bin: Record Bin; LocationCode: Code[10]; BinCode: Code[20]; ZoneCode: Code[10]; BinTypeCode: Code[10])
    begin
        if Bin.Get(LocationCode, BinCode) then
            exit;
        Clear(Bin);
        Bin.Init();
        Bin."Location Code" := LocationCode;
        if BinCode = '' then
            BinCode := LibraryUtility.GenerateRandomCode(Bin.FieldNo(Code), Database::Bin);
        Bin.Code := BinCode;
        Bin.Validate("Zone Code", ZoneCode);
        Bin.Validate("Bin Type Code", BinTypeCode);
        Bin.Insert(true);
    end;

    local procedure FindBin(var Bin: Record Bin; LocationCode: Code[10]; ZoneCode: Code[10]; BinIndex: Integer)
    begin
        if Bin.Get(LocationCode, Bin.Code) then
            exit;
        Bin.Init();
        Bin.Reset();
        Bin.SetCurrentKey("Location Code", "Zone Code", Code);
        Bin.SetRange("Location Code", LocationCode);
        Bin.SetRange("Zone Code", ZoneCode);
        Bin.FindSet(true);

        if BinIndex > 1 then
            Bin.Next(BinIndex - 1);
    end;

    local procedure CreatePutAwayTemplateHeader(var PutAwayTemplateHeader: Record "Put-away Template Header")
    begin
        if PutAwayTemplateHeader.Get(PutAwayTemplateHeader.Code) then
            exit;
        Clear(PutAwayTemplateHeader);
        PutAwayTemplateHeader.Init();

        PutAwayTemplateHeader.Code := LibraryUtility.GenerateRandomCode(PutAwayTemplateHeader.FieldNo(Code), Database::"Put-away Template Header");
        PutAwayTemplateHeader.Description := PutAwayTemplateHeader.Code;
        PutAwayTemplateHeader.Insert(true);
    end;

    local procedure CreatePutAwayTemplateLine(PutAwayTemplateHeader: Record "Put-away Template Header"; var PutAwayTemplateLine: Record "Put-away Template Line"; FindFixedBin: Boolean; FindFloatingBin: Boolean; FindSameItem: Boolean; FindUnitofMeasureMatch: Boolean; FindBinLessthanMinQty: Boolean; FindEmptyBin: Boolean)
    begin
        if PutAwayTemplateLine.Get(PutAwayTemplateLine."Put-away Template Code", PutAwayTemplateLine."Line No.") then
            exit;
        Clear(PutAwayTemplateLine);
        PutAwayTemplateLine.Init();

        PutAwayTemplateLine."Put-away Template Code" := PutAwayTemplateHeader.Code;
        RecordRef.GetTable(PutAwayTemplateLine);
        PutAwayTemplateLine."Line No." := 10000;
        PutAwayTemplateLine.SetRange("Put-away Template Code", PutAwayTemplateHeader.Code);
        if PutAwayTemplateLine.FindLast() then
            PutAwayTemplateLine."Line No." := LibraryUtility.GetNewLineNo(RecordRef, PutAwayTemplateLine.FieldNo("Line No."))
        else
            PutAwayTemplateLine."Line No." := 10000;
        PutAwayTemplateLine.Validate("Find Fixed Bin", FindFixedBin);
        PutAwayTemplateLine.Validate("Find Floating Bin", FindFloatingBin);
        PutAwayTemplateLine.Validate("Find Same Item", FindSameItem);
        PutAwayTemplateLine.Validate("Find Unit of Measure Match", FindUnitofMeasureMatch);
        PutAwayTemplateLine.Validate("Find Bin w. Less than Min. Qty", FindBinLessthanMinQty);
        PutAwayTemplateLine.Validate("Find Empty Bin", FindEmptyBin);
        PutAwayTemplateLine.Insert(true);
    end;

    local procedure CreateFullWMSLocation(var Location: Record Location; BinsPerZone: Integer)
    begin
        if not Location.Get(Location.Code) then
            exit;

        if Location.Code = LabelMgmt.GetLoc03Tok() then begin
            CreateLocationCentralWarehouseBinManagedFixedWMSLayout(Location);
            exit;
        end;

        ZoneGlobal.Init();
        Location."Bin Mandatory" := true;
        if not Location."Directed Put-away and Pick" then
            Location.Validate("Directed Put-away and Pick", true);
        if not Location."Use Cross-Docking" then
            Location.Validate("Use Cross-Docking", true);
        Location.Modify(true);

        // Create Zones and bins
        // Fill in Bins fast tab
        // 1. Adjustment
        CreateZone(ZoneGlobal, LabelMgmt.GetAdjustmentLbl(), Location.Code, SelectBinType(false, false, false, false, LabelMgmt.GetQKTok()), '', '', 0, false);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(false, false, false, false, LabelMgmt.GetQKTok()), BinsPerZone, false);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 1);
        Location.Validate("Adjustment Bin Code", BinGlobal.Code);

        // 2. Bulk zone
        CreateZone(ZoneGlobal, LabelMgmt.GetBulkLbl(), Location.Code, SelectBinType(false, false, true, false, LabelMgmt.GetEinlagLbl()), '', '', 50, false);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(false, false, true, false, LabelMgmt.GetEinlagLbl()), BinsPerZone, false);

        // 3. Cross-dock zone
        CreateZone(ZoneGlobal, LabelMgmt.GetCrossDockLbl(), Location.Code, SelectBinType(false, false, true, true, LabelMgmt.GetEinlagkommLbl()), '', '', 0, true);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(false, false, true, true, LabelMgmt.GetEinlagkommLbl()), BinsPerZone, true);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 1);
        Location."Cross-Dock Bin Code" := BinGlobal.Code;

        // 4. Pick zone
        CreateZone(ZoneGlobal, LabelMgmt.GetPickLbl(), Location.Code, SelectBinType(false, false, true, true, LabelMgmt.GetEinlagkommLbl()), '', '', 100, false);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(false, false, true, true, LabelMgmt.GetEinlagkommLbl()), BinsPerZone, false);

        // 5. Production zone
        CreateZone(ZoneGlobal, LabelMgmt.GetProductionLbl(), Location.Code, SelectBinType(false, false, false, false, LabelMgmt.GetQKTok()), '', '', 5, false);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(false, false, false, false, LabelMgmt.GetQKTok()), BinsPerZone, false);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 1);
        Location.Validate("Open Shop Floor Bin Code", BinGlobal.Code);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 2);
        Location.Validate("To-Production Bin Code", BinGlobal.Code);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 3);
        Location.Validate("From-Production Bin Code", BinGlobal.Code);

        // 6. QC zone
        CreateZone(ZoneGlobal, LabelMgmt.GetQCTok(), Location.Code, SelectBinType(false, false, false, false, LabelMgmt.GetQKTok()), '', '', 0, false);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(false, false, false, false, LabelMgmt.GetQKTok()), BinsPerZone, false);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 1);
        Location.Validate("To-Assembly Bin Code", BinGlobal.Code);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 2);
        Location.Validate("From-Assembly Bin Code", BinGlobal.Code);

        // 7. Receive Zone
        CreateZone(ZoneGlobal, LabelMgmt.GetReceiveLbl(), Location.Code, SelectBinType(true, false, false, false, LabelMgmt.GetEingTok()), '', '', 10, false);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(true, false, false, false, LabelMgmt.GetEingTok()), BinsPerZone, false);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 1);
        Location."Receipt Bin Code" := BinGlobal.Code;

        // 8. Ship Zone
        CreateZone(ZoneGlobal, LabelMgmt.GetShipLbl(), Location.Code, SelectBinType(false, true, false, false, LabelMgmt.GetAusgTok()), '', '', 200, false);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(false, true, false, false, LabelMgmt.GetAusgTok()), BinsPerZone, false);
        FindBin(BinGlobal, Location.Code, ZoneGlobal.Code, 1);
        Location.Validate("Shipment Bin Code", BinGlobal.Code);

        // 9. Stage zone
        CreateZone(ZoneGlobal, LabelMgmt.GetStageLbl(), Location.Code, SelectBinType(false, true, false, false, LabelMgmt.GetAusgTok()), '', '', 5, false);
        CreateNumberOfBins(Location.Code, ZoneGlobal.Code, SelectBinType(false, true, false, false, LabelMgmt.GetAusgTok()), BinsPerZone, false);

        // Bin policies fast tab
        // Created the STD put-away template - same as the one in the demo data
        CreatePutAwayTemplateHeader(PutAwayTemplateHeaderGlobal);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, true, false, true, true, true, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, true, false, true, true, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, false, true, true, true, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, false, true, true, false, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, false, true, false, false, false, true);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, false, true, false, false, false, false);
        Location."Put-away Template Code" := PutAwayTemplateHeaderGlobal.Code;

        Location."Allow Breakbulk" := true;

        Location.Modify(true);
    end;

    local procedure CreateLocationCentralWarehouseBinManagedFixedWMSLayout(var Location: Record Location)
    begin
        Location."Bin Mandatory" := true;
        if not Location."Directed Put-away and Pick" then
            Location.Validate("Directed Put-away and Pick", true);
        if Location."Use Cross-Docking" then
            Location.Validate("Use Cross-Docking", false);
        Location.Modify(true);

        CreateZone(ZoneGlobal, LabelMgmt.GetLoc03AdjustmentZoneTok(), Location.Code, SelectBinType(false, false, false, false, LabelMgmt.GetQKTok()), '', '', 0, false);
        CreateOrUpdateBin(Location.Code, LabelMgmt.GetAdjustmentLbl(), LabelMgmt.GetLoc03AdjustmentZoneTok(), SelectBinType(false, false, false, false, LabelMgmt.GetQKTok()), 0, false);
        Location.Validate("Adjustment Bin Code", LabelMgmt.GetAdjustmentLbl());

        CreateZone(ZoneGlobal, LabelMgmt.GetLoc03PutPickZoneTok(), Location.Code, SelectBinType(false, false, true, true, LabelMgmt.GetEinlagkommLbl()), '', '', 100, false);
        CreateLocationCentralWarehouseBinManagedPickBins(Location.Code, LabelMgmt.GetLoc03PutPickZoneTok(), SelectBinType(false, false, true, true, LabelMgmt.GetEinlagkommLbl()));
        Location.Validate("BET FN Allocation Zone Group", EnsureAllocationZoneGroupForLocation(Location.Code, LabelMgmt.GetLoc03PutPickZoneTok()));

        CreateZone(ZoneGlobal, LabelMgmt.GetLoc03ReceiptBinTok(), Location.Code, SelectBinType(true, false, false, false, LabelMgmt.GetEingTok()), '', '', 10, false);
        CreateOrUpdateBin(Location.Code, LabelMgmt.GetLoc03ReceiptBinTok(), LabelMgmt.GetLoc03ReceiptBinTok(), SelectBinType(true, false, false, false, LabelMgmt.GetEingTok()), 10, false);
        Location.Validate("Receipt Bin Code", LabelMgmt.GetLoc03ReceiptBinTok());

        CreateZone(ZoneGlobal, LabelMgmt.GetLoc03ShipmentBinTok(), Location.Code, SelectBinType(false, true, false, false, LabelMgmt.GetAusgTok()), '', '', 200, false);
        CreateOrUpdateBin(Location.Code, LabelMgmt.GetLoc03ShipmentBinTok(), LabelMgmt.GetLoc03ShipmentBinTok(), SelectBinType(false, true, false, false, LabelMgmt.GetAusgTok()), 200, false);
        Location.Validate("Shipment Bin Code", LabelMgmt.GetLoc03ShipmentBinTok());

        AssignZoneToZoneGroup(Location."BET FN Allocation Zone Group", Location.Code, LabelMgmt.GetLoc03ShipmentBinTok());
        Location.Validate("BET FN Available Invt Zn Gr", Location."BET FN Allocation Zone Group");

        EnsureZoneGroup(CopyStr(Location.Code + 'SHIP', 1, 10), StrSubstNo(AllocationZoneDescriptionLbl, Location.Code));
        AssignZoneToZoneGroup(CopyStr(Location.Code + 'SHIP', 1, 10), Location.Code, LabelMgmt.GetLoc03ShipmentBinTok());

        CreatePutAwayTemplateHeaderWithCode(PutAwayTemplateHeaderGlobal, LabelMgmt.GetLoc03PutAwayTemplateTok());
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, true, false, true, true, true, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, true, false, true, true, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, false, true, true, true, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, false, true, true, false, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, false, true, false, false, false, true);
        CreatePutAwayTemplateLine(PutAwayTemplateHeaderGlobal, PutAwayTemplateLineGlobal, false, true, false, false, false, false);
        Location."Put-away Template Code" := PutAwayTemplateHeaderGlobal.Code;

        Location."Allow Breakbulk" := true;
        Location.Modify(true);
    end;

    local procedure EnsureAllocationZoneGroupForLocation(LocationCode: Code[10]; ZoneCode: Code[10]): Code[10]
    var
        ZoneGroupCode: Code[10];
    begin
        ZoneGroupCode := CopyStr(LocationCode + 'PICK', 1, 10);
        EnsureZoneGroup(ZoneGroupCode, StrSubstNo(AllocationZoneDescriptionLbl, LocationCode));
        AssignZoneToZoneGroup(ZoneGroupCode, LocationCode, ZoneCode);
        exit(ZoneGroupCode);
    end;

    local procedure EnsureZoneGroup(ZoneGroupCode: Code[10]; Description: Text[50])
    begin
        if BETFNZoneGroupGlobal.Get(ZoneGroupCode) then
            exit;

        BETFNZoneGroupGlobal.Init();
        BETFNZoneGroupGlobal.Validate(Code, ZoneGroupCode);
        BETFNZoneGroupGlobal.Validate(Description, Description);
        BETFNZoneGroupGlobal.Insert(true);
    end;

    local procedure AssignZoneToZoneGroup(ZoneGroupCode: Code[10]; LocationCode: Code[10]; ZoneCode: Code[10])
    begin
        if BETFNZoneAssignedGlobal.Get(ZoneGroupCode, LocationCode, ZoneCode) then
            exit;

        BETFNZoneAssignedGlobal.Init();
        BETFNZoneAssignedGlobal.Validate("Zone Group", ZoneGroupCode);
        BETFNZoneAssignedGlobal.Validate("Location Code", LocationCode);
        BETFNZoneAssignedGlobal.Validate("Zone Code", ZoneCode);
        BETFNZoneAssignedGlobal.Insert(true);
    end;

    local procedure CreateLocationCentralWarehouseBinManagedPickBins(LocationCode: Code[10]; ZoneCode: Code[10]; BinTypeCode: Code[10])
    var
        BinCode: Code[20];
    begin
        for i := 1 to 5 do begin
            BinCode := GetLocationCentralWarehouseBinManagedPickBinCode(i);
            CreateOrUpdateBin(LocationCode, BinCode, ZoneCode, BinTypeCode, (6 - i) * 10, false);
        end;
    end;

    local procedure GetLocationCentralWarehouseBinManagedPickBinCode(BinNo: Integer): Code[20]
    begin
        if BinNo < 10 then
            exit('0' + Format(BinNo));

        exit(Format(BinNo));
    end;

    local procedure CreateOrUpdateBin(LocationCode: Code[10]; BinCode: Code[20]; ZoneCode: Code[10]; BinTypeCode: Code[10]; BinRanking: Integer; IsCrossDock: Boolean)
    begin
        if not BinGlobal.Get(LocationCode, BinCode) then begin
            BinGlobal.Init();
            BinGlobal."Location Code" := LocationCode;
            BinGlobal.Code := BinCode;
            BinGlobal.Validate("Zone Code", ZoneCode);
            BinGlobal.Validate("Bin Type Code", BinTypeCode);
            BinGlobal.Insert(true);
        end else begin
            BinGlobal.Validate("Zone Code", ZoneCode);
            BinGlobal.Validate("Bin Type Code", BinTypeCode);
        end;

        BinGlobal."Bin Ranking" := BinRanking;
        BinGlobal.Validate("Cross-Dock Bin", IsCrossDock);
        BinGlobal.Modify(true);
    end;

    local procedure CreatePutAwayTemplateHeaderWithCode(var PutAwayTemplateHeader: Record "Put-away Template Header"; PutAwayTemplateCode: Code[10])
    begin
        if PutAwayTemplateHeader.Get(PutAwayTemplateCode) then
            exit;

        Clear(PutAwayTemplateHeader);
        PutAwayTemplateHeader.Init();
        PutAwayTemplateHeader.Code := PutAwayTemplateCode;
        PutAwayTemplateHeader.Description := PutAwayTemplateHeader.Code;
        PutAwayTemplateHeader.Insert(true);
    end;

    local procedure CreateTransitLocations(var Location: Record Location)
    begin
        if Location.Get(Location.Code) then
            exit;
        if Location."BET FN Deliver With IN Transt" then begin
            Location.TestField("Use As In-Transit", false);
            CreateTransitLocation(Location);
        end else begin
            TransferRouteGlobal.Reset();
            TransferRouteGlobal.SetRange("Transfer-to Code", Location.Code);
            TransferRouteGlobal.DeleteAll(false);
            TransferRouteGlobal.Reset();
        end;
    end;

    local procedure CreatetLocationGroup(var BETFNLocationGroup: Record "BET FN Location Group"; LocationCode: Code[10]; Desc: Text[50])
    begin
        if BETFNLocationGroup.Get(LocationCode) then
            exit;
        if BETFNLocationGroup.Get(LocationCode) then
            exit;
        BETFNLocationGroup.Init();
        BETFNLocationGroup.Validate(Code, LocationCode);
        BETFNLocationGroup.Validate(Description, Desc);
        BETFNLocationGroup.Insert(true);
    end;


    local procedure AssignLocationToLocationGroup(var BETFNLocationAssigned: Record "BET FN Location Assigned"; LocationGroupCode: Code[10]; LocationCode: Code[10])
    begin
        if BETFNLocationAssigned.Get(LocationGroupCode, LocationCode) then
            exit;
        BETFNLocationAssigned.Init();
        BETFNLocationAssigned.Validate("Location Group Code", LocationGroupCode);
        BETFNLocationAssigned.Validate("Location Code", LocationCode);
        BETFNLocationAssigned.Insert(true);
    end;

    local procedure CreateTransitLocation(Location: Record Location)
    begin
        if Location.Get(Location.Code) then
            exit;
        if TransLocationGlobal.Get(CopyStr(Location.Code, 1, 9) + '#') then
            exit;

        Evaluate(TransLocationString, CopyStr(Location.Code, 1, 9) + '#');
        if TransLocationGlobal.Get(TransLocationString) then
            TransLocationGlobal.TestField("Use As In-Transit")
        else
            TransLocationGlobal.Reset();
        if not TransLocationGlobal.Get(TransLocationString) then begin
            TransLocationGlobal.Init();
            TransLocationGlobal := Location;
            TransLocationGlobal.Code := TransLocationString;
            TransLocationGlobal.Insert(false);
        end;
        TransLocationGlobal.Name := StrSubstNo(LabelMgmt.GetTransitPrefixLbl(), CopyStr(Location.Name, 1, 22));
        TransLocationGlobal.Validate("Use As In-Transit", true);
        TransLocationGlobal.Validate("BET FN Deliver With IN Transt", false);
        TransLocationGlobal.Validate("BET FN Shop", false);
        TransLocationGlobal.Validate("BET FN Ranking", 0);
        TransLocationGlobal.Modify(false);

        TransferRouteGlobal.Reset();
        TransferRouteGlobal.SetRange("Transfer-to Code", Location.Code);
        TransferRouteGlobal.DeleteAll(false);
        TransferRouteGlobal.Reset();

        NoTransitLocationGlobal.Reset();
        NoTransitLocationGlobal.SetRange("Use As In-Transit", false);
        NoTransitLocationGlobal.SetFilter(Code, '<>%1', Location.Code);
        if NoTransitLocationGlobal.Find('-') then
            repeat
                TransferRouteGlobal.Reset();
                TransferRouteGlobal.Init();
                TransferRouteGlobal.Validate("Transfer-from Code", NoTransitLocationGlobal.Code);
                TransferRouteGlobal.Validate("Transfer-to Code", Location.Code);
                TransferRouteGlobal.Validate("In-Transit Code", TransLocationGlobal.Code);
                TransferRouteGlobal.Insert(false);
            until NoTransitLocationGlobal.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::Location, OnBeforeInsertEvent, '', false, false)]
    local procedure OnBeforeInsertLocation(var Rec: Record Location)
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.GetCronousLocationCodes().Contains(Rec.Code) then
            Rec."BET FN No Check Unit Cost Nec" := true; //To avoid issues with demo data, because wants a value in NoCheckUnitCostNec otherwise
    end;
}
