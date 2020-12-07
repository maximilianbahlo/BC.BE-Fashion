/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5232553 "BET FN Package Line List"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Package Line List';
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
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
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
                }
                field("Sequence Size"; "Sequence Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence Size.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; "Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("Source Document"; "Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                }
                field("Create from User"; "Create from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has created the package.';
                    Visible = false;
                }
                field("Create at Date"; "Create at Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                    Visible = false;
                }
                field("Create at Time"; "Create at Time")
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

