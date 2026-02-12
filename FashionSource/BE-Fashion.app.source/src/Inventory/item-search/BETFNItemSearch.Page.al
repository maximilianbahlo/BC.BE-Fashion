/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
page 5407520 "BET FN Item Search"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#40039 Pending removal - Reason moved to Page with PageType ListPlus (will be removed on version 30.2)';
    ObsoleteTag = '27.2';
    ApplicationArea = All;
    Caption = 'Item Search';
    DataCaptionExpression = ItemSearchLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Item Search";
    UsageCategory = None;
    SourceTableTemporary = true;
    Extensible = true;
    Permissions = tabledata "BET FN Item Search" = r,
                      tabledata "Item" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079247)
                {
                    ShowCaption = false;
                    field("Item No. Filter"; ItemSearch_GT."Item No. Filter")
                    {
                        Caption = 'Item No. Filter';
                        Importance = Promoted;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemList: Page "Item List";
                        begin
                            ItemList.LookupMode(true);
                            if ItemList.RunModal() = Action::LookupOK then begin
                                Text := ItemList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Item Description Filter"; ItemSearch_GT."Item Description Filter")
                    {
                        Caption = 'Item Description Filter';
                    }
                    field("Item Category Filter"; ItemSearch_GT."Item Category Filter")
                    {
                        Caption = 'Item Category Filter';
                        Importance = Promoted;
                        Visible = ItemCategoryCodeVisible;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemCategories: Page "Item Categories";
                        begin
                            ItemCategories.LookupMode(true);
                            if ItemCategories.RunModal() = Action::LookupOK then begin
                                Text := ItemCategories.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Main Waregroup Filter"; ItemSearch_GT."Main Waregroup Filter")
                    {
                        Caption = 'Main Waregroup Filter';
                        Visible = MainWaregroupVisible;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNMainWaregroup: Page "BET FN Main Waregroup";
                        begin
                            BETFNMainWaregroup.LookupMode(true);
                            if BETFNMainWaregroup.RunModal() = Action::LookupOK then begin
                                Text := BETFNMainWaregroup.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Brand Filter"; ItemSearch_GT."Brand Filter")
                    {
                        Caption = 'Brand Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNBrandsList: Page "BET FN Brands List";
                        begin
                            BETFNBrandsList.LookupMode(true);
                            if BETFNBrandsList.RunModal() = Action::LookupOK then begin
                                Text := BETFNBrandsList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Vendor No. Filter"; ItemSearch_GT."Vendor No. Filter")
                    {
                        Caption = 'Vendor No. Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            VendorList: Page "Vendor List";
                        begin
                            VendorList.LookupMode(true);
                            if VendorList.RunModal() = Action::LookupOK then begin
                                Text := VendorList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Vendor Item No. Filter"; ItemSearch_GT."Vendor Item No. Filter")
                    {
                        Caption = 'Vendor Item No. Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemLookup: Page "Item Lookup";
                        begin
                            ItemLookup.LookupMode(true);
                            if ItemLookup.RunModal() = Action::LookupOK then begin
                                Text := ItemLookup.BETFN_GetSelectionFilterVendorItemNo();
                                exit(true);
                            end;
                        end;
                    }
                    field("Customer No. Filter"; ItemSearch_GT."Customer No. Filter")
                    {
                        Caption = 'Customer No. Filter';

                        trigger OnAssistEdit()
                        var
                            BETFNCustomerSearch: Page "BET FN Cust Search";
                        begin
                            BETFNCustomerSearch.LookupMode(true);
                            if BETFNCustomerSearch.RunModal() = Action::LookupOK then
                                ItemSearch_GT.SetRange("Customer No. Filter", BETFNCustomerSearch.GetSelectedCustomerNo());
                            CurrPage.Update(false);
                        end;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            CustomerList: Page "Customer List";
                        begin
                            CustomerList.LookupMode(true);
                            if CustomerList.RunModal() = Action::LookupOK then begin
                                Text := CustomerList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                }
                group(Control5079251)
                {
                    ShowCaption = false;
                    field("Purchase Order No. Filter"; ItemSearch_GT."Purchase Order No. Filter")
                    {
                        Caption = 'Purchase Order No. Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            PurchaseOrderList: Page "Purchase Order List";
                        begin
                            PurchaseOrderList.LookupMode(true);
                            if PurchaseOrderList.RunModal() = Action::LookupOK then begin
                                Text := PurchaseOrderList.BETFNGetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Sales Order No. Filter"; ItemSearch_GT."Sales Order No. Filter")
                    {
                        Caption = 'Sales Order No. Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SalesOrderList: Page "Sales Order List";
                        begin
                            SalesOrderList.LookupMode(true);
                            if SalesOrderList.RunModal() = Action::LookupOK then begin
                                Text := SalesOrderList.BETFNGetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Sales Price Filter"; ItemSearch_GT."Sales Price Filter")
                    {
                        Caption = 'Sales Price Filter';
                    }
                    field("Colour Filter"; ItemSearch_GT."Colour Filter")
                    {
                        Caption = 'Colour Code Filter';
                        Importance = Promoted;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNColours: Page "BET FN Colours";
                        begin
                            BETFNColours.LookupMode(true);
                            if BETFNColours.RunModal() = Action::LookupOK then begin
                                Text := BETFNColours.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Size Run Filter"; ItemSearch_GT."Size Run Filter")
                    {
                        Caption = 'Size Run Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNSizeRunList: Page "BET FN Size Run List";
                        begin
                            BETFNSizeRunList.LookupMode(true);
                            if BETFNSizeRunList.RunModal() = Action::LookupOK then begin
                                Text := BETFNSizeRunList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Size Filter"; ItemSearch_GT."Size Filter")
                    {
                        Caption = 'Size Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            BETFNSizeList: Page "BET FN Size List";
                        begin
                            BETFNSizeList.LookupMode(true);
                            if BETFNSizeList.RunModal() = Action::LookupOK then begin
                                Text := BETFNSizeList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Location Filter"; ItemSearch_GT."Location Filter")
                    {
                        Caption = 'Location Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            LocationList: Page "Location List";
                        begin
                            LocationList.LookupMode(true);
                            if LocationList.RunModal() = Action::LookupOK then begin
                                Text := LocationList.GetSelectionFilter();
                                exit(true);
                            end;
                        end;
                    }
                    field("Only With Inventory"; OnlyWithInventory_G)
                    {
                        ToolTip = 'Specifies if only items with inventory will be shown.';
                        Caption = 'Only With Stock';
                    }
                    field("Calc. Inventory"; CalcInventoryGlobal)
                    {
                        ToolTip = 'Specifies if the inventory will be calculated.';
                        Caption = 'Calculate Stock';

                        trigger OnValidate()
                        begin
                            CurrPage.Variant_Ctrl.Page.SetCalcInventory(CalcInventoryGlobal);
                            CurrPage.GTIN_Ctrl.Page.SetCalcInv(CalcInventoryGlobal);
                        end;
                    }
                    field("<CalcAvailability_G>"; CalcAvailabilityGlobal)
                    {
                        ToolTip = 'Specifies if the availability will be calculated.';
                        Caption = 'Calc. Availability';
                        Visible = false;

                        trigger OnValidate()
                        begin
                            CurrPage.Variant_Ctrl.Page.SetCalcAvail(CalcAvailabilityGlobal);
                        end;
                    }
                }
            }
            part(Control5079224; "BET FN Item Search ListPart")
            {
                Caption = 'Items';
            }
#pragma warning disable AW0008
            repeater(Control5079223)
#pragma warning restore AW0008
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason moved to ListPart(will be removed on version 30.02)';
                ObsoleteTag = '27.2';
                Editable = false;
                Visible = false;
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                }
                field("No. 2"; Rec."No. 2")
                {
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field(Brand; Rec.Brand)
                {
                    Visible = false;
                }
                field("Division Code"; Rec."Division Code")
                {
                    Visible = DivisionVisible;
                }
                field("Main Waregroup Code"; Rec."Main Waregroup Code")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = ItemCategoryCodeVisible;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
            }

            group("Search Criteria")
            {
                Caption = 'Search Criteria';
                field("Search Option"; SearchOption_G)
                {
                    ToolTip = 'Specifies the Search Option.';
                    Caption = 'Find What';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';
                }
                field("Respect Tall Small"; RespectTallSmall)
                {
                    ToolTip = 'Specifies if the search is case-sensitive.';
                    Caption = 'Match Case';

                    trigger OnValidate()
                    begin
                        if RespectTallSmall then
                            ParaTallSmall_G := ''
                        else
                            ParaTallSmall_G := '@';
                    end;
                }
                field("Max. No. Of Entries"; MaxNoOfEntries_G)
                {
                    ToolTip = 'Specifies the maximum number of search results.';
                    BlankZero = true;
                    Caption = 'Max. No. of Search Results';
                }
                field("No. Of Items"; NoOfItems_G)
                {
                    ToolTip = 'Specifies the number of items.';
                    Caption = 'No. Of Items';
                    Editable = false;
                    Importance = Promoted;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079203; "BET FN Item Picture Part")
            {
                Provider = Control5079224;
                SubPageLink = "No." = field("Item No.");
            }
            part(Variant_Ctrl; "BET FN Item Search Vrnts FactB")
            {
                Provider = Control5079224;
                SubPageLink = "Item No." = field("Item No.");
                SubPageView = sorting("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
            }
#pragma warning disable AL0432
            part(EAN_Ctrl; "BET FN Item Search EAN FactBox")
            {
                SubPageLink = "Item No." = field("Item No.");
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558 replaced by GTIN_Ctrl. Switch to the new factbox immediately.';
                ObsoleteTag = '26.3';
            }
#pragma warning restore AL0432            
            part(GTIN_Ctrl; "BET FN It. Search GTIN FactBox")
            {
                Provider = Control5079224;
                SubPageLink = "Item No." = field("Item No.");
                SubPageView = where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Card)
            {
                Caption = 'Item Card';
                ToolTip = 'Item Card';
                Image = View;

                trigger OnAction()
                var
                    Item: Record Item;
                    SelRec: Record "BET FN Item Search";
                    BETFNItemFunctions: Codeunit "BET FN Item Functions";

                begin
                    GetSelected(SelRec);
                    if Item.Get(SelRec."Item No.") then
                        BETFNItemFunctions.OpenItemDetailsPage(Item);
                end;
            }
            action("Items b&y colours and sizes")
            {
                Caption = 'Inventory Matrix';
                ToolTip = 'Inventory Matrix';
                Image = ItemTrackingLines;

                trigger OnAction()
                var
                    SelRec: Record "BET FN Item Search";
                    BETFNInventoryMatrix: Page "BET FN Inventory Matrix";

                begin
                    GetSelected(SelRec);
                    Clear(BETFNInventoryMatrix);
                    BETFNInventoryMatrix.SetItemFilter(SelRec."Item No.");
                    BETFNInventoryMatrix.SetSkipSales(true);
                    BETFNInventoryMatrix.SetSkipPurchases(true);
                    BETFNInventoryMatrix.SetOnlyItemWithInv(true);
                    if SelRec.GetFilter("Colour Filter") <> '' then
                        BETFNInventoryMatrix.SetColourFilter(CopyStr(SelRec.GetFilter("Colour Filter"), 1, 250));
                    if SelRec.GetFilter("Size Run Filter") <> '' then
                        BETFNInventoryMatrix.SetSizeRunFilter(CopyStr(SelRec.GetFilter("Size Run Filter"), 1, 250));
                    BETFNInventoryMatrix.RunModal();
                end;
            }
            action(Availabilitymatrix)
            {
                Caption = 'Item Availability Matrix';
                ToolTip = 'Item Availability Matrix';
                Image = CalculateLines;

                trigger OnAction()
                var
                    SelRec: Record "BET FN Item Search";
                    BETFNItemAvailabilityMtx: Page "BET FN Item Availability Mtx";
                begin
                    Clear(BETFNItemAvailabilityMtx);
                    BETFNItemAvailabilityMtx.SetItemNoFilter(SelRec."Item No.");
                    if SelRec.GetFilter("Colour Filter") <> '' then
                        BETFNItemAvailabilityMtx.SetColourFilter(CopyStr(SelRec.GetFilter("Colour Filter"), 1, 35));
                    if SelRec.GetFilter("Size Run Filter") <> '' then
                        BETFNItemAvailabilityMtx.SetSizeRunFilter(CopyStr(SelRec.GetFilter("Size Run Filter"), 1, 10));
                    BETFNItemAvailabilityMtx.Run();
                end;
            }
            action(Customer)
            {
                Caption = 'Customers';
                ToolTip = 'Customers';
                Image = CustomerList;

                trigger OnAction()
                var
                    SelRec: Record "BET FN Item Search";
                    BETFNRelatedCustomers: Page "BET FN Related Customers";
                begin
                    GetSelected(SelRec);
                    BETFNRelatedCustomers.CallTempTableCreation(SelRec);
                    BETFNRelatedCustomers.RunModal();
                end;
            }
            action("Sales Orders")
            {
                Caption = 'Sales Orders';
                ToolTip = 'Sales Orders';
                Image = Documents;

                trigger OnAction()
                var
                    SelRec: Record "BET FN Item Search";
                    BETFNRelatedSalesOrders: Page "BET FN Related Sales Orders";
                begin
                    GetSelected(SelRec);
                    BETFNRelatedSalesOrders.CallTempTableCreationFromItem(SelRec);
                    BETFNRelatedSalesOrders.RunModal();
                end;
            }
        }
        area(Processing)
        {
            action(Search)
            {
                Caption = 'Search';
                ToolTip = 'Search';
                Image = Find;

                trigger OnAction()
                begin
                    CopyFiltersFromPage();
                    CallSearch();
                end;
            }
            action("Clear Filters")
            {
                Caption = 'Clear Filters';
                ToolTip = 'Clear Filters';
                Image = ClearFilter;

                trigger OnAction()
                begin
                    ReleaseFilters();
                end;
            }
            action("CreateItemRequestSelection - new")
            {
                Caption = 'Create Item Request (Selection)';
                ToolTip = 'Create an Item Request based on the found items.';
                Image = CreateDocument;
                trigger OnAction()
                var
                    SelRec: Record "BET FN Item Search";
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    GetSelected(SelRec);
                    BETFNItemRequestMgt.CreateItemRequestFromItemSearchSelection(SelRec, '');
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Search_Promoted; Search)
                {
                }
                actionref("Clear Filters_Promoted"; "Clear Filters")
                {
                }
                actionref(Card_Promoted; Card)
                {
                }
                actionref(Create_Item_Request_Selection; "CreateItemRequestSelection - new")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        Rec.Reset();
        Rec.DeleteAll();

        Clear(NoOfItems_G);
        MaxNoOfEntries_G := 50;
        ParaTallSmall_G := '@';
        SearchOption_G := 2;

        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN Items Search");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Items Search");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Items Search");
        CurrPage.Control5079224.Page.SetFieldVisibility(DivisionVisible, MainWaregroupVisible, ItemCategoryCodeVisible);
    end;

    protected var
        ItemSearch_GT: Record "BET FN Item Search";
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";
        ParaTallSmall_G: Code[10];
        MaxNoOfEntries_G: Integer;
        OnlyWithInventory_G: Boolean;
        NoOfItems_G: Integer;

    var
        BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
        CalcAvailabilityGlobal: Boolean;
        CalcInventoryGlobal: Boolean;
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;
        RespectTallSmall: Boolean;
        ItemSearchLbl: Label 'Item Search';


    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(Rec.FieldNo("Item No. Filter"), ItemSearch_GT."Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Item Description Filter"), ItemSearch_GT."Item Description Filter");
        SetFlowFilters(Rec.FieldNo("Brand Filter"), ItemSearch_GT."Brand Filter");
        SetFlowFilters(Rec.FieldNo("Vendor Item No. Filter"), ItemSearch_GT."Vendor Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Vendor No. Filter"), ItemSearch_GT."Vendor No. Filter");
        SetFlowFilters(Rec.FieldNo("Customer No. Filter"), ItemSearch_GT."Customer No. Filter");
        SetFlowFilters(Rec.FieldNo("Main Waregroup Filter"), ItemSearch_GT."Main Waregroup Filter");
        SetFlowFilters(Rec.FieldNo("Item Category Filter"), ItemSearch_GT."Item Category Filter");
        SetFlowFilters(Rec.FieldNo("Location Filter"), ItemSearch_GT."Location Filter");
        if ItemSearch_GT."Sales Price Filter" <> 0 then
            SetFlowFilters(Rec.FieldNo("Sales Price Filter"), Format(ItemSearch_GT."Sales Price Filter"));
        SetFlowFilters(Rec.FieldNo("Colour Filter"), ItemSearch_GT."Colour Filter");
        SetFlowFilters(Rec.FieldNo("Size Run Filter"), ItemSearch_GT."Size Run Filter");
        SetFlowFilters(Rec.FieldNo("Size Filter"), ItemSearch_GT."Size Filter");
        SetFlowFilters(Rec.FieldNo("Purchase Order No. Filter"), ItemSearch_GT."Purchase Order No. Filter");
        SetFlowFilters(Rec.FieldNo("Sales Order No. Filter"), ItemSearch_GT."Sales Order No. Filter");
    end;

    local procedure SetFlowFilters(FieldNo: Integer; FilterText: Text)
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
    begin
        RecordRef.GetTable(Rec);
        FieldRef := RecordRef.Field(FieldNo);
        FieldRef.SetFilter(FilterText);
        RecordRef.SetTable(Rec);
    end;

    local procedure ReleaseFilters()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        Clear(ItemSearch_GT);
        CurrPage.Update(false);
    end;

    local procedure CallSearch()
    begin
        Clear(BETFNItemSearchMgt);
        BETFNItemSearchMgt.SetSearchOptions(SearchOption_G, ParaTallSmall_G, MaxNoOfEntries_G);
        BETFNItemSearchMgt.SetOnlyWithInventory(OnlyWithInventory_G);
        BETFNItemSearchMgt.ItemSearch(Rec);
        NoOfItems_G := Rec.Count();

        Rec.Reset();
        if Rec.FindFirst() then;
        CurrPage.Control5079224.Page.SetTempSearchTable(Rec);
        CurrPage.Update(false);
    end;

    /// <summary>
    /// SetItemFilter.
    /// </summary>
    /// <param name="ItemFilter">Text[1024].</param>
    procedure SetItemFilter(ItemFilter: Text[1024])
    begin
        ItemSearch_GT.SetFilter("Item No. Filter", CopyStr(ItemFilter, 1, MaxStrLen(ItemSearch_GT."Item No. Filter")));
    end;

    /// <summary>
    /// SetColourFilter.
    /// </summary>
    /// <param name="ColourFilter">Text[1024].</param>
    procedure SetColourFilter(ColourFilter: Text[1024])
    begin
        ItemSearch_GT.SetFilter("Colour Filter", CopyStr(ColourFilter, 1, MaxStrLen(ItemSearch_GT."Colour Filter")));
    end;

    /// <summary>
    /// SetCustFilter.
    /// </summary>
    /// <param name="CustFilter">Text[1024].</param>
    procedure SetCustFilter(CustFilter: Text[1024])
    begin
        ItemSearch_GT.SetFilter("Customer No. Filter", CopyStr(CustFilter, 1, MaxStrLen(ItemSearch_GT."Customer No. Filter")));
    end;

    /// <summary>
    /// SetVendFilter.
    /// </summary>
    /// <param name="VendFilter">Text[1024].</param>
    procedure SetVendFilter(VendFilter: Text[1024])
    begin
        ItemSearch_GT.SetFilter("Vendor No. Filter", CopyStr(VendFilter, 1, MaxStrLen(ItemSearch_GT."Vendor No. Filter")));
    end;

    /// <summary>
    /// SetThemeFilter.
    /// </summary>
    /// <param name="ThemeFilter">Text[1024].</param>
    procedure SetThemeFilter(ThemeFilter: Text[1024])
    begin
        ItemSearch_GT.SetFilter("Main Collection Filter", CopyStr(ThemeFilter, 1, MaxStrLen(ItemSearch_GT."Main Collection Filter")));
    end;

    /// <summary>
    /// SetOnlyWithInventory.
    /// </summary>
    /// <param name="OnlyWithInventory">Boolean.</param>
    procedure SetOnlyWithInventory(OnlyWithInventory: Boolean)
    begin
        OnlyWithInventory_G := OnlyWithInventory;
    end;

    /// <summary>
    /// GetSelectedItemNo.
    /// </summary>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetSelectedItemNo(): Code[20]
    var
        SelRec: Record "BET FN Item Search";
    begin
        SelRec := CurrPage.Control5079224.Page.GetSelected();
        //exit(Rec."Item No.");
        exit(SelRec."Item No.");
    end;

    procedure GetSelected(var SelRec: Record "BET FN Item Search")

    begin
        SelRec := CurrPage.Control5079224.Page.GetSelected();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

