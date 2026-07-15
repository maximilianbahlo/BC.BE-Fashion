pageextension 5079272 "BET FN Unit Of Measure Ext" extends "Units of Measure"
{
    layout
    {
        addafter("International Standard Code")
        {
            field("BET FN EDI Unit of Meas Code"; Rec."BET FN EDI Unit Of Meas Code")
            {
                ApplicationArea = All;
            }
            field("BET FN No. of Translations"; Rec."BET FN No. of Translations")
            {
                ApplicationArea = All;
                DrillDownPageId = "Unit of Measure Translation";
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}