/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232553 "BET FN Package Line List"
{
    AccessByPermission = tabledata "BET FN Package Header" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Package Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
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
                }
                field("Sequence Size"; Rec."Sequence Size")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                }
                field("Source Document"; Rec."Source Document")
                {
                }
                field("Create from User"; Rec."Create from User")
                {
                    Visible = false;
                }
                field("Create at Date"; Rec."Create at Date")
                {
                    Visible = false;
                }
                field("Create at Time"; Rec."Create at Time")
                {
                    Visible = false;
                }
                field("Identification Nos Type"; Rec."Identification Nos Type")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Identification Nos Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Identification Nos Type Enum"; Rec."Identification Nos Type Enum")
                {
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Visible = false;
                }
                field("Reference No."; Rec."Reference No.")
                {
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

