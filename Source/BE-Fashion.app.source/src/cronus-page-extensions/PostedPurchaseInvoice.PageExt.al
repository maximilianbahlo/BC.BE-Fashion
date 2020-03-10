pageextension 5407743 "Posted Purchase Invoice Ext" extends "Posted Purchase Invoice"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
        }
    }

    actions
    {
        addlast("&Invoice")
        {
            separator(Action5079200)
            {
            }
            action("&Consignment Invoice Entries")
            {
                Caption = '&Consignment Invoice Entries';
                RunObject = Page "Consignment Invoice Entry";
                RunPageLink = "Document Type" = CONST(Invoice),
                                  "Document No." = FIELD("Pre-Assigned No.");
                RunPageView = SORTING("Document Type", "Document No.", "Document Line No.", "Line No.");
            }
            action("Purchase Orders")
            {
                Caption = 'Purchase Orders';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
                begin
                    AvailabilityCalcMgt_LC.ShowPurchOrdersFromInvoice("No.");
                end;
            }
            action("A&rchived Purchase Orders")
            {
                Caption = 'A&rchived Purchase Orders';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
                begin
                    AvailabilityCalcMgt_LC.ShowArchPurchOrdersFromInvoice("No.");
                end;
            }
        }
    }
}
