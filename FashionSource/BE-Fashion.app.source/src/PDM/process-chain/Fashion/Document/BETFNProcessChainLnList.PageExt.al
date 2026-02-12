pageextension 5079299 "BET FN Process Chain Ln List" extends "Process Chain Ln List"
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
