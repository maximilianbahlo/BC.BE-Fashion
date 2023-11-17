/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079206 "BET FN Sales Quote Subpage Ext" extends "Sales Quote Subform"
{
    layout
    {
        addafter(Description)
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
            }
        }

        addafter("Line Discount %")
        {
            field("BET FN Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Suggested Retail Price.';
            }
        }

        addafter("Allow Item Charge Assignment")
        {
            field("BET FN Shipment Date"; Rec."Shipment Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Date.';
            }
        }
    }

    actions
    {
        addafter("Select Nonstoc&k Items")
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
    }
}
