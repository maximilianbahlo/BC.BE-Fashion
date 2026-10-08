namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using Microsoft.Purchases.Setup;

pageextension 5079331 "Purchases & Payables Setup" extends "Purchases & Payables Setup"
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
            field("BET FN Get Rcpt L. Only Headers"; Rec."BET FN Get Rcpt L. Only Header")
            {
                ApplicationArea = All;
            }
        }
    }
}
