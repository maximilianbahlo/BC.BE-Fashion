namespace BeTerna.Fashion.Sales;

using Microsoft.Sales.Document;

pageextension 5079333 "Sales Line FactBox" extends "Sales Line FactBox"
{
    layout
    {
        addafter("Required Quantity")
        {
            field("BET FN Open Pick.Prop. Lines"; Rec."BET FN Open Pick.Prop. Lines")
            {
                ApplicationArea = All;
                BlankZero = true;
                Editable = false;
            }
        }
    }
}
