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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                group(Control5079217)
                {
                    ShowCaption = false;
                    field("Admeas. Prod. Dev. Doc. No."; Rec."Admeas. Prod. Dev. Doc. No.")
                    {
                        Caption = 'Admeasurement Production Development Document No.';
                        ToolTip = 'Specifies the Admeas. Prod. Dev. Doc. No.';
                        Editable = false;
                    }
                    field("Recording No."; Rec."Recording No.")
                    {
                        Caption = 'Recoding No.';
                        ToolTip = 'Specifies the Recording No.';
                        Editable = false;
                    }
                    field("Sample Type"; Rec."Sample Type")
                    {
                        Caption = 'Sample Type';
                        ToolTip = 'Specifies the Sample Type.';
                        ShowMandatory = true;
                    }
                    field(Description; Rec.Description)
                    {
                        Caption = 'Description';
                        ToolTip = 'Specifies the Description.';
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        Caption = 'Item No.';
                        ToolTip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Size Run"; Rec."Size Run")
                    {
                        Caption = 'Size Run Code';
                        ToolTip = 'Specifies the Size Run.';
                        Editable = false;
                    }
                    field("Admeasurement Scale No."; Rec."Admeasurement Scale No.")
                    {
                        Caption = 'Admeasurement Scale No.';
                        ToolTip = 'Specifies the Admeasurement Scale No.';
                    }
                }
                group(Control5079218)
                {
                    ShowCaption = false;
                    field(Status; Rec.Status)
                    {
                        Caption = 'Status';
                        ToolTip = 'Specifies the Status.';
                    }
                    field("Last Date/Time Modified"; Rec."Last Date/Time Modified")
                    {
                        Caption = 'Last Date/Time Modified';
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
                        Caption = 'Last Modified by User';
                        ToolTip = 'Specifies the modifying user.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Creation Date/Time"; Rec."Creation Date/Time")
                    {
                        Caption = 'Creation Date/Time';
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
                        Caption = 'Created by User';
                        ToolTip = 'Specifies the creating user.';
                        Editable = false;
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                }
            }
            part(Lines_Ctrl; "BET FN Admeas Prod Rcdg Ln")
            {
                SubPageLink = "Admeas. Prod. Dev. Doc. No." = field("Admeas. Prod. Dev. Doc. No."),
                              "Recording No." = field("Recording No."),
                              "Line Type" = const(Admeasurement);
            }
        }
        area(FactBoxes)
        {
            part(Control5079230; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5138689),
                              "Source SystemId" = field(SystemId),
                              "Default Picture" = const(true);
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
        area(Navigation)
        {
            group("Admeasurement Scale")
            {
                Caption = 'Admeasurement Scale';
                action("Admeasurement Scale (Model)")
                {
                    ToolTip = 'Admeasurement Scale (Model)';
                    Image = ViewPage;
                    RunObject = page "BET FN Admeasurement Scale";
                    RunPageLink = "No." = field("Admeasurement Scale No.");
                }
                action(Text)
                {
                    ToolTip = 'Text';
                    Image = Text;
                    RunObject = page "BET FN Admeas Prod Rec Txt";
                    RunPageLink = "Admeas. Prod. Dev. Doc. No." = field("Admeas. Prod. Dev. Doc. No."),
                                  "Recording No." = field("Recording No.");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Show References")
                {
                    Caption = 'Show References';
                    ToolTip = 'Show References';
                    Image = ShowMatrix;

                    trigger OnAction()
                    begin
                        ToggleShowRef();
                    end;
                }
                action("New &Recording")
                {
                    Caption = 'New Recording';
                    ToolTip = 'New Recording';
                    Image = NewToDo;

                    trigger OnAction()
                    var
                        AdmeasProdDevelopment_LT: Record "BET FN Admeas Prod Dvlpmt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateNewRecordingQst: Label 'Do you really want to create a new recording for %1 %2?', Comment = '%1, %2';
                    begin
                        Rec.TestField(Rec."Admeas. Prod. Dev. Doc. No.");
                        AdmeasProdDevelopment_LT.Get(Rec."Admeas. Prod. Dev. Doc. No.");

                        if not ConfirmManagement.GetResponse(StrSubstNo(CreateNewRecordingQst, AdmeasProdDevelopment_LT.TableCaption(), AdmeasProdDevelopment_LT."No."), false) then
                            exit;

                        Rec.CreateNewRecording(AdmeasProdDevelopment_LT, Rec, false);
                        CurrPage.Update(false);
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
                        Rec.SetStatus(Rec, Rec.Status::Finished);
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

