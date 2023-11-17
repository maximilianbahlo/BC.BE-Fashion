/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5232702 "BET FN Gratification Entries"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Gratification Entries';
    DataCaptionFields = "Document No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Gratification Entry";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ToolTip = 'Specifies the Contact No.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Sales (LCY)"; Rec."Sales (LCY)")
                {
                    ToolTip = 'Specifies the Sales (LCY).';
                }
                field("Item Ledger Entry Posting Date"; Rec."Item Ledger Entry Posting Date")
                {
                    ToolTip = 'Specifies the Item Ledger Entry Posting Date.';
                }
                field("Gratification Amount (Exp.)"; Rec."Gratification Amount (Exp.)")
                {
                    ToolTip = 'Specifies the Gratification Amount (Exp.).';
                }
                field("Gratification Amount (Actual)"; Rec."Gratification Amount (Actual)")
                {
                    ToolTip = 'Specifies the Gratification Amount (Actual).';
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Detail Line")
            {
                Caption = 'Detail Line';
                action("Item Ledger Entry")
                {
                    Caption = 'Item Ledger Entry';
                    ToolTip = 'Item Ledger Entry';
                    Image = ItemLedger;
                    RunObject = page "Item Ledger Entries";
                    RunPageLink = "Entry No." = field("Item Ledger Entry No.");
                    RunPageView = sorting("Entry No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Item Ledger Entry_Promoted"; "Item Ledger Entry")
                {
                }
            }
        }
    }
}

