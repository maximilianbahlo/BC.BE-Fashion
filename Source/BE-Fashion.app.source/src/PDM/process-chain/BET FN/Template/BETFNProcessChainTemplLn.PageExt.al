namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Template;

pageextension 5079301 "BET FN Process Chain Templ Ln" extends "Process Chain Templ Ln"
{
    layout
    {
        addafter(Duration)
        {
            field("BET FN Sample Type"; Rec."BET FN Sample Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
