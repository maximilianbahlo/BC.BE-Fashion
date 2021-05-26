/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407866 "BET FN Printer Selections Ext" extends "Printer Selections"
{
    layout
    {
        addafter("Printer Name")
        {
            field("BET FN Printer Path"; Rec."BET FN Printer Path")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Printer Path.';
            }
        }
    }
}
