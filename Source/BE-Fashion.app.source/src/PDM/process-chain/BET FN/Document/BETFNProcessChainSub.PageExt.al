namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Document;

pageextension 5079303 "BET FN Process Chain Sub" extends "Process Chain Sub"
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
