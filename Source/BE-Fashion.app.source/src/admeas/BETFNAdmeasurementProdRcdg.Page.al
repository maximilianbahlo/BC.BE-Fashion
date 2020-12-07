/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5407795 "BET FN Admeasurement Prod Rcdg"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Admeas. Prod. Recording';
    InsertAllowed = false;
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "BET FN Admeas Prod Rcdg Hdr";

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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Admeas. Prod. Dev. Doc. No.';
                        Editable = false;
                    }
                    field("Recording No."; "Recording No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Recording No.';
                        Editable = false;
                    }
                    field("Sample Type"; "Sample Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sample Type.';
                        ShowMandatory = true;
                    }
                    field(Description; Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Item No."; "Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Size Run"; "Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size Run.';
                        Editable = false;
                    }
                    field("Admeasurement Scale No."; "Admeasurement Scale No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Admeasurement Scale No.';
                    }
                }
                group(Control5079218)
                {
                    ShowCaption = false;
                    field(Status; Status)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Status.';
                    }
                    field("Last Date/Time Modified"; "Last Date/Time Modified")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the timestamp of the last modification.';
                        Editable = false;
                    }
                    field("Last Modified by User"; "Last Modified by User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the modifying user.';
                        Editable = false;
                    }
                    field("Creation Date/Time"; "Creation Date/Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creation date and the creation time.';
                        Editable = false;
                    }
                    field("Created by User"; "Created by User")
                    {
                        ApplicationArea = All;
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
                              "Source Field 1" = FIELD("Admeas. Prod. Dev. Doc. No."),
                              "Default Picture" = CONST(true);
                SubPageView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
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
                    Caption = 'Admeasurement Scale (Model)';
                    Tooltip = 'Admeasurement Scale (Model)';
                    Image = ViewPage;
                    RunObject = Page "BET FN Admeasurement Scale";
                    RunPageLink = "No." = FIELD("Admeasurement Scale No.");
                }
                action(Text)
                {
                    ApplicationArea = All;
                    Caption = 'Text';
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
                    Promoted = true;
                    PromotedCategory = Process;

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
                    Promoted = true;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        AdmeasProdDevelopment_LT: Record "BET FN Admeas Prod Dvlpmt";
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
                    ApplicationArea = All;
                    Caption = 'Release';
                    Tooltip = 'Release';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedOnly = true;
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
                    ApplicationArea = All;
                    Caption = 'Reset Status';
                    Tooltip = 'Reset Status';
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
        ShowRef_L := false;
        if not ShowRef_L then
            ShowRef_L := true
        else
            ShowRef_L := false;

        CurrPage.Lines_Ctrl.Page.SetShowReferences(ShowRef_L);
    end;
}

