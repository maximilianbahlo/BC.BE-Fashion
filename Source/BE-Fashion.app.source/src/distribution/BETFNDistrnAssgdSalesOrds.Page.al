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
    SourceTableView = where("Document Type" = filter(Order));
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Order Type (fix)"; Rec."BET FN Order Type Fix")
                {
                    ToolTip = 'Specifies the Order Type (fix).';
                    Caption = 'Order Type/Block Order';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
                    ObsoleteTag = '22.4';
                }
                field("Block Order"; Rec."BET FN Block Order")
                {
                    ToolTip = 'Specifies if Order is blocked.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        SelltoCustomerNoOnAfterValidat();
                    end;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the Sell-to Customer Name.';
                }
                field("Sell-to Address"; Rec."Sell-to Address")
                {
                    ToolTip = 'Specifies the Sell-to Address.';
                }
                field("Sell-to Address 2"; Rec."Sell-to Address 2")
                {
                    ToolTip = 'Specifies the Sell-to Address 2.';
                    Importance = Additional;
                }
                field("Sell-to Post Code"; Rec."Sell-to Post Code")
                {
                    ToolTip = 'Specifies the Sell-to Post Code.';
                }
                field("Sell-to City"; Rec."Sell-to City")
                {
                    ToolTip = 'Specifies the Sell-to City.';
                }
                field("Agent No."; Rec."BET FN Agent No")
                {
                    ToolTip = 'Specifies the Agent No.';
                    Importance = Additional;
                }
                field("Business Type"; Rec."BET FN Business Type")
                {
                    ToolTip = 'Specifies the Business Type.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field("Requested Delivery Date"; Rec."Requested Delivery Date")
                {
                    ToolTip = 'Specifies the Requested Delivery Date.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ToolTip = 'Specifies the External Document No.';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the Salesperson Code.';
                }
                field("Customer Price Group"; Rec."Customer Price Group")
                {
                    ToolTip = 'Specifies the Customer Price Group.';
                    Importance = Additional;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ToolTip = 'Specifies the Responsibility Center.';
                    Importance = Additional;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    Importance = Promoted;
                }
            }
            part(SalesHeader; "BET FN Distrn Assgd Sales Subp")
            {
                SubPageLink = "BET FN Attached To Blk Ord No" = field("No.");
            }
            group(Invoicing)
            {
                Caption = 'Invoicing';
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        BilltoCustomerNoOnAfterValidat();
                    end;
                }
                field("Bill-to Contact No."; Rec."Bill-to Contact No.")
                {
                    ToolTip = 'Specifies the Bill-to Contact No.';
                }
                field("Bill-to Name"; Rec."Bill-to Name")
                {
                    ToolTip = 'Specifies the Bill-to Name.';
                }
                field("Bill-to Address"; Rec."Bill-to Address")
                {
                    ToolTip = 'Specifies the Bill-to Address.';
                }
                field("Bill-to Address 2"; Rec."Bill-to Address 2")
                {
                    ToolTip = 'Specifies the Bill-to Address 2.';
                }
                field("Bill-to Post Code"; Rec."Bill-to Post Code")
                {
                    ToolTip = 'Specifies the Bill-to Post Code.';
                }
                field("Bill-to City"; Rec."Bill-to City")
                {
                    ToolTip = 'Specifies the Bill-to City.';
                }
                field("Bill-to Contact"; Rec."Bill-to Contact")
                {
                    ToolTip = 'Specifies the Bill-to Contact.';
                }
                field("Customer Type"; Rec."BET FN Customer Type")
                {
                    ToolTip = 'Specifies the Customer Type.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Specifies the Shortcut Dimension 1 Code.';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Specifies the Shortcut Dimension 2 Code.';
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ToolTip = 'Specifies the Payment Method Code.';
                }
                field("Prices Including VAT"; Rec."Prices Including VAT")
                {
                    ToolTip = 'Specifies if the prices include VAT.';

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
                    ToolTip = 'Specifies the Ship-to Code.';
                    Importance = Promoted;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ToolTip = 'Specifies the Ship-to Name.';
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ToolTip = 'Specifies the Ship-to Address.';
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ToolTip = 'Specifies the Ship-to Address 2.';
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ToolTip = 'Specifies the Ship-to Post Code.';
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ToolTip = 'Specifies the Ship-to City.';
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ToolTip = 'Specifies the Ship-to Contact.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Importance = Promoted;
                }
                field("Outbound Whse. Handling Time"; Rec."Outbound Whse. Handling Time")
                {
                    ToolTip = 'Specifies the Outbound Warehouse Handling Time.';
                }
                field("Shipment Method Code"; Rec."Shipment Method Code")
                {
                    ToolTip = 'Specifies the Shipment Method Code.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Time"; Rec."Shipping Time")
                {
                    ToolTip = 'Specifies the Shipping Time.';
                }
                field("Late Order Shipping"; Rec."Late Order Shipping")
                {
                    ToolTip = 'Specifies the Late Order Shipping.';
                }

                field("Package Tracking No."; Rec."Package Tracking No.")
                {
                    ToolTip = 'Specifies the Package Tracking No.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#33097 Pending Removal - Table Field is marked for pending removal';
                    ObsoleteTag = '24.4';
                }
                field("<Shipment Date_>"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                    Importance = Promoted;
                }
                field("Shipping Advice"; Rec."Shipping Advice")
                {
                    ToolTip = 'Specifies the Shipping Advice.';
                }
            }
            group(Payment)
            {
                Caption = 'Payment';
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ToolTip = 'Specifies the Payment Terms Code.';
                }
                field("<Document Date_>"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    ToolTip = 'Specifies the Due Date.';
                }
            }
            group("Foreign Trade")
            {
                Caption = 'Foreign Trade';
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';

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
                    ToolTip = 'Specifies the EU 3-Party Trade.';
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ToolTip = 'Specifies the Transaction Type.';
                }
                field("Transaction Specification"; Rec."Transaction Specification")
                {
                    ToolTip = 'Specifies the Transaction Specification.';
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ToolTip = 'Specifies the Transport Method.';
                }
                field("Exit Point"; Rec."Exit Point")
                {
                    ToolTip = 'Specifies the Exit Point.';
                }
                field("Area"; Rec.Area)
                {
                    ToolTip = 'Specifies the Area.';
                }
            }
            group(Discounts)
            {
                Caption = 'Discounts';
                field("Supplier Condition"; Rec."BET FN Supplier Condition")
                {
                    ToolTip = 'Specifies the Supplier Condition.';
                }
                field("Discount Type"; Rec."BET FN Discount Type")
                {
                    ToolTip = 'Specifies the Discount Type.';
                }
                field("1. Discount %"; Rec."BET FN Discount 1 Pctg")
                {
                    ToolTip = 'Specifies the 1. Discount %.';
                }
                field("2. Discount %"; Rec."BET FN Discount 2 Pctg")
                {
                    ToolTip = 'Specifies the 2. Discount %.';
                }
                field("3. Discount %"; Rec."BET FN Discount 3 Pctg")
                {
                    ToolTip = 'Specifies the 3. Discount %.';
                }
                field("4. Discount %"; Rec."BET FN Discount 4 Pctg")
                {
                    ToolTip = 'Specifies the 4. Discount %.';
                }
                field("5. Discount %"; Rec."BET FN Discount 5 Pctg")
                {
                    ToolTip = 'Specifies the 5. Discount %.';
                }
                field("Whole Discount %"; Rec."BET FN Whole Discount Pctg")
                {
                    ToolTip = 'Specifies the Whole Discount %.';
                    Importance = Promoted;
                }
                field("<Payment Terms Code_>"; Rec."Payment Terms Code")
                {
                    ToolTip = 'Specifies the Payment Terms Code.';
                }
                field("Valuta Days"; Rec."BET FN Value Date Days")
                {
                    ToolTip = 'Specifies the Valuta Days.';
                }
                field("Valuta Date"; Rec."BET FN Value Date Date")
                {
                    ToolTip = 'Specifies the Valuta Date.';
                }
                field("<Due Date_>"; Rec."Due Date")
                {
                    ToolTip = 'Specifies the Due Date.';
                    Importance = Promoted;
                }
            }
        }
        area(FactBoxes)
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

    /// <summary>
    /// UpdateAllowed.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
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

