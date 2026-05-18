/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
page 5407526 "BET FN Customer Search"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#40039 Pending removal - Reason moved to new Page with Pagetype ListPlus(will be removed on version 30.2)';
    ObsoleteTag = '27.2';
    ApplicationArea = All;
    Caption = 'Customer Search';
    DataCaptionExpression = CustomerSearchLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    LinksAllowed = false;
    PageType = List;
    SourceTable = "BET FN Customer Search";
    UsageCategory = None;
    SourceTableTemporary = true;
    Extensible = true;
    Permissions = tabledata "BET FN Customer Search" = r,
                  tabledata "Customer" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Customer No. Filter"; CustomerSearch_GT."Customer No. Filter")
                {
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
                    Caption = 'Customer Name Filter';
                }
                field("Address Filter"; CustomerSearch_GT."Address Filter")
                {
                    Caption = 'Customer Address Filter';
                }
                field("Post Code Filter"; CustomerSearch_GT."Post Code Filter")
                {
                    Caption = 'Post Code Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PostCode: Record "Post Code";
                        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                        PostCodes: Page "Post Codes";
                    begin
                        PostCodes.LookupMode(true);
                        if PostCodes.RunModal() = Action::LookupOK then begin
                            PostCodes.SetSelectionFilter(PostCode);
                            Text := BETFNSelctnFltrMgtFuncs.GetSelectionFilter(PostCode, PostCode.FieldNo(Code));
                            exit(true);
                        end;
                    end;
                }
                field("City Filter"; CustomerSearch_GT."City Filter")
                {
                    Caption = 'City Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PostCode: Record "Post Code";
                        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
                        PostCodes: Page "Post Codes";
                    begin
                        PostCodes.LookupMode(true);
                        if PostCodes.RunModal() = Action::LookupOK then begin
                            PostCodes.SetSelectionFilter(PostCode);
                            Text := BETFNSelctnFltrMgtFuncs.GetSelectionFilter(PostCode, PostCode.FieldNo(City));
                            exit(true);
                        end;

                    end;
                }
                field("Country/Region Filter"; CustomerSearch_GT."Country/Region Filter")
                {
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
                    Caption = 'Item No. Filter';

                    trigger OnAssistEdit()
                    var
                        ItemSearch_LP: Page "BET FN Items Search";
                    begin
                        ItemSearch_LP.LookupMode(true);
                        if ItemSearch_LP.RunModal() = Action::LookupOK then
                            CustomerSearch_GT.SetRange("Item No. Filter", ItemSearch_LP.GetSelectedItemNo());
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
                    ToolTip = 'Specifies if Sales Orders are calculated.';
                    Caption = 'Calculate Sales Orders';
                }
                field("Calc. Item"; CalcItem_G)
                {
                    ToolTip = 'Specifies if Items are calculated.';
                    Caption = 'Calculate Items';
                }
            }
            part(Control5079219; "BET FN Cust. Search ListPart")
            {
                Caption = 'Customers';
            }
#pragma warning disable AL0432           
            repeater(Control5079218)
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason movedto ListPart (will be removed on version 30.2)';
                ObsoleteTag = '27.2';
                Visible = false;
                ShowCaption = false;
                field("Customer No."; Rec."Customer No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field("Name 2"; Rec."Name 2")
                {
                }
                field(Address; Rec.Address)
                {
                }
                field("Address 2"; Rec."Address 2")
                {
                    Visible = false;
                }
                field("Post Code"; Rec."Post Code")
                {
                }
                field(City; Rec.City)
                {
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                }
            }

            group("Search Criteria")
            {
                Caption = 'Search Criteria';
                field("Search Option"; SearchOption_G)
                {
                    ToolTip = 'Specifies the Search Criteria.';
                    Caption = 'Match';
                    OptionCaption = 'Whole Field,Beginning of Field,Any Part of Field';
                }
                field("Respect Tall Small"; RespectTallSmall_G)
                {
                    ToolTip = 'Specifies if a case-sensitive search should be performed.';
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
                    ToolTip = 'Specifies the Max No. Of Entries.';
                    Caption = 'Max. No. of Entries';
                }
                field("No. Of Cust."; NoOfCust_G)
                {
                    ToolTip = 'Specifies the number of Customers.';
                    Caption = 'No. of Customers';
                    Importance = Promoted;
                }
            }
        }
        area(FactBoxes)
        {
            part(RelatedSalesOrder_Ctrl; "BET FN Reld Sales Ords FactB")
            {
                Provider = Control5079219;
                Caption = 'Assigned Sales Orders';
                SubPageLink = "Sell-to Customer No." = field("Customer No.");
            }
            part(RelatedItems_Ctrl; "BET FN Related Items FactBox")
            {
                Provider = Control5079219;
                Caption = 'Assigned Items';
                SubPageLink = "Customer No." = field("Customer No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Card)
            {
                AccessByPermission = tabledata "Customer" = RIM;
                Caption = 'Customer Card';
                ToolTip = 'Customer Card';
                Image = View;
                // RunObject = page "Customer Card";
                // RunPageLink = "No." = field("Customer No.");
                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    if Customer.Get(GetSelectedCustomerNo()) then
                        Page.Run(Page::"Customer Card", Customer);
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
                ShortcutKey = 'F7';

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
            action(NewSalesQuote)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason moved to ListPart (will be removed on version 30.2)';
                ObsoleteTag = '27.2';
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Quote';
                Image = NewSalesQuote;
                RunObject = page "Sales Quote";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Offer items or services to a customer.';
                Visible = false;
            }
            action(NewSalesInvoice)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason moved to ListPart (will be removed on version 30.2)';
                ObsoleteTag = '27.2';
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Invoice';
                Image = NewSalesInvoice;
                RunObject = page "Sales Invoice";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales invoice for the customer.';
                Visible = false;
            }
            action(NewSalesOrder)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason moved to ListPart (will be removed on version 30.2)';
                ObsoleteTag = '27.2';
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Order';
                Image = Document;
                RunObject = page "Sales Order";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales order for the customer.';
                Visible = false;
            }
            action(NewSalesCreditMemo)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason moved to ListPart (will be removed on version 30.2)';
                ObsoleteTag = '27.2';
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Credit Memo';
                Image = CreditMemo;
                RunObject = page "Sales Credit Memo";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new sales credit memo to revert a posted sales invoice.';
                Visible = false;
            }
            action(NewSalesReturnOrder)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason moved to ListPart (will be removed on version 30.2)';
                ObsoleteTag = '27.2';
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = SalesReturnOrder;
                Caption = 'Sales Return Order';
                Image = ReturnOrder;
                RunObject = page "Sales Return Order";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new sales return order for items or services.';
                Visible = false;
            }
            action(NewReminder)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason moved to ListPart (will be removed on version 30.2)';
                ObsoleteTag = '27.2';
                AccessByPermission = tabledata "Reminder Header" = RIM;
                ApplicationArea = Suite;
                Caption = 'Reminder';
                Image = Reminder;
                RunObject = page Reminder;
                RunPageLink = "Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new reminder for the customer.';
                Visible = false;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#40039 Pending removal - Reason moved to ListPart (will be removed on version 30.2)';
                ObsoleteTag = '27.2';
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
        CurrPage.Control5079219.Page.SetTempSearchTable(Rec);
        CurrPage.Update(false);
    end;

    local procedure ReleaseFilters()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        Clear(CustomerSearch_GT);
        CurrPage.Update(false);
    end;

    procedure GetSelectedCustomerNo(): Code[20]
    var
        SelRec: Record "BET FN Customer Search";
    begin
        SelRec := CurrPage.Control5079219.Page.GetSelected();
        exit(SelRec."Customer No.");
    end;
}

