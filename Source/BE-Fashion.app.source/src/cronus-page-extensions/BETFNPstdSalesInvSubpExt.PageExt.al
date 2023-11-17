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
                ToolTip = 'Specifies the No. 2.';
            }
        }

        addafter("Return Reason Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
        }

        addafter("Shortcut Dimension 2 Code")
        {
            field("BET FN No Of Commission Lines"; Rec."BET FN No Of Commission Lines")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of Commission Lines.';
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
