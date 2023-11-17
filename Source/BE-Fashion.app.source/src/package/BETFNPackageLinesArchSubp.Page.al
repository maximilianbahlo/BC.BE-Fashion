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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment No."; Rec."Shipment No.")
                {
                    ToolTip = 'Specifies the Shipment No.';
                }
                field("Shipment Line No."; Rec."Shipment Line No.")
                {
                    ToolTip = 'Specifies the Shipment Line No.';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Visible = false;
                }
                field("Sequence Size"; Rec."Sequence Size")
                {
                    ToolTip = 'Specifies the Sequence Size.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Manual Packageline"; Rec."Manual Packageline")
                {
                    ToolTip = 'Specifies the Manual Packageline.';
                }
            }
        }
    }

    actions
    {
    }
}

