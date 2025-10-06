namespace BEFashion.app.source.BEFashion.app.source;

using BeTerna.PDM.ProcessChain.Task;

pageextension 5079300 "BET FN Process Chain Tasks" extends "Process Chain Tasks"
{
    layout
    {
        addafter("Receiver Type")
        {
            field("BET FN Sample Type"; Rec."BET FN Sample Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
