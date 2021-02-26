/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407580 "BET FN WS Daily Sales Prices"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Webshop Daily Sales Prices';
    PageType = List;
    SourceTable = "BET FN WS Daily Sales Price";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Item Variant"; Rec."Item Variant")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant.';
                }
                field("Sales Type"; Rec."Sales Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Type.';
                }
                field("Sales Code"; Rec."Sales Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Calculate Date"; Rec."Calculate Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculate Date.';
                }
                field("Current Unit Price"; Rec."Current Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Unit Price.';
                }
                field("Old Unit Price"; Rec."Old Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Unit Price.';
                }
                field("Current Label Price"; Rec."Current Label Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Label Price.';
                }
                field("Old Label Price"; Rec."Old Label Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Label Price.';
                }
                field(Currency; Rec.Currency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Price Includes VAT"; Rec."Price Includes VAT")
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

