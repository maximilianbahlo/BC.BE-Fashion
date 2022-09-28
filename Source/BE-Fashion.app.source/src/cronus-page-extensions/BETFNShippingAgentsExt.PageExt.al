/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079213 "BET FN Shipping Agents Ext" extends "Shipping Agents"
{
    layout
    {
        addafter("Account No.")
        {
            field("BET FN Resource No"; Rec."BET FN Resource No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Resource No.';
            }
            field("BET FN Interface Type"; Rec."BET FN Interface Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Interface Type.';
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal';
                ObsoleteTag = '20.2';
            }
        }
    }
}
