page 5079216 "Assigned Colours"
{
    // Fashion NOS (NOS Felder)
    // BEDAV USC 14.10.15 Feld "House Colour" entfernt
    //                    Feld "Statistic Colour Code" eingebaut
    // beterna DAN 16.04.18 Funktion für externe Dokumente

    Caption = 'Assigned Colours';
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = List;
    SourceTable = "Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Control5079214)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                }
                field("Nos. Seasons"; "Nos. Seasons")
                {
                    Visible = false;
                }
                field("Last Season"; "Last Season")
                {
                    Visible = false;
                }
                field(NOS; NOS)
                {
                }
                field("Restocking by"; "Restocking by")
                {
                }
                field("NOS Starting Date"; "NOS Starting Date")
                {
                }
                field("NOS Ending Date"; "NOS Ending Date")
                {
                }
                field("RGB Value"; "RGB Value")
                {
                    Visible = false;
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
            part(FashionDocPreviewPart; "Fashion Doc. Preview Part")
            {
                SubPageLink = "Source Table" = CONST(5079216),
                              "Source Field 1" = FIELD("Item No."),
                              "Source Field 2" = field("Colour Code"),
                                "Default Picture" = CONST(true);
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Colour)
            {
                Caption = 'Colour';
                action(Season)
                {
                    Caption = 'Season';
                    Image = Category;
                    RunObject = Page "Season Colour";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Code" = FIELD("Colour Code");
                    RunPageView = SORTING("Item No.", "Colour Code", "Season Code");
                }
                action("Vendor Colours")
                {
                    Caption = 'Vendor Colours';
                    Image = Category;
                    RunObject = Page "Vendor Colours Assigned";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Code" = FIELD("Colour Code");
                    RunPageView = SORTING("Item No.", "Colour Code", "Vendor No.", "Vendor Colour Code");
                }
            }
            action("&External Documents")
            {
                Caption = '&External Documents';
                Image = ExternalDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    RecordRef_LRR: RecordRef;
                begin
                    // Fashion FDOC ...
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                    // ...Fashion FDOC
                end;
            }
        }
    }
}

