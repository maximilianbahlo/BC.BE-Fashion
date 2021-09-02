/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232551 "BET FN Package Lines Subpage"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Package Line";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment No."; Rec."Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment No.';
                }
                field("Shipment Line No."; Rec."Shipment Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Line No.';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Code.';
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
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field("Sequence Size"; Rec."Sequence Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence Size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Manual Packageline"; Rec."Manual Packageline")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Packageline.';
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

