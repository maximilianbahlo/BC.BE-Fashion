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
            field("BET FN Prices Including VAT"; Rec."Prices Including VAT")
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
            field("BET FN Order Quantity"; Rec."BET FN Order Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Quantity.';
            }
            field("BET FN Amount Including VAT"; Rec."Amount Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount Including VAT.';
                BlankZero = true;
            }
            field("BET FN Outstanding Order Qty"; Rec."BET FN Outstanding Order Qty")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Order Quantity.';
            }
            field("BET FN Net Outstanding Ord Amt"; Rec."BET FN Net Outstanding Ord Amt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Net Outstanding Order Amount.';
                BlankZero = true;
            }
        }
    }
}
