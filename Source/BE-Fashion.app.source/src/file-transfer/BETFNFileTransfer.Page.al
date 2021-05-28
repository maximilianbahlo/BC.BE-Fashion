#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
page 5407799 "BET FN File Transfer"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfer';
    PageType = Document;
    SourceTable = "BET FN File Transfer Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Transfer Type"; Rec."Transfer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Type.';

                    trigger OnValidate()
                    begin
                        SetEditable();
                        CurrPage.Update();
                    end;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                group("Remote Server")
                {
                    Caption = 'Remote Server';
                    field(Server; Rec.Server)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Server.';
                    }
                    field(Port; Rec.Port)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Port.';
                        Editable = Editable_G;
                    }
                    field(Username; Rec.Username)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Username.';
                        Editable = Editable_G;
                    }
                    field(Password; Rec.Password)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Password.';
                        Editable = Editable_G;
                    }
                }
                group(Settings)
                {
                    Caption = 'Settings';
                    field("Sleep Time Between Files"; Rec."Sleep Time Between Files")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sleep Time Between Files.';
                    }
                    field("Max. No. of Filetransfers"; Rec."Max. No. of Filetransfers")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Max. No. of Filetransfers.';
                    }
                    field("Deactivate MD5 Check"; Rec."Deactivate MD5 Check")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if MD5 Check is deactivated.';
                    }
                    field("COMMIT Before Transfer"; Rec."COMMIT Before Transfer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if COMMIT is executed Before Transfer.';
                    }
                    field("COMMIT After Transfer"; Rec."COMMIT After Transfer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if COMMIT is executed After Transfer.';
                    }
                    field("Source Table No."; Rec."Source Table No.")
                    {
                        ApplicationArea = All;
                        Importance = Additional;
                        ToolTip = 'Set a Source Table No. for a Job Queue Parameter.';
                    }
                    field("Source Table Name"; Rec."Source Table Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Source Table Name.';
                        Importance = Additional;
                    }
                    field("Last Modification User ID"; Rec."Last Modification User ID")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Modification User ID.';
                        Importance = Additional;
                    }
                    field("Last Modification Date"; Rec."Last Modification Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Modification Date.';
                        Importance = Additional;
                    }
                    field("Last Modification Time"; Rec."Last Modification Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Modification Time.';
                        Importance = Additional;
                    }
                }
            }
            part(Lines; "BET FN File Transfer Subpage")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Job &Queue")
            {
                Caption = 'Job &Queue';
                Image = CheckList;
                action(ResetStatus)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Set Status to Ready';
                    Image = ResetStatus;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Change the status of the selected entry.';

                    trigger OnAction()
                    var
                        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
                    begin
                        FileTransferMgt_LC.Restart(Rec);
                    end;
                }
                action(Suspend)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Set On Hold';
                    Image = Pause;
                    Promoted = true;
                    PromotedCategory = Process;
                    ToolTip = 'Change the status of the selected entry.';

                    trigger OnAction()
                    var
                        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
                    begin
                        FileTransferMgt_LC.OnHold(Rec);
                    end;
                }
                action(ShowError)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Show Error';
                    Image = Error;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Show the error message that has stopped the entry.';

                    trigger OnAction()
                    var
                        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
                    begin
                        FileTransferMgt_LC.ShowErrorMessage(Rec);
                    end;
                }
                action(StartTransfer)
                {
                    ApplicationArea = All;
                    Caption = 'Start Transfer';
                    Tooltip = 'Start Transfer';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ProcessFileTransfer_LC: Codeunit "BET FN Process File Transfer";
                    begin
                        ProcessFileTransfer_LC.Run(Rec);
                    end;
                }
            }
        }
        area(navigation)
        {
            group(Action5079229)
            {
                Caption = 'Job &Queue';
                Image = CheckList;
                action(LogEntries)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Log Entries';
                    Image = Log;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "BET FN File Transfer Log Entrs";
                    RunPageLink = "Source No." = FIELD("No.");
                    RunPageView = SORTING("Event No.", "Event Date")
                                  ORDER(Descending);
                    ToolTip = 'View the job queue log entries.';
                }
                action(ShowOrCreateJobQueueEntry)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Show or create Job Queue Entry';
                    Image = ViewDetails;
                    ToolTip = 'Show the record for the selected file transfer.';

                    trigger OnAction()
                    var
                        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
                    begin
                        FileTransferMgt_LC.ShowOrCreateJobQueueEntryFromFileTransferHeader(Rec);
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        SetEditable();
    end;

    var
        Editable_G: Boolean;

    local procedure SetEditable()
    begin
        if Rec."Transfer Type" in [Rec."Transfer Type"::"FTP Transfer", Rec."Transfer Type"::"FTPS Transfer", Rec."Transfer Type"::"SFTP Transfer"] then begin
            Editable_G := true;
        end else
            Editable_G := false;
    end;

    local procedure AssistEdit(xFileTransferHeader_PT: Record "BET FN File Transfer Header"): Boolean
    var
        FileTransferHeader_LT: Record "BET FN File Transfer Header";
        FileTransferHeader2_LT: Record "BET FN File Transfer Header";
        FileTransferSetup_LT: Record "BET FN File Transfer Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        ExistErr: Label '%1 %2 already exists.', Comment = '%1 %2';
    begin
        FileTransferHeader_LT.Copy(Rec);
        FileTransferSetup_LT.Get();
        FileTransferSetup_LT.TestField("File Transfer Nos.");
        if NoSeriesManagement_LC.SelectSeries(FileTransferSetup_LT."File Transfer Nos.",
          xFileTransferHeader_PT."No. Series", FileTransferHeader_LT."No. Series") then begin
            NoSeriesManagement_LC.SetSeries(FileTransferHeader_LT."No.");
            if FileTransferHeader2_LT.Get(FileTransferHeader_LT."No.") then
                Error(ExistErr, FileTransferHeader_LT.TableCaption(), FileTransferHeader_LT."No.");
            Rec := FileTransferHeader_LT;
            exit(true);
        end;
    end;
}
#endif