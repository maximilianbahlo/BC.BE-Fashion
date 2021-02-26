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
            group(Fashion)
            {
                Caption = 'Fashion';
                Description = 'FN';
                field("Create Cr. Memo"; Rec."BET FN Create Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Credit Memo is created.';
                }
            }
        }
    }
}
