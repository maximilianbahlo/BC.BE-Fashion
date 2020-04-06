page 5138702 "Admeasurement Template"
{
    // BEDAV DAN 15.04.2014 Anpassung für FDOC
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt

    Caption = 'Admeasurement Template';
    PageType = ListPlus;
    SourceTable = "Admeasurement Template";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Template Name"; "Template Name")
                {
                    Importance = Promoted;
                }
                field(Description; Description)
                {
                    Importance = Promoted;
                }
                field("Gradin Size Run"; "Gradin Size Run")
                {
                    Importance = Promoted;
                }
                field("Gradin Reference Size"; "Gradin Reference Size")
                {
                }
            }
            part(Control1117300006; "Admeasurement Template Line")
            {
                SubPageLink = "Template Name" = FIELD("Template Name"),
                              "Line Type" = CONST(Admeasurement);
                SubPageView = SORTING("Template Name", "Line No.");
            }
        }
        area(factboxes)
        {
            part(Control5079201; "Fashion Doc. Preview Part")
            {
                SubPageLink = "Source Table" = CONST(5138697),
                              "Source Field 1" = FIELD("Template Name"),
                              "Default Picture" = CONST(true);
                SubPageView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
            }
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
            action("&External Procedures")
            {
                Caption = '&External Procedures';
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

