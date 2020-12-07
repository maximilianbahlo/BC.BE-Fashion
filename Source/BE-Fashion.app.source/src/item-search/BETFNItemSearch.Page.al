/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
page 5407520 "BET FN Item Search"
{
    // BEDAV USC 17.07.14
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV CLI 17.12.15 OnLookUp-Trigger angepasst
    // beterna KWE 22.07.2019 - Action5079248() Aufruf angepasst

    ApplicationArea = All;
    Caption = 'Item Search';
    DataCaptionExpression = ItemSearchLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    PromotedActionCategories = 'New,Process,Report,Search,Item,Related Infos';
    SourceTable = "BET FN Item Search";
    UsageCategory = Tasks;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079247)
                {
                    ShowCaption = false;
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
                    field("Vendor Item No. Filter"; ItemSearch_GT."Vendor Item No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Item No. Filter.';
                        Caption = 'Vendor Item No. Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ItemSelectionList_LP: Page "BET FN Item Selection List";
                        begin
                            //BEDAV CLI 17.12.15 ...
                            /*
                            Item_LT.Reset();
                            IF Page.RunModal(0,Item_LT) = Action::LookupOK then begin
                              IF (StrPos(ItemSearch_GT."Vendor Item No. Filter",'..') <> 0) OR
                                 (StrPos(ItemSearch_GT."Vendor Item No. Filter",'|') <> 0) OR
                                 (StrPos(ItemSearch_GT."Vendor Item No. Filter",'&') <> 0)
                              THEN
                                ItemSearch_GT."Vendor Item No. Filter" := ItemSearch_GT."Vendor Item No. Filter" + Item_LT."Vendor Item No."
                              ELSE
                                ItemSearch_GT."Vendor Item No. Filter" := Item_LT."Vendor Item No.";
                            end;
                            */

                            ItemSelectionList_LP.LookupMode(true);
                            if ItemSelectionList_LP.RunModal() = Action::LookupOK then begin
                                Text := ItemSelectionList_LP.GetSelectionFilterVendorItemNo_FN();
                                exit(true);
                            end;
                            //... BEDAV CLI 17.12.15

                        end;
                    }
                    field("Customer No. Filter"; ItemSearch_GT."Customer No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Customer No. Filter.';
                        Caption = 'Customer No. Filter';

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
                }
                group(Control5079251)
                {
                    ShowCaption = false;
                    field("Purchase Order No. Filter"; ItemSearch_GT."Purchase Order No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchase Order No. Filter.';
                        Caption = 'Purchase Order No. Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            PurchaseOrderSelectionList_LP: Page "BET FN Purchase Ord Selctn Lt";
                        begin
                            PurchaseOrderSelectionList_LP.LookupMode(true);
                            if PurchaseOrderSelectionList_LP.RunModal() = Action::LookupOK then begin
                                Text := PurchaseOrderSelectionList_LP.GetSelectionFilter_FN();
                                exit(true);
                            end;
                        end;
                    }
                    field("Sales Order No. Filter"; ItemSearch_GT."Sales Order No. Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sales Order No. Filter.';
                        Caption = 'Sales Order No. Filter';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SalesOrderSelectionList_LP: Page "BET FN Sales Order Selctn Lt";
                        begin
                            SalesOrderSelectionList_LP.LookupMode(true);
                            if SalesOrderSelectionList_LP.RunModal() = Action::LookupOK then begin
                                Text := SalesOrderSelectionList_LP.GetSelectionFilter_FN();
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
                    field("Calc. Inventory"; CalcInventory_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the inventory will be calculated.';
                        Caption = 'Calculate Stock';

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
            }
            repeater(Control5079223)
            {
                Editable = false;
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("No. 2"; "No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. 2.';
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                    Visible = false;
                }
                field("Division Code"; "Division Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division Code.';
                    Visible = false;
                }
                field("Main Waregroup Code"; "Main Waregroup Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup Code.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Item Category Description"; "Item Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
            }
            group("Search Criteria")
            {
                Caption = 'Search Criteria';
                field("Search Option"; SearchOption_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Option.';
                    Caption = 'Find &What';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the search is case-sensitive.';
                    Caption = 'Match &Case';

                    trigger OnValidate()
                    begin
                        if RespectTallSmall_G then
                            ParaTallSmall_G := ''
                        else
                            ParaTallSmall_G := '@';
                    end;
                }
                field("Max. No. Of Entries"; MaxNoOfEntries_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the maximum number of search results.';
                    BlankZero = true;
                    Caption = 'Max. No of Entries';
                }
                field("No. Of Items"; NoOfItems_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of items.';
                    Caption = 'No. Of Items';
                    Editable = false;
                    Importance = Promoted;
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
            }
            part(EAN_Ctrl; "BET FN Item Search EAN FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("Item No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Item)
            {
                Caption = 'Item';
                action(Card)
                {
                    ApplicationArea = All;
                    Caption = 'Card';
                    Tooltip = 'Card';
                    Image = View;

                    trigger OnAction()
                    var
                        Item_LT: Record Item;
                        ItemFunctions_LC: Codeunit "BET FN Item Functions";
                    begin
                        if Item_LT.Get("Item No.") then
                            // beterna KWE 22.07.2019 - Aufruf angepasst
                            ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
                    end;
                }
                action("Items b&y colours and sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Items b&y colours and sizes';
                    Tooltip = 'Items b&y colours and sizes';
                    Image = ItemTrackingLines;

                    trigger OnAction()
                    var
                        InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                    begin
                        Clear(InventoryMatrix_LP);
                        InventoryMatrix_LP.SetItemNoFilter("Item No.");
                        InventoryMatrix_LP.SetSkipSales(true);
                        InventoryMatrix_LP.SetSkipPurchases(true);
                        InventoryMatrix_LP.SetOnlyItemWithInv(true);
                        if GetFilter("Colour Filter") <> '' then
                            InventoryMatrix_LP.SetColourFilter(GetFilter("Colour Filter"));
                        if GetFilter("Size Run Filter") <> '' then
                            InventoryMatrix_LP.SetSizeRunFilter(GetFilter("Size Run Filter"));
                        InventoryMatrix_LP.RunModal();
                    end;
                }
                action(Availabilitymatrix)
                {
                    ApplicationArea = All;
                    Caption = 'Availabilitymatrix';
                    Tooltip = 'Availabilitymatrix';
                    Image = CalculateLines;

                    trigger OnAction()
                    var
                        AvailabilityMatrix_LP: Page "BET FN Item Availability Mtx";
                    begin
                        Clear(AvailabilityMatrix_LP);
                        AvailabilityMatrix_LP.SetItemNoFilter("Item No.");
                        if GetFilter("Colour Filter") <> '' then
                            AvailabilityMatrix_LP.SetColourFilter(GetFilter("Colour Filter"));
                        if GetFilter("Size Run Filter") <> '' then
                            AvailabilityMatrix_LP.SetSizeRunFilter(GetFilter("Size Run Filter"));
                        AvailabilityMatrix_LP.Run();
                    end;
                }
            }
            group("Related Infos")
            {
                Caption = 'Related Infos';
                action(Customer)
                {
                    ApplicationArea = All;
                    Caption = 'Customer';
                    Tooltip = 'Customer';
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
            }
        }
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action(Search)
                {
                    ApplicationArea = All;
                    Caption = 'Search';
                    Tooltip = 'Search';
                    Image = Find;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    PromotedCategory = Process;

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
                    Promoted = true;
                    PromotedIsBig = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        ReleaseFilters();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Reset();
        DeleteAll();

        Clear(NoOfItems_G);
        MaxNoOfEntries_G := 50;
        ParaTallSmall_G := '@';
        SearchOption_G := 2;
    end;

    var
        ItemSearch_GT: Record "BET FN Item Search";
        SearchMgt_GC: Codeunit "BET FN Search Mgt";
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";
        ParaTallSmall_G: Code[10];
        MaxNoOfEntries_G: Integer;
        NoOfItems_G: Integer;
        RespectTallSmall_G: Boolean;
        CalcInventory_G: Boolean;
        CalcAvailability_G: Boolean;
        OnlyWithInventory_G: Boolean;
        ItemSearchLbl: Label 'Item Search';

    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(FieldNo("Item No. Filter"), ItemSearch_GT."Item No. Filter");
        SetFlowFilters(FieldNo("Item Description Filter"), ItemSearch_GT."Item Description Filter");
        SetFlowFilters(FieldNo("Brand Filter"), ItemSearch_GT."Brand Filter");
        SetFlowFilters(FieldNo("Vendor Item No. Filter"), ItemSearch_GT."Vendor Item No. Filter");
        SetFlowFilters(FieldNo("Vendor No. Filter"), ItemSearch_GT."Vendor No. Filter");
        SetFlowFilters(FieldNo("Customer No. Filter"), ItemSearch_GT."Customer No. Filter");
        SetFlowFilters(FieldNo("Main Waregroup Filter"), ItemSearch_GT."Main Waregroup Filter");
        SetFlowFilters(FieldNo("Item Category Filter"), ItemSearch_GT."Item Category Filter");
        SetFlowFilters(FieldNo("Location Filter"), ItemSearch_GT."Location Filter");
        if ItemSearch_GT."Sales Price Filter" <> 0 then
            SetFlowFilters(FieldNo("Sales Price Filter"), Format(ItemSearch_GT."Sales Price Filter"));
        SetFlowFilters(FieldNo("Colour Filter"), ItemSearch_GT."Colour Filter");
        SetFlowFilters(FieldNo("Size Run Filter"), ItemSearch_GT."Size Run Filter");
        SetFlowFilters(FieldNo("Size Filter"), ItemSearch_GT."Size Filter");
        SetFlowFilters(FieldNo("Purchase Order No. Filter"), ItemSearch_GT."Purchase Order No. Filter");
        SetFlowFilters(FieldNo("Sales Order No. Filter"), ItemSearch_GT."Sales Order No. Filter");
    end;

    local procedure SetFlowFilters(FieldNo_P: Integer; FilterText_P: Text)
    var
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        RecRef_LRR.GetTable(Rec);
        FieldRef_LFR := RecRef_LRR.Field(FieldNo_P);
        FieldRef_LFR.SetFilter(FilterText_P);
        RecRef_LRR.SetTable(Rec);
    end;

    local procedure ReleaseFilters()
    begin
        Reset();
        DeleteAll();
        Clear(ItemSearch_GT);
        CurrPage.Update();
    end;

    local procedure CallSearch()
    begin
        Clear(SearchMgt_GC);
        SearchMgt_GC.SetSearchOptions(SearchOption_G, ParaTallSmall_G, MaxNoOfEntries_G);
        SearchMgt_GC.SetOnlyWithInventory(OnlyWithInventory_G);
        SearchMgt_GC.ItemSearch(Rec);
        NoOfItems_G := Count();

        Reset();
        if FindFirst() then;
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure SetItemFilter(ItemFilter_P: Text[1024])
    begin
        ItemSearch_GT."Item No. Filter" := ItemFilter_P;
    end;

    [Scope('OnPrem')]
    procedure SetColourFilter(ColourFilter_P: Text[1024])
    begin
        ItemSearch_GT."Colour Filter" := ColourFilter_P;
    end;

    [Scope('OnPrem')]
    procedure SetCustFilter(CustFilter_P: Text[1024])
    begin
        ItemSearch_GT."Customer No. Filter" := CustFilter_P;
    end;

    [Scope('OnPrem')]
    procedure SetVendFilter(VendFilter_P: Text[1024])
    begin
        ItemSearch_GT."Vendor No. Filter" := VendFilter_P;
    end;

    [Scope('OnPrem')]
    procedure SetThemeFilter(ThemeFilter_P: Text[1024])
    begin
        ItemSearch_GT."Main Collection Filter" := ThemeFilter_P;
    end;

    [Scope('OnPrem')]
    procedure SetOnlyWithInventory(OnlyWithInventory_P: Boolean)
    begin
        OnlyWithInventory_G := OnlyWithInventory_P;
    end;

    [Scope('OnPrem')]
    procedure GetSelectedItemNo(): Code[20]
    begin
        exit("Item No.");
    end;
}

