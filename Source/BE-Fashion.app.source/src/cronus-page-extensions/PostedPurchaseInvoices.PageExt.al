pageextension 5407744 "Posted Purchase Invoices Ext" extends "Posted Purchase Invoices"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
            }
        }
    }
}
