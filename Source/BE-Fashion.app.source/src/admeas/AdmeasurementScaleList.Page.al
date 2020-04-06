page 5138700 "Admeasurement Scale List"
{
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel

    Caption = 'Admeasurement Scale List';
    CardPageID = "Admeasurement Scale";
    Editable = false;
    PageType = List;
    SourceTable = "Admeasurement Scale";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Description; Description)
                {
                }
                field("Version No."; "Version No.")
                {
                }
                field("Active Version"; "Active Version")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079200; "Fashion Doc. Preview Part")
            {
                SubPageLink = "Source Table" = CONST(5138689),
                              "Source Field 1" = FIELD("Item No."),
                              "Source Field 2" = FIELD("Size Run"),
                              "Default Picture" = CONST(true);
                SubPageView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ExtDocs)
            {
                Caption = 'External Documents';
                Image = ExternalDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
        }
    }
}

