page 5407578 "Assigned Colours Webshop"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 26.04.19 - Code-Isolierung: RGB Value OnAssistEdit() entfernt

    Caption = 'Assigned Colours';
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
                field("Webshop Description"; WebshopDescription_G)
                {
                    Caption = 'Webshop Description';
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookUpDescription();
                    end;
                }
                field(Picture; Picture)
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
                action("External Documents")
                {
                    Caption = 'External Documents';
                    Image = Text;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                        RecordRef_LRR: RecordRef;
                    begin
                        // Fashion SF 29.07.16...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                        // ...Fashion SF 29.07.16
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetDescription();
    end;

    var
        WebshopDescription_G: Text[50];

    [Scope('OnPrem')]
    procedure GetDescription()
    var
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopDescription_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"Colours Assigned", "Item No.", "Colour Code", '', '', FieldNo("Webshop Colour Description"));
    end;

    [Scope('OnPrem')]
    procedure LookUpDescription()
    var
        WebshopTextMgt_LC: Codeunit "Webshop Text Mgt.";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"Colours Assigned", "Item No.", "Colour Code", '', '', false, true, FieldNo("Webshop Colour Description"));
        CurrPage.Update(false);
    end;
}

