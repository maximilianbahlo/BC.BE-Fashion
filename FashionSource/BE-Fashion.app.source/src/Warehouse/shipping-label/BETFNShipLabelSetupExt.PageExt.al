pageextension 5079270 "BET FN Ship Label Setup Ext" extends "BET SAL Shipping Label Setup"
{
    layout
    {
        // Add changes to page layout here
        addafter("Save Label Type")
        {
            field("BET FN Label Att. Type Code"; Rec."BET FN Label Att. Type Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Ret. L. Att. Type Code"; Rec."BET FN Ret. L. Att. Type Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Exp. D. Att. Type Code"; Rec."BET FN Exp. D. Att. Type Code")
            {
                ApplicationArea = All;
            }
        }
    }
}