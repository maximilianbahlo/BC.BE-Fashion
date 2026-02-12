pageextension 5079302 "BET FN Process Chain Templ LS" extends "Process Chain Templ Ln Sub"
{
    layout
    {
        addlast(General)
        {
            field("BET FN Sample Type"; Rec."BET FN Sample Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
