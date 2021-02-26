/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407742 "BET FN Pstd Purch Cr Memos Ext" extends "Posted Purchase Credit Memos"
{
    layout
    {
        addafter("Buy-from Vendor No.")
        {
            field("Vendor Cr. Memo No."; Rec."Vendor Cr. Memo No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Credit Memo No.';
            }
        }

        addlast(Control1)
        {
            field("Payment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Terms Description"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
            field("Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Payment Method Description"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }
    }
}
