/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407743 "BET FN Posted Purchase Inv Ext" extends "Posted Purchase Invoice"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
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
            separator("BET FN Action5079200")
            {
            }
            action("BET FN &Consignment Invoice Entries")
            {
                ApplicationArea = All;
                Caption = '&Consignment Invoice Entries';
                Tooltip = 'Consignment Invoice Entries';
                Image = Invoice;
                RunObject = Page "BET FN Consignment Invoice Ent";
                RunPageLink = "Document Type" = CONST(Invoice),
                                  "Document No." = FIELD("Pre-Assigned No.");
                RunPageView = SORTING("Document Type", "Document No.", "Document Line No.", "Line No.");
            }
            action("BET FN Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                Tooltip = 'Purchase Orders';
                Image = PurchaseInvoice;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    AvailabilityCalcMgt_LC.ShowPurchOrdersFromInvoice(Rec."No.");
                end;
            }
            action("BET FN A&rchived Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'A&rchived Purchase Orders';
                Tooltip = 'Archived Purchase Orders';
                Image = Archive;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    AvailabilityCalcMgt_LC.ShowArchPurchOrdersFromInvoice(Rec."No.");
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Purchase Orders_Promoted"; "BET FN Purchase Orders")
            {
            }
            actionref("BET FN A&rchived Purchase Orders_Promoted"; "BET FN A&rchived Purchase Orders")
            {
            }
        }
    }
}
