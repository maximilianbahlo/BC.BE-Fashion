/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407744 "BET FN Posted Purch Invs Ext" extends "Posted Purchase Invoices"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }
    }
}
