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
            }
        }

        addafter("Line Discount %")
        {
            field("BET FN Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Suggested Retail Price.';
            }
        }

        addafter("Allow Item Charge Assignment")
        {
            field("BET FN Shipment Date"; Rec."Shipment Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Date.';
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
                Caption = 'Matri&x Input';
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
    }
}
