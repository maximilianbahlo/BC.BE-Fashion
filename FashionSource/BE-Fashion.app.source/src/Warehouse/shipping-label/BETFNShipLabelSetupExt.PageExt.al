#pragma warning disable AL0432
pageextension 5079270 "BET FN Ship Label Setup Ext" extends "BET SAL Shipping Label Setup"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
    ObsoleteTag = '28.4';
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
#pragma warning restore AL0432
