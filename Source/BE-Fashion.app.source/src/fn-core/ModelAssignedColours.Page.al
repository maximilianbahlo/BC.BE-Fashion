page 5232578 "Model Assigned Colours"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 26.04.19 - Code-Isolierung: RGB Value OnAssistEdit() entfernt

    Caption = 'Model assigned Colours';
    CardPageID = "Model Assigned Colours";
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = List;
    SourceTable = "Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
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
                field(Picture; Picture)
                {
                }
                field("RGB Value"; "RGB Value")
                {
                }
                field("RGB Value (Red)"; "RGB Value (Red)")
                {
                }
                field("RGB Value (Green)"; "RGB Value (Green)")
                {
                }
                field("RGB Value (Blue)"; "RGB Value (Blue)")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Colour")
            {
                Caption = '&Colour';
                action("&Season")
                {
                    Caption = '&Season';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Process;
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
            action("&External Dokumente")
            {
                Caption = '&External Dokumente';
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
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("&Delete Colour Picture")
                {
                    Caption = '&Delete Colour Picture';
                    Image = Delete;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        DeletePictureQst: Label 'Do you want to delete the picture of item %1, assigned colour %2?', Comment = '%1 %2';
                    begin
                        if Picture.HasValue() then
                            if Confirm(DeletePictureQst, false, "Item No.", "Colour Code") then begin
                                Clear(Picture);
                                CurrPage.SaveRecord();
                            end;
                    end;
                }
            }
        }
    }
}

