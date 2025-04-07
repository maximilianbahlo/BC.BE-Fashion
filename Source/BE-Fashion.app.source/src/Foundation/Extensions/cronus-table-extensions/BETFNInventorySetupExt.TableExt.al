/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407856 "BET FN Inventory Setup Ext" extends "Inventory Setup"
{
    fields
    {
        field(5079200; "BET FN Logo Position On Docs"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Logo Position on Documents';
            OptionCaption = 'No Logo,Left,Center,Right';
            OptionMembers = "No Logo",Left,Center,Right;
            ToolTip = 'Specifies the Logo Position on Documents.';
        }
    }

}
