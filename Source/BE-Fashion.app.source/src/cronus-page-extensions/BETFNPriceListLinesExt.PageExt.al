/// <summary>
/// [cronus-page-extensions]
/// Modules: [price-calculation]
/// </summary>
pageextension 5079259 "BET FN Price List Lines Ext" extends "Price List Lines"
{
    layout
    {
        addafter("Variant Code")
        {
            field("Colour Code"; Rec."BET FN Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Code.';
            }
            field("Colour Desription"; Rec."BET FN Colour Description")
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
        }

        modify("Unit of Measure Code")
        {
            Visible = false;
        }

        modify("Minimum Quantity")
        {
            Visible = false;
        }

        addafter("Unit Price")
        {
            field("Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Suggested Retail Price.';
            }
        }

        addlast("Control1")
        {
            field("Price List Code"; Rec."BET FN Price List Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Price List Code.';
                Editable = false;
            }
        }
    }
}
