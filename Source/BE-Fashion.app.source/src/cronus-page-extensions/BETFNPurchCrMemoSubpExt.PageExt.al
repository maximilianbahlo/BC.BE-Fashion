/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407884 "BET FN Purch Cr Memo Subp Ext" extends "Purch. Cr. Memo Subform"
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

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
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
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(GetReturnShipmentLines)
        {
            action("BET FN Matri&x Input")
            {
                ApplicationArea = All;
                Caption = 'Matrix Input';
                ToolTip = 'Open the purchase line matrix.';
                Image = CalculateLines;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
                begin
                    BETFNPurchLnMatrixMgt.MatrixOpenPrefacing(Rec);
                end;
            }
        }

        addafter("Item &Tracking Lines")
        {
            action("BET FN DocCommissionLines")
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = page "BET FN Document Commission Lns";
                RunPageLink = Type = const(Purchase),
                                  "Document Type" = field("Document Type"),
                                  "Document No." = field("Document No."),
                                  "Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }
}
