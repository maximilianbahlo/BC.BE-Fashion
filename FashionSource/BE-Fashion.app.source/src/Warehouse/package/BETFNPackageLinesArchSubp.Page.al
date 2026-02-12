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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Shipment No."; Rec."Shipment No.")
                {
                }
                field("Shipment Line No."; Rec."Shipment Line No.")
                {
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTIN Code. Switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field("Sequence Size"; Rec."Sequence Size")
                {
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Manual Packageline"; Rec."Manual Packageline")
                {
                }
            }
        }
    }

    actions
    {
    }
}

