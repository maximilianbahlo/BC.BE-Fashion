namespace BeTerna.Fashion.WAIRConnector;
using System.Utilities;

page 5241088 "WR Transfer"
{
    PageType = Document;
    Caption = 'WR Transfer';
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    UsageCategory = None;
    SourceTable = "WR Transfer Header";
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;

                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field(Status; Rec."Status")
                {
                    StyleExpr = StatusStyle;
                }
            }
            part(Control12; "WR Transfer Lines Subp")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CheckTransfer)
            {
                Caption = 'Check Transfer';
                ToolTip = 'Check the transfer recommendation from WAIR.';
                Image = CheckList;

                trigger OnAction()
                var
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportTransferData: Interface "IRetrieve WR Transfers Handler";
                begin
                    ImportMgt.ImportTransfersFactory(ImportTransferData);
                    ImportTransferData.CheckTransfers(Rec);
                    CurrPage.Update(false);
                end;
            }

            action(ProcessTransfer)
            {
                Caption = 'Process Transfer';
                ToolTip = 'Process the transfer recommendation from WAIR and restackings in BC.';
                Image = Process;

                trigger OnAction()
                var
                    ConfirmMgt: Codeunit "Confirm Management";
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportTransferData: Interface "IRetrieve WR Transfers Handler";
                    ProcessTransferQst: Label 'Do you really want to process this transfer recommendation?';
                begin
                    if ConfirmMgt.GetResponse(ProcessTransferQst) then begin
                        ImportMgt.ImportTransfersFactory(ImportTransferData);
                        ImportTransferData.ProcessTransfers(Rec);
                        CurrPage.Update(false);
                    end;
                end;
            }

            action(AbandonTransfer)
            {
                Caption = 'Abandon Transfer';
                ToolTip = 'Abandon the transfer recommendation from WAIR.';
                Image = Delete;
                trigger OnAction()
                var
                    ConfirmMgt: Codeunit "Confirm Management";
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportTransferData: Interface "IRetrieve WR Transfers Handler";
                    AbandonTransferQst: Label 'Do you really want to abandon this transfer recommendation?';
                begin
                    if ConfirmMgt.GetResponse(AbandonTransferQst) then begin
                        ImportMgt.ImportTransfersFactory(ImportTransferData);
                        ImportTransferData.AbandonTransfers(Rec);
                        CurrPage.Update(false);
                    end;
                end;
            }
        }

        area(Promoted)
        {
            actionref(CheckTransfer_Promoted; CheckTransfer)
            {
            }
            actionref(ProcessTransfer_Promoted; ProcessTransfer)
            {
            }
        }
    }

    var
        IsEditable: Boolean;
        StatusStyle: Text;

    trigger OnOpenPage()
    begin
        // to prevent user from losing focus during processing / check
        if not IsNullGuid(Rec.SystemId) then begin
            Rec.Reset();
            Rec.SetRecFilter();
        end;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        IsEditable := not (Rec.Status = Rec.Status::"Processed");
        StatusStyle := SetStyleStatus();
        CurrPage.Editable(IsEditable);
    end;

    local procedure SetStyleStatus(): Text
    begin
        case Rec.Status of
            Rec.Status::Pending:
                exit(Format(PageStyle::Standard));
            Rec.Status::"Checked":
                exit(Format(PageStyle::StandardAccent));
            Rec.Status::"Processed":
                exit(Format(PageStyle::Favorable));
            Rec.Status::Abandoned:
                exit(Format(PageStyle::Unfavorable));
            else
                exit(Format(PageStyle::None));
        end;
    end;
}