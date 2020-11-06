/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079213 "Shipping Agents Ext" extends "Shipping Agents"
{
    layout
    {
        addafter("Account No.")
        {
            field("Resource No."; "Resource No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Resource No.';
            }
            field("Interface Type"; "Interface Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Interface Type.';
            }
        }
    }
}
