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
            field("Is COD"; Rec."BET FN Is COD")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the payment methos is cash on delivery (COD).';
            }
            field("COD Bank Account"; Rec."BET FN COD Bank Account")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bank Account for cash on delivery.';
            }
        }
    }
}
