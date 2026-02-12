pageextension 5079298 "BET FN Process Chain Create Do" extends "Process Chain Creat Doc"
{

    layout
    {

        addafter("Target No.")
        {
            field("BET FN Sample Type"; Rec."BET FN Sample Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
