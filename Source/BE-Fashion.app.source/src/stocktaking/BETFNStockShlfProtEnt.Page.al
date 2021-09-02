/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079288 "BET FN Stock Shlf Prot Ent"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stockt. Shelf Protocol Entry';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Stock Shlf Prot Ent";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("Counting Date"; Rec."Counting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Counting Date.';
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Shelf/Bin No."; Rec."Shelf/Bin No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shelf/Bin No.';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot No.';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Code.';
                }
                field("Unknown Barcode"; Rec."Unknown Barcode")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unknown Barcode.';
                }
                field(Quantity; Rec.Quantity)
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

