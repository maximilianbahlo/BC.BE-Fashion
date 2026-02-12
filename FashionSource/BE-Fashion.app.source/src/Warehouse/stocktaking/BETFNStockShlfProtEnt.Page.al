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
    Extensible = true;

    layout
    {
        area(Content)
        {
#pragma warning disable AL0432
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("User ID"; Rec."User ID")
                {
                }
                field("Counting Date"; Rec."Counting Date")
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Shelf/Bin No."; Rec."Shelf/Bin No.")
                {
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
                }
                field("Lot No."; Rec."Lot No.")
                {
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTIN Code, switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                }
                field("Unknown Barcode"; Rec."Unknown Barcode")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
            }
#pragma warning restore AL0432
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

