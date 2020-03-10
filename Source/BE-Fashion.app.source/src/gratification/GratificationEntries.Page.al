page 5232702 "Gratification Entries"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet

    Caption = 'Gratification Entries';
    DataCaptionFields = "Document No.";
    Editable = false;
    PageType = List;
    SourceTable = "Gratification Entry";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                }
                field("Contact No."; "Contact No.")
                {
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                }
                field("Sales (LCY)"; "Sales (LCY)")
                {
                }
                field("Item Ledger Entry Posting Date"; "Item Ledger Entry Posting Date")
                {
                }
                field("Gratification Amount (Exp.)"; "Gratification Amount (Exp.)")
                {
                }
                field("Gratification Amount (Actual)"; "Gratification Amount (Actual)")
                {
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group("Detail Line")
            {
                Caption = 'Detail Line';
                action("Item Ledger Entry")
                {
                    Caption = 'Item Ledger Entry';
                    Image = ItemLedger;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Item Ledger Entries";
                    RunPageLink = "Entry No." = FIELD("Item Ledger Entry No.");
                    RunPageView = SORTING("Entry No.");
                }
            }
        }
    }
}

