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
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Return Reason Code")
        {
            field("Return Reason Description"; Rec."BET FN Return Reason Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Return Reason Description.';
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
                Tooltip = 'Matrix Input';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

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
                Tooltip = 'Commission Lines';
                Image = LineDiscount;
                RunObject = Page "BET FN Document Commission Lns";
                RunPageLink = Type = CONST(Sale),
                                  "Document Type" = FIELD("Document Type"),
                                  "Document No." = FIELD("Document No."),
                                  "Document Line No." = FIELD("Line No.");
                RunPageMode = View;
            }
        }
    }
}
