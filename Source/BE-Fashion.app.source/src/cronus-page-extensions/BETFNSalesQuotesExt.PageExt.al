/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079205 "BET FN Sales Quotes Ext" extends "Sales Quotes"
{
    layout
    {
        addafter("No.")
        {
            field("Prices Including VAT"; "Prices Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the prices include VAT.';
            }
        }

        modify(Amount)
        {
            BlankZero = true;
        }

        addafter("Opportunity No.")
        {
            field("Order Quantity"; "BET FN Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Quantity.';
            }
            field("Amount Including VAT"; "Amount Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount Including VAT.';
                BlankZero = true;
            }
            field("Outstanding Order Quantity"; "BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Order Quantity.';
            }
            field("Net Outstanding Order Amount"; "BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
        }
    }
}
