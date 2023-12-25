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
    UsageCategory = None;
    Caption = 'Admeasurement Scale';
    DelayedInsert = true;
    InsertAllowed = false;
    PageType = ListPlus;
    PopulateAllFields = true;
    RefreshOnActivate = true;
    SourceTable = "BET FN Admeasurement Scale";

    layout
    {
        area(Content)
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
                        ToolTip = 'Specifies the No.';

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
                        ToolTip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ToolTip = 'Specifies the Size Run.';
                        Editable = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                    }
                    field("Template Name"; Rec."Template Name")
                    {
                        ToolTip = 'Specifies the Template Name.';

                        trigger OnValidate()
                        begin
                            TemplateNameOnAfterValidate();
                        end;
                    }
                    field("Template Description"; Rec."Template Description")
                    {
                        ToolTip = 'Specifies the Template Description.';
                    }
                    field("Gradin Size Run"; Rec."Gradin Size Run")
                    {
                        ToolTip = 'Specifies the Gradin Size Run.';
                        Lookup = false;
                    }
                    field("Gradin Reference Size"; Rec."Gradin Reference Size")
                    {
                        ToolTip = 'Specifies the Gradin Reference Size.';
                        Lookup = false;
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("Version No."; Rec."Version No.")
                    {
                        ToolTip = 'Specifies the Version No.';
                    }
                    field("Active Version"; Rec."Active Version")
                    {
                        ToolTip = 'Specifies the Active Version.';
                        Editable = false;
                    }
                    field(Status; Rec.Status)
                    {
                        ToolTip = 'Specifies the Status.';
                        Editable = false;
                    }
                    field("Creation Date/Time"; Rec."Creation Date/Time")
                    {
                        ToolTip = 'Specifies the creation date and the creation time.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created by User"; Rec."Created by User")
                    {
                        ToolTip = 'Specifies the creating user.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Last Date/Time Modified"; Rec."Last Date/Time Modified")
                    {
                        ToolTip = 'Specifies the timestamp of the last modification.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Last Modified by User"; Rec."Last Modified by User")
                    {
                        ToolTip = 'Specifies the Last Modified User.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                }
            }
            part(SubForm; "BET FN Admeasurement Scale Ln")
            {
                Editable = PageEditable_G;
                SubPageLink = "Document No." = field("No."),
                              "Line Type" = const(Admeasurement);
            }
        }
        area(FactBoxes)
        {
            part(Control5079201; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5138689),
                            "Source SystemId" = field(SystemId),
                            "Default Picture" = const(true);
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
        area(Navigation)
        {
            group("&Admeasurement Scale")
            {
                Caption = 'Admeasurement Scale';
                action(Text)
                {
                    Caption = 'Text';
                    ToolTip = 'Text';
                    Image = Text;
                    RunObject = page "BET FN Admeasurement Scale Txt";
                    RunPageLink = "Document No." = field("No.");
                }
                action("&External Procedures")
                {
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Create &New Version")
                {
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
                    Caption = 'Release';
                    ToolTip = 'Release';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    begin
                        Rec.SetStatus(Rec, Rec.Status::Released);
                        CurrPage.Update();
                    end;
                }
                action("Reset Status")
                {
                    Caption = 'Reset Status';
                    ToolTip = 'Reset Status';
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
        PageEditable_G: Boolean;

    local procedure TemplateNameOnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

