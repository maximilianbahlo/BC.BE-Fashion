/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
page 5079390 "BET FN Consignment Invoice Ent"
{
    AccessByPermission = tabledata "BET FN Vendor Consgt Condition" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Consignment Invoice Entry';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Consignment Invoice Ent";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                }
                field("Consigm. Invoice Qty."; Rec."Consigm. Invoice Qty.")
                {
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

