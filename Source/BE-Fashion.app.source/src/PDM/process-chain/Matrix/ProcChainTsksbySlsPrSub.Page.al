namespace BeTerna.PDM.ProcessChain.Matrix;
using Microsoft.CRM.Team;
using System.Utilities;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407810 "Proc Chain Tsks by SlsPr Sub"
{
    ApplicationArea = All;
    Caption = 'Lines';
    DataCaptionExpression = '';
    Editable = false;
    LinksAllowed = false;
    PageType = ListPart;
    SourceTable = "Salesperson/Purchaser";
    SourceTableView = where("BET FN Process Chain Person" = const(true));
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                }
                field("Total Nos Tasks"; TotalTasks)
                {
                    ToolTip = 'Specifies the Total No. of Tasks.';
                    Caption = 'Tasks Total';
                    BlankZero = true;

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(0);
                    end;
                }
                field("MATRIX_CellData[1]"; MATRIX_CellData[1])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[1];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(1);
                    end;
                }
                field("MATRIX_CellData[2]"; MATRIX_CellData[2])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[2];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(2);
                    end;
                }
                field("MATRIX_CellData[3]"; MATRIX_CellData[3])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[3];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(3);
                    end;
                }
                field("MATRIX_CellData[4]"; MATRIX_CellData[4])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[4];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(4);
                    end;
                }
                field("MATRIX_CellData[5]"; MATRIX_CellData[5])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[5];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(5);
                    end;
                }
                field("MATRIX_CellData[6]"; MATRIX_CellData[6])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[6];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(6);
                    end;
                }
                field("MATRIX_CellData[7]"; MATRIX_CellData[7])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[7];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(7);
                    end;
                }
                field("MATRIX_CellData[8]"; MATRIX_CellData[8])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[8];

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(8);
                    end;
                }
                field("MATRIX_CellData[9]"; MATRIX_CellData[9])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[9];

                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(9);
                    end;
                }
                field("MATRIX_CellData[10]"; MATRIX_CellData[10])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[10];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(10);
                    end;
                }
                field("MATRIX_CellData[11]"; MATRIX_CellData[11])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[11];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(11);
                    end;
                }
                field("MATRIX_CellData[12]"; MATRIX_CellData[12])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[12];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(12);
                    end;
                }
                field("MATRIX_CellData[13]"; MATRIX_CellData[13])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[13];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(13);
                    end;
                }
                field("MATRIX_CellData[14]"; MATRIX_CellData[14])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[14];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(14);
                    end;
                }
                field("MATRIX_CellData[15]"; MATRIX_CellData[15])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[15];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(15);
                    end;
                }
                field("MATRIX_CellData[16]"; MATRIX_CellData[16])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[16];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(16);
                    end;
                }
                field("MATRIX_CellData[17]"; MATRIX_CellData[17])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[17];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(17);
                    end;
                }
                field("MATRIX_CellData[18]"; MATRIX_CellData[18])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[18];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(18);
                    end;
                }
                field("MATRIX_CellData[19]"; MATRIX_CellData[19])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[19];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(19);
                    end;
                }
                field("MATRIX_CellData[20]"; MATRIX_CellData[20])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[20];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(20);
                    end;
                }
                field("MATRIX_CellData[21]"; MATRIX_CellData[21])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[21];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(21);
                    end;
                }
                field("MATRIX_CellData[22]"; MATRIX_CellData[22])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[22];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(22);
                    end;
                }
                field("MATRIX_CellData[23]"; MATRIX_CellData[23])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[23];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(23);
                    end;
                }
                field("MATRIX_CellData[24]"; MATRIX_CellData[24])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[24];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(24);
                    end;
                }
                field("MATRIX_CellData[25]"; MATRIX_CellData[25])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[25];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(25);
                    end;
                }
                field("MATRIX_CellData[26]"; MATRIX_CellData[26])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[26];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(26);
                    end;
                }
                field("MATRIX_CellData[27]"; MATRIX_CellData[27])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[27];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(27);
                    end;
                }
                field("MATRIX_CellData[28]"; MATRIX_CellData[28])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[28];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(28);
                    end;
                }
                field("MATRIX_CellData[29]"; MATRIX_CellData[29])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[29];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(29);
                    end;
                }
                field("MATRIX_CellData[30]"; MATRIX_CellData[30])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[30];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(30);
                    end;
                }
                field("MATRIX_CellData[31]"; MATRIX_CellData[31])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[31];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(31);
                    end;
                }
                field("MATRIX_CellData[32]"; MATRIX_CellData[32])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[32];
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(32);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        OnAfterGetRecord_GetMatrixValues();
    end;

    var
        MatrixRecords: array[32] of Record Date;
        MATRIX_CellData: array[32] of Integer;
        TotalTasks: Integer;

        TypeOfQuantity: Option "Period","Until Enddate Period";
        MATRIX_CaptionSet: array[32] of Text[100];


    local procedure GetDateFilter(TypeOfQuantityToShow: Option "Period","Until Enddate Period"; MatrixDateRecord: array[32] of Record Date; ColumnID: Integer): Text
    var
        SalespersonPurchaserForDateFilter: Record "Salesperson/Purchaser";
    begin
        Clear(SalespersonPurchaserForDateFilter);
        if ColumnID <> 0 then
            case TypeOfQuantityToShow of
                TypeOfQuantityToShow::Period:
                    if MatrixDateRecord[ColumnID]."Period Start" = MatrixDateRecord[ColumnID]."Period End" then
                        SalespersonPurchaserForDateFilter.SetRange("Date Filter", MatrixDateRecord[ColumnID]."Period Start")
                    else
                        SalespersonPurchaserForDateFilter.SetRange("Date Filter", MatrixDateRecord[ColumnID]."Period Start", MatrixDateRecord[ColumnID]."Period End");
                TypeOfQuantityToShow::"Until Enddate Period":
                    SalespersonPurchaserForDateFilter.SetRange("Date Filter", 0D, MatrixDateRecord[ColumnID]."Period End");
            end;
        exit(SalespersonPurchaserForDateFilter.GetFilter("Date Filter"));
    end;

    local procedure OnAfterGetRecord_GetMatrixValues()
    var
        ProcessChainMatrix: Codeunit "Process Chain Matrix";
        MATRIX_CurrentColumnOrdinal: Integer;
    begin
        // Berechnung der einzelnen Spaltenwerte
        for MATRIX_CurrentColumnOrdinal := 1 to 32 do
            MATRIX_CellData[MATRIX_CurrentColumnOrdinal] := ProcessChainMatrix.GetNoOfTaskForResponsibilityAndDateFilter(Rec.Code, GetDateFilter(TypeOfQuantity, MatrixRecords, MATRIX_CurrentColumnOrdinal));

        TotalTasks := ProcessChainMatrix.GetNoOfTaskForResponsibilityAndDateFilter(Rec.Code, '');
    end;

    local procedure MATRIX_OnAssistEdit(MATRIX_ColumnOrdinal: Integer)
    var
        ProcessChainMatrix: Codeunit "Process Chain Matrix";
    begin
        ProcessChainMatrix.ShowTaskForResponsibilityAndDateFilter(Rec.Code, GetDateFilter(TypeOfQuantity, MatrixRecords, MATRIX_ColumnOrdinal));
    end;

    /// <summary>
    /// [Process Chain] Load the matrix with the new columns and records.
    /// </summary>
    /// <param name="NewMatrixColumns"></param>
    /// <param name="NewMatrixRecords"></param>
    /// <param name="TypeOfQuantityToSet"></param>
    /// <param name="SalesPersonPurchaserFilterToSet"></param>
    procedure LoadMatrix(NewMatrixColumns: array[32] of Text[1024]; var NewMatrixRecords: array[32] of Record Date; TypeOfQuantityToSet: Option "Period","Until Enddate Period"; SalesPersonPurchaserFilterToSet: Text)
    begin
        CopyArray(MATRIX_CaptionSet, NewMatrixColumns, 1);
        CopyArray(MatrixRecords, NewMatrixRecords, 1);
        TypeOfQuantity := TypeOfQuantityToSet;
        Rec.SetFilter(Code, SalesPersonPurchaserFilterToSet);
        CurrPage.Update(false);
    end;
}
