/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079425 "BET FN Selctn Fltr Mgt Funcs"
{


    procedure GetSelectionFilterForBrand_FN(var Brand_PT: Record "BET FN Brand"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // BEDAV USC 22.07.14..
        RecRef.GetTable(Brand_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Brand_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForItemCategory_FN(var ItemCategory_PT: Record "Item Category"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // BEDAV USC 22.07.14..
        RecRef.GetTable(ItemCategory_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, ItemCategory_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForMainWaregroup_FN(var MainWaregroup_PT: Record "BET FN Main Waregroup"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // BEDAV USC 22.07.14..
        RecRef.GetTable(MainWaregroup_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, MainWaregroup_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForDivision_FN(var Division_PT: Record "BET FN Division"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // BEDAV USC 22.07.14..
        RecRef.GetTable(Division_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Division_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForColour_FN(var BETFNColour: Record "BET FN Colour"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        RecordRef.GetTable(BETFNColour);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, BETFNColour.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForColoursAssigned_FN(var BETFNColoursAssigned: Record "BET FN Colours Assigned"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        RecordRef.GetTable(BETFNColoursAssigned);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, BETFNColoursAssigned.FieldNo("Colour Code")));
    end;

    procedure GetSelectionFilterForSizeRun_FN(var SizeRunsTotal: Record "BET FN Size Runs Total"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        // BEDAV USC 22.07.14..
        RecordRef.GetTable(SizeRunsTotal);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, SizeRunsTotal.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForSizeRunsAssigned_FN(var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        RecordRef.GetTable(BETFNSizeRunsAssigned);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, BETFNSizeRunsAssigned.FieldNo("Size Run")));
    end;

    procedure GetSelectionFilterForSize_FN(var SizesTotal_PT: Record "BET FN Sizes Total"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // BEDAV USC 22.07.14..
        RecRef.GetTable(SizesTotal_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, SizesTotal_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForPurchHeader_FN(var PurchaseHeader_PT: Record "Purchase Header"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // BEDAV USC 22.07.14..
        RecRef.GetTable(PurchaseHeader_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, PurchaseHeader_PT.FieldNo("No.")));
    end;

    procedure GetSelectionFilterForSalesHeader_FN(var SalesHeader_PT: Record "Sales Header"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(SalesHeader_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, SalesHeader_PT.FieldNo("No.")));
    end;

    procedure GetSelectionFilterForItemNo2_FN(var Item: Record Item): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Item);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Item.FieldNo("No. 2")));
    end;

    procedure GetSelectionFilterForSeason_FN(var Season_PT: Record "BET FN Season"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // BEDAV CLI 03.08.15..
        RecRef.GetTable(Season_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Season_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForCollection_FN(var Collection_PT: Record "BET FN Collection Header"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Collection_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Collection_PT.FieldNo("No.")));
    end;

    procedure GetSelectionFilterForAgent_FN(var Agent_PT: Record "BET FN Agent"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 23.09.15..
        RecRef.GetTable(Agent_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Agent_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForPostCode_FN(var PostCode_PT: Record "Post Code"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 17.12.15..
        RecRef.GetTable(PostCode_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, PostCode_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForCity_FN(var PostCode_PT: Record "Post Code"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 17.12.15..
        RecRef.GetTable(PostCode_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, PostCode_PT.FieldNo(City)));
    end;

    procedure GetSelectionFilterForCountryRegionCode_FN(var CountryRegion_PT: Record "Country/Region"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 17.12.15..
        RecRef.GetTable(CountryRegion_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, CountryRegion_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForVendorItemNo_FN(var Item: Record Item): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Item);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Item.FieldNo("Vendor Item No.")));
    end;

    procedure GetSelectionFilterForOrderType_FN(var OrderType_LT: Record "BET FN Order Type"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 23.02.2016...
        RecRef.GetTable(OrderType_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, OrderType_LT.FieldNo(OrderType_LT.Code)));
    end;

    procedure GetSelectionFilterForArea_FN(var Area_PT: Record "Area"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef_L: RecordRef;
    begin
        // FN beterna FD 05.09.18
        RecRef_L.GetTable(Area_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef_L, Area_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForLocationGroup_FN(var LocationGroup_PT: Record "BET FN Location Group"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef_L: RecordRef;
    begin
        // FN beterna FD 05.09.18
        RecRef_L.GetTable(LocationGroup_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef_L, LocationGroup_PT.FieldNo(Code)));
    end;

    procedure GetSelectionFilterForItemNoFromItemSearch(var BETFNItemSearch: Record "BET FN Item Search"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(BETFNItemSearch);
        exit(SelectionFilterManagement.GetSelectionFilter(RecRef, BETFNItemSearch.FieldNo("Item No.")));
    end;
}

