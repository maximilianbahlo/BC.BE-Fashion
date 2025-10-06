namespace BeTerna.PDM.ProcessChain.Matrix;
using BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Template;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407809 "Proc Chain Tasks by Item Sub"
{
    ApplicationArea = All;
    Caption = 'Lines';
    DataCaptionExpression = '';
    Editable = false;
    LinksAllowed = false;
    PageType = ListPart;
    SourceTable = "Process Chain Templ Ln";
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                ShowCaption = false;
                field("Hrd. Description"; Rec."Hdr. Description")
                {
                    Caption = 'Template Description';
                }

                field(Task; Rec."Task Code")
                {
                    Caption = 'Task Code';
                }
                field("Task Desciption"; Rec."Task Description")
                {
                    Caption = 'Task Description';
                }
                field("Task Desciption 2"; Rec."Task Description 2")
                {
                    Caption = 'Task Description 2';
                    Visible = false;
                }
                field("MATRIX_CellData[1]"; MATRIX_CellData[1])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[1];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field1Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(1);
                    end;
                }
                field("MATRIX_CellData[2]"; MATRIX_CellData[2])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[2];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field2Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(2);
                    end;
                }
                field("MATRIX_CellData[3]"; MATRIX_CellData[3])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[3];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field3Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(3);
                    end;
                }
                field("MATRIX_CellData[4]"; MATRIX_CellData[4])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[4];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field4Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(4);
                    end;
                }
                field("MATRIX_CellData[5]"; MATRIX_CellData[5])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[5];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field5Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(5);
                    end;
                }
                field("MATRIX_CellData[6]"; MATRIX_CellData[6])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[6];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field6Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(6);
                    end;
                }
                field("MATRIX_CellData[7]"; MATRIX_CellData[7])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[7];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field7Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(7);
                    end;
                }
                field("MATRIX_CellData[8]"; MATRIX_CellData[8])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[8];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field8Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(8);
                    end;
                }
                field("MATRIX_CellData[9]"; MATRIX_CellData[9])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[9];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field9Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(9);
                    end;
                }
                field("MATRIX_CellData[10]"; MATRIX_CellData[10])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[10];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field10Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(10);
                    end;
                }
                field("MATRIX_CellData[11]"; MATRIX_CellData[11])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[11];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field11Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(11);
                    end;
                }
                field("MATRIX_CellData[12]"; MATRIX_CellData[12])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[12];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field12Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(12);
                    end;
                }
                field("MATRIX_CellData[13]"; MATRIX_CellData[13])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[13];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field13Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(13);
                    end;
                }
                field("MATRIX_CellData[14]"; MATRIX_CellData[14])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[14];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field14Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(14);
                    end;
                }
                field("MATRIX_CellData[15]"; MATRIX_CellData[15])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[15];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field15Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(15);
                    end;
                }
                field("MATRIX_CellData[16]"; MATRIX_CellData[16])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[16];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field16Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(16);
                    end;
                }
                field("MATRIX_CellData[17]"; MATRIX_CellData[17])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[17];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field17Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(17);
                    end;
                }
                field("MATRIX_CellData[18]"; MATRIX_CellData[18])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[18];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field18Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(18);
                    end;
                }
                field("MATRIX_CellData[19]"; MATRIX_CellData[19])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[19];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field19Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(19);
                    end;
                }
                field("MATRIX_CellData[20]"; MATRIX_CellData[20])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[20];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field20Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(20);
                    end;
                }
                field("MATRIX_CellData[21]"; MATRIX_CellData[21])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[21];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field21Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(21);
                    end;
                }
                field("MATRIX_CellData[22]"; MATRIX_CellData[22])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[22];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field22Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(22);
                    end;
                }
                field("MATRIX_CellData[23]"; MATRIX_CellData[23])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[23];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field23Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(23);
                    end;
                }
                field("MATRIX_CellData[24]"; MATRIX_CellData[24])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[24];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field24Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(24);
                    end;
                }
                field("MATRIX_CellData[25]"; MATRIX_CellData[25])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[25];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field25Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(25);
                    end;
                }
                field("MATRIX_CellData[26]"; MATRIX_CellData[26])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[26];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field26Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(26);
                    end;
                }
                field("MATRIX_CellData[27]"; MATRIX_CellData[27])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[27];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field27Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(27);
                    end;
                }
                field("MATRIX_CellData[28]"; MATRIX_CellData[28])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[28];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field28Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(28);
                    end;
                }
                field("MATRIX_CellData[29]"; MATRIX_CellData[29])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[29];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field29Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(29);
                    end;
                }
                field("MATRIX_CellData[30]"; MATRIX_CellData[30])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[30];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field30Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(30);
                    end;
                }
                field("MATRIX_CellData[31]"; MATRIX_CellData[31])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[31];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field31Visible;
                    trigger OnAssistEdit()
                    begin
                        MATRIX_OnAssistEdit(31);
                    end;
                }
                field("MATRIX_CellData[32]"; MATRIX_CellData[32])
                {
                    ToolTip = 'Specifies the Cell Data.';
                    CaptionClass = '3,' + MATRIX_CaptionSet[32];
                    OptionCaption = ' ,Open,Finished,Canceled,Delayed';
                    Visible = Field32Visible;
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
        MatrixRecords: array[32] of Record "Process Chain Hdr";
        MATRIX_CellData: array[32] of Option " ",Open,Finished,Canceled,Delayed;
        MATRIX_CurrSetLength: Integer;
        MATRIX_CaptionSet: array[32] of Text[100];
        Field1Visible: Boolean;
        Field2Visible: Boolean;
        Field3Visible: Boolean;
        Field4Visible: Boolean;
        Field5Visible: Boolean;
        Field6Visible: Boolean;
        Field7Visible: Boolean;
        Field8Visible: Boolean;
        Field9Visible: Boolean;
        Field10Visible: Boolean;
        Field11Visible: Boolean;
        Field12Visible: Boolean;
        Field13Visible: Boolean;
        Field14Visible: Boolean;
        Field15Visible: Boolean;
        Field16Visible: Boolean;
        Field17Visible: Boolean;
        Field18Visible: Boolean;
        Field19Visible: Boolean;
        Field20Visible: Boolean;
        Field21Visible: Boolean;
        Field22Visible: Boolean;
        Field23Visible: Boolean;
        Field24Visible: Boolean;
        Field25Visible: Boolean;
        Field26Visible: Boolean;
        Field27Visible: Boolean;
        Field28Visible: Boolean;
        Field29Visible: Boolean;
        Field30Visible: Boolean;
        Field31Visible: Boolean;
        Field32Visible: Boolean;

    procedure SetVisible()
    begin
        Field1Visible := MATRIX_CurrSetLength > 0;
        Field2Visible := MATRIX_CurrSetLength > 1;
        Field3Visible := MATRIX_CurrSetLength > 2;
        Field4Visible := MATRIX_CurrSetLength > 3;
        Field5Visible := MATRIX_CurrSetLength > 4;
        Field6Visible := MATRIX_CurrSetLength > 5;
        Field7Visible := MATRIX_CurrSetLength > 6;
        Field8Visible := MATRIX_CurrSetLength > 7;
        Field9Visible := MATRIX_CurrSetLength > 8;
        Field10Visible := MATRIX_CurrSetLength > 9;
        Field11Visible := MATRIX_CurrSetLength > 10;
        Field12Visible := MATRIX_CurrSetLength > 11;
        Field13Visible := MATRIX_CurrSetLength > 12;
        Field14Visible := MATRIX_CurrSetLength > 13;
        Field15Visible := MATRIX_CurrSetLength > 14;
        Field16Visible := MATRIX_CurrSetLength > 15;
        Field17Visible := MATRIX_CurrSetLength > 16;
        Field18Visible := MATRIX_CurrSetLength > 17;
        Field19Visible := MATRIX_CurrSetLength > 18;
        Field20Visible := MATRIX_CurrSetLength > 19;
        Field21Visible := MATRIX_CurrSetLength > 20;
        Field22Visible := MATRIX_CurrSetLength > 21;
        Field23Visible := MATRIX_CurrSetLength > 22;
        Field24Visible := MATRIX_CurrSetLength > 23;
        Field25Visible := MATRIX_CurrSetLength > 24;
        Field26Visible := MATRIX_CurrSetLength > 25;
        Field27Visible := MATRIX_CurrSetLength > 26;
        Field28Visible := MATRIX_CurrSetLength > 27;
        Field29Visible := MATRIX_CurrSetLength > 28;
        Field30Visible := MATRIX_CurrSetLength > 29;
        Field31Visible := MATRIX_CurrSetLength > 30;
        Field32Visible := MATRIX_CurrSetLength > 31;
    end;

    /// <summary>
    /// /// [ProcessChain] Load Matrix
    /// </summary>
    /// <param name="NewMatrixColumns"></param>
    /// <param name="NewMatrixRecords"></param>
    /// <param name="MATRIX_CurrSetLengthSet"></param>
    procedure LoadMatrix(NewMatrixColumns: array[32] of Text[1024]; var NewMatrixRecords: array[32] of Record "Process Chain Hdr"; MATRIX_CurrSetLengthSet: Integer)
    begin
        CopyArray(MATRIX_CaptionSet, NewMatrixColumns, 1);
        CopyArray(MatrixRecords, NewMatrixRecords, 1);
        MATRIX_CurrSetLength := MATRIX_CurrSetLengthSet;
        SetVisible();
    end;

    local procedure OnAfterGetRecord_GetMatrixValues()
    var
        ProcessChainMatrix: Codeunit "Process Chain Matrix";
        I: Integer;
    begin
        if MATRIX_CurrSetLength = 0 then
            exit;
        for I := 1 to MATRIX_CurrSetLength do
            MATRIX_CellData[I] := ProcessChainMatrix.GetStatusForProcessChainTaskAndProcessChainDocument(MatrixRecords[I], Rec);
    end;

    local procedure MATRIX_OnAssistEdit(MATRIX_ColumnOrdinal: Integer)
    var
        ProcessChainMatrix: Codeunit "Process Chain Matrix";
    begin
        ProcessChainMatrix.ShowStatusLnForProcessChainTaskAndProcessChainDocument(MatrixRecords[MATRIX_ColumnOrdinal], Rec);
    end;

    /// <summary>
    /// [ProcessChain] Set the filter for the Matrix Base Record.
    /// </summary>
    /// <param name="TemplateFilter"></param>
    /// <param name="TaskFilter"></param>
    procedure SetFilterToMatrixBaseRecord(TemplateFilter: Code[250]; TaskFilter: Code[250])
    begin
        Rec.SetFilter(Code, TemplateFilter);
        Rec.SetFilter("Task Code", TaskFilter);
    end;
}
