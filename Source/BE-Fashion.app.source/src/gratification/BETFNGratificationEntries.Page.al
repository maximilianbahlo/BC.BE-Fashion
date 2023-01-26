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
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Contact No."; Rec."Contact No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact No.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Sales (LCY)"; Rec."Sales (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (LCY).';
                }
                field("Item Ledger Entry Posting Date"; Rec."Item Ledger Entry Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry Posting Date.';
                }
                field("Gratification Amount (Exp.)"; Rec."Gratification Amount (Exp.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification Amount (Exp.).';
                }
                field("Gratification Amount (Actual)"; Rec."Gratification Amount (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification Amount (Actual).';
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Detail Line")
            {
                Caption = 'Detail Line';
                action("Item Ledger Entry")
                {
                    ApplicationArea = All;
                    Caption = 'Item Ledger Entry';
                    Tooltip = 'Item Ledger Entry';
                    Image = ItemLedger;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Entry No." = FIELD("Item Ledger Entry No.");
                    RunPageView = SORTING("Entry No.");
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

