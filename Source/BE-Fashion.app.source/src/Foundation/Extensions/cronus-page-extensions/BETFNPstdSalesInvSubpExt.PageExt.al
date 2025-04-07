/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407817 "BET FN Pstd Sales Inv Subp Ext" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
            }
        }

        addafter("Return Reason Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("BET FN No Of Commission Lines"; Rec."BET FN No Of Commission Lines")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(DocumentLineTracking)
        {
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = page "BET FN Posted Doc Comm Lns";
                RunPageLink = Type = const(Sale),
                                  "Posted Document No." = field("Document No."),
                                  "Posted Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }
}
