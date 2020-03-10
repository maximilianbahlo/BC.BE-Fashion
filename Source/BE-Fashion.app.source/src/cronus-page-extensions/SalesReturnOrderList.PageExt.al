pageextension 5079208 "Sales Return Order List Ext" extends "Sales Return Order List"
{
    layout
    {
        addafter("Job Queue Status")
        {
            field("Prices Including VAT"; "Prices Including VAT")
            {
            }
            field("Order Quantity"; "Order Quantity")
            {
            }
            field("Outstanding Order Quantity"; "Outstanding Order Quantity")
            {
            }
            field("Net Outstanding Order Amount"; "Net Outstanding Order Amount")
            {
                BlankZero = true;
            }
            field("Shipment Method Code"; "Shipment Method Code")
            {
            }
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Payment Method Description"; "Payment Method Description")
            {
            }

            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
            field("Last Tracking ID"; "Last Tracking ID")
            {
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
                action("Create Shipping Label")
                {
                    Caption = 'Create Shipping Label';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalMgt_LC: Codeunit "Ship. Ag. Label Mgt.";
                    begin
                        SalMgt_LC.CreateShipment_SalesHeader(Rec, true);
                    end;
                }
            }
        }

        moveafter("Create Shipping Label"; "Delete Invoiced Orders")
    }
}
