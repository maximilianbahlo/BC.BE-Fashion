/// <summary>
/// ListPart for BET FN Customer Search
/// </summary>
page 5407529 "BET FN Cust. Search ListPart"
{
    ApplicationArea = All;
    Caption = 'Customers';
    PageType = ListPart;
    SourceTable = "BET FN Customer Search";
    SourceTableTemporary = true;
    Extensible = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    LinksAllowed = false;
    Permissions = tabledata "BET FN Customer Search" = r,
                  tabledata "Customer" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079218)
            {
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

        }
    }
    actions
    {
        area(Processing)
        {
            action(Card)
            {
                AccessByPermission = tabledata "Customer" = RIM;
                Caption = 'Customer Card';
                ToolTip = 'Customer Card';
                Image = View;

                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    if Customer.Get(Rec."Customer No.") then
                        Page.Run(Page::"Customer Card", Customer);
                end;
            }

            action(NewSalesQuote)
            {
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Quote';
                Image = NewSalesQuote;
                RunObject = page "Sales Quote";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Offer items or services to a customer.';
            }
            action(NewSalesInvoice)
            {
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Invoice';
                Image = NewSalesInvoice;
                RunObject = page "Sales Invoice";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales invoice for the customer.';
            }
            action(NewSalesOrder)
            {
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Order';
                Image = Document;
                RunObject = page "Sales Order";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a sales order for the customer.';
            }
            action(NewSalesCreditMemo)
            {
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Credit Memo';
                Image = CreditMemo;
                RunObject = page "Sales Credit Memo";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new sales credit memo to revert a posted sales invoice.';
            }
            action(NewSalesReturnOrder)
            {
                AccessByPermission = tabledata "Sales Header" = RIM;
                ApplicationArea = SalesReturnOrder;
                Caption = 'Sales Return Order';
                Image = ReturnOrder;
                RunObject = page "Sales Return Order";
                RunPageLink = "Sell-to Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new sales return order for items or services.';
            }
            action(NewReminder)
            {
                AccessByPermission = tabledata "Reminder Header" = RIM;
                ApplicationArea = Suite;
                Caption = 'Reminder';
                Image = Reminder;
                RunObject = page Reminder;
                RunPageLink = "Customer No." = field("Customer No.");
                RunPageMode = Create;
                ToolTip = 'Create a new reminder for the customer.';
            }


        }
    }
    local procedure DeleteTempTable()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CurrPage.Update(false);
    end;

    procedure SetTempSearchTable(var SearchTable_PT: Record "BET FN Customer Search")
    begin
        DeleteTempTable();
        if SearchTable_PT.FindSet() then
            repeat
                Rec.Init();
                Rec := SearchTable_PT;
                Rec.Insert();
            until SearchTable_PT.Next() = 0;
        CurrPage.Update(false);
    end;

    procedure GetSelected(): Record "BET FN Customer Search"
    begin
        exit(Rec);
    end;
}