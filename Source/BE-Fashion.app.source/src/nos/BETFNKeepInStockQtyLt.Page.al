/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079366 "BET FN Keep In Stock Qty Lt"
{
    // Fashion NOS

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Keep in Stock Quantity List';
    DataCaptionFields = "Item No.";
    DeleteAllowed = true;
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
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Starting Date"; "Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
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
                field("Colour Desription"; "Colour Desription")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Keep in Stock Quantity"; "Keep in Stock Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Keep in Stock Quantity.';
                }
            }
        }
    }

    actions
    {
    }
}

