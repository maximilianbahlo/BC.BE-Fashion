page 5079296 "Distrib. Assigned Sales Orders"
{
    // beterna USC 05.05.2017 SalesHeaderExtended_GT ergänzt für die Anzeige von ausgelagerten Feldern (#901)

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
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Order Type (fix)"; "Order Type (fix)")
                {
                    Caption = 'Order Type/Block Order';
                }
                field("Block Order"; "Block Order")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        SelltoCustomerNoOnAfterValidat();
                    end;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                }
                field("Sell-to Address"; "Sell-to Address")
                {
                }
                field("Sell-to Address 2"; "Sell-to Address 2")
                {
                    Importance = Additional;
                }
                field("Sell-to Post Code"; "Sell-to Post Code")
                {
                }
                field("Sell-to City"; "Sell-to City")
                {
                }
                field("Agent No."; "Agent No.")
                {
                    Importance = Additional;
                }
                field("Business Type"; "Business Type")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Order Date"; "Order Date")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Requested Delivery Date"; "Requested Delivery Date")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("External Document No."; "External Document No.")
                {
                }
                field("Salesperson Code"; "Salesperson Code")
                {
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    Importance = Additional;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Importance = Additional;
                }
                field(Status; Status)
                {
                    Importance = Promoted;
                }
            }
            part(SalesHeader; "Distrib. Assigned Sales Subf.")
            {
                SubPageLink = "Attached to Block Order No." = FIELD("No.");
                SubPageView = SORTING("Attached to Block Order No.");
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        BilltoCustomerNoOnAfterValidat();
                    end;
                }
                field("Bill-to Contact No."; "Bill-to Contact No.")
                {
                }
                field("Bill-to Name"; "Bill-to Name")
                {
                }
                field("Bill-to Address"; "Bill-to Address")
                {
                }
                field("Bill-to Address 2"; "Bill-to Address 2")
                {
                }
                field("Bill-to Post Code"; "Bill-to Post Code")
                {
                }
                field("Bill-to City"; "Bill-to City")
                {
                }
                field("Bill-to Contact"; "Bill-to Contact")
                {
                }
                field("Customer Type"; "Customer Type")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {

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
                    Importance = Promoted;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                }
                field("Ship-to City"; "Ship-to City")
                {
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                }
                field("Location Code"; "Location Code")
                {
                    Importance = Promoted;
                }
                field("Outbound Whse. Handling Time"; "Outbound Whse. Handling Time")
                {
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                }
                field("Shipping Agent Code"; "Shipping Agent Code")
                {
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                }
                field("Shipping Time"; "Shipping Time")
                {
                }
                field("Late Order Shipping"; "Late Order Shipping")
                {
                }
                field("Package Tracking No."; "Package Tracking No.")
                {
                }
                field("<Shipment Date_>"; "Shipment Date")
                {
                    Importance = Promoted;
                }
                field("Shipping Advice"; "Shipping Advice")
                {
                }
            }
            group(Payment)
            {
                Caption = 'Payment';
                field("Payment Terms Code"; "Payment Terms Code")
                {
                }
                field("<Document Date_>"; "Document Date")
                {
                }
                field("Due Date"; "Due Date")
                {
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Currency Code"; "Currency Code")
                {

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
                }
                field("Transaction Type"; "Transaction Type")
                {
                }
                field("Transaction Specification"; "Transaction Specification")
                {
                }
                field("Transport Method"; "Transport Method")
                {
                }
                field("Exit Point"; "Exit Point")
                {
                }
                field("Area"; Area)
                {
                }
            }
            group(Discounts)
            {
                Caption = 'Discounts';
                field("Supplier Condition"; "Supplier Condition")
                {
                }
                field("Discount Type"; "Discount Type")
                {
                }
                field("1. Discount %"; "1. Discount %")
                {
                }
                field("2. Discount %"; "2. Discount %")
                {
                }
                field("3. Discount %"; "3. Discount %")
                {
                }
                field("4. Discount %"; "4. Discount %")
                {
                }
                field("5. Discount %"; "5. Discount %")
                {
                }
                field("Whole Discount %"; "Whole Discount %")
                {
                    Importance = Promoted;
                }
                field("<Payment Terms Code_>"; "Payment Terms Code")
                {
                }
                field("Valuta Days"; "Valuta Days")
                {
                }
                field("Valuta Date"; "Valuta Date")
                {
                }
                field("<Due Date_>"; "Due Date")
                {
                    Importance = Promoted;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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

