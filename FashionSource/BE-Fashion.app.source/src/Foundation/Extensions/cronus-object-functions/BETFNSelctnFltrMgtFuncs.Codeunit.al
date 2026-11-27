/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079425 "BET FN Selctn Fltr Mgt Funcs"
{
    Access = Public;

    /// <summary>
    /// GetSelectionFilterForBrand_FN.
    /// </summary>
    /// <param name="Brand_PT">VAR Record "BET FN Brand".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForBrand_FN(var Brand_PT: Record "BET FN Brand"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Brand_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Brand_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForItemCategory_FN.
    /// </summary>
    /// <param name="ItemCategory_PT">VAR Record "Item Category".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForItemCategory_FN(var ItemCategory_PT: Record "Item Category"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(ItemCategory_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, ItemCategory_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForMainWaregroup_FN.
    /// </summary>
    /// <param name="MainWaregroup_PT">VAR Record "BET FN Main Waregroup".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForMainWaregroup_FN(var MainWaregroup_PT: Record "BET FN Main Waregroup"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(MainWaregroup_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, MainWaregroup_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForDivision_FN.
    /// </summary>
    /// <param name="Division_PT">VAR Record "BET FN Division".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForDivision_FN(var Division_PT: Record "BET FN Division"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Division_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Division_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForColour_FN.
    /// </summary>
    /// <param name="BETFNColour">VAR Record "BET FN Colour".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForColour_FN(var BETFNColour: Record "BET FN Colour"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        RecordRef.GetTable(BETFNColour);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, BETFNColour.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForColoursAssigned_FN.
    /// </summary>
    /// <param name="BETFNColoursAssigned">VAR Record "BET FN Colours Assigned".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForColoursAssigned_FN(var BETFNColoursAssigned: Record "BET FN Colours Assigned"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        RecordRef.GetTable(BETFNColoursAssigned);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, BETFNColoursAssigned.FieldNo("Colour Code")));
    end;

    /// <summary>
    /// GetSelectionFilterForSizeRun_FN.
    /// </summary>
    /// <param name="SizeRunsTotal">VAR Record "BET FN Size Runs Total".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForSizeRun_FN(var SizeRunsTotal: Record "BET FN Size Runs Total"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        RecordRef.GetTable(SizeRunsTotal);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, SizeRunsTotal.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForSizeRunsAssigned_FN.
    /// </summary>
    /// <param name="BETFNSizeRunsAssigned">VAR Record "BET FN Size Runs Assigned".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForSizeRunsAssigned_FN(var BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        RecordRef.GetTable(BETFNSizeRunsAssigned);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, BETFNSizeRunsAssigned.FieldNo("Size Run")));
    end;

    /// <summary>
    /// GetSelectionFilterForSize_FN.
    /// </summary>
    /// <param name="SizesTotal_PT">VAR Record "BET FN Sizes Total".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForSize_FN(var SizesTotal_PT: Record "BET FN Sizes Total"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(SizesTotal_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, SizesTotal_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForPurchHeader_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForPurchHeader_FN(var PurchaseHeader_PT: Record "Purchase Header"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(PurchaseHeader_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, PurchaseHeader_PT.FieldNo("No.")));
    end;

    /// <summary>
    /// GetSelectionFilterForSalesHeader_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForSalesHeader_FN(var SalesHeader_PT: Record "Sales Header"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(SalesHeader_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, SalesHeader_PT.FieldNo("No.")));
    end;

    /// <summary>
    /// GetSelectionFilterForItemNo2_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForItemNo2_FN(var Item: Record Item): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Item);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Item.FieldNo("No. 2")));
    end;

    /// <summary>
    /// GetSelectionFilterForSeason_FN.
    /// </summary>
    /// <param name="Season_PT">VAR Record "BET FN Season".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForSeason_FN(var Season_PT: Record "BET FN Season"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Season_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Season_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForCollection_FN.
    /// </summary>
    /// <param name="Collection_PT">VAR Record "BET FN Collection Header".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForCollection_FN(var Collection_PT: Record "BET FN Collection Header"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Collection_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Collection_PT.FieldNo("No.")));
    end;

    /// <summary>
    /// GetSelectionFilterForAgent_FN.
    /// </summary>
    /// <param name="Agent_PT">VAR Record "BET FN Agent".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
#pragma warning disable AL0432
    procedure GetSelectionFilterForAgent_FN(var Agent_PT: Record "BET FN Agent"): Text
#pragma warning restore AL0432
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 23.09.15..
        RecRef.GetTable(Agent_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Agent_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForPostCode_FN.
    /// </summary>
    /// <param name="PostCode_PT">VAR Record "Post Code".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForPostCode_FN(var PostCode_PT: Record "Post Code"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 17.12.15..
        RecRef.GetTable(PostCode_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, PostCode_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForCity_FN.
    /// </summary>
    /// <param name="PostCode_PT">VAR Record "Post Code".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForCity_FN(var PostCode_PT: Record "Post Code"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 17.12.15..
        RecRef.GetTable(PostCode_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, PostCode_PT.FieldNo(City)));
    end;

    /// <summary>
    /// GetSelectionFilterForCountryRegionCode_FN.
    /// </summary>
    /// <param name="CountryRegion_PT">VAR Record "Country/Region".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForCountryRegionCode_FN(var CountryRegion_PT: Record "Country/Region"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 17.12.15..
        RecRef.GetTable(CountryRegion_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, CountryRegion_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForVendorItemNo_FN.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForVendorItemNo_FN(var Item: Record Item): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Item);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, Item.FieldNo("Vendor Item No.")));
    end;

    /// <summary>
    /// GetSelectionFilterForOrderType_FN.
    /// </summary>
    /// <param name="OrderType_LT">VAR Record "BET FN Order Type".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForOrderType_FN(var OrderType_LT: Record "BET FN Order Type"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        // CLI 23.02.2016...
        RecRef.GetTable(OrderType_LT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef, OrderType_LT.FieldNo(OrderType_LT.Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForArea_FN.
    /// </summary>
    /// <param name="Area_PT">VAR Record "Area".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForArea_FN(var Area_PT: Record "Area"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef_L: RecordRef;
    begin
        RecRef_L.GetTable(Area_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef_L, Area_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForLocationGroup_FN.
    /// </summary>
    /// <param name="LocationGroup_PT">VAR Record "BET FN Location Group".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForLocationGroup_FN(var LocationGroup_PT: Record "BET FN Location Group"): Text
    var
        SelectionFilterManagement_LC: Codeunit SelectionFilterManagement;
        RecRef_L: RecordRef;
    begin
        RecRef_L.GetTable(LocationGroup_PT);
        exit(SelectionFilterManagement_LC.GetSelectionFilter(RecRef_L, LocationGroup_PT.FieldNo(Code)));
    end;

    /// <summary>
    /// GetSelectionFilterForItemNoFromItemSearch.
    /// </summary>
    /// <param name="BETFNItemSearch">VAR Record "BET FN Item Search".</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForItemNoFromItemSearch(var BETFNItemSearch: Record "BET FN Item Search"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(BETFNItemSearch);
        exit(SelectionFilterManagement.GetSelectionFilter(RecRef, BETFNItemSearch.FieldNo("Item No.")));
    end;

    /// <summary>
    /// GetSelectionFilterForDefaultLot.
    /// </summary>
    /// <param name="DefaultLotHeader">VAR Record DefaultLotHeader.</param>
    /// <returns>Return value of type Text.</returns>
    [Obsolete('#47783. Pending removal - Will be removed - Use function GetSelectionFilter instead', '27.3')]
    procedure GetSelectionFilterForDefaultLot(var DefaultLotHeader: Record "Default Lot Header"): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(DefaultLotHeader);
        exit(SelectionFilterManagement.GetSelectionFilter(RecRef, DefaultLotHeader.FieldNo("No.")));
    end;

    /// <summary>
    /// Generic GetSelectionFilter function
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <param name="FieldNo"></param>
    /// <returns></returns>
    procedure GetSelectionFilter(VariantRecord: Variant; FieldNo: Integer): Text
    var
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        RecordRef: RecordRef;
    begin
        if not VariantRecord.IsRecord() then
            exit('');

        RecordRef.GetTable(VariantRecord);
        exit(SelectionFilterManagement.GetSelectionFilter(RecordRef, FieldNo));
    end;
}

