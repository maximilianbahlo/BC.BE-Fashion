namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using Microsoft.Sales.Setup;

pageextension 5079332 "Sales & Receivables Setup" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast(Archiving)
        {
            field("BET FN Keep Latest Archive"; Rec."BET FN Keep Latest Archive")
            {
                ApplicationArea = All;
            }
        }
        addlast(General)
        {
            field("BET FN Get Shpt L. Only Headers"; Rec."BET FN Get Shpt L. Only Header")
            {
                ApplicationArea = All;
            }
        }
    }
}
