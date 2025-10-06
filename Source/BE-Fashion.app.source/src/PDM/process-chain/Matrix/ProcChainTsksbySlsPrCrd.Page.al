namespace BeTerna.PDM.ProcessChain.Matrix;
using Microsoft.Foundation.Company;
using Microsoft.CRM.Team;
using Microsoft.Foundation.Enums;
using Microsoft.Finance.Analysis;
using System.Utilities;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407798 "Proc Chain Tsks by SlsPr Crd"
{
    ApplicationArea = All;
    Caption = 'Process Chain Tasks by Responsible Person';
    PageType = Card;
    SourceTable = "Company Information";
    UsageCategory = Tasks;
    InsertAllowed = false;
    DeleteAllowed = false;
    Editable = true;
    Extensible = true;
    layout
    {
        area(Content)
        {
            group(Options)
            {
                Caption = 'Tasks by Due Date';

                field("Period Type"; AnalysisPeriodType)
                {
                    ToolTip = 'Specifies the Period Type.';
                    Caption = 'View by';

                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
                field("Qty. Type"; TypeOfQuantity)
                {
                    ToolTip = 'Specifies the Quantity Type.';
                    Caption = 'View as';
                    OptionCaption = 'Period,Until Enddate Period';

                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
                field(SalesPersonPurchaserFilter; SalesPersonPurchaserFilter)
                {
                    ToolTip = 'Responsibility Filter';
                    Caption = 'Responsibility Filter';
                    TableRelation = "Salesperson/Purchaser" where("BET FN Process Chain Person" = const(true));
                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
            }
            part(MatrixForm; "Proc Chain Tsks by SlsPr Sub")
            {
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Previous Set")
            {
                Caption = 'Previous Set';
                Image = PreviousSet;
                ToolTip = 'Previous Set';

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::Previous);
                end;
            }
            action("Previous Column")
            {
                Caption = 'Previous Column';
                ToolTip = 'Previous Column';
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                Caption = 'Next Column';
                ToolTip = 'Next Column';
                Image = NextRecord;

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::NextColumn);
                end;
            }
            action("Next Set")
            {
                Caption = 'Next Set';
                Image = NextSet;
                ToolTip = 'Next Set';

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::Next);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Previous Set_Promoted"; "Previous Set")
                {
                }
                actionref("Previous Column_Promoted"; "Previous Column")
                {
                }
                actionref("Next Column_Promoted"; "Next Column")
                {
                }
                actionref("Next Set_Promoted"; "Next Set")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        SetColumns(MATRIX_SetWanted::Initial);
    end;

    var
        MatrixRecords: array[32] of Record Date;
        MATRIX_CaptionSet: array[32] of Text[100];
        MATRIX_CaptionRange: Text;
        MATRIX_PKFirstRecInCurrSet: Text;
        AnalysisPeriodType: Enum "Analysis Period Type";
        MATRIX_CurrSetLength: Integer;
        MATRIX_SetWanted: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn;
        TypeOfQuantity: Option "Period","Until Enddate Period";
        SalesPersonPurchaserFilter: Text;

    local procedure SetColumns(SetWanted: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn)
    var
        MatrixMgt: Codeunit "Matrix Management";
    begin
        MatrixMgt.GeneratePeriodMatrixData(SetWanted, 32, false, AnalysisPeriodType, '',
        MATRIX_PKFirstRecInCurrSet, MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrSetLength, MatrixRecords);

        UpdateMatrixSubform();
    end;

    local procedure UpdateMatrixSubform()
    begin
        CurrPage.MatrixForm.Page.LoadMatrix(MATRIX_CaptionSet, MatrixRecords, TypeOfQuantity, SalesPersonPurchaserFilter);
        CurrPage.Update(false);
    end;

    /// <summary>
    /// [Process Chain] Set the filter for the Sales Person / Purchaser.
    /// </summary>
    /// <param name="SalesPersonPurchaserFilterToSet"></param>
    procedure SetSalesPersonPurchaserFilter(SalesPersonPurchaserFilterToSet: Text)
    begin
        SalesPersonPurchaserFilter := SalesPersonPurchaserFilterToSet;
    end;
}