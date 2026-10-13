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
    UsageCategory = None;
    Caption = 'Assigned Colours';
    CardPageId = "BET FN Model Assigned Colours";
    DataCaptionFields = "Item No.", "Colour Code";
    PageType = List;
    SourceTable = "BET FN Colours Assigned";
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                }
                field("Nos. Seasons"; Rec."Nos. Seasons")
                {
                    ToolTip = 'Specifies the number of Seasons.';
                    Visible = false;
                }
                field("Last Season"; Rec."Last Season")
                {
                    Visible = false;
                }
                field(NOS; Rec.NOS)
                {
                    ToolTip = 'Specifies if the colour is defined as a "never out of stock"-colour.';
                }
                field("Restocking by"; Rec."Restocking by")
                {
                    ToolTip = 'Specifies the Restocking by-Option.';
                }
                field(Picture; Rec.Picture)
                {
                    ToolTip = 'Specifies the Picture.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1905767507; Notes)
            {
            }
            systempart(Control1900383207; Links)
            {
            }
            part("BET FN Fashion Doc Prevw Part"; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5079216),
                              "Source SystemId" = field(SystemId),
                                "Default Picture" = const(true);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Colour")
            {
                Caption = 'Colour';
                action("&Season")
                {
                    Caption = 'Season';
                    ToolTip = 'Season';
                    Image = Category;
                    RunObject = page "BET FN Season Colours";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Colour Code" = field("Colour Code");
                    RunPageView = sorting("Item No.", "Colour Code", "Season Code");
                }
                action("Vendor Colours")
                {
                    Caption = 'Vendor Colours';
                    ToolTip = 'Vendor Colours';
                    Image = Category;
                    RunObject = page "BET FN Vendor Colours Assigned";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Colour Code" = field("Colour Code");
                    RunPageView = sorting("Item No.", "Colour Code", "Vendor No.", "Vendor Colour Code");
                }
            }
            action("External Documents")
            {
                Caption = 'External Documents';
                ToolTip = 'External Documents.';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }
        area(Processing)
        {
            group("&Functions")
            {
                Caption = 'Functions';
                action("&Delete Colour Picture")
                {
                    Caption = 'Delete Colour Picture';
                    ToolTip = 'Delete Colour Picture';
                    Image = Delete;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        DeletePictureQst: Label 'Do you want to delete the picture of item %1, assigned colour %2?', Comment = '%1 %2';
                    begin
                        if Rec.Picture.HasValue() then
                            if ConfirmManagement.GetResponse(StrSubstNo(DeletePictureQst, Rec."Item No.", Rec."Colour Code"), false) then begin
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
                    Caption = 'Run Validate Colour Pictures';
                    ToolTip = 'Run Validate Colour Pictures';
                    Image = UpdateDescription;

                    trigger OnAction()
                    var
                        BETFNColourFunctionsFN: Codeunit "BET FN Colour Functions FN";
                        ValidateColourPictureQst: Label 'Do you want to validate the colour pictures? The validation might take time.';
                    begin
                        if Confirm(ValidateColourPictureQst) then
                            BETFNColourFunctionsFN.ValidateColourPictureInColourAssigned();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Run Validate Colour Pictures_Promoted"; "Run Validate Colour Pictures")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#50097 Pending removal - action is no longer promoted';
                    ObsoleteTag = '28.4';
                }
                actionref("&Delete Colour Picture_Promoted"; "&Delete Colour Picture")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#50097 Pending removal - action is no longer promoted';
                    ObsoleteTag = '28.4';
                }
                actionref("&Season_Promoted"; "&Season")
                {
                }
                actionref("External Documents_Promoted"; "External Documents")
                {
                }
            }
        }
    }

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(BETFNColoursAssigned);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(BETFNColoursAssigned, BETFNColoursAssigned.FieldNo("Colour Code")));
    end;
}

