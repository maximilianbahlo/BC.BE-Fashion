/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079202 "Sales Prices Ext" extends "Sales Prices"
{
    layout
    {
        addafter("Variant Code")
        {
            field("Colour Code"; "Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Code.';
            }
            field("Colour Desription"; "Colour Desription")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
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
            field("Suggested Retail Price"; "Suggested Retail Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Suggested Retail Price.';
            }
        }

        addafter("Ending Date")
        {
            field("Price List Code"; "Price List Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Price List Code.';
                Editable = false;
            }
        }
    }
}
