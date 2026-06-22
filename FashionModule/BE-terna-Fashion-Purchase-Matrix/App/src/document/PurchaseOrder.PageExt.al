namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;
using Microsoft.Purchases.Document;

pageextension 5618862 "Purchase Order" extends "Purchase Order"
{
    layout
    {
        addlast(General)
        {
            group(BETFNMatrixRecording)
            {
                Caption = 'Matrix Recording';

                field(BETFNDistributionDirection; Rec."BET FN Distribution Direction")
                {
                    ApplicationArea = All;
                }
                field("BET FN Matrix Recording Type"; Rec."BET FN Matrix Recording Type")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        addlast("O&rder")
        {
            action(BETFNMatrixHeaders)
            {
                Caption = 'Matrix Headers';
                ToolTip = 'Show the matrix headers for this purchase order.';
                ApplicationArea = All;
                RunObject = page "Purch Matrix Headers";
                RunPageLink = "Source Type" = field("Document Type"), "Source No." = field("No.");
                Image = Documents;
            }
            action(BETFNMatrixLines)
            {
                Caption = 'Matrix Lines';
                ToolTip = 'Show the matrix lines for this purchase order.';
                ApplicationArea = All;
                RunObject = page "Purch Matrix Lines";
                RunPageLink = "Source Type" = field("Document Type"), "Source No." = field("No.");
                Image = Line;
            }
            action(BETFNMatrixEntries)
            {
                Caption = 'Matrix Entries';
                ToolTip = 'Show the matrix entries for this purchase order.';
                ApplicationArea = All;
                RunObject = page "Purchase Order Matrix Entries";
                RunPageLink = "Source Type" = field("Document Type"), "Source No." = field("No.");
                Image = Entries;
            }
        }

        addlast(Category_Category8)
        {
            actionref(BETFNMatrixHeadersRef; BETFNMatrixHeaders)
            {
            }
            actionref(BETFNMatrixLinesRef; BETFNMatrixLines)
            {
            }
            actionref(BETFNMatrixEntriesRef; BETFNMatrixEntries)
            {
            }
        }

        addlast("F&unctions")
        {
            action(BETFNDeleteMatrixData)
            {
                Caption = 'Delete Matrix Data';
                ToolTip = 'Delete all matrix data and purchase lines for this purchase order. This allows to change matrix parameters. This function must be used with caution.';
                ApplicationArea = All;
                Image = DeleteExpiredComponents;

                trigger OnAction()
                var
                    FPurchOrderMatrixReset: Codeunit FPurchMatrixReset;
                begin
                    FPurchOrderMatrixReset.DeleteAllPurchMatrixData(Rec, true);
                end;
            }

            action(BETFNReleaseMatrixLock)
            {
                Caption = 'Release Matrix Lock';
                ToolTip = 'Release the matrix recording lock for this purchase order. This allows other users to modify matrix entries. This function must be used with caution.';
                ApplicationArea = All;
                Image = ReopenCancelled;

                trigger OnAction()
                var
                    PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
                begin
                    PurchaseOrderMatrixMgt.ReleasePurchaseOrderMatrixLock(Enum::"Purch Matrix Source Type"::"Purchase Header", Rec);
                end;
            }

            action(BETFNCompleteMatrixInput)
            {
                Caption = 'Complete Matrix Input';
                ToolTip = 'Mark the matrix input as completed. This prevents further changes to matrix parameters.';
                ApplicationArea = All;
                Image = Confirm;

                trigger OnAction()
                var
                    PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
                begin
                    PurchaseOrderMatrixMgt.CompleteMatrixInput(Rec, true);
                end;
            }

            action(BETFNCreateMatrixDataFromLines)
            {
                Caption = 'Create Matrix Data from Lines';
                ToolTip = 'Create matrix data from existing purchase lines.';
                ApplicationArea = All;
                Image = CreateLinesFromTimesheet;

                trigger OnAction()
                var
                    CreateMatrixDataMgt: Codeunit "Create Matrix Data Mgt.";
                begin
                    CreateMatrixDataMgt.CreateMatrixDataFromPurchaseLines(Rec, true);
                end;
            }
        }

        addafter("BET FN &Distribute By Branch_Promoted")
        {
            actionref(BETFNCompleteMatrixInputRef; BETFNCompleteMatrixInput)
            {
            }
        }
    }
}