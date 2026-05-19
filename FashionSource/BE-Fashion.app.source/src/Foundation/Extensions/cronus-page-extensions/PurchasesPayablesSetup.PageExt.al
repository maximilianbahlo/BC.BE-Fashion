namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using Microsoft.Purchases.Setup;

pageextension 5079331 "Purchases & Payables Setup" extends "Purchases & Payables Setup"
{
    layout
    {
        addlast(General)
        {
            field("BET FN Get Rcpt L. Only Headers"; Rec."BET FN Get Rcpt L. Only Header")
            {
                ApplicationArea = All;
            }
        }
    }
}
