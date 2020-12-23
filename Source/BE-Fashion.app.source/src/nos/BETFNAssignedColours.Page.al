/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079216 "BET FN Assigned Colours"
{
    // Fashion NOS (NOS Felder)
    // BEDAV USC 14.10.15 Feld "House Colour" entfernt
    //                    Feld "Statistic Colour Code" eingebaut
    // beterna DAN 16.04.18 Funktion für externe Dokumente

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
            repeater(Control5079214)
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
                    Tooltip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                }
                field("Restocking by"; "Restocking by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies how the item will be restocked.';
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
                    Tooltip = 'Specifies the RGB-Value.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
            part(ColoursAssignedPicturePart; "BET FN Colours Assgd Pic Part")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = field("Item No."),
                            "Colour Code" = field("Colour Code");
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
            action("&External Documents")
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = '&External Documents';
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
    }
}

