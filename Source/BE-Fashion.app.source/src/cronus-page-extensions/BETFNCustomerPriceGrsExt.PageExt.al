/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407700 "BET FN Customer Price Grs Ext" extends "Customer Price Groups"
{
    layout
    {
        addafter(Description)
        {
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Currency Code.';
            }
        }
    }
}
