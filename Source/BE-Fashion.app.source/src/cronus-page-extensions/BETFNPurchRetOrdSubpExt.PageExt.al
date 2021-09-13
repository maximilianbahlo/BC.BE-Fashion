/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407883 "BET FN Purch Ret Ord Subp Ext" extends "Purchase Return Order Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN Code.';
                Visible = false;
            }
        }
    }

    actions
    {
        addafter("Order &Tracking")
        {
            action("BET FN Matrix Input")
            {
                ApplicationArea = All;
                Caption = 'Matri&x Input';
                Tooltip = 'Open the purchase line matrix.';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
                begin
                    BETFNPurchLnMatrixMgt.MatrixOpenPrefacing(Rec);
                end;
            }
        }
    }
}
