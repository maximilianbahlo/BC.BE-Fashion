page 5407795 "Admeas. Prod. Recording"
{
    Caption = 'Admeas. Prod. Recording';
    InsertAllowed = false;
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Admeas. Prod. Recording Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                group(Control5079217)
                {
                    ShowCaption = false;
                    field("Admeas. Prod. Dev. Doc. No."; "Admeas. Prod. Dev. Doc. No.")
                    {
                        Editable = false;
                    }
                    field("Recording No."; "Recording No.")
                    {
                        Editable = false;
                    }
                    field("Sample Type"; "Sample Type")
                    {
                        ShowMandatory = true;
                    }
                    field(Description; Description)
                    {
                    }
                    field("Item No."; "Item No.")
                    {
                        Editable = false;
                    }
                    field("Size Run"; "Size Run")
                    {
                        Editable = false;
                    }
                    field("Admeasurement Scale No."; "Admeasurement Scale No.")
                    {
                    }
                }
                group(Control5079218)
                {
                    ShowCaption = false;
                    field(Status; Status)
                    {
                    }
                    field("Last Date/Time Modified"; "Last Date/Time Modified")
                    {
                        Editable = false;
                    }
                    field("Last Modified by User"; "Last Modified by User")
                    {
                        Editable = false;
                    }
                    field("Creation Date/Time"; "Creation Date/Time")
                    {
                        Editable = false;
                    }
                    field("Created by User"; "Created by User")
                    {
                        Editable = false;
                    }
                }
            }
            part(Lines_Ctrl; "Admeas. Prod. Recording Line")
            {
                SubPageLink = "Admeas. Prod. Dev. Doc. No." = FIELD("Admeas. Prod. Dev. Doc. No."),
                              "Recording No." = FIELD("Recording No."),
                              "Line Type" = CONST(Admeasurement);
            }
        }
        area(factboxes)
        {
            part(Control5079230; "Attachment Preview Part")
            {
                SubPageLink = "Source Table" = CONST(5138689),
                              "Source Field 1" = FIELD("Admeas. Prod. Dev. Doc. No."),
                              "Show on Card" = CONST(true);
                SubPageView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
            }
            systempart(Control5079215; Links)
            {
            }
            systempart(Control5079216; Notes)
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
                    RunObject = Page "Admeasurement Scale";
                    RunPageLink = "No." = FIELD("Admeasurement Scale No.");
                }
                action(Text)
                {
                    Caption = 'Text';
                    Image = Text;
                    RunObject = Page "Admeas. Prod. Rec. Text";
                    RunPageLink = "Admeas. Prod. Dev. Doc. No." = FIELD("Admeas. Prod. Dev. Doc. No."),
                                  "Recording No." = FIELD("Recording No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Show References")
                {
                    Caption = 'Show References';
                    Image = ShowMatrix;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        ToggleShowRef();
                    end;
                }
                action("New &Recording")
                {
                    Caption = 'New &Recording';
                    Image = NewToDo;
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        AdmeasProdDevelopment_LT: Record "Admeas. Prod. Development";
                        CreateNewRecordingQst: Label 'Do you really want to create a new recording for %1 %2?', Comment = '%1, %2';
                    begin
                        TestField("Admeas. Prod. Dev. Doc. No.");
                        AdmeasProdDevelopment_LT.Get("Admeas. Prod. Dev. Doc. No.");

                        if not Confirm(CreateNewRecordingQst, false, AdmeasProdDevelopment_LT.TableCaption(), AdmeasProdDevelopment_LT."No.") then
                            exit;

                        CreateNewRecording(AdmeasProdDevelopment_LT, Rec, false);
                        CurrPage.Update(false);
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
                        SetStatus(Rec, Status::Finished);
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
        CurrPage.Editable(Status = Status::Open);
    end;

        
    local procedure ToggleShowRef()
    var
        ShowRef_L: Boolean;
    begin
        if not ShowRef_L then
            ShowRef_L := true
        else
            ShowRef_L := false;

        CurrPage.Lines_Ctrl.Page.SetShowReferences(ShowRef_L);
    end;
}

