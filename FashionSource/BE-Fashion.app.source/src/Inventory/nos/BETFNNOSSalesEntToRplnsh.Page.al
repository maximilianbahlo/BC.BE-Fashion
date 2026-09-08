/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079365 "BET FN NOS Sales Ent To Rplnsh"
{
    AccessByPermission = tabledata "BET FN Replenishment Header" = r;
    ApplicationArea = All;
    Caption = 'NOS Default Quantities to Replenish';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN NOS Sales Ent To Rplnsh";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Entry Type"; Rec."Entry Type")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("In Replenishment No."; Rec."In Replenishment No.")
                {
                }
                field("In Replenishment Line No."; Rec."In Replenishment Line No.")
                {
                }
                field("From Replenishment No."; Rec."From Replenishment No.")
                {
                }
                field("From Replenishment Line No."; Rec."From Replenishment Line No.")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079217; Links)
            {
                Visible = false;
            }
            systempart(Control5079216; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

