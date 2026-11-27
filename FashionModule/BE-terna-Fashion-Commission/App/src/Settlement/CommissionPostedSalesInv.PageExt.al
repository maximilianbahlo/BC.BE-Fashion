namespace BeTerna.Fashion.Commission.Settlement;

using Microsoft.Sales.History;
using BeTerna.Fashion.Commission;

/// <summary>
/// Extends Posted Sales Invoice with Commission block/unblock actions.
/// </summary>
pageextension 5595123 CommissionPostedSalesInv extends "Posted Sales Invoice"
{
    actions
    {
        addafter(CreateCreditMemo)
        {
            action(BETFNNoCommission)
            {
                ApplicationArea = All;
                Caption = 'No Commission';
                ToolTip = 'Block commission for this invoice. Commission entries will not be created for this document.';
                Image = Cancel;

                trigger OnAction()
                var
                    CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                    PostedDocumentHeader: RecordRef;
                begin
                    PostedDocumentHeader.GetTable(Rec);
                    CommDocumentMgrResolver.GetSalesDocumentMgr().SetDocumentCommissionBlocked(PostedDocumentHeader, true);
                    CurrPage.Update(false);
                end;
            }
            action(BETFNCommissionAllowed)
            {
                ApplicationArea = All;
                Caption = 'Commission allowed';
                ToolTip = 'Unblock commission for this invoice. Commission entries will be created for this document.';
                Image = Approve;

                trigger OnAction()
                var
                    CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                    PostedDocumentHeader: RecordRef;
                begin
                    PostedDocumentHeader.GetTable(Rec);
                    CommDocumentMgrResolver.GetSalesDocumentMgr().SetDocumentCommissionBlocked(PostedDocumentHeader, false);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
