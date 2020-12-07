/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079409 "BET FN Keep In Stock Qties"
{
    // Fashion NOS

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Keep in Stock Quantities';
    PageType = List;
    SourceTable = "BET FN Keep In Stock Qties";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Editable = false;
                }
                field(Lagerortcode; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lagerortcode.';
                }
                field("Starting Date"; "Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                    Editable = false;
                }
                field("Ending Date"; "Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Sollmenge; "Keep in Stock Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Keep in Stock Quantity.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

