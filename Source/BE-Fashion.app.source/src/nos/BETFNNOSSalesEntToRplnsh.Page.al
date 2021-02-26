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
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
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
                field("In Replenishment No."; Rec."In Replenishment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the In Replenishment No.';
                }
                field("In Replenishment Line No."; Rec."In Replenishment Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the In Replenishment Line No.';
                }
                field("From Replenishment No."; Rec."From Replenishment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From Replenishment No.';
                }
                field("From Replenishment Line No."; Rec."From Replenishment Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the From Replenishment Line No.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079217; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079216; Notes)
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

