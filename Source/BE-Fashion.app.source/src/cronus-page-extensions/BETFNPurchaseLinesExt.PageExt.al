/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407874 "BET FN Purchase Lines Ext" extends "Purchase Lines"
{
    layout
    {
        addafter("Line Amount")
        {
            field("Amount Including VAT"; Rec."Amount Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount Including VAT.';
            }
        }
    }
}
