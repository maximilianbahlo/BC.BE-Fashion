/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
page 5407526 "BET FN Customer Search"
{
    // BEDAV USC 23.07.14
    // BEDAV USC 28.07.15 - OnLookUp-Trigger korrigiert (Fehler ID 452)
    // BEDAV USC 17.09.15 - Action: Neuer Verkaufsauftrag eingebaut
    // BEDAV CLI 17.12.15 - OnLookUp-Trigger erweitert

    ApplicationArea = All;
    Caption = 'Customer Search';
    DataCaptionExpression = CustomerSearchLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    LinksAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Customer Search";
    UsageCategory = Tasks;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Customer No. Filter"; CustomerSearch_GT."Customer No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No. Filter.';
                    Caption = 'Customer No. Filter';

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
                field("Name Filter"; CustomerSearch_GT."Name Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Name Filter.';
                    Caption = 'Customer Name Filter';
                }
                field("Address Filter"; CustomerSearch_GT."Address Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Address Filter.';
                    Caption = 'Customer Address Filter';
                }
                field("Post Code Filter"; CustomerSearch_GT."Post Code Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Code Filter.';
                    Caption = 'Post Code Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var

                        PostCodeSelection_LP: Page "BET FN Posting Code Selection";
                    begin

                        PostCodeSelection_LP.LookupMode(true);
                        if PostCodeSelection_LP.RunModal() = Action::LookupOK then begin
                            Text := PostCodeSelection_LP.GetSelectionFilterPostCode_FN();
                            exit(true);
                        end;
                    end;
                }
                field("City Filter"; CustomerSearch_GT."City Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the City Filter.';
                    Caption = 'City Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PostCodeSelection_LP: Page "BET FN Posting Code Selection";
                    begin

                        PostCodeSelection_LP.LookupMode(true);
                        if PostCodeSelection_LP.RunModal() = Action::LookupOK then begin
                            Text := PostCodeSelection_LP.GetSelectionFilterCity_FN();
                            exit(true);
                        end;

                    end;
                }
                field("Country/Region Filter"; CustomerSearch_GT."Country/Region Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Filter.';
                    Caption = 'Country Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        CountriesRegions_LP: Page "Countries/Regions";
                    begin
                        CountriesRegions_LP.LookupMode(true);
                        if CountriesRegions_LP.RunModal() = Action::LookupOK then begin
                            Text := CountriesRegions_LP.BETFNGetSelectionFilter();
                            exit(true);
                        end;
                    end;
                }
                field("Season Filter"; CustomerSearch_GT."Season Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Filter.';
                    Caption = 'Season Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Season_LP: Page "BET FN Season";
                    begin

                        Season_LP.LookupMode(true);
                        if Season_LP.RunModal() = Action::LookupOK then begin
                            Text := Season_LP.GetSelectionFilter_FN();
                            exit(true);
                        end;

                    end;
                }
                field("Item No. Filter"; CustomerSearch_GT."Item No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. Filter.';
                    Caption = 'Item No. Filter';

                    trigger OnAssistEdit()
                    var
                        ItemSearch_LP: Page "BET FN Item Search";
                    begin
                        ItemSearch_LP.LookupMode(true);
                        if ItemSearch_LP.RunModal() = Action::LookupOK then
                            CustomerSearch_GT."Item No. Filter" := ItemSearch_LP.GetSelectedItemNo();
                        CurrPage.Update(false);
                    end;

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
                field("Calc. Order"; CalcOrder_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Orders are calculated.';
                    Caption = 'Calculate Sales Orders';
                }
                field("Calc. Item"; CalcItem_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Items are calculated.';
                    Caption = 'Calculate Items';
                }
            }
            repeater(Control5079218)
            {
                ShowCaption = false;
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer No.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field("Name 2"; Rec."Name 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name 2.';
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Address.';
                }
                field("Address 2"; Rec."Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Address 2.';
                    Visible = false;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post Code.';
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the City.';
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code.';
                }
            }
            group("Search Criteria")
            {
                Caption = 'Search Criteria';
                field("Search Option"; SearchOption_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Search Criteria.';
                    Caption = 'Match';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a case-sensitive search should be performed.';
                    Caption = 'Match Case';

                    trigger OnValidate()
                    begin
                        if RespectTallSmall_G then
                            ParaTallSmall_G := ''
                        else
                            ParaTallSmall_G := '@';
                    end;
                }
                field("Max No. Of Entries"; MaxNoOfEntries_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Max No. Of Entries.';
                    Caption = 'Max. No. of Entries';
                }
                field("No. Of Cust."; NoOfCust_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Customers.';
                    Caption = 'No. of Customers';
                    Importance = Promoted;
                }
            }
        }
        area(factboxes)
        {
            part(RelatedSalesOrder_Ctrl; "BET FN Reld Sales Ords FactB")
            {
                ApplicationArea = All;
                Caption = 'Assigned Sales Orders';
                SubPageLink = "Sell-to Customer No." = FIELD("Customer No.");
            }
            part(RelatedItems_Ctrl; "BET FN Related Items FactBox")
            {
                ApplicationArea = All;
                Caption = 'Assigned Items';
                SubPageLink = "Customer No." = FIELD("Customer No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Card)
            {
                ApplicationArea = All;
                Caption = 'Customer Card';
                Tooltip = 'Customer Card';
                Image = View;
                RunObject = Page "Customer Card";
                RunPageLink = "No." = FIELD("Customer No.");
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
                ShortCutKey = 'F7';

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

                trigger OnAction()
                begin
                    ReleaseFilters();
                end;
            }
            action(NewSalesQuote)
            {
                AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Quote';
                Image = NewSalesQuote;
                RunObject = Page "Sales Quote";
                RunPageLink = "Sell-to Customer No." = FIELD("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Offer items or services to a customer.';
            }
            action(NewSalesInvoice)
            {
                AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Invoice';
                Image = NewSalesInvoice;
                RunObject = Page "Sales Invoice";
                RunPageLink = "Sell-to Customer No." = FIELD("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales invoice for the customer.';
            }
            action(NewSalesOrder)
            {
                AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Order';
                Image = Document;
                RunObject = Page "Sales Order";
                RunPageLink = "Sell-to Customer No." = FIELD("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales order for the customer.';
            }
            action(NewSalesCreditMemo)
            {
                AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Credit Memo';
                Image = CreditMemo;
                RunObject = Page "Sales Credit Memo";
                RunPageLink = "Sell-to Customer No." = FIELD("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new sales credit memo to revert a posted sales invoice.';
            }
            action(NewSalesReturnOrder)
            {
                AccessByPermission = TableData "Sales Header" = RIM;
                ApplicationArea = SalesReturnOrder;
                Caption = 'Sales Return Order';
                Image = ReturnOrder;
                RunObject = Page "Sales Return Order";
                RunPageLink = "Sell-to Customer No." = FIELD("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new sales return order for items or services.';
            }
            action(NewReminder)
            {
                AccessByPermission = TableData "Reminder Header" = RIM;
                ApplicationArea = Suite;
                Caption = 'Reminder';
                Image = Reminder;
                RunObject = Page Reminder;
                RunPageLink = "Customer No." = FIELD("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new reminder for the customer.';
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
                actionref(NewSalesQuote_Promoted; NewSalesQuote)
                {
                }
                actionref(NewSalesInvoice_Promoted; NewSalesInvoice)
                {
                }
                actionref(NewSalesOrder_Promoted; NewSalesOrder)
                {
                }
                actionref(NewSalesCreditMemo_Promoted; NewSalesCreditMemo)
                {
                }
                actionref(NewSalesReturnOrder_Promoted; NewSalesReturnOrder)
                {
                }
                actionref(NewReminder_Promoted; NewReminder)
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if CalcOrder_G then
            CurrPage.RelatedSalesOrder_Ctrl.Page.CallTempTableCreationFromCust(Rec);
        if CalcItem_G then
            CurrPage.RelatedItems_Ctrl.Page.CallTempTableCreation(Rec);
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        Rec.DeleteAll();

        MaxNoOfEntries_G := 50;
        Clear(NoOfCust_G);
        ParaTallSmall_G := '@';
        SearchOption_G := 2;
        CalcItem_G := false;
        CalcOrder_G := false;
    end;

    var
        CustomerSearch_GT: Record "BET FN Customer Search";
        BETFNCustomerSearchMgt: Codeunit "BET FN Customer Search Mgt.";
        CalcItem_G: Boolean;
        CalcOrder_G: Boolean;
        RespectTallSmall_G: Boolean;
        ParaTallSmall_G: Code[10];
        MaxNoOfEntries_G: Integer;
        NoOfCust_G: Integer;
        CustomerSearchLbl: Label 'Customer Search';
        SearchOption_G: Option "Nur ganzes Feld suchen","Am Beginn des Feldes","Teil des Feldinhaltes suchen";

    local procedure CopyFiltersFromPage()
    begin
        SetFlowFilters(Rec.FieldNo("Customer No. Filter"), CustomerSearch_GT."Customer No. Filter");
        SetFlowFilters(Rec.FieldNo("Name Filter"), CustomerSearch_GT."Name Filter");
        SetFlowFilters(Rec.FieldNo("Address Filter"), CustomerSearch_GT."Address Filter");
        SetFlowFilters(Rec.FieldNo("Post Code Filter"), CustomerSearch_GT."Post Code Filter");
        SetFlowFilters(Rec.FieldNo("City Filter"), CustomerSearch_GT."City Filter");
        SetFlowFilters(Rec.FieldNo("Country/Region Filter"), CustomerSearch_GT."Country/Region Filter");
        SetFlowFilters(Rec.FieldNo("Season Filter"), CustomerSearch_GT."Season Filter");
        SetFlowFilters(Rec.FieldNo("Item No. Filter"), CustomerSearch_GT."Item No. Filter");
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

    local procedure CallSearch()
    begin
        Clear(BETFNCustomerSearchMgt);
        BETFNCustomerSearchMgt.SetSearchOptions(SearchOption_G, ParaTallSmall_G, MaxNoOfEntries_G);
        BETFNCustomerSearchMgt.CustomerSearch(Rec);
        NoOfCust_G := Rec.Count();

        Rec.Reset();
        if Rec.FindFirst() then;
        CurrPage.Update(false);
    end;

    local procedure ReleaseFilters()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        Clear(CustomerSearch_GT);
        CurrPage.Update();
    end;

    procedure GetSelectedCustomerNo(): Code[20]
    begin
        exit(Rec."Customer No.");
    end;
}

