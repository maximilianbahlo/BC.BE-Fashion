page 5232622 "Posted Price Management"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // BEDAV USC 22.09.15 - PageProperty "DeleteAllowed" auf "No" gesetzt (Sharepoint FehlerID 530)
    // BETERNA PhK 16.03.18 Action Errichte Druckauftrag

    Caption = 'Posted Price Management';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Posted Price Management";
    SourceTableView = SORTING("No.");

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                }
                field("Reduction Date"; "Reduction Date")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = false;
                }
                field("Expected Inventory Sales Value"; "Expected Inventory Sales Value")
                {
                }
                field("Expected Reduction Amount"; "Expected Reduction Amount")
                {
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                }
            }
            part(Subf; "Pstd. Price Management Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Price Management")
            {
                Caption = 'Price Management';
                action(Entries)
                {
                    Caption = 'Entries';
                    Image = EntriesList;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Price Management Entries";
                    RunPageLink = "Document No." = FIELD("No.");
                    RunPageView = SORTING("Entry No.");
                }
                action("Location Messages")
                {
                    Caption = 'Location Messages';
                    Image = ExportMessage;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Price Management Locations";
                    RunPageLink = "Document No." = FIELD("Source Document No.");
                }
            }
        }
    }
}

