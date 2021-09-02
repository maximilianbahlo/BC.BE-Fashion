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
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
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
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("Source Document"; Rec."Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                }
                field("Create from User"; Rec."Create from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has created the package.';
                    Visible = false;
                }
                field("Create at Date"; Rec."Create at Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Visible = false;
                }
                field("Create at Time"; Rec."Create at Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                    Visible = false;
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

