/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079296 "BET FN Distrn Assgd Sales Ords"
{
    // beterna USC 05.05.2017 SalesHeaderExtended_GT ergänzt für die Anzeige von ausgelagerten Feldern (#901)

    Caption = 'Distrib. Assigned Sales Orders';
    DataCaptionFields = "No.", "Sell-to Customer No.";
    Editable = false;
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    SourceTableView = WHERE("Document Type" = FILTER(Order));
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Order Type (fix)"; Rec."BET FN Order Type Fix")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (fix).';
                    Caption = 'Order Type/Block Order';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
                    ObsoleteTag = '22.4';
                }
                field("Block Order"; Rec."BET FN Block Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Order is blocked.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        SelltoCustomerNoOnAfterValidat();
                    end;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Sell-to Address"; Rec."Sell-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Address.';
                }
                field("Sell-to Address 2"; Rec."Sell-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Address 2.';
                    Importance = Additional;
                }
                field("Sell-to Post Code"; Rec."Sell-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Post Code.';
                }
                field("Sell-to City"; Rec."Sell-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to City.';
                }
                field("Agent No."; Rec."BET FN Agent No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                    Importance = Additional;
                }
                field("Business Type"; Rec."BET FN Business Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Business Type.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Requested Delivery Date"; Rec."Requested Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Requested Delivery Date.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the External Document No.';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesperson Code.';
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                    Importance = Additional;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility Center.';
                    Importance = Additional;
                }
                field(Status; Rec.Status)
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
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        BilltoCustomerNoOnAfterValidat();
                    end;
                }
                field("Bill-to Contact No."; Rec."Bill-to Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Contact No.';
                }
                field("Bill-to Name"; Rec."Bill-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Name.';
                }
                field("Bill-to Address"; Rec."Bill-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Address.';
                }
                field("Bill-to Address 2"; Rec."Bill-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Address 2.';
                }
                field("Bill-to Post Code"; Rec."Bill-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Post Code.';
                }
                field("Bill-to City"; Rec."Bill-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to City.';
                }
                field("Bill-to Contact"; Rec."Bill-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Contact.';
                }
                field("Customer Type"; Rec."BET FN Customer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Type.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 1 Code.';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shortcut Dimension 2 Code.';
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Method Code.';
                }
                field("Prices Including VAT"; Rec."Prices Including VAT")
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
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                    Importance = Promoted;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Address 2.';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Contact.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Importance = Promoted;
                }
                field("Outbound Whse. Handling Time"; Rec."Outbound Whse. Handling Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outbound Warehouse Handling Time.';
                }
                field("Shipment Method Code"; Rec."Shipment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Method Code.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Time"; Rec."Shipping Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Time.';
                }
                field("Late Order Shipping"; Rec."Late Order Shipping")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Late Order Shipping.';
                }
                field("Package Tracking No."; Rec."Package Tracking No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package Tracking No.';
                }
                field("<Shipment Date_>"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Importance = Promoted;
                }
                field("Shipping Advice"; Rec."Shipping Advice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Advice.';
                }
            }
            group(Payment)
            {
                Caption = 'Payment';
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Terms Code.';
                }
                field("<Document Date_>"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Due Date.';
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';

                    trigger OnAssistEdit()
                    begin
                        ChangeExchangeRate_GP.SetParameter(Rec."Currency Code", Rec."Currency Factor", Rec."Posting Date");
                        if ChangeExchangeRate_GP.RunModal() = Action::OK then begin
                            Rec.Validate("Currency Factor", ChangeExchangeRate_GP.GetParameter());
                            CurrPage.Update();
                        end;
                        Clear(ChangeExchangeRate_GP);
                    end;
                }
                field("EU 3-Party Trade"; Rec."EU 3-Party Trade")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EU 3-Party Trade.';
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transaction Type.';
                }
                field("Transaction Specification"; Rec."Transaction Specification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transaction Specification.';
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                }
                field("Exit Point"; Rec."Exit Point")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Exit Point.';
                }
                field("Area"; Rec.Area)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Area.';
                }
            }
            group(Discounts)
            {
                Caption = 'Discounts';
                field("Supplier Condition"; Rec."BET FN Supplier Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Supplier Condition.';
                }
                field("Discount Type"; Rec."BET FN Discount Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Type.';
                }
                field("1. Discount %"; Rec."BET FN Discount 1 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1. Discount %.';
                }
                field("2. Discount %"; Rec."BET FN Discount 2 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2. Discount %.';
                }
                field("3. Discount %"; Rec."BET FN Discount 3 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3. Discount %.';
                }
                field("4. Discount %"; Rec."BET FN Discount 4 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4. Discount %.';
                }
                field("5. Discount %"; Rec."BET FN Discount 5 Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5. Discount %.';
                }
                field("Whole Discount %"; Rec."BET FN Whole Discount Pctg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whole Discount %.';
                    Importance = Promoted;
                }
                field("<Payment Terms Code_>"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Terms Code.';
                }
                field("Valuta Days"; Rec."BET FN Value Date Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("Valuta Date"; Rec."BET FN Value Date Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                }
                field("<Due Date_>"; Rec."Due Date")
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
        exit(Rec.ConfirmDeletion());
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Responsibility Center" := UserMgt_GC.GetSalesFilter();
    end;

    trigger OnOpenPage()
    begin
        if UserMgt_GC.GetSalesFilter() <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetRange("Responsibility Center", UserMgt_GC.GetSalesFilter());
            Rec.FilterGroup(0);
        end;

        Rec.SetRange("Date Filter", 0D, WorkDate() - 1);
    end;

    var
        UserMgt_GC: Codeunit "User Setup Management";
        ChangeExchangeRate_GP: Page "Change Exchange Rate";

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

