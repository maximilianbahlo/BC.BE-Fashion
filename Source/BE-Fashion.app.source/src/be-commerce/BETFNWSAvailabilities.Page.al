/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407605 "BET FN WS Availabilities"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Administration;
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
                field("Location Group"; "Location Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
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
                field("Calculate Time"; "Calculate Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculate Time.';
                }
                field("Old Quantity"; "Old Quantity")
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

