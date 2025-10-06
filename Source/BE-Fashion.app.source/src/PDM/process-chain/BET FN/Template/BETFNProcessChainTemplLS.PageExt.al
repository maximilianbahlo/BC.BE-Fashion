namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Template;

pageextension 5079302 "BET FN Process Chain Templ LS" extends "Process Chain Templ Ln Sub"
{
    layout
    {
        addafter("Update Due Date Direction")
        {
            field("BET FN Sample Type"; Rec."BET FN Sample Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
