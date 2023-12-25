/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138695 "BET FN Admeas Prod Dvlpmt"
{
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt
    // beterna FD 21.06.17  - #859 Primärschlüssel
    // beterna FD 22.06.17  - #859 Nicht verwendete Funktionen entfernt (Werte kopieren), da Maske nur noch zur Auswertung benötigt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Admeas. Prod. Development';
    DelayedInsert = true;
    InsertAllowed = false;
    PageType = ListPlus;
    PopulateAllFields = true;
    RefreshOnActivate = true;
    SourceTable = "BET FN Admeas Prod Dvlpmt";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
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
                        Importance = Promoted;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ToolTip = 'Specifies the Size Run.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Description; Rec.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                        Importance = Promoted;
                    }
                    field("Admeasurement Scale No."; Rec."Admeasurement Scale No.")
                    {
                        ToolTip = 'Specifies the Admeasurement Scale No.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();  // beterna FD 21.06.17
                        end;
                    }
                    field("Gradin Size Run"; Rec."Gradin Size Run")
                    {
                        ToolTip = 'Specifies the Gradin Size Run.';
                        Lookup = false;
                    }
                    field("Gradin Reference Size"; Rec."Gradin Reference Size")
                    {
                        ToolTip = 'Specifies the Gradin Reference Size.';
                    }
                }
                group(Control5079204)
                {
                    ShowCaption = false;
                    field(Status; Rec.Status)
                    {
                        ToolTip = 'Specifies the Status.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("No. of Recordings"; Rec."No. of Recordings")
                    {
                        ToolTip = 'Specifies the number of Recordings.';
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
                        ToolTip = 'Specifies the modifying user.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                }
            }
            part(SubForm; "BET FN Admeas Prod Dvlpmt Ln")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No."),
                              "Line Type" = const(Admeasurement);
            }
        }
        area(FactBoxes)
        {
            part(Control5079200; "BET FN Fashion Doc Prevw Part")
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
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Admeasurement Scale")
            {
                Caption = 'Admeasurement Scale';
                action("Admeasurement Scale (Model)")
                {
                    Caption = 'Admeasurement Scale (Model)';
                    ToolTip = 'Admeasurement Scale (Model)';
                    Image = ViewPage;
                    RunObject = page "BET FN Admeasurement Scale Lt";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Size Run" = field("Size Run"),
                                  "Template Name" = field("Template Name");
                }
                action(Text)
                {
                    Caption = 'Text';
                    ToolTip = 'Text';
                    Image = Text;
                    RunObject = page "BET FN Admeasurement Scale Txt";
                    RunPageLink = "Document No." = field("Admeasurement Scale No.");
                }
                action(Recordings)
                {
                    Caption = 'Recordings';
                    ToolTip = 'Recordings';
                    Image = Documents;
                    RunObject = page "BET FN Admeas Prod Rcdg Lt";
                    RunPageLink = "Admeas. Prod. Dev. Doc. No." = field("No.");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("&Update Overwatch")
                {
                    Caption = 'Update Overwatch';
                    ToolTip = 'Update Overwatch';
                    Image = RefreshRegister;

                    trigger OnAction()
                    begin
                        Rec.UpdateOverwatch(Rec);  // beterna FD 22.06.17
                    end;
                }
                action("New &Recording")
                {
                    Caption = 'New Recording';
                    ToolTip = 'New Recording';
                    Image = NewToDo;

                    trigger OnAction()
                    begin
                        Rec.CreateNewRecording(Rec, true);  // beterna FD 22.06.17
                    end;
                }
                action("Create New Document")
                {
                    Caption = 'Create New Document';
                    ToolTip = 'Create New Document';
                    Image = NewDocument;

                    trigger OnAction()
                    var
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateNewQst: Label 'Do you really want to create a new %1 for %2 %3?', Comment = '%1, %2, %3';
                    begin
                        // beterna FD 21.06.17...
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateNewQst, Rec.TableCaption(), Rec."Item No.", Rec."Size Run"), true) then begin
                            Rec.Get(Rec.CreateNewAdmeasurement(Rec."Item No.", Rec."Size Run"));
                            CurrPage.Update(false);
                        end;
                        // ...beterna FD 21.06.17
                    end;
                }
                action(Release)
                {
                    Caption = 'Release';
                    ToolTip = 'Release';
                    Image = ReleaseDoc;
                    ShortcutKey = 'Ctrl+F9';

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
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref("New &Recording_Promoted"; "New &Recording")
                {
                }
                actionref("Create New Document_Promoted"; "Create New Document")
                {
                }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Update Overwatch_Promoted"; "&Update Overwatch")
                {
                }
                actionref(Release_Promoted; Release)
                {
                }
                actionref("Reset Status_Promoted"; "Reset Status")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.Editable(Rec.Status = Rec.Status::Open);  // beterna FD 22.06.17
    end;

    trigger OnAfterGetRecord()
    begin
        CurrPage.Editable(Rec.Status = Rec.Status::Open);
    end;
}

