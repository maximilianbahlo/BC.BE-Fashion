/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232578 "BET FN Model Assigned Colours"
{
    // USC 16.10.2015 - Anpassungen an neues Farbdatenmodell.
    // KWE 26.04.2019 - Code-Isolierung: RGB Value OnAssistEdit() entfernt.
    // SKe 30.08.2021 - #15219 added picture factbox.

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
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
            }
            part("BET FN Fashion Doc Prevw Part"; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = const(5079216),
                              "Source SystemId" = field(SystemId),
                              "Default Picture" = const(true);
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Colour")
            {
                Caption = 'Colour';
                action("&Season")
                {
                    ApplicationArea = All;
                    Caption = 'Season';
                    Tooltip = 'Season';
                    Image = Category;
                    RunObject = Page "BET FN Season Colours";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Colour Code" = field("Colour Code");
                    RunPageView = sorting("Item No.", "Colour Code", "Season Code");
                }
                action("Vendor Colours")
                {
                    ApplicationArea = All;
                    Caption = 'Vendor Colours';
                    Tooltip = 'Vendor Colours';
                    Image = Category;
                    RunObject = Page "BET FN Vendor Colours Assigned";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Colour Code" = field("Colour Code");
                    RunPageView = sorting("Item No.", "Colour Code", "Vendor No.", "Vendor Colour Code");
                }
            }
            action("&External Dokumente")
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                Tooltip = 'External Documents';
                Image = ExternalDocument;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action External Documents';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents] ...
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                    // ...[fashion-documents]
                end;
            }
            action("External Documents")
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                Tooltip = 'External Documents.';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents] ...
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                    // ...[fashion-documents]
                end;
            }
        }
        area(processing)
        {
            group("&Functions")
            {
                Caption = 'Functions';
                action("&Delete Colour Picture")
                {
                    ApplicationArea = All;
                    Caption = 'Delete Colour Picture';
                    Tooltip = 'Delete Colour Picture';
                    Image = Delete;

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
            group("Validate Colour Picture")
            {
                Caption = 'Validate Colour Pictures';
                action("Run Validate Colour Pictures")
                {
                    ApplicationArea = All;
                    Caption = 'Run Validate Colour Pictures';
                    Tooltip = 'Run Validate Colour Pictures';
                    Image = UpdateDescription;

                    trigger OnAction()
                    var
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                    begin
                        BETFNColourFunctionsFN.ValidateColourPictureINColourAssigned();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref("Run Validate Colour Pictures_Promoted"; "Run Validate Colour Pictures")
                {
                }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Delete Colour Picture_Promoted"; "&Delete Colour Picture")
                {
                }
                actionref("&Season_Promoted"; "&Season")
                {
                }
#pragma warning disable AL0432
                actionref("&External Dokumente_Promoted"; "&External Dokumente")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action External Documents';
                    ObsoleteTag = '21.4';
                }
#pragma warning restore AL0432
                actionref("External Documents_Promoted"; "External Documents")
                {
                }
            }
        }
    }

    procedure GetSelectionFilter(): Text
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNColoursAssigned);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilterForColoursAssigned_FN(BETFNColoursAssigned));
    end;
}

