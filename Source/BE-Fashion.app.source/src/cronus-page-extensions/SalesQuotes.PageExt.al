pageextension 5079205 "Sales Quotes Ext" extends "Sales Quotes"
{
    layout
    {
        addafter("No.")
        {
            field("Prices Including VAT"; "Prices Including VAT")
            {
            }
        }

        modify(Amount)
        {
            BlankZero = true;
        }

        addafter("Opportunity No.")
        {
            field("Order Quantity"; "Order Quantity")
            {
            }
            field("Amount Including VAT"; "Amount Including VAT")
            {
                BlankZero = true;
            }
            field("Outstanding Order Quantity"; "Outstanding Order Quantity")
            {
            }
            field("Net Outstanding Order Amount"; "Net Outstanding Order Amount")
            {
                BlankZero = true;
            }
        }
    }
}
