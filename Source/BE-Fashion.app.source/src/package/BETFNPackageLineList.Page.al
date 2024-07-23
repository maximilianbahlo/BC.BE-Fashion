/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232553 "BET FN Package Line List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Package Lines';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Package Line";

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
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
                }
                field("Sequence Size"; Rec."Sequence Size")
                {
                    ToolTip = 'Specifies the Sequence Size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ToolTip = 'Specifies the Source Line No.';
                }
                field("Source Document"; Rec."Source Document")
                {
                    ToolTip = 'Specifies the Source Document.';
                }
                field("Create from User"; Rec."Create from User")
                {
                    ToolTip = 'Specifies the user that has created the package.';
                    Visible = false;
                }
                field("Create at Date"; Rec."Create at Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Visible = false;
                }
                field("Create at Time"; Rec."Create at Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                    Visible = false;
                }
                field("Identification Nos Type"; Rec."Identification Nos Type")
                {
                    ToolTip = 'Specifies the Identification Nos Type.';
                    Visible = false;
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No.';
                    Visible = false;
                }
                field("Reference No."; Rec."Reference No.")
                {
                    ToolTip = 'Specifies the Reference No.';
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

