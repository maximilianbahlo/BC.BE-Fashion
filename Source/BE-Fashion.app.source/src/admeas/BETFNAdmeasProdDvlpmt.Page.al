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
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                        Importance = Promoted;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                        Importance = Promoted;
                    }
                    field("Admeasurement Scale No."; Rec."Admeasurement Scale No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Admeasurement Scale No.';

                        trigger OnValidate()
                        begin
                            CurrPage.Update();  // beterna FD 21.06.17
                        end;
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
                    }
                }
                group(Control5079204)
                {
                    ShowCaption = false;
                    field(Status; Rec.Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("No. of Recordings"; Rec."No. of Recordings")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of Recordings.';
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
                        Tooltip = 'Specifies the modifying user.';
                        Editable = false;
                    }
                }
            }
            part(SubForm; "BET FN Admeas Prod Dvlpmt Ln")
            {
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Document No." = FIELD("No."),
                              "Line Type" = CONST(Admeasurement);
            }
        }
        area(factboxes)
        {
            part(Control5079200; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = CONST(5138689),
                              "Source SystemId" = FIELD(SystemId),
                              "Default Picture" = CONST(true);
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Admeasurement Scale")
            {
                Caption = 'Admeasurement Scale';
                action("Admeasurement Scale (Model)")
                {
                    ApplicationArea = All;
                    Caption = 'Admeasurement Scale (Model)';
                    Tooltip = 'Admeasurement Scale (Model)';
                    Image = ViewPage;
                    RunObject = Page "BET FN Admeasurement Scale Lt";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Size Run" = FIELD("Size Run"),
                                  "Template Name" = FIELD("Template Name");
                }
                action(Text)
                {
                    ApplicationArea = All;
                    Caption = 'Text';
                    Tooltip = 'Text';
                    Image = Text;
                    RunObject = Page "BET FN Admeasurement Scale Txt";
                    RunPageLink = "Document No." = FIELD("Admeasurement Scale No.");
                }
                action(Recordings)
                {
                    ApplicationArea = All;
                    Caption = 'Recordings';
                    Tooltip = 'Recordings';
                    Image = Documents;
                    RunObject = Page "BET FN Admeas Prod Rcdg Lt";
                    RunPageLink = "Admeas. Prod. Dev. Doc. No." = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Update Overwatch")
                {
                    ApplicationArea = All;
                    Caption = '&Update Overwatch';
                    Tooltip = '&Update Overwatch';
                    Image = RefreshRegister;

                    trigger OnAction()
                    begin
                        Rec.UpdateOverwatch(Rec);  // beterna FD 22.06.17
                    end;
                }
                action("New &Recording")
                {
                    ApplicationArea = All;
                    Caption = 'New &Recording';
                    Tooltip = 'New &Recording';
                    Image = NewToDo;

                    trigger OnAction()
                    begin
                        Rec.CreateNewRecording(Rec, true);  // beterna FD 22.06.17
                    end;
                }
                action("Create New Document")
                {
                    ApplicationArea = All;
                    Caption = 'Create New Document';
                    Tooltip = 'Create New Document';
                    Image = NewDocument;

                    trigger OnAction()
                    var
                        CreateNewQst: Label 'Do you really want to create a new %1 for %2 %3?', Comment = '%1, %2, %3';
                    begin
                        // beterna FD 21.06.17...
                        if Confirm(CreateNewQst, true, Rec.TableCaption(), Rec."Item No.", Rec."Size Run") then begin
                            Rec.Get(Rec.CreateNewAdmeasurement(Rec."Item No.", Rec."Size Run"));
                            CurrPage.Update(false);
                        end;
                        // ...beterna FD 21.06.17
                    end;
                }
                action(Release)
                {
                    ApplicationArea = All;
                    Caption = 'Release';
                    Tooltip = 'Release';
                    Image = ReleaseDoc;
                    ShortCutKey = 'Ctrl+F9';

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

