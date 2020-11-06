/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407706 "Inventory Setup Ext" extends "Inventory Setup"
{
    layout
    {
        addlast(General)
        {
            field("Logo Position on Documents"; "Logo Position on Documents")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Logo Position on Documents.';
            }
        }
    }
}
