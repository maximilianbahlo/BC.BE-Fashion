namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using Microsoft.Sales.Setup;

pageextension 5079332 "Sales & Receivables Setup" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast(General)
        {
            field("BET FN Get Shpt L. Only Headers"; Rec."BET FN Get Shpt L. Only Header")
            {
                ApplicationArea = All;
            }
        }
    }
}
