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
                ToolTip = 'Specifies the Resource No.';
            }
        }
    }
}
