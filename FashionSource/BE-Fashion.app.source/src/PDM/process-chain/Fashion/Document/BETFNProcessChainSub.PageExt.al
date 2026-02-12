pageextension 5079303 "BET FN Process Chain Sub" extends "Process Chain Sub"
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
