/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079202 "BET FN Sales Prices Ext" extends "Sales Prices"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour Code"; Rec."BET FN Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Code.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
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
            field("BET FN Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Suggested Retail Price.';
            }
        }

        // addafter("Ending Date")
        // {
        //     field("BET FN Price List Code"; Rec."BET FN Price List Code")
        //     {
        //         ApplicationArea = All;
        //         Tooltip = 'Specifies the Price List Code.';
        //         Editable = false;
        //     }
        // }
    }
}
