/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407706 "BET FN Inventory Setup Ext" extends "Inventory Setup"
{
    layout
    {
        addlast(General)
        {
            field("BET FN Logo Position On Docs"; Rec."BET FN Logo Position On Docs")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Logo Position on Documents.';
            }
        }
    }
}
