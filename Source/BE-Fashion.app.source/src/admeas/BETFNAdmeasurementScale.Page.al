/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138691 "BET FN Admeasurement Scale"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel, Update aus AS

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Admeasurement Scale';
    DelayedInsert = true;
    InsertAllowed = false;
    PageType = ListPlus;
    PopulateAllFields = true;
    RefreshOnActivate = true;
    SourceTable = "BET FN Admeasurement Scale";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = PageEditable_G;
                group(Control5079203)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';

                        trigger OnAssistEdit()
                        begin
                            // beterna FD 21.06.17...
                            if Rec.AssistEdit() then
                                CurrPage.Update();
                            // ...beterna FD 21.06.17
                        end;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';
                        Editable = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Template Name"; Rec."Template Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Template Name.';

                        trigger OnValidate()
                        begin
                            TemplateNameOnAfterValidate();
                        end;
                    }
                    field("Template Description"; Rec."Template Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Template Description.';
                    }
                    field("Gradin Size Run"; Rec."Gradin Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Gradin Size Run.';
                        Lookup = false;
                    }
                    field("Gradin Reference Size"; Rec."Gradin Reference Size")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Gradin Reference Size.';
                        Lookup = false;
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("Version No."; Rec."Version No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Version No.';
                    }
                    field("Active Version"; Rec."Active Version")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Active Version.';
                        Editable = false;
                    }
                    field(Status; Rec.Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                        Editable = false;
                    }
                    field("Creation Date/Time"; Rec."Creation Date/Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creation date and the creation time.';
                        Editable = false;
                    }
                    field("Created by User"; Rec."Created by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creating user.';
                        Editable = false;
                    }
                    field("Last Date/Time Modified"; Rec."Last Date/Time Modified")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the timestamp of the last modification.';
                        Editable = false;
                    }
                    field("Last Modified by User"; Rec."Last Modified by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Modified User.';
                        Editable = false;
                    }
                }
            }
            part(SubForm; "BET FN Admeasurement Scale Ln")
            {
                ApplicationArea = All;
                Editable = PageEditable_G;
                SubPageLink = "Document No." = FIELD("No."),
                              "Line Type" = CONST(Admeasurement);
            }
        }
        area(factboxes)
        {
            part(Control5079201; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = const(5138689),
                            "Source SystemId" = field(SystemId),
                            "Default Picture" = const(true);
            }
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
            group("&Admeasurement Scale")
            {
                Caption = 'Admeasurement Scale';
                action(Text)
                {
                    ApplicationArea = All;
                    Caption = 'Text';
                    Tooltip = 'Text';
                    Image = Text;
                    RunObject = Page "BET FN Admeasurement Scale Txt";
                    RunPageLink = "Document No." = FIELD("No.");
                }
                action("&External Procedures")
                {
                    ApplicationArea = All;
                    Caption = 'External Procedures';
                    ToolTip = 'External Procedures';
                    Image = ExternalDocument;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                    end;
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Create &New Version")
                {
                    ApplicationArea = All;
                    Caption = 'Create New Version';
                    ToolTip = 'Create New Version';
                    Image = NewDocument;

                    trigger OnAction()
                    begin
                        // beterna FD 21.06.17
                        Rec.CreateNewVersion(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action(Release)
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    Tooltip = 'Release';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    begin
                        Rec.SetStatus(Rec, Rec.Status::Released);
                        CurrPage.Update();
                    end;
                }
                action("Reset Status")
                {
                    ApplicationArea = All;
                    Caption = 'Reset Status';
                    Tooltip = 'Reset Status';
                    Image = ReOpen;

                    trigger OnAction()
                    begin
                        CurrPage.Editable(true);
                        Rec.SetStatus(Rec, Rec.Status::Open);
                        CurrPage.Update();
                    end;
                }
            }
            action("&Print")
            {
                ApplicationArea = All;
                Caption = 'Print';
                ToolTip = 'Print';
                Image = Print;

                trigger OnAction()
                var
                    BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
                begin
                    BETFNAdmeasurementScale.Get(Rec."No.");
                    BETFNAdmeasurementScale.SetRecFilter();
                    Report.Run(Report::"BET FN Admeasurement Scale", true, true, BETFNAdmeasurementScale);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref("Create &New Version_Promoted"; "Create &New Version")
                {
                }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Release_Promoted; Release)
                {
                }
                actionref("Reset Status_Promoted"; "Reset Status")
                {
                }
                actionref("&Print_Promoted"; "&Print")
                {
                }
                actionref("&External Procedures_Promoted"; "&External Procedures")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        PageEditable_G := (Rec.Status = Rec.Status::Open) and Rec."Active Version";  // beterna FD 21.06.17
    end;

    trigger OnOpenPage()
    begin
        PageEditable_G := true;  // USC 15.07.11
    end;

    var
        [InDataSet]
        PageEditable_G: Boolean;

    local procedure TemplateNameOnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

