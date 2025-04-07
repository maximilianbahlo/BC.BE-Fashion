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
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Filter Fields';
                field("Item No. Filter"; BETFNItemSearchGlobal."Item No. Filter")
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
                field("Item No. 2 Filter"; BETFNItemSearchGlobal."Item No. 2 Filter")
                {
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
                field("Item Description Filter"; BETFNItemSearchGlobal."Item Description Filter")
                {
                    Caption = 'Item Description Filter';
                }
                field("Item Category Filter"; BETFNItemSearchGlobal."Item Category Filter")
                {
                    Caption = 'Item Category Filter';
                    Importance = Promoted;
                    Visible = ItemCategoryCodeVisibleGlobal;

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
                field("Main Waregroup Filter"; BETFNItemSearchGlobal."Main Waregroup Filter")
                {
                    Caption = 'Main Waregroup Filter';
                    Visible = MainWaregroupVisibleGlobal;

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
                field("Brand Filter"; BETFNItemSearchGlobal."Brand Filter")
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
                field("Vendor No. Filter"; BETFNItemSearchGlobal."Vendor No. Filter")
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
                field("Season Code Filter"; BETFNItemSearchGlobal."Season Code Filter")
                {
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
                field("Collection No. Filter"; BETFNItemSearchGlobal."Collection No. Filter")
                {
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
                field("Size Filter"; BETFNItemSearchGlobal."Size Filter")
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
                field("Size Run Filter"; BETFNItemSearchGlobal."Size Run Filter")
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
                field("Colour Filter"; BETFNItemSearchGlobal."Colour Filter")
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
                field("Sales Price Filter"; BETFNItemSearchGlobal."Sales Price Filter")
                {
                    Caption = 'Sales Price Filter';
                }
                field("Vendor Item No. Filter"; BETFNItemSearchGlobal."Vendor Item No. Filter")
                {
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
                field("Customer No. Filter"; BETFNItemSearchGlobal."Customer No. Filter")
                {
                    Caption = 'Customer No. Filter';
                    Visible = false;
                    Enabled = false;

                    trigger OnAssistEdit()
                    var
                        BETFNCustomerSearch: Page "BET FN Customer Search";
                    begin
                        BETFNCustomerSearch.LookupMode(true);
                        if BETFNCustomerSearch.RunModal() = Action::LookupOK then
                            BETFNItemSearchGlobal.SetRange("Customer No. Filter", BETFNCustomerSearch.GetSelectedCustomerNo());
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


                field("Location Filter"; BETFNItemSearchGlobal."Location Filter")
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
                field("Only With Inventory"; OnlyWithInventoryGlobal)
                {
                    ToolTip = 'Specifies if only items with inventory will be shown.';
                    Caption = 'Only With Stock';
                }
                field("Max. No. Of Entries"; MaxNoOfEntriesGlobal)
                {
                    ToolTip = 'Specifies the maximum number of search results.';
                    BlankZero = true;
                    Caption = 'Max. No. of Search Results';
                }
                field("Purchase Order No. Filter"; BETFNItemSearchGlobal."Purchase Order No. Filter")
                {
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
                field("Sales Order No. Filter"; BETFNItemSearchGlobal."Sales Order No. Filter")
                {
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
                field("Calc. Inventory"; CalcInventoryGlobal)
                {
                    ToolTip = 'Specifies if the inventory will be calculated.';
                    Caption = 'Calculate Stock';
                    Visible = false;
                    Enabled = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Variant_Ctrl.Page.SetCalcInventory(CalcInventoryGlobal);
                        CurrPage.EAN_Ctrl.Page.SetCalcInv(CalcInventoryGlobal);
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
                        CurrPage.EAN_Ctrl.Page.SetCalcAvail(CalcAvailabilityGlobal);
                    end;
                }

            }
#pragma warning disable AW0008
            repeater(Control5079223)
#pragma warning restore AW0008
            {
                Editable = false;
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
                field("Division Code"; Rec."Division Code")
                {
                    Visible = DivisionVisibleGlobal;
                }
                field("Main Waregroup Code"; Rec."Main Waregroup Code")
                {
                    Visible = MainWaregroupVisibleGlobal;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = ItemCategoryCodeVisibleGlobal;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    Visible = ItemCategoryCodeVisibleGlobal;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    Visible = false;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    Visible = false;
                }
                field("Brand Description"; Rec."Brand Description")
                {
                    Visible = true;
                }
                field("Season Code"; Rec."Season Code")
                {
                    Visible = false;
                }
                field("Season Description"; Rec."Season Description")
                {
                    Visible = true;
                }
                field("Collection No."; Rec."Collection No.")
                {
                    Visible = false;
                }
                field("Collection Description"; Rec."Collection Description")
                {
                    Visible = true;
                }
            }
            group("Search Criteria")
            {
                Caption = 'Search Criteria';
                Enabled = false;
                Visible = false;
                field("Search Option"; SearchOptionGlobal)
                {
                    ToolTip = 'Specifies the Search Option.';
                    Caption = 'Find What';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';
                    Enabled = false;
                    Visible = false;
                }
                field("Respect Tall Small"; RespectTallSmallGlobal)
                {
                    ToolTip = 'Specifies if the search is case-sensitive.';
                    Caption = 'Match Case';
                    Enabled = false;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        if RespectTallSmallGlobal then
                            ParaTallSmallGlobal := ''
                        else
                            ParaTallSmallGlobal := '@';
                    end;
                }
                field("No. Of Items"; NoOfItemsGlobal)
                {
                    ToolTip = 'Specifies the number of items.';
                    Caption = 'No. Of Items';
                    Editable = false;
                    Importance = Promoted;
                    Enabled = false;
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079203; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
            }
            part(Variant_Ctrl; "BET FN Item Search Vrnts FactB")
            {
                SubPageLink = "Item No." = field("Item No.");
                SubPageView = sorting("Item No.", "BET FN Colour", "BET FN Size Run", "BET FN Sequence Size");
                Visible = false;
                Enabled = false;
            }
            part(EAN_Ctrl; "BET FN Item Search EAN FactBox")
            {
                SubPageLink = "Item No." = field("Item No.");
                Visible = false;
                Enabled = false;
            }
            part(ItemDetailPart; "BET FN Mobile Item Dtl. FactB")
            {
                SubPageLink = "No." = field("Item No. Filter"),
                              "Location Filter" = field("Location Filter");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Item Card")
            {
                Caption = 'Item Card';
                ToolTip = 'Item Card';
                Visible = false;
                Image = Card;

                trigger OnAction()
                var
                    Item: Record Item;
                    BETFNItemFunctions: Codeunit "BET FN Item Functions";
                begin
                    if Item.Get(Rec."Item No.") then
                        BETFNItemFunctions.OpenItemDetailsPage(Item);
                end;
            }
            action("Item Information")
            {
                Caption = 'Item Information';
                ToolTip = 'Item Information';
                Image = ShowList;

                trigger OnAction()
                var
                    ItemVariant: Record "Item Variant";
                    BETFNMobileItemInfoMgt: Codeunit "BET FN Mobile Item Info Mgt";
                begin
                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", Rec."Item No.");
                    ItemVariant.FindFirst();
                    BETFNMobileItemInfoMgt.ModelInsert(ItemVariant, LocationCodeGlobal, '');
                end;
            }
            action("Item Variants")
            {
                Caption = 'Item Variants';
                ToolTip = 'Item Variants';
                Image = ShowList;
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
                    BETFNInventoryMatrix: Page "BET FN Inventory Matrix";
                begin
                    Clear(BETFNInventoryMatrix);
                    BETFNInventoryMatrix.SetItemFilter(Rec."Item No.");
                    BETFNInventoryMatrix.SetSkipSales(true);
                    BETFNInventoryMatrix.SetSkipPurchases(true);
                    BETFNInventoryMatrix.SetOnlyItemWithInv(true);
                    if Rec.GetFilter("Colour Filter") <> '' then
                        BETFNInventoryMatrix.SetColourFilter(CopyStr(Rec.GetFilter("Colour Filter"), 1, 250));
                    if Rec.GetFilter("Size Run Filter") <> '' then
                        BETFNInventoryMatrix.SetSizeRunFilter(CopyStr(Rec.GetFilter("Size Run Filter"), 1, 250));
                    BETFNInventoryMatrix.RunModal();
                end;
            }
            action("BET FN Items b&y Colours And Sizes")
            {
                Caption = 'Inventory Matrix (Selection)';
                ToolTip = 'Set Filter and open Inventory Matrix with all selected Records.';
                Image = ShowList;

                trigger OnAction()
                var
                    BETFNMobileInventoryMatrix: Page "BET FN Mobile Inventory Matrix";
                begin
                    Clear(BETFNMobileInventoryMatrix);
                    BETFNMobileInventoryMatrix.SetItemFilter(CopyStr(GetSelectionFilter(), 1, 250));
                    BETFNMobileInventoryMatrix.SetOnlyItemWithInv(true);
                    BETFNMobileInventoryMatrix.SetSkipSales(true);
                    BETFNMobileInventoryMatrix.SetSkipPurchases(true);

                    if BETFNItemSearchGlobal."Location Filter" <> '' then
                        BETFNMobileInventoryMatrix.SetLocationFilter(CopyStr(BETFNItemSearchGlobal."Location Filter", 1, 250));
                    if BETFNItemSearchGlobal."Colour Filter" <> '' then
                        BETFNMobileInventoryMatrix.SetColourFilter(CopyStr(BETFNItemSearchGlobal."Colour Filter", 1, 250));
                    if BETFNItemSearchGlobal."Size Run Filter" <> '' then
                        BETFNMobileInventoryMatrix.SetSizeRunFilter(CopyStr(BETFNItemSearchGlobal."Size Run Filter", 1, 250));

                    BETFNMobileInventoryMatrix.Run();
                end;
            }
            action(Availabilitymatrix)
            {
                Caption = 'Item Availability Matrix';
                ToolTip = 'Item Availability Matrix';
                Image = CalculateLines;
                Visible = false;

                trigger OnAction()
                var
                    BETFNItemAvailabilityMtx: Page "BET FN Item Availability Mtx";
                begin
                    Clear(BETFNItemAvailabilityMtx);
                    BETFNItemAvailabilityMtx.SetItemNoFilter(Rec."Item No.");
                    if Rec.GetFilter("Colour Filter") <> '' then
                        BETFNItemAvailabilityMtx.SetColourFilter(CopyStr(Rec.GetFilter("Colour Filter"), 1, 35));
                    if Rec.GetFilter("Size Run Filter") <> '' then
                        BETFNItemAvailabilityMtx.SetSizeRunFilter(CopyStr(Rec.GetFilter("Size Run Filter"), 1, 10));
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
                    BETFNRelatedCustomers: Page "BET FN Related Customers";
                begin
                    BETFNRelatedCustomers.CallTempTableCreation(Rec);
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
                    BETFNRelatedSalesOrders: Page "BET FN Related Sales Orders";
                begin
                    BETFNRelatedSalesOrders.CallTempTableCreationFromItem(Rec);
                    BETFNRelatedSalesOrders.RunModal();
                end;
            }
            action("EAN List")
            {
                Caption = 'GTINs';
                ToolTip = 'Open the list of GTIN.';
                RunObject = page "BET FN EAN List";
                RunPageLink = "Item No." = field("Item No.");
                Image = BarCode;
            }
            action("Washing Labels")
            {
                Caption = 'Washing Labels';
                ToolTip = 'Washing Labels';
                Image = Picture;
                RunObject = page "BET FN Assigned Washing Labels";
                RunPageLink = "Item No." = field("Item No.");
            }
        }
        area(Processing)
        {
            action(Search)
            {
                Caption = 'Search';
                ToolTip = 'Search';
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
                Caption = 'Clear Filters';
                ToolTip = 'Clear Filters';
                Image = ClearFilter;
                Gesture = LeftSwipe;

                trigger OnAction()
                begin
                    ReleaseFilters();
                end;
            }
            action(CreateItemRequestSelection2)
            {
                Caption = 'Create Item Request (Selection)';
                ToolTip = 'Create an Item Request based on the found items.';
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
                Caption = 'Create Transfer Order (Selection)';
                ToolTip = 'Create a transfer order for the selected items.';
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

                    BETFNItemSearchMgt.CreateTransferOrder(TempBETFNItemSearch, LocationCodeGlobal);
                end;
            }
            action("Create Label Print Job")
            {
                Caption = 'Create Label Print Job';
                ToolTip = 'Creates a label print job for all item variants of the item.';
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

                    BETFNItemSearchMgt.CreateLabelPrintJob(TempBETFNItemSearch, LocationCodeGlobal);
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
                actionref(Create_Item_Request_Selection; CreateItemRequestSelection2)
                {
                }
                actionref("Create Transfer Order_Promoted"; "Create Transfer Order")
                {
                }
                actionref(CreateLabelPrintJob_Promoted; "Create Label Print Job")
                {
                }
            }
            group(Category_Navigate)
            {
                Caption = 'Navigate';
                actionref(Card_Promoted; "Item Card")
                {
                }
                actionref(Show_ItemVariants; "Item Variants")
                {
                }
                actionref(Show_ItemInformation; "Item Information")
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

        Clear(NoOfItemsGlobal);
        MaxNoOfEntriesGlobal := 50;
        ParaTallSmallGlobal := '@';
        SearchOptionGlobal := 2;

        ItemCategoryCodeVisibleGlobal := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN Item Search Mobile");
        MainWaregroupVisibleGlobal := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Item Search Mobile");
        DivisionVisibleGlobal := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Item Search Mobile");

        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("User ID", UserId());
        WarehouseEmployee.SetRange(Default, true);
        if WarehouseEmployee.FindFirst() then
            LocationCodeGlobal := WarehouseEmployee."Location Code"
        else begin
            MyNotification.Message := StrSubstNo(NoDefaultLocationLbl, UserId());
            MyNotification.Scope := NotificationScope::LocalScope;
            MyNotification.Send();
        end;
    end;

    var
        BETFNItemSearchGlobal: Record "BET FN Item Search";
        BETFNItemSearchMgtGlobal: Codeunit "BET FN Item Search Mgt.";
        CalcAvailabilityGlobal: Boolean;
        CalcInventoryGlobal: Boolean;
        DivisionVisibleGlobal: Boolean;
        MainWaregroupVisibleGlobal: Boolean;
        ItemCategoryCodeVisibleGlobal: Boolean;
        OnlyWithInventoryGlobal: Boolean;
        RespectTallSmallGlobal: Boolean;
        LocationCodeGlobal: Code[10];
        ParaTallSmallGlobal: Code[10];
        MaxNoOfEntriesGlobal: Integer;
        NoOfItemsGlobal: Integer;
        ItemSearchLbl: Label 'Item Search';
        SearchOptionGlobal: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";

    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(Rec.FieldNo("Item No. Filter"), BETFNItemSearchGlobal."Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Item No. 2 Filter"), BETFNItemSearchGlobal."Item No. 2 Filter");
        SetFlowFilters(Rec.FieldNo("Item Description Filter"), BETFNItemSearchGlobal."Item Description Filter");
        SetFlowFilters(Rec.FieldNo("Brand Filter"), BETFNItemSearchGlobal."Brand Filter");
        SetFlowFilters(Rec.FieldNo("Vendor Item No. Filter"), BETFNItemSearchGlobal."Vendor Item No. Filter");
        SetFlowFilters(Rec.FieldNo("Vendor No. Filter"), BETFNItemSearchGlobal."Vendor No. Filter");
        SetFlowFilters(Rec.FieldNo("Season Code Filter"), BETFNItemSearchGlobal."Season Code Filter");
        SetFlowFilters(Rec.FieldNo("Collection No. Filter"), BETFNItemSearchGlobal."Collection No. Filter");
        SetFlowFilters(Rec.FieldNo("Customer No. Filter"), BETFNItemSearchGlobal."Customer No. Filter");
        SetFlowFilters(Rec.FieldNo("Main Waregroup Filter"), BETFNItemSearchGlobal."Main Waregroup Filter");
        SetFlowFilters(Rec.FieldNo("Item Category Filter"), BETFNItemSearchGlobal."Item Category Filter");
        SetFlowFilters(Rec.FieldNo("Location Filter"), BETFNItemSearchGlobal."Location Filter");
        if BETFNItemSearchGlobal."Sales Price Filter" <> 0 then
            SetFlowFilters(Rec.FieldNo("Sales Price Filter"), Format(BETFNItemSearchGlobal."Sales Price Filter"));
        SetFlowFilters(Rec.FieldNo("Colour Filter"), BETFNItemSearchGlobal."Colour Filter");
        SetFlowFilters(Rec.FieldNo("Size Run Filter"), BETFNItemSearchGlobal."Size Run Filter");
        SetFlowFilters(Rec.FieldNo("Size Filter"), BETFNItemSearchGlobal."Size Filter");
        SetFlowFilters(Rec.FieldNo("Purchase Order No. Filter"), BETFNItemSearchGlobal."Purchase Order No. Filter");
        SetFlowFilters(Rec.FieldNo("Sales Order No. Filter"), BETFNItemSearchGlobal."Sales Order No. Filter");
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
        Clear(BETFNItemSearchGlobal);
        CurrPage.Update(false);
    end;

    local procedure CallSearch()
    begin
        Clear(BETFNItemSearchMgtGlobal);
        BETFNItemSearchMgtGlobal.SetSearchOptions(SearchOptionGlobal, ParaTallSmallGlobal, MaxNoOfEntriesGlobal);
        BETFNItemSearchMgtGlobal.SetOnlyWithInventory(OnlyWithInventoryGlobal);
        BETFNItemSearchMgtGlobal.ItemSearch(Rec);
        NoOfItemsGlobal := Rec.Count();

        Rec.Reset();
        if Rec.FindFirst() then;
        CurrPage.Update(false);
    end;

    procedure SetItemFilter(ItemFilter: Text[1024])
    begin
        BETFNItemSearchGlobal.SetFilter("Item No. Filter", CopyStr(ItemFilter, 1, 50));
    end;

    procedure SetItemNo2Filter(ItemNo2Filter: Text[1024])
    begin
        BETFNItemSearchGlobal.SetFilter("Item No. 2 Filter", CopyStr(ItemNo2Filter, 1, 50));
    end;

    procedure SetColourFilter(ColourFilter: Text[1024])
    begin
        BETFNItemSearchGlobal.SetFilter("Colour Filter", CopyStr(ColourFilter, 1, 50));
    end;

    procedure SetCustFilter(CustomerNoFilter: Text[1024])
    begin
        BETFNItemSearchGlobal.SetFilter("Customer No. Filter", CopyStr(CustomerNoFilter, 1, 50));
    end;

    procedure SetVendFilter(VendorNoFilter: Text[1024])
    begin
        BETFNItemSearchGlobal.SetFilter("Vendor No. Filter", CopyStr(VendorNoFilter, 1, 50));
    end;

    procedure SetSeasonFilter(SeasonFilter: Text[1024])
    begin
        BETFNItemSearchGlobal.SetRange("Season Code Filter", CopyStr(SeasonFilter, 1, 10));
    end;

    procedure SetCollectionFilter(CollectionFilter: Text[1024])
    begin
        BETFNItemSearchGlobal.SetRange("Collection No. Filter", CopyStr(CollectionFilter, 1, 10));
    end;

    procedure SetThemeFilter(ThemeFilter: Text[1024])
    begin
        BETFNItemSearchGlobal.SetFilter("Main Collection Filter", CopyStr(ThemeFilter, 1, 50));
    end;

    procedure SetOnlyWithInventory(OnlyWithInventory: Boolean)
    begin
        OnlyWithInventoryGlobal := OnlyWithInventory;
    end;

    procedure GetSelectedItemNo(): Code[20]
    begin
        exit(Rec."Item No.");
    end;

    local procedure GetSelectionFilter(): Text
    var
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(Rec);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilterForItemNoFromItemSearch(Rec));
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        BETFNLicenseCheckMgt.CheckLicense();
    end;

}

