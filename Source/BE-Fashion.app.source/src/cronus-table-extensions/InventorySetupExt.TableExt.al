/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407856 "Inventory Setup Ext" extends "Inventory Setup"
{
    fields
    {
        field(5079200; "Logo Position on Documents"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Logo Position on Documents';
            Description = 'FN';
            OptionCaption = 'No Logo,Left,Center,Right';
            OptionMembers = "No Logo",Left,Center,Right;
        }
    }

}
