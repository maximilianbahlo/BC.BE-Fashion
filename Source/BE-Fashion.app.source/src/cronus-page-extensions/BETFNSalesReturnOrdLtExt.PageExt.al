/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079208 "BET FN Sales Return Ord Lt Ext" extends "Sales Return Order List"
{
    layout
    {
        addafter("Job Queue Status")
        {
            field("Prices Including VAT"; "Prices Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the prices include VAT.';
            }
            field("Order Quantity"; "BET FN Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Quantity.';
            }
            field("Outstanding Order Quantity"; "BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Order Quantity.';
            }
            field("Net Outstanding Order Amount"; "BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
            field("Shipment Method Code"; "Shipment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Code.';
            }
            field("Shipment Method Description"; "BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Payment Method Description"; "BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }

            field("Payment Terms Description"; "BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
            field("Last Tracking ID"; "BET FN Last Tracking ID")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Last Tracking ID.';
                Editable = false;
            }
        }

        modify(Amount)
        {
            Visible = false;
        }

        modify("Amount Including VAT")
        {
            Visible = false;
        }
    }

    actions
    {
        addafter("F&unctions")
        {
            group(Print)
            {
                Caption = 'Print';
                action("BET FN Create Shipping Label")
                {
                    ApplicationArea = All;
                    Caption = 'Create Shipping Label';
                    Tooltip = 'Create Shipping Label';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "BET FN Shpg Agt Lbl Mgt";
                    begin
                        SalMgt_LC.CreateShipment_SalesHeader(Rec, true);
                    end;
                }
            }
        }

        moveafter("BET FN Create Shipping Label"; "Delete Invoiced Orders")
    }
}
