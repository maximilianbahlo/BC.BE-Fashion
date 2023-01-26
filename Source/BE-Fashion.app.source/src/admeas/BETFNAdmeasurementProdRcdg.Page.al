/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5407795 "BET FN Admeasurement Prod Rcdg"
{

    Caption = 'Admeas. Prod. Recording';
    InsertAllowed = false;
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "BET FN Admeas Prod Rcdg Hdr";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                group(Control5079217)
                {
                    ShowCaption = false;
                    field("Admeas. Prod. Dev. Doc. No."; Rec."Admeas. Prod. Dev. Doc. No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Admeasurement Production Development Document No.';
                        Tooltip = 'Specifies the Admeas. Prod. Dev. Doc. No.';
                        Editable = false;
                    }
                    field("Recording No."; Rec."Recording No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Recoding No.';
                        Tooltip = 'Specifies the Recording No.';
                        Editable = false;
                    }
                    field("Sample Type"; Rec."Sample Type")
                    {
                        ApplicationArea = All;
                        Caption = 'Sample Type';
                        Tooltip = 'Specifies the Sample Type.';
                        ShowMandatory = true;
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Caption = 'Description';
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Item No.';
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        ApplicationArea = All;
                        Caption = 'Size Run Code';
                        Tooltip = 'Specifies the Size Run.';
                        Editable = false;
                    }
                    field("Admeasurement Scale No."; Rec."Admeasurement Scale No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Admeasurement Scale No.';
                        Tooltip = 'Specifies the Admeasurement Scale No.';
                    }
                }
                group(Control5079218)
                {
                    ShowCaption = false;
                    field(Status; Rec.Status)
                    {
                        ApplicationArea = All;
                        Caption = 'Status';
                        Tooltip = 'Specifies the Status.';
                    }
                    field("Last Date/Time Modified"; Rec."Last Date/Time Modified")
                    {
                        ApplicationArea = All;
                        Caption = 'Last Date/Time Modified';
                        Tooltip = 'Specifies the timestamp of the last modification.';
                        Editable = false;
                    }
                    field("Last Modified by User"; Rec."Last Modified by User")
                    {
                        ApplicationArea = All;
                        Caption = 'Last Modified by User';
                        Tooltip = 'Specifies the modifying user.';
                        Editable = false;
                    }
                    field("Creation Date/Time"; Rec."Creation Date/Time")
                    {
                        ApplicationArea = All;
                        Caption = 'Creation Date/Time';
                        Tooltip = 'Specifies the creation date and the creation time.';
                        Editable = false;
                    }
                    field("Created by User"; Rec."Created by User")
                    {
                        ApplicationArea = All;
                        Caption = 'Created by User';
                        Tooltip = 'Specifies the creating user.';
                        Editable = false;
                    }
                }
            }
            part(Lines_Ctrl; "BET FN Admeas Prod Rcdg Ln")
            {
                ApplicationArea = All;
                SubPageLink = "Admeas. Prod. Dev. Doc. No." = FIELD("Admeas. Prod. Dev. Doc. No."),
                              "Recording No." = FIELD("Recording No."),
                              "Line Type" = CONST(Admeasurement);
            }
        }
        area(factboxes)
        {
            part(Control5079230; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = CONST(5138689),
                              "Source SystemId" = FIELD(SystemId),
                              "Default Picture" = CONST(true);
            }
            systempart(Control5079215; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079216; Notes)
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
                    Tooltip = 'Admeasurement Scale (Model)';
                    Image = ViewPage;
                    RunObject = Page "BET FN Admeasurement Scale";
                    RunPageLink = "No." = FIELD("Admeasurement Scale No.");
                }
                action(Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Text';
                    Image = Text;
                    RunObject = Page "BET FN Admeas Prod Rec Txt";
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
                    ApplicationArea = All;
                    Caption = 'Show References';
                    Tooltip = 'Show References';
                    Image = ShowMatrix;

                    trigger OnAction()
                    begin
                        ToggleShowRef();
                    end;
                }
                action("New &Recording")
                {
                    ApplicationArea = All;
                    Caption = 'New &Recording';
                    Tooltip = 'New &Recording';
                    Image = NewToDo;

                    trigger OnAction()
                    var
                        AdmeasProdDevelopment_LT: Record "BET FN Admeas Prod Dvlpmt";
                        CreateNewRecordingQst: Label 'Do you really want to create a new recording for %1 %2?', Comment = '%1, %2';
                    begin
                        Rec.TestField(Rec."Admeas. Prod. Dev. Doc. No.");
                        AdmeasProdDevelopment_LT.Get(Rec."Admeas. Prod. Dev. Doc. No.");

                        if not Confirm(CreateNewRecordingQst, false, AdmeasProdDevelopment_LT.TableCaption(), AdmeasProdDevelopment_LT."No.") then
                            exit;

                        Rec.CreateNewRecording(AdmeasProdDevelopment_LT, Rec, false);
                        CurrPage.Update(false);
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
                        Rec.SetStatus(Rec, Rec.Status::Finished);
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
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Show References_Promoted"; "Show References")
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
        CurrPage.Editable(Rec.Status = Rec.Status::Open);
    end;


    local procedure ToggleShowRef()
    var
        ShowRef_L: Boolean;
    begin
        ShowRef_L := false;
        if not ShowRef_L then
            ShowRef_L := true
        else
            ShowRef_L := false;

        CurrPage.Lines_Ctrl.Page.SetShowReferences(ShowRef_L);
    end;
}

