pageextension 5079301 "BET FN Process Chain Templ Ln" extends "Process Chain Templ Ln"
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
