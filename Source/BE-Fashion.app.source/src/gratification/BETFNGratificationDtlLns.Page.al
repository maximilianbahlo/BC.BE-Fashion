/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
page 5079249 "BET FN Gratification Dtl Lns"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Gratification Detail Lines';
    DataCaptionFields = "Document No.";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Gratification Dtl Lns";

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
                field("Gratification %"; Rec."Gratification %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification %.';
                }
                field("Gratification Amount (LCY)"; Rec."Gratification Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gratification Amount (LCY).';
                }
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

