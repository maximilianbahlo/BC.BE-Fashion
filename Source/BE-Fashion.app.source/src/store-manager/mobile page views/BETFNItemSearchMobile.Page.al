/// <summary>
/// [item-search]
/// Modules: [store-manager]
/// </summary>
page 5407555 "BET FN Item Search Mobile"
{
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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'Filter Fields';
                field("Item No. Filter"; ItemSearch_GT."Item No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. Filter.';
                    Caption = 'Item No. Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemList_LP: Page "Item List";
                    begin
                        ItemList_LP.LookupMode(true);
                        if ItemList_LP.RunModal() = Action::LookupOK then begin
                            Text := ItemList_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Item No. 2 Filter"; ItemSearch_GT."Item No. 2 Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2 Filter.';
                    Caption = 'Item No. 2 Filter';
                    Importance = Additional;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemLookup: Page "Item Lookup";
                    begin
                        ItemLookup.LookupMode(true);
                        if ItemLookup.RunModal() = Action::LookupOK then begin
                            Text := ItemLookup.BETFN_GetSelectionFilterItemNo2();
                            exit(true);
                        end;
                    end;
                }
                field("Item Description Filter"; ItemSearch_GT."Item Description Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description Filter.';
                    Caption = 'Item Description Filter';
                }
                field("Item Category Filter"; ItemSearch_GT."Item Category Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Filter.';
                    Caption = 'Item Category Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemCategories_LP: Page "Item Categories";
                    begin
                        ItemCategories_LP.LookupMode(true);
                        if ItemCategories_LP.RunModal() = Action::LookupOK then begin
                            Text := ItemCategories_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Main Waregroup Filter"; ItemSearch_GT."Main Waregroup Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup Filter.';
                    Caption = 'Main Waregroup Filter';
                    Visible = MainWaregroupVisible;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        MainWaregroup_LP: Page "BET FN Main Waregroup";
                    begin
                        MainWaregroup_LP.LookupMode(true);
                        if MainWaregroup_LP.RunModal() = Action::LookupOK then begin
                            Text := MainWaregroup_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Brand Filter"; ItemSearch_GT."Brand Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand Filter.';
                    Caption = 'Brand Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BrandsList_LP: Page "BET FN Brands List";
                    begin
                        BrandsList_LP.LookupMode(true);
                        if BrandsList_LP.RunModal() = Action::LookupOK then begin
                            Text := BrandsList_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Vendor No. Filter"; ItemSearch_GT."Vendor No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No. Filter.';
                    Caption = 'Vendor No. Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VendorList_LP: Page "Vendor List";
                    begin
                        VendorList_LP.LookupMode(true);
                        if VendorList_LP.RunModal() = Action::LookupOK then begin
                            Text := VendorList_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Season Code Filter"; ItemSearch_GT."Season Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Code Filter.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNSeason: Page "BET FN Season";
                    begin
                        BETFNSeason.LookupMode(true);
                        if BETFNSeason.RunModal() = Action::LookupOK then begin
                            Text := BETFNSeason.GetSelectionFilter_FN();
                            exit(true);
                        end;
                    end;
                }
                field("Collection No. Filter"; ItemSearch_GT."Collection No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection No. Filter.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        BETFNCollectionsList: Page "BET FN Collections List";
                    begin
                        BETFNCollectionsList.LookupMode(true);
                        if BETFNCollectionsList.RunModal() = Action::LookupOK then begin
                            Text := BETFNCollectionsList.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Size Filter"; ItemSearch_GT."Size Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Filter.';
                    Caption = 'Size Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SizeList_LP: Page "BET FN Size List";
                    begin
                        SizeList_LP.LookupMode(true);
                        if SizeList_LP.RunModal() = Action::LookupOK then begin
                            Text := SizeList_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Size Run Filter"; ItemSearch_GT."Size Run Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Filter.';
                    Caption = 'Size Run Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SizeRunList_LP: Page "BET FN Size Run List";
                    begin
                        SizeRunList_LP.LookupMode(true);
                        if SizeRunList_LP.RunModal() = Action::LookupOK then begin
                            Text := SizeRunList_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Colour Filter"; ItemSearch_GT."Colour Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Filter.';
                    Caption = 'Colour Code Filter';
                    Importance = Promoted;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Colours_LP: Page "BET FN Colours";
                    begin
                        // BEDAV USC 15.10.15 lokale Page geändert
                        Colours_LP.LookupMode(true);
                        if Colours_LP.RunModal() = Action::LookupOK then begin
                            Text := Colours_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Sales Price Filter"; ItemSearch_GT."Sales Price Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Price Filter.';
                    Caption = 'Sales Price Filter';
                }
                field("Vendor Item No. Filter"; ItemSearch_GT."Vendor Item No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No. Filter.';
                    Caption = 'Vendor Item No. Filter';
                    Visible = false;
                    Enabled = false;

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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No. Filter.';
                    Caption = 'Customer No. Filter';
                    Visible = false;
                    Enabled = false;

                    trigger OnAssistEdit()
                    var
                        CustomerSearch_LP: Page "BET FN Customer Search";
                    begin
                        CustomerSearch_LP.LookupMode(true);
                        if CustomerSearch_LP.RunModal() = Action::LookupOK then
                            ItemSearch_GT."Customer No. Filter" := CustomerSearch_LP.GetSelectedCustomerNo();
                        CurrPage.Update(false);
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CustomerList_LP: Page "Customer List";
                    begin
                        CustomerList_LP.LookupMode(true);
                        if CustomerList_LP.RunModal() = Action::LookupOK then begin
                            Text := CustomerList_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }


                field("Location Filter"; ItemSearch_GT."Location Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Filter.';
                    Caption = 'Location Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LocationList_LP: Page "Location List";
                    begin
                        LocationList_LP.LookupMode(true);
                        if LocationList_LP.RunModal() = Action::LookupOK then begin
                            Text := LocationList_LP.GetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Only With Inventory"; OnlyWithInventory_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if only items with inventory will be shown.';
                    Caption = 'Only With Stock';
                }
                field("Max. No. Of Entries"; MaxNoOfEntries_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum number of search results.';
                    BlankZero = true;
                    Caption = 'Max. No. of Search Results';
                }
                field("Purchase Order No. Filter"; ItemSearch_GT."Purchase Order No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Order No. Filter.';
                    Caption = 'Purchase Order No. Filter';
                    Visible = false;
                    Enabled = false;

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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order No. Filter.';
                    Caption = 'Sales Order No. Filter';
                    Visible = false;
                    Enabled = false;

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
                field("Calc. Inventory"; CalcInventory_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the inventory will be calculated.';
                    Caption = 'Calculate Stock';
                    Visible = false;
                    Enabled = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Variant_Ctrl.Page.SetCalcInventory(CalcInventory_G);
                        CurrPage.EAN_Ctrl.Page.SetCalcInv(CalcInventory_G);
                    end;
                }
                field("<CalcAvailability_G>"; CalcAvailability_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the availability will be calculated.';
                    Caption = 'Calc Availability';
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Variant_Ctrl.Page.SetCalcAvail(CalcAvailability_G);
                        CurrPage.EAN_Ctrl.Page.SetCalcAvail(CalcAvailability_G);
                    end;
                }

            }
            repeater(Control5079223)
            {
                Editable = false;
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("No. 2"; Rec."No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. 2.';
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Division Code"; Rec."Division Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division Code.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup Code"; Rec."Main Waregroup Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup Code.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                    Visible = true;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                    Visible = false;
                }
                field("Brand Description"; Rec."Brand Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand Description.';
                    Visible = true;
                }
                field("Season Code"; Rec."Season Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Code.';
                    Visible = false;
                }
                field("Season Description"; Rec."Season Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Description.';
                    Visible = true;
                }
                field("Collection No."; Rec."Collection No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection No..';
                    Visible = false;
                }
                field("Collection Description"; Rec."Collection Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Collection Description.';
                    Visible = true;
                }
            }
            group("Search Criteria")
            {
                Caption = 'Search Criteria';
                Enabled = false;
                Visible = false;
                field("Search Option"; SearchOption_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Option.';
                    Caption = 'Find What';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';
                    Enabled = false;
                    Visible = false;
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the search is case-sensitive.';
                    Caption = 'Match Case';
                    Enabled = false;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        if RespectTallSmall_G then
                            ParaTallSmall_G := ''
                        else
                            ParaTallSmall_G := '@';
                    end;
                }
                field("No. Of Items"; NoOfItems_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of items.';
                    Caption = 'No. Of Items';
                    Editable = false;
                    Importance = Promoted;
                    Enabled = false;
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079203; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Variant_Ctrl; "BET FN Item Search Vrnts FactB")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Item No.");
                SubPageView = SORTING("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                Visible = false;
                Enabled = false;
            }
            part(EAN_Ctrl; "BET FN Item Search EAN FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Item No.");
                Visible = false;
                Enabled = false;
            }
            part(ItemDetailPart; "BET FN Mobile Item Dtl. FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("Item No. Filter"),
                              "Location Filter" = field("Location Filter");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Item Card")
            {
                ApplicationArea = All;
                Caption = 'Item Card';
                Tooltip = 'Item Card';
                Visible = false;
                Image = Card;

                trigger OnAction()
                var
                    Item_LT: Record Item;
                    ItemFunctions_LC: Codeunit "BET FN Item Functions";
                begin
                    if Item_LT.Get(Rec."Item No.") then
                        ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
                end;
            }
            action("Item Information")
            {
                ApplicationArea = All;
                Caption = 'Item Information';
                Tooltip = 'Item Information';
                Image = ShowList;

                trigger OnAction()
                var
                    ItemVariant: Record "Item Variant";
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                begin
                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", Rec."Item No.");
                    ItemVariant.FindFirst();
                    BETFNMobileItemInfoMgt.ModelInsert(ItemVariant, LocationCode, '');
                end;
            }
            action("Item Variants")
            {
                ApplicationArea = All;
                Caption = 'Item Variants';
                Tooltip = 'Item Variants';
                Image = ShowList;
                // RunObject = Page "BET FN Item Search Vrnts FactB";
                // RunPageLink = "Item No." = FIELD("Item No.");
                // SubPageView = SORTING("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");

                trigger OnAction()
                var
                    ItemVariant: Record "Item Variant";
                begin
                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", Rec."Item No.");
                    ItemVariant.SetCurrentKey("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                    Page.Run(Page::"BET FN Item Search Mob. Vrnts.", ItemVariant);
                end;
            }
            action("Items b&y colours and sizes")
            {
                ApplicationArea = All;
                Caption = 'Items by colours and sizes';
                ToolTip = 'Items by colours and sizes';
                Image = ItemTrackingLines;
                ObsoleteState = Pending;
                ObsoleteReason = '#26677 Pending -  action will be replaced with action "BET FN Items b&y Colours And Sizes"';
                ObsoleteTag = '22.2';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                begin
                    Clear(InventoryMatrix_LP);
                    InventoryMatrix_LP.SetItemFilter(Rec."Item No.");
                    InventoryMatrix_LP.SetSkipSales(true);
                    InventoryMatrix_LP.SetSkipPurchases(true);
                    InventoryMatrix_LP.SetOnlyItemWithInv(true);
                    if Rec.GetFilter("Colour Filter") <> '' then
                        InventoryMatrix_LP.SetColourFilter(CopyStr(Rec.GetFilter("Colour Filter"), 1, 250));
                    if Rec.GetFilter("Size Run Filter") <> '' then
                        InventoryMatrix_LP.SetSizeRunFilter(CopyStr(Rec.GetFilter("Size Run Filter"), 1, 250));
                    InventoryMatrix_LP.RunModal();
                end;
            }
            action("BET FN Items b&y Colours And Sizes")
            {
                ApplicationArea = All;
                Caption = 'Inventory Matrix';
                Tooltip = 'Inventory Matrix';
                Image = ShowList;

                trigger OnAction()
                var
                    BETFNMobileInventoryMatrix: Page "BET FN Mobile Inventory Matrix";
                begin
                    Clear(BETFNMobileInventoryMatrix);
                    BETFNMobileInventoryMatrix.SetItemFilter(ItemSearch_GT."Item No.");
                    BETFNMobileInventoryMatrix.SetOnlyItemWithInv(true);
                    BETFNMobileInventoryMatrix.SetSkipSales(true);
                    BETFNMobileInventoryMatrix.SetSkipPurchases(true);

                    if ItemSearch_GT."Location Filter" <> '' then
                        BETFNMobileInventoryMatrix.SetLocationFilter(CopyStr(ItemSearch_GT."Location Filter", 1, 250));
                    if ItemSearch_GT."Colour Filter" <> '' then
                        BETFNMobileInventoryMatrix.SetColourFilter(CopyStr(ItemSearch_GT."Colour Filter", 1, 250));
                    if ItemSearch_GT."Size Run Filter" <> '' then
                        BETFNMobileInventoryMatrix.SetSizeRunFilter(CopyStr(ItemSearch_GT."Size Run Filter", 1, 250));
                    BETFNMobileInventoryMatrix.Run();
                end;
            }
            action(Availabilitymatrix)
            {
                ApplicationArea = All;
                Caption = 'Item Availability Matrix';
                Tooltip = 'Item Availability Matrix';
                Image = CalculateLines;
                Visible = false;

                trigger OnAction()
                var
                    AvailabilityMatrix_LP: Page "BET FN Item Availability Mtx";
                begin
                    Clear(AvailabilityMatrix_LP);
                    AvailabilityMatrix_LP.SetItemNoFilter(Rec."Item No.");
                    if Rec.GetFilter("Colour Filter") <> '' then
                        AvailabilityMatrix_LP.SetColourFilter(CopyStr(Rec.GetFilter("Colour Filter"), 1, 35));
                    if Rec.GetFilter("Size Run Filter") <> '' then
                        AvailabilityMatrix_LP.SetSizeRunFilter(CopyStr(Rec.GetFilter("Size Run Filter"), 1, 10));
                    AvailabilityMatrix_LP.Run();
                end;
            }
            action(Customer)
            {
                ApplicationArea = All;
                Caption = 'Customers';
                Tooltip = 'Customers';
                Image = CustomerList;

                trigger OnAction()
                var
                    RelatedCustomers_LP: Page "BET FN Related Customers";
                begin
                    RelatedCustomers_LP.CallTempTableCreation(Rec);
                    RelatedCustomers_LP.RunModal();
                end;
            }
            action("Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders';
                Tooltip = 'Sales Orders';
                Image = Documents;

                trigger OnAction()
                var
                    RelatedSalesOrders_LP: Page "BET FN Related Sales Orders";
                begin
                    RelatedSalesOrders_LP.CallTempTableCreationFromItem(Rec);
                    RelatedSalesOrders_LP.RunModal();
                end;
            }
            #region [item-request]
            action(CreateItemRequestSelection)
            {
                ApplicationArea = All;
                Caption = 'Create Item Request (Selection)';
                Tooltip = 'Create an Item Request based on the found items.';
                Image = CreateDocument;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22977 Pending removal - action will be removed in future updates';
                ObsoleteTag = '21.1';

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    CurrPage.SetSelectionFilter(Rec);
                    BETFNItemRequestMgt.CreateItemRequestFromItemSearchSelection(Rec, '');
                end;
            }
            #endregion [item-request]
            action("EAN List")
            {
                ApplicationArea = All;
                Caption = 'GTINs';
                Tooltip = 'Open the list of GTIN.';
                RunObject = Page "BET FN EAN List";
                RunPageLink = "Item No." = FIELD("Item No.");
                Image = BarCode;
            }
            action("Washing Labels")
            {
                ApplicationArea = All;
                Caption = 'Washing Labels';
                Tooltip = 'Washing Labels';
                Image = Picture;
                RunObject = Page "BET FN Assigned Washing Labels";
                RunPageLink = "Item No." = FIELD("Item No.");
            }
        }
        area(processing)
        {
            action(Search)
            {
                ApplicationArea = All;
                Caption = 'Search';
                Tooltip = 'Search';
                Image = Find;
                Gesture = RightSwipe;

                trigger OnAction()
                begin
                    CopyFiltersFromPage();
                    CallSearch();
                end;
            }
            action("Clear Filters")
            {
                ApplicationArea = All;
                Caption = 'Clear Filters';
                Tooltip = 'Clear Filters';
                Image = ClearFilter;
                Gesture = LeftSwipe;

                trigger OnAction()
                begin
                    ReleaseFilters();
                end;
            }
            action("CreateItemRequestSelection2")
            {
                ApplicationArea = All;
                Caption = 'Create Item Request (Selection)';
                Tooltip = 'Create an Item Request based on the found items.';
                Image = CreateDocument;

                trigger OnAction()
                var
                    BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
                begin
                    CurrPage.SetSelectionFilter(Rec);
                    BETFNItemRequestMgt.CreateItemRequestFromItemSearchSelection(Rec, '');
                end;
            }
            action("Create Transfer Order")
            {
                ApplicationArea = All;
                Caption = 'Create Transfer Order (Selection)';
                Tooltip = 'Create a transfer order for the selected items.';
                Image = CreateDocument;

                trigger OnAction()
                var
                    TempBETFNItemSearch: Record "BET FN Item Search" temporary;
                    BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
                    FindItemsFirstErr: Label 'Please search and find items you want to include in the Transfer Order first';
                begin
                    TempBETFNItemSearch.Copy(Rec, true);
                    CurrPage.SetSelectionFilter(TempBETFNItemSearch);

                    if (TempBETFNItemSearch.IsEmpty()) then
                        Error(FindItemsFirstErr);

                    BETFNItemSearchMgt.CreateTransferOrder(TempBETFNItemSearch, LocationCode);
                end;
            }
            action("Create Label Print Job")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Job';
                Tooltip = 'Creates a label print job for all item variants of the item.';
                Image = CreateSerialNo;

                trigger OnAction()
                var
                    TempBETFNItemSearch: Record "BET FN Item Search" temporary;
                    BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
                    FindItemsFirstErr: Label 'Please search and find items you want to include in the Label Print Job first';
                begin
                    TempBETFNItemSearch.Copy(Rec, true);
                    CurrPage.SetSelectionFilter(TempBETFNItemSearch);

                    if (TempBETFNItemSearch.IsEmpty()) then
                        Error(FindItemsFirstErr);

                    BETFNItemSearchMgt.CreateLabelPrintJob(TempBETFNItemSearch, LocationCode);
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
                actionref("Create_Item_Request_Selection"; "CreateItemRequestSelection2")
                {
                }
                actionref("Create Transfer Order_Promoted"; "Create Transfer Order")
                {
                }
                actionref("CreateLabelPrintJob_Promoted"; "Create Label Print Job")
                {
                }
            }
            group(Category_Navigate)
            {
                Caption = 'Navigate';
                actionref(Card_Promoted; "Item Card")
                {
                }
                actionref("Show_ItemVariants"; "Item Variants")
                {
                }
                actionref("Show_ItemInformation"; "Item Information")
                {
                }
                actionref("EAN List_Promoted"; "EAN List")
                {
                }
                actionref("Washing Labels_Promoted"; "Washing Labels")
                {
                }
                actionref("BET FN Items b&y Colours And Sizes_Promoted"; "BET FN Items b&y Colours And Sizes")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        MyNotification: Notification;
        NoDefaultLocationLbl: Label 'No default location defined for employee "%1". Please define one in "Warehouse Employee".', Comment = '%1';
    begin
        // [licensing]
        CheckLicence();

        Rec.Reset();
        Rec.DeleteAll();

        Clear(NoOfItems_G);
        MaxNoOfEntries_G := 50;
        ParaTallSmall_G := '@';
        SearchOption_G := 2;

        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Item Search Mobile");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Item Search Mobile");

        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("User ID", UserId());
        WarehouseEmployee.SetRange(Default, true);
        if WarehouseEmployee.FindFirst() then
            LocationCode := WarehouseEmployee."Location Code"
        //ItemSearch_GT."Location Filter" := LocationCode; 
        else begin
            MyNotification.Message := StrSubstNo(NoDefaultLocationLbl, UserId());
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end;
    end;

    var
        ItemSearch_GT: Record "BET FN Item Search";
        BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
        CalcAvailability_G: Boolean;
        CalcInventory_G: Boolean;
        OnlyWithInventory_G: Boolean;
        RespectTallSmall_G: Boolean;
        ParaTallSmall_G: Code[10];
        LocationCode: Code[10];
        MaxNoOfEntries_G: Integer;
        NoOfItems_G: Integer;
        ItemSearchLbl: Label 'Item Search';
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;

    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(Rec.FieldNo("Item No. Filter"), ItemSearch_GT."Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Item No. 2 Filter"), ItemSearch_GT."Item No. 2 Filter");
        SetFlowFilters(Rec.FieldNo("Item Description Filter"), ItemSearch_GT."Item Description Filter");
        SetFlowFilters(Rec.FieldNo("Brand Filter"), ItemSearch_GT."Brand Filter");
        SetFlowFilters(Rec.FieldNo("Vendor Item No. Filter"), ItemSearch_GT."Vendor Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Vendor No. Filter"), ItemSearch_GT."Vendor No. Filter");
        SetFlowFilters(Rec.FieldNo("Season Code Filter"), ItemSearch_GT."Season Code Filter");
        SetFlowFilters(Rec.FieldNo("Collection No. Filter"), ItemSearch_GT."Collection No. Filter");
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

    local procedure SetFlowFilters(FieldNo_P: Integer; FilterText_P: Text)
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
    begin
        RecordRef.GetTable(Rec);
        FieldRef := RecordRef.Field(FieldNo_P);
        FieldRef.SetFilter(FilterText_P);
        RecordRef.SetTable(Rec);
    end;

    local procedure ReleaseFilters()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        Clear(ItemSearch_GT);
        CurrPage.Update();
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
        CurrPage.Update(false);
    end;

    procedure SetItemFilter(ItemFilter_P: Text[1024])
    begin
        ItemSearch_GT."Item No. Filter" := CopyStr(ItemFilter_P, 1, 50);
    end;

    procedure SetItemNo2Filter(ItemNo2Filter_P: Text[1024])
    begin
        ItemSearch_GT."Item No. 2 Filter" := CopyStr(ItemNo2Filter_P, 1, 50);
    end;

    procedure SetColourFilter(ColourFilter_P: Text[1024])
    begin
        ItemSearch_GT."Colour Filter" := CopyStr(ColourFilter_P, 1, 50);
    end;

    procedure SetCustFilter(CustFilter_P: Text[1024])
    begin
        ItemSearch_GT."Customer No. Filter" := CopyStr(CustFilter_P, 1, 50);
    end;

    procedure SetVendFilter(VendFilter_P: Text[1024])
    begin
        ItemSearch_GT."Vendor No. Filter" := CopyStr(VendFilter_P, 1, 50);
    end;

    procedure SetSeasonFilter(SeasonFilter_P: Text[1024])
    begin
        ItemSearch_GT."Season Code Filter" := CopyStr(SeasonFilter_P, 1, 10);
    end;

    procedure SetCollectionFilter(CollectionFilter_P: Text[1024])
    begin
        ItemSearch_GT."Collection No. Filter" := CopyStr(CollectionFilter_P, 1, 10);
    end;

    procedure SetThemeFilter(ThemeFilter_P: Text[1024])
    begin
        ItemSearch_GT."Main Collection Filter" := CopyStr(ThemeFilter_P, 1, 50);
    end;

    procedure SetOnlyWithInventory(OnlyWithInventory_P: Boolean)
    begin
        OnlyWithInventory_G := OnlyWithInventory_P;
    end;

    procedure GetSelectedItemNo(): Code[20]
    begin
        exit(Rec."Item No.");
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

}

