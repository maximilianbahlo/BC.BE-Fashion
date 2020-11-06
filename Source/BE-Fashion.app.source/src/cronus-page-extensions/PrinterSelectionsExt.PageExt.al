/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407866 "Printer Selections Ext" extends "Printer Selections"
{
    layout
    {
        addafter("Printer Name")
        {
            field("Printer Path"; "Printer Path")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Printer Path.';
            }
        }
    }
}
