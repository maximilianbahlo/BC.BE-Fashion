/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407704 "BET FN GL Account Card Ext" extends "G/L Account Card"
{
    layout
    {
        addlast("Cost Accounting")
        {
            group("BET FN Fashion")
            {
                Caption = 'BE-Fashion';
                Description = 'FN';
                field("BET FN Create Credit Memo"; Rec."BET FN Create Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Credit Memo is created.';
                }
            }
        }
    }
}
