/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407694 "BET FN Contact List Ext" extends "Contact List"
{
    layout
    {
        addafter("Post Code")
        {
            field(City; City)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the City.';
            }
        }
    }
}
