page 5407798 "File Transfers"
{
    // beterna StK 13.10.17 - Erstellt

    Caption = 'File Transfers';
    CardPageID = "File Transfer";
    PageType = List;
    SourceTable = "File Transfer Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field("Transfer Type"; "Transfer Type")
                {
                }
                field(Status; Status)
                {
                }
                field(Description; Description)
                {
                }
                field(Server; Server)
                {
                }
                field(Sequence; Sequence)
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
                    Visible = false;
                }
                field("Source Table Name"; "Source Table Name")
                {
                    Visible = false;
                }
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
            group(Action5079217)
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
}

