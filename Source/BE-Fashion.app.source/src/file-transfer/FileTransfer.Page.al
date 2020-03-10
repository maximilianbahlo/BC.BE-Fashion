page 5407799 "File Transfer"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfer';
    PageType = Document;
    SourceTable = "File Transfer Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Transfer Type"; "Transfer Type")
                {

                    trigger OnValidate()
                    begin
                        SetEditable();
                        CurrPage.Update();
                    end;
                }
                field(Status; Status)
                {
                }
                field(Description; Description)
                {
                }
                field(Sequence; Sequence)
                {
                }
                group("Remote Server")
                {
                    Caption = 'Remote Server';
                    field(Server; Server)
                    {
                    }
                    field(Port; Port)
                    {
                        Editable = Editable_G;
                    }
                    field(Username; Username)
                    {
                        Editable = Editable_G;
                    }
                    field(Password; Password)
                    {
                        Editable = Editable_G;
                    }
                }
                group(Settings)
                {
                    Caption = 'Settings';
                    field("Sleep Time Between Files"; "Sleep Time Between Files")
                    {
                    }
                    field("Max. No. of Filetransfers"; "Max. No. of Filetransfers")
                    {
                    }
                    field("Deactivate MD5 Check"; "Deactivate MD5 Check")
                    {
                    }
                    field("COMMIT Before Transfer"; "COMMIT Before Transfer")
                    {
                    }
                    field("COMMIT After Transfer"; "COMMIT After Transfer")
                    {
                    }
                    field("Source Table No."; "Source Table No.")
                    {
                        Importance = Additional;
                        ToolTip = 'Set a Source Table No. for a Job Queue Parameter.';
                    }
                    field("Source Table Name"; "Source Table Name")
                    {
                        Importance = Additional;
                    }
                    field("Last Modification User ID"; "Last Modification User ID")
                    {
                        Importance = Additional;
                    }
                    field("Last Modification Date"; "Last Modification Date")
                    {
                        Importance = Additional;
                    }
                    field("Last Modification Time"; "Last Modification Time")
                    {
                        Importance = Additional;
                    }
                }
            }
            part(Lines; "File Transfer Subpage")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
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
                        FileTransferMgt_LC: Codeunit "File Transfer Mgt.";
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
                        FileTransferMgt_LC: Codeunit "File Transfer Mgt.";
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
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Show the error message that has stopped the entry.';

                    trigger OnAction()
                    var
                        FileTransferMgt_LC: Codeunit "File Transfer Mgt.";
                    begin
                        FileTransferMgt_LC.ShowErrorMessage(Rec);
                    end;
                }
                action(StartTransfer)
                {
                    Caption = 'Start Transfer';
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ProcessFileTransfer_LC: Codeunit "Process File Transfer";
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
                    RunObject = Page "File Transfer Log Entries";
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
                        FileTransferMgt_LC: Codeunit "File Transfer Mgt.";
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
        if Rec."Transfer Type" in [Rec."Transfer Type"::"FTP Transfer", Rec."Transfer Type"::"FTPS Transfer", Rec."Transfer Type"::"SFTP Transfer"] then
            Editable_G := true
        else
            Editable_G := false;
    end;

    local procedure AssistEdit(xFileTransferHeader_PT: Record "File Transfer Header"): Boolean
    var
        FileTransferHeader_LT: Record "File Transfer Header";
        FileTransferHeader2_LT: Record "File Transfer Header";
        FileTransferSetup_LT: Record "File Transfer Setup";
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

