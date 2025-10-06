namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Document;

pageextension 5079299 "BET FN Process Chain Ln List" extends "Process Chain Ln List"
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
