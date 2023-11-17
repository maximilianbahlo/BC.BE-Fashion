/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079365 "BET FN NOS Sales Ent To Rplnsh"
{
    // Fashion NOS

    ApplicationArea = All;
    Caption = 'NOS Default Quantities to Replenish';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN NOS Sales Ent To Rplnsh";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ToolTip = 'Specifies the Entry Type.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("In Replenishment No."; Rec."In Replenishment No.")
                {
                    ToolTip = 'Specifies the In Replenishment No.';
                }
                field("In Replenishment Line No."; Rec."In Replenishment Line No.")
                {
                    ToolTip = 'Specifies the In Replenishment Line No.';
                }
                field("From Replenishment No."; Rec."From Replenishment No.")
                {
                    ToolTip = 'Specifies the From Replenishment No.';
                }
                field("From Replenishment Line No."; Rec."From Replenishment Line No.")
                {
                    ToolTip = 'Specifies the From Replenishment Line No.';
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

