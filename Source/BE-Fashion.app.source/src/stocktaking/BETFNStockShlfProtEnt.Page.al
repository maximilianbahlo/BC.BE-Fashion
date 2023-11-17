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
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the User ID.';
                }
                field("Counting Date"; Rec."Counting Date")
                {
                    ToolTip = 'Specifies the Counting Date.';
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Shelf/Bin No."; Rec."Shelf/Bin No.")
                {
                    ToolTip = 'Specifies the Shelf/Bin No.';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ToolTip = 'Specifies the Ident Numbers Type.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No.';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code.';
                }
                field("Unknown Barcode"; Rec."Unknown Barcode")
                {
                    ToolTip = 'Specifies the Unknown Barcode.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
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
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

