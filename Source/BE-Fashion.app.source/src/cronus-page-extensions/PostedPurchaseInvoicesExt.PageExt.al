/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407744 "Posted Purchase Invoices Ext" extends "Posted Purchase Invoices"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }
    }
}
