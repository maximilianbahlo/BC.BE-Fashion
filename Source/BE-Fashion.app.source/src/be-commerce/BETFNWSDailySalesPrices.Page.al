/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407580 "BET FN WS Daily Sales Prices"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Webshop Daily Sales Prices';
    PageType = List;
    SourceTable = "BET FN WS Daily Sales Price";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Item Variant"; "Item Variant")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant.';
                }
                field("Sales Type"; "Sales Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Type.';
                }
                field("Sales Code"; "Sales Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Code.';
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
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Calculate Date"; "Calculate Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculate Date.';
                }
                field("Current Unit Price"; "Current Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Unit Price.';
                }
                field("Old Unit Price"; "Old Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Unit Price.';
                }
                field("Current Label Price"; "Current Label Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Label Price.';
                }
                field("Old Label Price"; "Old Label Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Label Price.';
                }
                field(Currency; Currency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Price Includes VAT"; "Price Includes VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the price includes VAT.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

