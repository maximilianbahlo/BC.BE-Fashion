namespace BeTerna.Fashion.WAIRConnector;
using System.Utilities;

page 5241084 "WR Stock Target"
{
    PageType = Document;
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    UsageCategory = None;
    SourceTable = "WR Stock Target Header";
    Extensible = true;
    Caption = 'Stock Target Recommendation';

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
                field("Forecast Date"; Rec."Forecast Date")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field(Status; Rec."Status")
                {
                }
            }
            part(Control12; "WR Stock Target Lines Subp")
            {
                SubPageLink = "Document No." = field("No.");
            }
        }

    }

    actions
    {
        area(Processing)
        {
            action(CheckStockTarget)
            {
                Caption = 'Check Stock Target';
                ToolTip = 'Check the stock target recommendation from WAIR.';
                Image = CheckList;

                trigger OnAction()
                var
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportStockTargetData: Interface "IRetrieve WR Stock Targets Handler";
                begin
                    ImportMgt.ImportStockTargetsFactory(ImportStockTargetData);
                    ImportStockTargetData.CheckStockTarget(Rec);
                    CurrPage.Update(false);
                end;
            }

            action(ProcessStockTarget)
            {
                Caption = 'Process Stock Target';
                ToolTip = 'Process the stock target recommendation from WAIR and create keep in stock quantities in BC.';
                Image = Process;

                trigger OnAction()
                var
                    ConfirmMgt: Codeunit "Confirm Management";
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportStockTargetData: Interface "IRetrieve WR Stock Targets Handler";
                    ProcessStockTargetQst: Label 'Do you really want to process this stock target recommendation?';
                begin
                    if ConfirmMgt.GetResponse(ProcessStockTargetQst) then begin
                        ImportMgt.ImportStockTargetsFactory(ImportStockTargetData);
                        ImportStockTargetData.ProcessStockTarget(Rec);
                        CurrPage.Update(false);
                    end;
                end;
            }

            action(AbandonStockTarget)
            {
                Caption = 'Abandon Stock Target';
                ToolTip = 'Abandon the stock target recommendation from WAIR.';
                Image = Delete;
                trigger OnAction()
                var
                    ConfirmMgt: Codeunit "Confirm Management";
                    ImportMgt: Codeunit "Import Mgt.";
                    ImportStockTargetData: Interface "IRetrieve WR Stock Targets Handler";
                    AbandonStockTargetQst: Label 'Do you really want to abandon this stock target recommendation?';
                begin
                    if ConfirmMgt.GetResponse(AbandonStockTargetQst) then begin
                        ImportMgt.ImportStockTargetsFactory(ImportStockTargetData);
                        ImportStockTargetData.AbandonStockTarget(Rec);
                        CurrPage.Update(false);
                    end;
                end;
            }
        }

        area(Promoted)
        {
            actionref(CheckStockTarget_Promoted; CheckStockTarget)
            {
            }
            actionref(ProcessStockTarget_Promoted; ProcessStockTarget)
            {
            }
        }
    }
}