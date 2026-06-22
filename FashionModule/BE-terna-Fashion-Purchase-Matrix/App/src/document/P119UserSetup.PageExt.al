namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using System.Security.User;

pageextension 5618867 "P119 User Setup" extends "User Setup"
{

    layout
    {
        addlast(Control1)
        {

            field("BET FN Allow Mtx. Recording"; Rec."BET FN Allow Mtx. Recording")
            {
                ApplicationArea = All;
            }

            field("BET FN Mtx. Recording Type"; Rec."BET FN Mtx. Recording Type")
            {
                ApplicationArea = All;
            }

            field("BET FN Max. Mtx. Column Count"; Rec."BET FN Max. Mtx. Column Count")
            {
                ApplicationArea = All;
            }
            field("BET FN Rel. Mtx. Lock Allowed"; Rec."BET FN Rel. Mtx. Lock Allowed")
            {
                ApplicationArea = All;
            }
        }
    }

}