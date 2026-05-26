#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594465 "BET FD Create Location"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateLocations();
        CreateLocationGroups();
        AssignLocationsToLocationGroups();
    end;

    var
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";

    /// <summary>
    /// Creates BE-terna Fashion Demo locations
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="LocCode"></param>
    /// <param name="Name"></param>
    /// <param name="BinMandatory"></param>
    /// <param name="RequirePutAway"></param>
    /// <param name="RequirePick"></param>
    /// <param name="RequireReceive"></param>
    /// <param name="RequireShipment"></param>
    local procedure CreateLocation(var Location: Record Location; LocCode: Code[10]; Name: Text[50]; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    begin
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
        Location.Insert();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo location info
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="Adress"></param>
    /// <param name="PostCode"></param>
    /// <param name="City"></param>
    /// <param name="CountryRegion"></param>
    /// <param name="Contact"></param>
    /// <param name="PhoneNo"></param>
    /// <param name="Email"></param>
    local procedure CreateLocationInfo(var Location: Record Location; Adress: Text[100]; PostCode: Code[20]; City: Text[30]; CountryRegion: Code[10]; Contact: Text[100]; PhoneNo: Text[30]; Email: Text[80])
    begin
        Location.Address := Adress;
        Location.Validate("Post Code", PostCode);
        Location.Validate(City, City);
        Location.Validate("Country/Region Code", CountryRegion);
        Location.Contact := Contact;
        Location."Phone No." := PhoneNo;
        Location."E-Mail" := Email;
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo location fashion info
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="LocationType"></param>
    /// <param name="Active"></param>
    /// <param name="MainWarehouse"></param>
    /// <param name="Shop"></param>
    /// <param name="DeliverWithINTransit"></param>
    /// <param name="LocationPriceGroup"></param>
    local procedure CreateLocationFashionInfo(var Location: Record Location; LocationType: Option; Active: Boolean; MainWarehouse: Boolean; Shop: Boolean; DeliverWithINTransit: Boolean; LocationPriceGroup: Code[10])
    begin
        Location.Validate("BET FN Type", LocationType);
        Location."BET FN Active" := Active;
        Location."BET FN Main Warehouse" := MainWarehouse;
        Location."BET FN Shop" := Shop;
        Location."BET FN Deliver With IN Transt" := DeliverWithINTransit;
        if LocationPriceGroup <> '' then
            Location."BET FN Location Price Group" := LocationPriceGroup;
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo zones
    /// </summary>
    /// <param name="Zone"></param>
    /// <param name="ZoneCode"></param>
    /// <param name="LocationCode"></param>
    /// <param name="BinTypeCode"></param>
    /// <param name="WhseClassCode"></param>
    /// <param name="SpecialEquip"></param>
    /// <param name="ZoneRank"></param>
    /// <param name="IsCrossDockZone"></param>
    local procedure CreateZone(var Zone: Record Zone; ZoneCode: Code[10]; LocationCode: Code[10]; BinTypeCode: Code[10]; WhseClassCode: Code[10]; SpecialEquip: Code[10]; ZoneRank: Integer; IsCrossDockZone: Boolean)
    begin
        Clear(Zone);
        Zone.Init();

        if ZoneCode = '' then
            Zone.Code := BETFDLibUtility.GenerateRandomCode(Zone.FieldNo(Code), Database::Zone)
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

    /// <summary>
    /// Selects Bin Type
    /// </summary>
    /// <param name="Receive"></param>
    /// <param name="Ship"></param>
    /// <param name="PutAway"></param>
    /// <param name="Pick"></param>
    /// <param name="BinTypeCode"></param>
    /// <returns></returns>
    local procedure SelectBinType(Receive: Boolean; Ship: Boolean; PutAway: Boolean; Pick: Boolean; BinTypeCode: Code[10]): Code[10]
    var
        BinType: Record "Bin Type";
    begin
        Clear(BinType);
        BinType.Init();

        BinType.SetRange(Receive, Receive);
        BinType.SetRange(Ship, Ship);
        BinType.SetRange("Put Away", PutAway);
        BinType.SetRange(Pick, Pick);
        BinType.SetRange(Code, BinTypeCode);
        if not BinType.FindFirst() then
            CreateBinType(BinType, BinTypeCode, Receive, Ship, PutAway, Pick);

        exit(BinType.Code);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo bin types
    /// </summary>
    /// <param name="BinType"></param>
    /// <param name="BinTypeCode"></param>
    /// <param name="Receive"></param>
    /// <param name="Ship"></param>
    /// <param name="PutAway"></param>
    /// <param name="Pick"></param>
    local procedure CreateBinType(var BinType: Record "Bin Type"; BinTypeCode: Code[10]; Receive: Boolean; Ship: Boolean; PutAway: Boolean; Pick: Boolean)
    begin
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

    /// <summary>
    /// Creates number of bins
    /// </summary>
    /// <param name="LocationCode"></param>
    /// <param name="ZoneCode"></param>
    /// <param name="BinTypeCode"></param>
    /// <param name="NoOfBins"></param>
    /// <param name="IsCrossDock"></param>
    local procedure CreateNumberOfBins(LocationCode: Code[10]; ZoneCode: Code[10]; BinTypeCode: Code[10]; NoOfBins: Integer; IsCrossDock: Boolean)
    var
        Bin: Record Bin;
        i: Integer;
        ExistingBinCount: Integer;
    begin
        Clear(Bin);
        Bin.Init();
        Bin.SetRange("Location Code", LocationCode);
        ExistingBinCount := Bin.Count() + 1;

        for i := 1 to NoOfBins do begin
            CreateBin(Bin, LocationCode, 'Bin' + Format(ExistingBinCount), ZoneCode, BinTypeCode);
            ExistingBinCount := ExistingBinCount + 1;
            if IsCrossDock then begin
                Bin.Validate("Cross-Dock Bin", true);
                Bin.Modify(true);
            end;
        end;
    end;

    /// <summary>
    /// Creates bins
    /// </summary>
    /// <param name="Bin"></param>
    /// <param name="LocationCode"></param>
    /// <param name="BinCode"></param>
    /// <param name="ZoneCode"></param>
    /// <param name="BinTypeCode"></param>
    local procedure CreateBin(var Bin: Record Bin; LocationCode: Code[10]; BinCode: Code[20]; ZoneCode: Code[10]; BinTypeCode: Code[10])
    begin
        Clear(Bin);
        Bin.Init();
        Bin."Location Code" := LocationCode;
        if BinCode = '' then
            BinCode := BETFDLibUtility.GenerateRandomCode(Bin.FieldNo(Code), Database::Bin);
        Bin.Code := BinCode;
        Bin.Validate("Zone Code", ZoneCode);
        Bin.Validate("Bin Type Code", BinTypeCode);
        Bin.Insert(true);
    end;

    /// <summary>
    /// Finds bin
    /// </summary>
    /// <param name="Bin"></param>
    /// <param name="LocationCode"></param>
    /// <param name="ZoneCode"></param>
    /// <param name="BinIndex"></param>
    local procedure FindBin(var Bin: Record Bin; LocationCode: Code[10]; ZoneCode: Code[10]; BinIndex: Integer)
    begin
        Bin.Init();
        Bin.Reset();
        Bin.SetCurrentKey("Location Code", "Zone Code", Code);
        Bin.SetRange("Location Code", LocationCode);
        Bin.SetRange("Zone Code", ZoneCode);
        Bin.FindSet(true);

        if BinIndex > 1 then
            Bin.Next(BinIndex - 1);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo put away template headers
    /// </summary>
    /// <param name="PutAwayTemplateHeader"></param>
    local procedure CreatePutAwayTemplateHeader(var PutAwayTemplateHeader: Record "Put-away Template Header")
    begin
        Clear(PutAwayTemplateHeader);
        PutAwayTemplateHeader.Init();

        PutAwayTemplateHeader.Code := BETFDLibUtility.GenerateRandomCode(PutAwayTemplateHeader.FieldNo(Code), Database::"Put-away Template Header");
        PutAwayTemplateHeader.Description := PutAwayTemplateHeader.Code;
        PutAwayTemplateHeader.Insert(true);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo put away template lines
    /// </summary>
    /// <param name="PutAwayTemplateHeader"></param>
    /// <param name="PutAwayTemplateLine"></param>
    /// <param name="FindFixedBin"></param>
    /// <param name="FindFloatingBin"></param>
    /// <param name="FindSameItem"></param>
    /// <param name="FindUnitofMeasureMatch"></param>
    /// <param name="FindBinLessthanMinQty"></param>
    /// <param name="FindEmptyBin"></param>
    local procedure CreatePutAwayTemplateLine(PutAwayTemplateHeader: Record "Put-away Template Header"; var PutAwayTemplateLine: Record "Put-away Template Line"; FindFixedBin: Boolean; FindFloatingBin: Boolean; FindSameItem: Boolean; FindUnitofMeasureMatch: Boolean; FindBinLessthanMinQty: Boolean; FindEmptyBin: Boolean)
    var
        RecordRef: RecordRef;
    begin
        Clear(PutAwayTemplateLine);
        PutAwayTemplateLine.Init();

        PutAwayTemplateLine."Put-away Template Code" := PutAwayTemplateHeader.Code;
        RecordRef.GetTable(PutAwayTemplateLine);
        PutAwayTemplateLine."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, PutAwayTemplateLine.FieldNo("Line No."));
        PutAwayTemplateLine.Validate("Find Fixed Bin", FindFixedBin);
        PutAwayTemplateLine.Validate("Find Floating Bin", FindFloatingBin);
        PutAwayTemplateLine.Validate("Find Same Item", FindSameItem);
        PutAwayTemplateLine.Validate("Find Unit of Measure Match", FindUnitofMeasureMatch);
        PutAwayTemplateLine.Validate("Find Bin w. Less than Min. Qty", FindBinLessthanMinQty);
        PutAwayTemplateLine.Validate("Find Empty Bin", FindEmptyBin);
        PutAwayTemplateLine.Insert(true);
    end;

    /// <summary>
    /// Creates full WMS Location
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="BinsPerZone"></param>
    local procedure CreateFullWMSLocation(var Location: Record Location; BinsPerZone: Integer)
    var
        PutAwayTemplateHeader: Record "Put-away Template Header";
        PutAwayTemplateLine: Record "Put-away Template Line";
        Zone: Record Zone;
        Bin: Record Bin;
    begin
        // Skip validate trigger for bin mandatory to improve performance.
        Location."Bin Mandatory" := true;
        Location.Validate("Directed Put-away and Pick", true);
        Location.Validate("Use Cross-Docking", true);
        Location.Modify(true);

        // Create Zones and bins
        // Fill in Bins fast tab
        // 1. Adjustment
        CreateZone(Zone, 'ADJUSTMENT', Location.Code, SelectBinType(false, false, false, false, 'QK'), '', '', 0, false);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(false, false, false, false, 'QK'), BinsPerZone, false);
        FindBin(Bin, Location.Code, Zone.Code, 1);
        Location.Validate("Adjustment Bin Code", Bin.Code);

        // 2. Bulk zone
        CreateZone(Zone, 'BULK', Location.Code, SelectBinType(false, false, true, false, 'EINLAG'), '', '', 50, false);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(false, false, true, false, 'EINLAG'), BinsPerZone, false);

        // 3. Cross-dock zone
        CreateZone(Zone, 'CROSS-DOCK', Location.Code, SelectBinType(false, false, true, true, 'EINLAGKOMM'), '', '', 0, true);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(false, false, true, true, 'EINLAGKOMM'), BinsPerZone, true);
        FindBin(Bin, Location.Code, Zone.Code, 1);
        Location."Cross-Dock Bin Code" := Bin.Code;

        // 4. Pick zone
        CreateZone(Zone, 'PICK', Location.Code, SelectBinType(false, false, true, true, 'EINLAGKOMM'), '', '', 100, false);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(false, false, true, true, 'EINLAGKOMM'), BinsPerZone, false);

        // 5. Production zone
        CreateZone(Zone, 'PRODUCTION', Location.Code, SelectBinType(false, false, false, false, 'QK'), '', '', 5, false);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(false, false, false, false, 'QK'), BinsPerZone, false);
        FindBin(Bin, Location.Code, Zone.Code, 1);
        Location.Validate("Open Shop Floor Bin Code", Bin.Code);
        FindBin(Bin, Location.Code, Zone.Code, 2);
        Location.Validate("To-Production Bin Code", Bin.Code);
        FindBin(Bin, Location.Code, Zone.Code, 3);
        Location.Validate("From-Production Bin Code", Bin.Code);

        // 6. QC zone
        CreateZone(Zone, 'QC', Location.Code, SelectBinType(false, false, false, false, 'QK'), '', '', 0, false);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(false, false, false, false, 'QK'), BinsPerZone, false);
        FindBin(Bin, Location.Code, Zone.Code, 1);
        Location.Validate("To-Assembly Bin Code", Bin.Code);
        FindBin(Bin, Location.Code, Zone.Code, 2);
        Location.Validate("From-Assembly Bin Code", Bin.Code);

        // 7. Receive Zone
        CreateZone(Zone, 'RECEIVE', Location.Code, SelectBinType(true, false, false, false, 'EING'), '', '', 10, false);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(true, false, false, false, 'EING'), BinsPerZone, false);
        FindBin(Bin, Location.Code, Zone.Code, 1);
        Location."Receipt Bin Code" := Bin.Code;

        // 8. Ship Zone
        CreateZone(Zone, 'SHIP', Location.Code, SelectBinType(false, true, false, false, 'AUSG'), '', '', 200, false);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(false, true, false, false, 'AUSG'), BinsPerZone, false);
        FindBin(Bin, Location.Code, Zone.Code, 1);
        Location.Validate("Shipment Bin Code", Bin.Code);

        // 9. Stage zone
        CreateZone(Zone, 'STAGE', Location.Code, SelectBinType(false, true, false, false, 'AUSG'), '', '', 5, false);
        CreateNumberOfBins(Location.Code, Zone.Code, SelectBinType(false, true, false, false, 'AUSG'), BinsPerZone, false);

        // Bin policies fast tab
        // Created the STD put-away template - same as the one in the demo data
        CreatePutAwayTemplateHeader(PutAwayTemplateHeader);
        CreatePutAwayTemplateLine(PutAwayTemplateHeader, PutAwayTemplateLine, true, false, true, true, true, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeader, PutAwayTemplateLine, true, false, true, true, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeader, PutAwayTemplateLine, false, true, true, true, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeader, PutAwayTemplateLine, false, true, true, false, false, false);
        CreatePutAwayTemplateLine(PutAwayTemplateHeader, PutAwayTemplateLine, false, true, false, false, false, true);
        CreatePutAwayTemplateLine(PutAwayTemplateHeader, PutAwayTemplateLine, false, true, false, false, false, false);
        Location."Put-away Template Code" := PutAwayTemplateHeader.Code;

        Location."Allow Breakbulk" := true;

        Location.Modify(true);
    end;

    /// <summary>
    /// Creates fashion Locations
    /// </summary>
    local procedure CreateLocations()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
    begin
        BETFNFashionSetup.Get();

        // 01
        Clear(Location);
        CreateLocation(Location, '01', 'Central warehouse wholesale', false, false, false, false, false); //WE/WA
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', 'Mr. Bevad Davon', '034297 6480', 'info@be-terna.com');
        CreateLocationFashionInfo(Location, Location."BET FN Type"::"Whole Sale", true, true, false, false, 'RETAIL');
        Location.Modify();
        CreateFullWMSLocation(Location, 2);
        BETFNFashionSetup."Central Warehouse Whole Sale" := Location.Code;
        BETFNFashionSetup.Modify();

        // 01A
        Clear(Location);
        CreateLocation(Location, '01A', 'Floating goods central warehouse', false, false, false, true, true);
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', 'Bevad Davon', '034297 6480', 'info@be-terna.com');
        CreateLocationFashionInfo(Location, Location."BET FN Type"::Retail, true, true, false, false, '');
        Location."BET FN Chk PJ Exist Whse Shpt" := true;
        Location.Validate("BET FN Advice Def Target Loc", '01');
        Location.Modify();

        // 02
        Clear(Location);
        CreateLocation(Location, '02', 'Central warehouse retail', true, false, false, true, true); //WE/WA
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', 'Bevada Davina', '034297 6480', 'info@be-terna.com');
        CreateLocationFashionInfo(Location, Location."BET FN Type"::Retail, true, true, false, false, '');
        Location.Modify();
        BETFNFashionSetup."Central Warehouse Retail" := Location.Code;
        BETFNFashionSetup.Modify();

        // 03
        Clear(Location);
        CreateLocation(Location, '03', 'Central warehouse bin-managed', true, false, false, true, true);
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', 'Bevad Davon', '034297 6480', 'info@be-terna.com');
        Location.Modify();

        //03A
        Clear(Location);
        CreateLocation(Location, '03A', 'Floating goods for warehouse 03', false, false, false, true, false);
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', 'Devaba Vadeba', '', '');
        Location.Validate("BET FN Advice Def Target Loc", '03');
        Location.Modify();

        // 04
        Clear(Location);
        CreateLocation(Location, '04', 'Sample warehouse bin-managed', false, false, false, true, false);
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', 'Devaba Vadeba', '', '');
        Location.Modify();

        //04A
        Clear(Location);
        CreateLocation(Location, '04A', 'Sample warehouse Floating goods', false, false, false, true, false);
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', '', '', '');
        Location.Validate("BET FN Advice Def Target Loc", '04');
        Location.Modify();

        // 05
        Clear(Location);
        CreateLocation(Location, '05', 'QA warehouse', false, false, false, false, false);
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', '', '', '');
        Location.Modify();

        // 06
        Clear(Location);
        CreateLocation(Location, '06', 'Returns warehouse', false, false, false, false, false);
        CreateLocationInfo(Location, 'Bornaer Str. 19', '04288', 'Leipzig', 'DE', '', '', '');
        Location.Modify();

        // 101
        Clear(Location);
        CreateLocation(Location, '101', 'Leipzig', false, false, false, true, true);
        CreateLocationInfo(Location, 'Markt 1A', '04109', 'Leipzig', 'DE', '', '', '');
        CreateLocationFashionInfo(Location, Location."BET FN Type"::Retail, true, false, true, true, 'RETAIL_DE');
        Location.Modify();
        CreateTransitLocations(Location);

        // 102
        Clear(Location);
        CreateLocation(Location, '102', 'Wien', false, false, false, false, false);
        CreateLocationInfo(Location, '', '1100', 'Wien', 'AT', '', '', '');
        CreateLocationFashionInfo(Location, Location."BET FN Type"::Retail, true, false, true, true, 'RETAIL_AT');
        Location.Modify();
        CreateTransitLocations(Location);

        // 103
        Clear(Location);
        CreateLocation(Location, '103', 'München', false, true, false, false, false);
        CreateLocationInfo(Location, '', '80997', 'München', 'DE', '', '', '');
        CreateLocationFashionInfo(Location, Location."BET FN Type"::Retail, true, false, true, true, 'OUTLET_DE');
        Location.Modify();
        CreateTransitLocations(Location);

        // 104
        Clear(Location);
        CreateLocation(Location, '104', 'Stuttgart', false, true, false, true, true);
        CreateLocationInfo(Location, '', '', 'Stuttgart', 'DE', '', '', '');
        CreateLocationFashionInfo(Location, Location."BET FN Type"::Retail, true, false, true, true, 'OUTLET_DE');
        Location.Modify();
        CreateTransitLocations(Location);

        // 105
        Clear(Location);
        CreateLocation(Location, '105', 'Heidelberg', false, false, false, false, false);
        CreateLocationInfo(Location, '', '', 'Heidelberg', 'DE', '', '', '');
        Location.Modify();

        // 106
        Clear(Location);
        CreateLocation(Location, '106', 'Münster', false, false, false, false, false);
        CreateLocationInfo(Location, 'Prinzipalmarkt', '48143', 'Münster', 'DE', '', '', '');
        Location.Modify();

        // 107
        Clear(Location);
        CreateLocation(Location, '107', 'Oldenburg', false, false, false, false, false);
        CreateLocationInfo(Location, '', '', 'Oldenburg', 'DE', '', '', '');
        Location.Modify();

        // 108
        Clear(Location);
        CreateLocation(Location, '108', 'Köln', false, false, false, false, false);
        CreateLocationInfo(Location, '', '', 'Köln', 'DE', '', '', '');
        Location.Modify();

        // 109
        Clear(Location);
        CreateLocation(Location, '109', 'Darmstadt', false, false, false, false, false);
        CreateLocationInfo(Location, '', '', 'Darmstadt', 'DE', '', '', '');
        Location.Modify();

        // 110
        Clear(Location);
        CreateLocation(Location, '110', 'Halle (Saale)', false, false, false, false, false);
        CreateLocationInfo(Location, 'Marktplatz 1', '06108', 'Halle (Saale)', 'DE', '', '', '');
        Location.Modify();
        CreateTransitLocations(Location);

        // 111
        Clear(Location);
        CreateLocation(Location, '111', 'Berlin', false, false, false, false, false);
        CreateLocationInfo(Location, 'Koppenstraße', '10243', 'Berlin', 'DE', '', '', '');
        Location.Modify();

        // 112
        Clear(Location);
        CreateLocation(Location, '112', 'Dresden', false, false, false, true, true);
        CreateLocationInfo(Location, 'Neumarkt', '01067', 'Dresden', 'DE', '', '', '');
        Location.Modify();

        // 950
        Clear(Location);
        CreateLocation(Location, '950', 'Vendor warehouse', false, false, false, false, false);

        // 999
        Clear(Location);
        CreateLocation(Location, '999', 'Raw material warehouse', false, false, false, true, false);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo transit locations
    /// </summary>
    /// <param name="Location"></param>
    local procedure CreateTransitLocations(var Location: Record Location)
    var
        TransferRoute: Record "Transfer Route";
    begin
        if Location."BET FN Deliver With IN Transt" then begin
            Location.TestField("Use As In-Transit", false);
            CreateTransitLocation(Location);
        end else begin
            TransferRoute.Reset();
            TransferRoute.SetRange("Transfer-to Code", Location.Code);
            TransferRoute.DeleteAll();
            TransferRoute.Reset();
        end;
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo location groups
    /// </summary>
    /// <param name="BETFNLocationGroup"></param>
    /// <param name="LocationCode"></param>
    /// <param name="Desc"></param>
    local procedure CreatetLocationGroup(var BETFNLocationGroup: Record "BET FN Location Group"; LocationCode: Code[10]; Desc: Text[50])
    begin
        BETFNLocationGroup.Init();
        BETFNLocationGroup.Code := LocationCode;
        BETFNLocationGroup.Description := Desc;
        BETFNLocationGroup.Insert(true);
    end;

    /// <summary>
    /// Creates fashion location groups
    /// </summary>
    local procedure CreateLocationGroups()
    var
        BETFNLocationGroup: Record "BET FN Location Group";
    begin
        CreatetLocationGroup(BETFNLocationGroup, 'NOS', 'NOS Branches');
        Clear(BETFNLocationGroup);
        CreatetLocationGroup(BETFNLocationGroup, 'V-BS', 'Available inventory');
        Clear(BETFNLocationGroup);
        CreatetLocationGroup(BETFNLocationGroup, 'V-EK', 'Available purchase');
        Clear(BETFNLocationGroup);
        CreatetLocationGroup(BETFNLocationGroup, 'V-VK', 'Available sales');
    end;

    /// <summary>
    /// Assigns location to location group
    /// </summary>
    /// <param name="BETFNLocationAssigned"></param>
    /// <param name="LocationGroupCode"></param>
    /// <param name="LocationCode"></param>
    local procedure AssignLocationToLocationGroup(var BETFNLocationAssigned: Record "BET FN Location Assigned"; LocationGroupCode: Code[10]; LocationCode: Code[10])
    begin
        BETFNLocationAssigned.Init();
        BETFNLocationAssigned."Location Group Code" := LocationGroupCode;
        BETFNLocationAssigned."Location Code" := LocationCode;
        BETFNLocationAssigned.Insert(true);
    end;

    /// <summary>
    /// Assigns locations to location groups
    /// </summary>
    local procedure AssignLocationsToLocationGroups()
    var
        BETFNLocationAssigned: Record "BET FN Location Assigned";
        Location: Record Location;
    begin
        AssignLocationToLocationGroup(BETFNLocationAssigned, 'NOS', '101');
        Clear(BETFNLocationAssigned);
        AssignLocationToLocationGroup(BETFNLocationAssigned, 'NOS', '102');
        Clear(BETFNLocationAssigned);
        AssignLocationToLocationGroup(BETFNLocationAssigned, 'NOS', '103');
        Clear(BETFNLocationAssigned);
        AssignLocationToLocationGroup(BETFNLocationAssigned, 'V-BS', '01');
        Clear(BETFNLocationAssigned);
        AssignLocationToLocationGroup(BETFNLocationAssigned, 'V-EK', '01');
        Clear(BETFNLocationAssigned);
        AssignLocationToLocationGroup(BETFNLocationAssigned, 'V-EK', '01A');
        Clear(BETFNLocationAssigned);
        AssignLocationToLocationGroup(BETFNLocationAssigned, 'V-VK', '01');

        if Location.Get('01') then begin
            Location."BET FN Available Loc Gr Purch" := 'V-EK';
            Location."BET FN Available Loc Gr Sales" := 'V-VK';
            Location."BET FN Available Loc Gr Invt" := 'V-BS';
            Location.Modify(true);
        end;
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo transit locations
    /// </summary>
    /// <param name="Location"></param>
    local procedure CreateTransitLocation(Location: Record Location)
    var
        TransLocation: Record Location;
        NoTransitLocation: Record Location;
        TransferRoute: Record "Transfer Route";
        TransLocationString: Code[10];
    begin
        TransLocationString := CopyStr(Location.Code, 1, 9) + '#';
        if TransLocation.Get(TransLocationString) then
            TransLocation.TestField("Use As In-Transit")
        else
            TransLocation.Reset();
        if not TransLocation.Get(TransLocationString) then begin
            TransLocation.Init();
            TransLocation := Location;
            TransLocation.Code := TransLocationString;
            TransLocation.Insert();
        end;
        TransLocation.Name := 'TRANSIT ' + CopyStr(Location.Name, 1, 22);
        TransLocation."Use As In-Transit" := true;
        TransLocation."BET FN Deliver With IN Transt" := false;
        TransLocation."BET FN Shop" := false;
        TransLocation."BET FN Ranking" := 0;
        TransLocation.Modify();

        TransferRoute.Reset();
        TransferRoute.SetRange("Transfer-to Code", Location.Code);
        TransferRoute.DeleteAll();
        TransferRoute.Reset();

        NoTransitLocation.Reset();
        NoTransitLocation.SetRange("Use As In-Transit", false);
        NoTransitLocation.SetFilter(Code, '<>%1', Location.Code);
        if NoTransitLocation.Find('-') then
            repeat
                TransferRoute.Reset();
                TransferRoute.Init();
                TransferRoute."Transfer-from Code" := NoTransitLocation.Code;
                TransferRoute."Transfer-to Code" := Location.Code;
                TransferRoute."In-Transit Code" := TransLocation.Code;
                TransferRoute.Insert();
            until NoTransitLocation.Next() = 0;
    end;
}