/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407743 "Posted Purchase Invoice Ext" extends "Posted Purchase Invoice"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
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
                ApplicationArea = All;
                Caption = '&Consignment Invoice Entries';
                Tooltip = 'Consignment Invoice Entries';
                Image = Invoice;
                RunObject = Page "Consignment Invoice Entry";
                RunPageLink = "Document Type" = CONST(Invoice),
                                  "Document No." = FIELD("Pre-Assigned No.");
                RunPageView = SORTING("Document Type", "Document No.", "Document Line No.", "Line No.");
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                Tooltip = 'Purchase Orders';
                Image = PurchaseInvoice;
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
                ApplicationArea = All;
                Caption = 'A&rchived Purchase Orders';
                Tooltip = 'Archived Purchase Orders';
                Image = Archive;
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
