/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407896 "BET FN Sales Cr Memo Subp Ext" extends "Sales Cr. Memo Subform"
{
    layout
    {
        addafter("Variant Code")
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
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
            }
        }

        addafter("Return Reason Code")
        {
            field("BET FN Return Reason Desc"; Rec."BET FN Return Reason Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Return Reason Description.';
            }
        }
    }

    actions
    {
        addlast("F&unctions")
        {
            action("BET FN Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                ToolTip = 'Matrix Input';
                Image = CalculateLines;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    SalesLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
        }

        addafter(ItemTrackingLines)
        {
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = page "BET FN Document Commission Lns";
                RunPageLink = Type = const(Sale),
                                  "Document Type" = field("Document Type"),
                                  "Document No." = field("Document No."),
                                  "Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }
}
