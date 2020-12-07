/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232568 "BET FN Package Lines Arch Subp"
{
    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Package Line Archive";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment No."; "Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment No.';
                }
                field("Shipment Line No."; "Shipment Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Line No.';
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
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
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Sequence Size"; "Sequence Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence Size.';
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Manual Packageline"; "Manual Packageline")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Packageline.';
                }
            }
        }
    }

    actions
    {
    }
}

