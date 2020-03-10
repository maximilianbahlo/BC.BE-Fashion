page 5232621 "Posted Price Management List"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    Caption = 'Posted Price Management List';
    CardPageID = "Posted Price Management";
    Editable = false;
    PageType = List;
    SourceTable = "Posted Price Management";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Reduction Date"; "Reduction Date")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                }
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
                    RunObject = Page "Price Management Locations";
                    RunPageLink = "Document No." = FIELD("Source Document No.");
                }
                action("Create Printjob")
                {
                    Caption = 'Create Printjob';
                    Image = PrintForm;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Printjob_LT: Record Printjob;
                        CreatePrintjob_LC: Codeunit "Create Printjob";
                        PrintjobList_LP: Page "Printjob List";
                    begin
                        // Beterna PhK 16.03.18 #1099
                        Clear(CreatePrintjob_LC);
                        CreatePrintjob_LC.PrintjobFromPostedPriceManagement(Printjob_LT, Rec);
                        CurrPage.Update();

                        Commit();
                        Printjob_LT.Reset();
                        Printjob_LT.SetRange("Document Type", Printjob_LT."Document Type"::"Price Management");
                        Printjob_LT.SetRange("Source Document No.", "No.");
                        PrintjobList_LP.SetTableView(Printjob_LT);
                        PrintjobList_LP.RunModal();
                    end;
                }
            }
        }
    }
}

