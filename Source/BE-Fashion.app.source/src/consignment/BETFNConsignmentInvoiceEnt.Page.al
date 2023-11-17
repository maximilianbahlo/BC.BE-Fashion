/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
page 5079390 "BET FN Consignment Invoice Ent"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Consignment Invoice Entry';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Consignment Invoice Ent";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ToolTip = 'Specifies the Document Line No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Consigm. Invoice Qty."; Rec."Consigm. Invoice Qty.")
                {
                    ToolTip = 'Specifies the Consignment Invoice Qty.';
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
        area(Navigation)
        {
            group("&Line")
            {
                Caption = 'Line';
                action("&Item Ledger Entries")
                {
                    Caption = 'Item Ledger Entries';
                    ToolTip = 'Item Ledger Entries';
                    Image = ItemLedger;
                    RunObject = page "Item Ledger Entries";
                    RunPageLink = "Entry No." = field("Item Ledger Entry No.");
                    RunPageView = sorting("Entry No.");
                }
            }
        }
    }
}

