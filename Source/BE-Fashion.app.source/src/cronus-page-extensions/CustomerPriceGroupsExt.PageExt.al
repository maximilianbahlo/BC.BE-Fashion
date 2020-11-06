/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407700 "Customer Price Groups Ext" extends "Customer Price Groups"
{
    layout
    {
        addafter(Description)
        {
            field("Currency Code"; "Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
        }
    }
}
