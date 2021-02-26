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
            field("Resource No."; Rec."BET FN Resource No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Resource No.';
            }
            field("Interface Type"; Rec."BET FN Interface Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Interface Type.';
            }
        }
    }
}
