/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407605 "BET FN WS Availabilities"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Webshop Availabilities';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN WS Availability";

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
                field("Location Group"; Rec."Location Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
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
                field("Calculate Time"; Rec."Calculate Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculate Time.';
                }
                field("Old Quantity"; Rec."Old Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Quantity.';
                }
            }
        }
    }

    actions
    {
    }
}

