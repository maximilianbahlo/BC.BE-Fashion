/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079391 "Purchase Invoice Ext" extends "Purchase Invoice"
{
    layout
    {
        addafter("Responsibility Center")
        {
            field("Freight Charge"; "Freight Charge")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Freight Charge.';
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Freight Charge Code"; "Freight Charge Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Freight Charge Code.';
            }
            field("Check Total (Document)"; "Check Total (Document)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the total amount of the invoice including VAT.';
                Caption = 'Invoice Amount incl. VAT (Document)';
                Style = Strong;
                StyleExpr = TRUE;
            }
            field("Invoice Amount Difference"; "Invoice Amount Difference")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the difference of the invoice amount.';
                Editable = false;
            }
        }

        addafter("Job Queue Status")
        {
            field("Released User"; "Released User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the user that has released the document.';
                Editable = false;
            }
            field("Released Date"; "Released Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Release Date.';
                Editable = false;
            }
            field("Released Time"; "Released Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Release Time.';
                Editable = false;
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
            field("Valuta Days"; "Valuta Days")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Valuta Days.';
            }
            field("Valuta Date"; "Valuta Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Valuta Date.';
            }
        }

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

        addfirst(Control88)
        {
            field("Pay-to Vendor No."; "Pay-to Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Pay-to Vendor No.';
                Importance = Promoted;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
        }

        addafter(ApprovalFactBox)
        {
            part(Control5079202; "Item Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "No." = FIELD("No.");
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "No." = FIELD("No.");
            }
            part(Control1906354007; "Approval FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "Table ID" = CONST(38),
                              "Document Type" = FIELD("Document Type"),
                              "Document No." = FIELD("No.");
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(DocAttach)
        {
            action("Consignment &Invoice Entries")
            {
                ApplicationArea = All;
                Caption = 'Consignment &Invoice Entries';
                Tooltip = 'Consignment Invoice Entries';
                Image = EntriesList;
                RunObject = Page "Consignment Invoice Entry";
                RunPageLink = "Document Type" = FIELD("Document Type"),
                                  "Document No." = FIELD("No.");
                RunPageView = SORTING("Document Type", "Document No.", "Document Line No.", "Line No.");
            }
        }

        addafter(GetRecurringPurchaseLines)
        {
            action(CalcOverheadRate)
            {
                ApplicationArea = All;
                Caption = 'Calculate Overhead Rate';
                Tooltip = 'Calculate Overhead Rate';
                Image = CalculateCost;

                trigger OnAction()
                var
                    PurchaseComponentMgt_LC: Codeunit "Purchase Component Mgt.";
                begin

                    // beterna MTH 25.07.18... KBS
                    Clear(PurchaseComponentMgt_LC);
                    PurchaseComponentMgt_LC.UpdatePurchHeaderComponentCost(Rec, false);
                    // ...beterna MTH 25.07.18
                end;
            }
            separator(Action133)
            {
            }
            action("Get St&d. Vend. Purchase Codes")
            {
                ApplicationArea = All;
                Caption = 'Get St&d. Vend. Purchase Codes';
                Tooltip = 'Get St&d. Vend. Purchase Codes';
                Ellipsis = true;
                Image = VendorCode;

                trigger OnAction()
                var
                    StdVendPurchCode_LT: Record "Standard Vendor Purchase Code";
                begin
                    StdVendPurchCode_LT.InsertPurchLines(Rec);
                end;
            }
            action("Get Receipts")
            {
                ApplicationArea = All;
                Caption = 'Get Receipts';
                Tooltip = 'Get Receipts';
                Image = GetOrder;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PurchaseHeaderFunctions_LC: Codeunit "Purchase Header Functions";
                begin
                    PurchaseHeaderFunctions_LC.GetReceiptHeaders_FN(Rec);
                    CurrPage.Update(false);
                end;
            }
            action("&Get Receipt Lines")
            {
                ApplicationArea = All;
                Caption = '&Get Receipt Lines';
                Tooltip = '&Get Receipt Lines';
                Ellipsis = true;
                Image = GetLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CurrPage.PurchLines.Page.GetReceipt();
                end;
            }
            action("Get OUT SLSRPT Entries")
            {
                ApplicationArea = All;
                Caption = 'Get OUT SLSRPT Entries';
                Tooltip = 'Get OUT SLSRPT Entries';
                Image = GetEntries;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
                begin
                    // BEDAV CZ 26.04.16
                    Clear(ConsignmentMgt_LC);
                    ConsignmentMgt_LC.StartCalcSlsrptEntries(Rec);
                end;
            }
        }
    }
}
