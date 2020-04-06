page 5138695 "Admeas. Prod. Development"
{
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt
    // beterna FD 21.06.17  - #859 Primärschlüssel
    // beterna FD 22.06.17  - #859 Nicht verwendete Funktionen entfernt (Werte kopieren), da Maske nur noch zur Auswertung benötigt

    Caption = 'Admeas. Prod. Development';
    DelayedInsert = true;
    InsertAllowed = false;
    PageType = ListPlus;
    PopulateAllFields = true;
    RefreshOnActivate = true;
    SourceTable = "Admeas. Prod. Development";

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
                    field("No."; "No.")
                    {

                        trigger OnAssistEdit()
                        begin
                            // beterna FD 21.06.17...
                            if AssistEdit() then
                                CurrPage.Update();
                            // ...beterna FD 21.06.17
                        end;
                    }
                    field("Item No."; "Item No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Size Run"; "Size Run")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field(Description; Description)
                    {
                        Importance = Promoted;
                    }
                    field("Admeasurement Scale No."; "Admeasurement Scale No.")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update();  // beterna FD 21.06.17
                        end;
                    }
                    field("Gradin Size Run"; "Gradin Size Run")
                    {
                        Lookup = false;
                    }
                    field("Gradin Reference Size"; "Gradin Reference Size")
                    {
                    }
                }
                group(Control5079204)
                {
                    ShowCaption = false;
                    field(Status; Status)
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("No. of Recordings"; "No. of Recordings")
                    {
                    }
                    field("Creation Date/Time"; "Creation Date/Time")
                    {
                        Editable = false;
                    }
                    field("Created by User"; "Created by User")
                    {
                        Editable = false;
                    }
                    field("Last Date/Time Modified"; "Last Date/Time Modified")
                    {
                        Editable = false;
                    }
                    field("Last Modified by User"; "Last Modified by User")
                    {
                        Editable = false;
                    }
                }
            }
            part(SubForm; "Admeas. Prod. Development Line")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No."),
                              "Line Type" = CONST(Admeasurement);
            }
        }
        area(factboxes)
        {
            part(Control5079200; "Fashion Doc. Preview Part")
            {
                SubPageLink = "Source Table" = CONST(5138689),
                              "Source Field 1" = FIELD("No."),
                              "Default Picture" = CONST(true);
                SubPageView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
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
        area(navigation)
        {
            group("Admeasurement Scale")
            {
                Caption = 'Admeasurement Scale';
                action("Admeasurement Scale (Model)")
                {
                    Caption = 'Admeasurement Scale (Model)';
                    Image = ViewPage;
                    RunObject = Page "Admeasurement Scale List";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Size Run" = FIELD("Size Run"),
                                  "Template Name" = FIELD("Template Name");
                }
                action(Text)
                {
                    Caption = 'Text';
                    Image = Text;
                    RunObject = Page "Admeasurement Scale Text";
                    RunPageLink = "Document No." = FIELD("Admeasurement Scale No.");
                }
                action(Recordings)
                {
                    Caption = 'Recordings';
                    Image = Documents;
                    RunObject = Page "Admeas. Prod. Recording List";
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
                    Caption = '&Update Overwatch';
                    Image = RefreshRegister;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        UpdateOverwatch(Rec);  // beterna FD 22.06.17
                    end;
                }
                action("New &Recording")
                {
                    Caption = 'New &Recording';
                    Image = NewToDo;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        CreateNewRecording(Rec, true);  // beterna FD 22.06.17
                    end;
                }
                action("Create New Document")
                {
                    Caption = 'Create New Document';
                    Image = NewDocument;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        CreateNewQst: Label 'Do you really want to create a new %1 for %2 %3?', Comment = '%1, %2, %3';
                    begin
                        // beterna FD 21.06.17...
                        if Confirm(CreateNewQst, true, TableCaption(), "Item No.", "Size Run") then begin
                            Get(CreateNewAdmeasurement("Item No.", "Size Run"));
                            CurrPage.Update(false);
                        end;
                        // ...beterna FD 21.06.17
                    end;
                }
                action(Release)
                {
                    Caption = 'Release';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    begin
                        SetStatus(Rec, Status::Released);
                        CurrPage.Update();
                    end;
                }
                action("Reset Status")
                {
                    Caption = 'Reset Status';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CurrPage.Editable(true);
                        SetStatus(Rec, Status::Open);
                        CurrPage.Update();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.Editable(Status = Status::Open);  // beterna FD 22.06.17
    end;

    trigger OnAfterGetRecord()
    begin
        CurrPage.Editable(Status = Status::Open);
    end;
}

