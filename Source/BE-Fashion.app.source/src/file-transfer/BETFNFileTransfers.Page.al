/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
page 5407798 "BET FN File Transfers"
{
    // beterna StK 13.10.17 - Erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'File Transfers';
    CardPageID = "BET FN File Transfer";
    PageType = List;
    SourceTable = "BET FN File Transfer Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Transfer Type"; "Transfer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Type.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Server; Server)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Server.';
                }
                field(Sequence; Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
                }
                field("COMMIT Before Transfer"; "COMMIT Before Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if COMMIT is executed Before Transfer.';
                }
                field("COMMIT After Transfer"; "COMMIT After Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if COMMIT is executed After Transfer.';
                }
                field("Source Table No."; "Source Table No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Table No.';
                    Visible = false;
                }
                field("Source Table Name"; "Source Table Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Table Name.';
                    Visible = false;
                }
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
}

