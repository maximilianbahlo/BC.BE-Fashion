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
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Line No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Consigm. Invoice Qty."; Rec."Consigm. Invoice Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignment Invoice Qty.';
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
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                action("&Item Ledger Entries")
                {
                    ApplicationArea = All;
                    Caption = '&Item Ledger Entries';
                    Tooltip = '&Item Ledger Entries';
                    Image = ItemLedger;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Entry No." = FIELD("Item Ledger Entry No.");
                    RunPageView = SORTING("Entry No.");
                }
            }
        }
    }
}

