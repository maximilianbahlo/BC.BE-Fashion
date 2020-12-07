/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407578 "BET FN WS Colours Assigned"
{
    // BEDAV USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 26.04.19 - Code-Isolierung: RGB Value OnAssistEdit() entfernt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Assigned Colours';
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = List;
    SourceTable = "BET FN Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Webshop Description"; WebshopDescription_G)
                {
                    ApplicationArea = All;
                    Caption = 'Webshop Description';
                    Editable = false;
                    Tooltip = 'Specifies the Webshop Description.';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookUpDescription();
                    end;
                }
                field(Picture; Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                }
                field("Nos. Seasons"; "Nos. Seasons")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of seasons.';
                    Visible = false;
                }
                field("Last Season"; "Last Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Season.';
                    Visible = false;
                }
                field(NOS; NOS)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the colour is a NOS colour.';
                }
                field("Restocking by"; "Restocking by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the restocking option.';
                }
                field("NOS Starting Date"; "NOS Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Starting Date.';
                }
                field("NOS Ending Date"; "NOS Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the NOS Ending Date.';
                }
                field("RGB Value"; "RGB Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB Value.';
                    Visible = false;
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
            group(Colour)
            {
                Caption = 'Colour';
                action(Season)
                {
                    ApplicationArea = All;
                    Caption = 'Season';
                    Tooltip = 'Season';
                    Image = Category;
                    RunObject = Page "BET FN Season Colour";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Code" = FIELD("Colour Code");
                    RunPageView = SORTING("Item No.", "Colour Code", "Season Code");
                }
                action("External Documents")
                {
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    Tooltip = 'External Documents';
                    Image = Text;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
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
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopDescription_G := WebshopTextMgt_LC.GetWebshopDescription(Database::"BET FN Colours Assigned", "Item No.", "Colour Code", '', '', FieldNo("Webshop Colour Description"));
    end;

    [Scope('OnPrem')]
    procedure LookUpDescription()
    var
        WebshopTextMgt_LC: Codeunit "BET FN WS Text Mgt";
    begin
        Clear(WebshopTextMgt_LC);
        WebshopTextMgt_LC.LookUpWebshopDescription(Database::"BET FN Colours Assigned", "Item No.", "Colour Code", '', '', false, true, FieldNo("Webshop Colour Description"));
        CurrPage.Update(false);
    end;
}

