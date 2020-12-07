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
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }

            field("EAN-Code"; "BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Line Discount %")
        {
            field("Suggested Retail Price"; "BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Suggested Retail Price.';
            }
        }

        addafter("Allow Item Charge Assignment")
        {
            field("Shipment Date"; "Shipment Date")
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
    }
}
