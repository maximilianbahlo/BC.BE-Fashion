/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079296 "BET FN Distrn Assgd Sales Ords"
{
    // beterna USC 05.05.2017 SalesHeaderExtended_GT ergänzt für die Anzeige von ausgelagerten Feldern (#901)

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Distrib. Assigned Sales Orders';
    DataCaptionFields = "No.", "Sell-to Customer No.";
    Editable = false;
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    SourceTableView = WHERE("Document Type" = FILTER(Order));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Order Type (fix)"; "BET FN Order Type Fix")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (fix).';
                    Caption = 'Order Type/Block Order';
                }
                field("Block Order"; "BET FN Block Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Order is blocked.';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        SelltoCustomerNoOnAfterValidat();
                    end;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Sell-to Address"; "Sell-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Address.';
                }
                field("Sell-to Address 2"; "Sell-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Address 2.';
                    Importance = Additional;
                }
                field("Sell-to Post Code"; "Sell-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Post Code.';
                }
                field("Sell-to City"; "Sell-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to City.';
                }
                field("Agent No."; "BET FN Agent No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                    Importance = Additional;
                }
                field("Business Type"; "BET FN Business Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Business Type.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Requested Delivery Date"; "Requested Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Requested Delivery Date.';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the External Document No.';
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesperson Code.';
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                    Importance = Additional;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility Center.';
                    Importance = Additional;
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Importance = Promoted;
                }
            }
            part(SalesHeader; "BET FN Distrn Assgd Sales Subp")
            {
                ApplicationArea = All;
                SubPageLink = "BET FN Attached To Blk Ord No" = FIELD("No.");
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        BilltoCustomerNoOnAfterValidat();
                    end;
                }
                field("Bill-to Contact No."; "Bill-to Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Contact No.';
                }
                field("Bill-to Name"; "Bill-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Name.';
                }
                field("Bill-to Address"; "Bill-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Address.';
                }
                field("Bill-to Address 2"; "Bill-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Address 2.';
                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Post Code.';
                }
                field("Bill-to City"; "Bill-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to City.';
                }
                field("Bill-to Contact"; "Bill-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Contact.';
                }
                field("Customer Type"; "BET FN Customer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Type.';
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 1 Code.';
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 2 Code.';
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method Code.';
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the prices include VAT.';

                    trigger OnValidate()
                    begin
                        PricesIncludingVATOnAfterValid();
                    end;
                }
            }
            group(Shipping)
            {
                Caption = 'Shipping';
                field("Ship-to Code"; "Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                    Importance = Promoted;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to City"; "Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Importance = Promoted;
                }
                field("Outbound Whse. Handling Time"; "Outbound Whse. Handling Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outbound Warehouse Handling Time.';
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Method Code.';
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Time"; "Shipping Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Time.';
                }
                field("Late Order Shipping"; "Late Order Shipping")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Late Order Shipping.';
                }
                field("Package Tracking No."; "Package Tracking No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package Tracking No.';
                }
                field("<Shipment Date_>"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Importance = Promoted;
                }
                field("Shipping Advice"; "Shipping Advice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Advice.';
                }
            }
            group(Payment)
            {
                Caption = 'Payment';
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Terms Code.';
                }
                field("<Document Date_>"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Due Date"; "Due Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Due Date.';
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';

                    trigger OnAssistEdit()
                    begin
                        ChangeExchangeRate_GP.SetParameter("Currency Code", "Currency Factor", "Posting Date");
                        if ChangeExchangeRate_GP.RunModal() = Action::OK then begin
                            Validate("Currency Factor", ChangeExchangeRate_GP.GetParameter());
                            CurrPage.Update();
                        end;
                        Clear(ChangeExchangeRate_GP);
                    end;
                }
                field("EU 3-Party Trade"; "EU 3-Party Trade")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EU 3-Party Trade.';
                }
                field("Transaction Type"; "Transaction Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transaction Type.';
                }
                field("Transaction Specification"; "Transaction Specification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transaction Specification.';
                }
                field("Transport Method"; "Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                }
                field("Exit Point"; "Exit Point")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exit Point.';
                }
                field("Area"; Area)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area.';
                }
            }
            group(Discounts)
            {
                Caption = 'Discounts';
                field("Supplier Condition"; "BET FN Supplier Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Supplier Condition.';
                }
                field("Discount Type"; "BET FN Discount Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Type.';
                }
                field("1. Discount %"; "BET FN Discount 1 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1. Discount %.';
                }
                field("2. Discount %"; "BET FN Discount 2 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2. Discount %.';
                }
                field("3. Discount %"; "BET FN Discount 3 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3. Discount %.';
                }
                field("4. Discount %"; "BET FN Discount 4 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4. Discount %.';
                }
                field("5. Discount %"; "BET FN Discount 5 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5. Discount %.';
                }
                field("Whole Discount %"; "BET FN Whole Discount Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whole Discount %.';
                    Importance = Promoted;
                }
                field("<Payment Terms Code_>"; "Payment Terms Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Terms Code.';
                }
                field("Valuta Days"; "BET FN Value Date Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("Valuta Date"; "BET FN Value Date Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                }
                field("<Due Date_>"; "Due Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Due Date.';
                    Importance = Promoted;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.SaveRecord();
        exit(ConfirmDeletion());
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Responsibility Center" := UserMgt_GC.GetSalesFilter();
    end;

    trigger OnOpenPage()
    begin
        if UserMgt_GC.GetSalesFilter() <> '' then begin
            FilterGroup(2);
            SetRange("Responsibility Center", UserMgt_GC.GetSalesFilter());
            FilterGroup(0);
        end;

        SetRange("Date Filter", 0D, WorkDate() - 1);
    end;

    var
        UserMgt_GC: Codeunit "User Setup Management";
        ChangeExchangeRate_GP: Page "Change Exchange Rate";

    [Scope('OnPrem')]
    procedure UpdateAllowed(): Boolean
    var
        UnableToExecuteErr: Label 'Unable to execute this function while in view only mode.';
    begin
        if CurrPage.Editable() = false then
            Error(UnableToExecuteErr);
        exit(true);
    end;

    local procedure SelltoCustomerNoOnAfterValidat()
    begin
        CurrPage.Update();
    end;

    local procedure BilltoCustomerNoOnAfterValidat()
    begin
        CurrPage.Update();
    end;

    local procedure PricesIncludingVATOnAfterValid()
    begin
        CurrPage.Update();
    end;
}

