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
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }

        addafter("Return Reason Code")
        {
            field("BET FN Return Reason Desc"; Rec."BET FN Return Reason Desc")
            {
                ApplicationArea = All;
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
                    SalesLineFunctions_LC.BETFNCallSalesLineMatrix(Rec, false, true);
                end;
            }
        }

        addafter(ItemTrackingLines)
        {
#pragma warning disable AL0432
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';
            }
#pragma warning restore AL0432
        }
    }
}
