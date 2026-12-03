namespace BeTerna.Fashion.Foundation.Extensions.CronusPageExtensions;

using Microsoft.Purchases.Setup;

pageextension 5079331 "Purchases & Payables Setup" extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Check Doc. Total Amounts")
        {
            field("BET FN Doc. Total Check Scope"; Rec."BET FN Doc. Total Check Scope")
            {
                ApplicationArea = All;
                Enabled = Rec."Check Doc. Total Amounts";
            }
        }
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
            group("BET FN Document Difference")
            {
                Caption = 'Purchase Document Difference';

                group("BET FN Auto Difference")
                {
                    Caption = 'Automatic on Release';

                    field("BET FN Auto Diff. Thresh. Type"; Rec."BET FN Auto Diff. Thresh. Type")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Auto Diff. Threshold"; Rec."BET FN Auto Diff. Threshold")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Auto Diff. GL Acc."; Rec."BET FN Auto Diff. GL Acc.")
                    {
                        ApplicationArea = All;
                    }
                }
                group("BET FN Counter Difference")
                {
                    Caption = 'Manual with Counter Document';

                    field("BET FN Counter Diff. GL Acc."; Rec."BET FN Counter Diff. GL Acc.")
                    {
                        ApplicationArea = All;
                    }
                    field("BET FN Post Cntr. Cr. Memo"; Rec."BET FN Post Cntr. Cr. Memo")
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }
    }
}
