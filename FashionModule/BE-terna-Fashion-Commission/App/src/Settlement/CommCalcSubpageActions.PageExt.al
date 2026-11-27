namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Adds the source document navigation to the Commission Calculation subpage.
/// </summary>
pageextension 5595075 CommCalcSubpageActions extends CommissionCalculationSubpage
{
    actions
    {
        addfirst(Processing)
        {
            action("Open Source Document")
            {
                ApplicationArea = All;
                Caption = 'Open Source Document';
                ToolTip = 'Open the source document for the selected commission calculation line.';
                Image = SourceDocLine;

                trigger OnAction()
                var
                    CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
                begin
                    CommDocumentMgrResolver.GetDocumentMgrForCalculationLine(Rec).OpenSourceDoc(Rec);
                end;
            }
        }
    }
}
