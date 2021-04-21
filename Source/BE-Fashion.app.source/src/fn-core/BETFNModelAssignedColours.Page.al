/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232578 "BET FN Model Assigned Colours"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // beterna KWE 26.04.19 - Code-Isolierung: RGB Value OnAssistEdit() entfernt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Assigned Colours';
    CardPageID = "BET FN Model Assigned Colours";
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
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                }
                field("Nos. Seasons"; Rec."Nos. Seasons")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Seasons.';
                    Visible = false;
                }
                field("Last Season"; Rec."Last Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Season.';
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the colour is defined as a "never out of stock"-colour.';
                }
                field("Restocking by"; Rec."Restocking by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Restocking by-Option.';
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picture.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value.';
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Red).';
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Green).';
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the RGB-Value (Blue).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = '&Season';
                    Tooltip = 'Season';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN Season Colours";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Code" = FIELD("Colour Code");
                    RunPageView = SORTING("Item No.", "Colour Code", "Season Code");
                }
                action("Vendor Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Vendor Colours';
                    Tooltip = 'Vendor Colours';
                    Image = Category;
                    RunObject = Page "BET FN Vendor Colours Assigned";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Code" = FIELD("Colour Code");
                    RunPageView = SORTING("Item No.", "Colour Code", "Vendor No.", "Vendor Colour Code");
                }
            }
            action("&External Dokumente")
            {
                ApplicationArea = All;
                Caption = '&External Dokumente';
                Tooltip = 'External Dokumente';
                Image = ExternalDocument;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents] ...
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                    // ...[fashion-documents]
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
                    ApplicationArea = All;
                    Caption = '&Delete Colour Picture';
                    Tooltip = 'Delete Colour Picture';
                    Image = Delete;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        DeletePictureQst: Label 'Do you want to delete the picture of item %1, assigned colour %2?', Comment = '%1 %2';
                    begin
                        if Rec.Picture.HasValue() then
                            if Confirm(DeletePictureQst, false, Rec."Item No.", Rec."Colour Code") then begin
                                Clear(Rec.Picture);
                                CurrPage.SaveRecord();
                            end;
                    end;
                }
            }
        }
    }
}

