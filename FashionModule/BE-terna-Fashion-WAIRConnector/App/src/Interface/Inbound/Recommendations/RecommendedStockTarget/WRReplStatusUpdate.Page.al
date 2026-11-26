namespace BeTerna.Fashion.WAIRConnector;
using System.Utilities;

page 5241101 "WR Repl. Status Update"
{
    Caption = 'WAIR Replenishment Status Update';
    PageType = Document;
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    UsageCategory = None;
    SourceTable = "WR Repl. Status Update Hdr";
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
                field("Activation Status DateTime"; Rec."Activation Status DateTime")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field(Status; Rec.Status)
                {
                    StyleExpr = StatusStyle;
                }
            }
            part(Lines; "WR Repl. Status Update SubP")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CheckReplStatusUpdate)
            {
                Caption = 'Check';
                ToolTip = 'Check the replenishment status update document from WAIR.';
                Image = CheckList;

                trigger OnAction()
                var
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportReplStatusUpdateData: Interface "IRetrieve WR ReplActStats Hndl";
                begin
                    ImportMgt.ImportReplStatusUpdateFactory(ImportReplStatusUpdateData);
                    ImportReplStatusUpdateData.CheckActivationStatus(Rec);
                    CurrPage.Update(false);
                end;
            }

            action(ProcessReplStatusUpdate)
            {
                Caption = 'Process';
                ToolTip = 'Process the replenishment status update document from WAIR.';
                Image = Process;

                trigger OnAction()
                var
                    ConfirmMgt: Codeunit "Confirm Management";
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportReplStatusUpdateData: Interface "IRetrieve WR ReplActStats Hndl";
                    ProcessReplStatusUpdateQst: Label 'Do you really want to process this replenishment status update?';
                begin
                    if ConfirmMgt.GetResponse(ProcessReplStatusUpdateQst) then begin
                        ImportMgt.ImportReplStatusUpdateFactory(ImportReplStatusUpdateData);
                        ImportReplStatusUpdateData.ProcessActivationStatus(Rec);
                        CurrPage.Update(false);
                    end;
                end;
            }

            action(AbandonReplStatusUpdate)
            {
                Caption = 'Abandon';
                ToolTip = 'Abandon the replenishment status update from WAIR.';
                Image = Delete;
                trigger OnAction()
                var
                    ConfirmMgt: Codeunit "Confirm Management";
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportReplStatusUpdateData: Interface "IRetrieve WR ReplActStats Hndl";
                    AbandonActivationStatusQst: Label 'Do you really want to abandon this replenishment status update?';
                begin
                    if ConfirmMgt.GetResponse(AbandonActivationStatusQst) then begin
                        ImportMgt.ImportReplStatusUpdateFactory(ImportReplStatusUpdateData);
                        ImportReplStatusUpdateData.AbandonActivationStatus(Rec);
                        CurrPage.Update(false);
                    end;
                end;
            }
        }

        area(Promoted)
        {
            actionref(CheckReplStatusUpdate_Promoted; CheckReplStatusUpdate)
            {
            }
            actionref(ProcessReplStatusUpdate_Promoted; ProcessReplStatusUpdate)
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