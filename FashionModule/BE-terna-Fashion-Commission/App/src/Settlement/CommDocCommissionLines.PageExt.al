namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Adds the manual commission line action to Document Commission Lines.
/// </summary>
pageextension 5595073 CommDocCommissionLines extends DocumentCommissionLines
{
    actions
    {
        addfirst(Processing)
        {
            action("Manually Create Line")
            {
                ApplicationArea = All;
                Caption = 'Manually Create Line';
                ToolTip = 'Create a manual document commission line from the current context.';
                Image = CreateDocument;

                trigger OnAction()
                var
                    CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                begin
                    CommDocumentMgrResolver.GetDocumentMgrForDocumentCommissionLine(Rec).CreateManualLine(Rec);
                end;
            }
        }
        addfirst(Category_New)
        {
            actionref("Manually Create Line_Promoted"; "Manually Create Line")
            {
            }
        }
    }
}
