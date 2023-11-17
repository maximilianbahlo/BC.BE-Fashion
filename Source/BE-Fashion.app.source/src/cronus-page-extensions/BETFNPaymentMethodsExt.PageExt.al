/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407718 "BET FN Payment Methods Ext" extends "Payment Methods"
{
    layout
    {
        addafter("Bal. Account No.")
        {
            field("BET FN Is COD"; Rec."BET FN Is COD")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the payment methos is cash on delivery (COD).';
            }
            field("BET FN COD Bank Account"; Rec."BET FN COD Bank Account")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bank Account for cash on delivery.';
            }
        }
    }
}
