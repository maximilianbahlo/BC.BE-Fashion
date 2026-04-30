/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407816 "BET FN Posted Sales Invs Ext" extends "Posted Sales Invoices"
{
    layout
    {
        addafter("Payment Discount %")
        {
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipment Date")
        {
            field("BET FN Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the prices include VAT.';
            }
        }
    }

    actions
    {
        #region Invoice Correction
        addafter(CorrectInvoice)
        {
            action(BETFN_CorrectInvoice)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Correct';
                Image = Undo;
                Scope = Repeater;
                AboutTitle = 'Correct an invoice';
                AboutText = 'If you have to make adjustments to this invoice, you can post a correction or cancel the invoice entirely. In both cases, a credit memo is created to represent the adjustment you make.';
                ToolTip = 'Reverse this posted invoice. A credit memo will be created and matched with the invoice, and the invoice will be canceled. A new invoice will be created with the same details as this invoice, and you can make necessary adjustments on the new invoice before posting it.';
                Visible = not Rec.Cancelled and FNCorrectInvoiceWithoutOrders;

                trigger OnAction()
                begin
                    Codeunit.Run(Codeunit::"CorrectPstdSalesInvYesNoFuncs", Rec);
                end;
            }
        }

        addbefore(CorrectInvoice_Promoted)
        {
            actionref(BETFN_CorrectInvoice_Promoted; BETFN_CorrectInvoice) { }
        }

        modify(CorrectInvoice) { Visible = not Rec.Cancelled and not FNCorrectInvoiceWithoutOrders; }
        #endregion Invoice Correction
    }

    var
        FNCorrectInvoiceWithoutOrders: Boolean;

    trigger OnOpenPage()
    var
        CopyDocumentMgtFuncs: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        FNCorrectInvoiceWithoutOrders := CopyDocumentMgtFuncs.GetFNInvoiceCorrectionWithoutOrders();
    end;
}
