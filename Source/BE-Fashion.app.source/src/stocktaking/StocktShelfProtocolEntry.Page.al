/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079288 "Stockt. Shelf Protocol Entry"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Stockt. Shelf Protocol Entry';
    Editable = false;
    PageType = List;
    SourceTable = "Stockt. Shelf Protocol Entry";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("Counting Date"; "Counting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Counting Date.';
                    Editable = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Shelf/Bin No."; "Shelf/Bin No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shelf/Bin No.';
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot No.';
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                }
                field("Unknown Barcode"; "Unknown Barcode")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unknown Barcode.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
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
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

