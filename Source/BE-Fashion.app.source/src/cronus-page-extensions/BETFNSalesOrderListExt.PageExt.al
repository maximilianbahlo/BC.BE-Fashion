/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407905 "BET FN Sales Order List Ext" extends "Sales Order List"
{
    // SKe 30.08.2021 - #15345 added BETFNGetSelectionFilter().

    layout
    {
        modify("No.")
        {
            Style = Attention;
            StyleExpr = NoAttention_G;
        }

        addafter("No.")
        {
            field("BET FN Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the prices include VAT.';
            }
            field("BET FN Substitute Order"; Rec."BET FN Substitute Order")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the sales order is a Substitute Order.';
            }
            #region [distribution]
            field("BET FN Attached To Blk Ord No"; Rec."BET FN Attached To Blk Ord No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Doument No. of the Block Order where this Sales Order is attached to.';
            }
            #endregion [distribution]
        }

        addafter("Sell-to Customer Name")
        {
            field("BET FN Order Season"; Rec."BET FN Order Season")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Season.';
            }
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Type (variable).';
            }
            field("BET FN Order Date"; Rec."Order Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Date.';
            }
        }

        addafter("Salesperson Code")
        {
            field("BET FN Agent No"; Rec."BET FN Agent No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Agent No.';
            }
        }

        addafter(Status)
        {
            field("BET FN Order Quantity"; Rec."BET FN Order Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Quantity.';
            }
            field("BET FN Outstanding Order Qty"; Rec."BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Outstanding Order Quantity.';
            }
            field("BET FN Net Outstanding Ord Amt"; Rec."BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
            #region [distribution]
            field("BET FN Block Order"; Rec."BET FN Block Order")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the sales order is a Block Order.';
            }
            #endregion [distribution]
        }

        addafter("Due Date")
        {
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
        }

        addafter("Shipping Agent Code")
        {
            field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if Collective Delivery is used.';
            }
        }

        modify("Shipment Date")
        {
            StyleExpr = ShipDateStyle_G;
        }
    }

    actions
    {
        addafter(PostedSalesInvoices)
        {
            action("BET FN PostedSalesInvoices_FN")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Invoices';
                Image = Invoice;
                ToolTip = 'View a list of ongoing sales invoices for the order.';

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    // Fashion BEDAV LT 17.04.15
                    AvailabilityCalcMgt_LC.ShowSalesInvoicesFromOrder(Rec."No.");
                end;
            }
        }

        addlast(Documents)
        {
            action("BET FN Customer Structure List")
            {
                ApplicationArea = All;
                Caption = 'Customer Structure List';
                ToolTip = 'Customer Structure List';
                Image = Hierarchy;
                RunObject = page "BET FN Customer Struct List";
            }
        }
        addlast(Category_Category9)
        {
            actionref("BET FN PostedSalesInvoices_FN_Promoted"; "BET FN PostedSalesInvoices_FN")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
    begin
        NoAttention_G := Rec.Status = Rec.Status::Open;
        ShipDateStyle_G := SalesHeaderFunctions_LC.SetShipDateStyle_FN(Rec);
    end;

    var
        NoAttention_G: Boolean;
        ShipDateStyle_G: Text;

    /// <summary>
    /// BETFNGetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure BETFNGetSelectionFilter(): Text
    var
        SalesHeader: Record "Sales Header";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(SalesHeader);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilterForSalesHeader_FN(SalesHeader));
    end;
}
