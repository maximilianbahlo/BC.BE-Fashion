/// <summary>
/// [collection]
/// Modules: 
/// </summary>
page 5079439 "BET FN Employees To Do List"
{
    ApplicationArea = All;
    Caption = 'Employees To Do List';
    PageType = Worksheet;
    SaveValues = true;
    SourceTable = "Salesperson/Purchaser";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group("Tasks Deadline")
            {
                Caption = 'Tasks Deadline';
                field("Period Type"; PeriodType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Period Type.';
                    Caption = 'View by';
                    OptionCaption = 'Day,Week,Month,Quarter,Year,Accounting Period';

                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
                field("Qty. Type"; QtyType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Type.';
                    Caption = 'View as';
                    OptionCaption = 'Net Change,Balance at Date';

                    trigger OnValidate()
                    begin
                        SetColumns(MATRIX_SetWanted::Initial);
                    end;
                }
            }
            repeater(Control1117300010)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                }
                field("Total Nos Tasks"; TotalNosTasks_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total No. of Tasks.';
                    Caption = 'ToDos Total';
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ModProcLine_LT: Record "BET FN Model Procedure Line";
                    begin
                        SetDateFilter(1);
                        ModProcLine_LT.Reset();
                        ModProcLine_LT.SetRange(Status, ModProcLine_LT.Status::Open);
                        ModProcLine_LT.SetRange(Responsibility, Rec.Code);
                        Page.Run(Page::"BET FN Model Procedure Cal", ModProcLine_LT);
                    end;
                }
                field("MATRIX_CellData[1]"; MATRIX_CellData[1])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [1].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[1];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(1);
                    end;
                }
                field("MATRIX_CellData[2]"; MATRIX_CellData[2])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [2].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[2];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(2);
                    end;
                }
                field("MATRIX_CellData[3]"; MATRIX_CellData[3])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [3].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[3];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(3);
                    end;
                }
                field("MATRIX_CellData[4]"; MATRIX_CellData[4])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [4].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[4];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(4);
                    end;
                }
                field("MATRIX_CellData[5]"; MATRIX_CellData[5])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [5].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[5];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(5);
                    end;
                }
                field("MATRIX_CellData[6]"; MATRIX_CellData[6])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [6].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[6];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(6);
                    end;
                }
                field("MATRIX_CellData[7]"; MATRIX_CellData[7])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [7].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[7];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(7);
                    end;
                }
                field("MATRIX_CellData[8]"; MATRIX_CellData[8])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [8].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[8];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(8);
                    end;
                }
                field("MATRIX_CellData[9]"; MATRIX_CellData[9])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [9].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[9];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(9);
                    end;
                }
                field("MATRIX_CellData[10]"; MATRIX_CellData[10])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [10].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[10];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(10);
                    end;
                }
                field("MATRIX_CellData[11]"; MATRIX_CellData[11])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [11].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[11];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(11);
                    end;
                }
                field("MATRIX_CellData[12]"; MATRIX_CellData[12])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [12].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[12];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(12);
                    end;
                }
                field("MATRIX_CellData[13]"; MATRIX_CellData[13])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [13].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[13];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(13);
                    end;
                }
                field("MATRIX_CellData[14]"; MATRIX_CellData[14])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [14].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[14];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(14);
                    end;
                }
                field("MATRIX_CellData[15]"; MATRIX_CellData[15])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [15].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[15];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(15);
                    end;
                }
                field("MATRIX_CellData[16]"; MATRIX_CellData[16])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [16].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[16];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(16);
                    end;
                }
                field("MATRIX_CellData[17]"; MATRIX_CellData[17])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [17].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[17];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(17);
                    end;
                }
                field("MATRIX_CellData[18]"; MATRIX_CellData[18])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [18].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[18];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(18);
                    end;
                }
                field("MATRIX_CellData[19]"; MATRIX_CellData[19])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [19].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[19];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(19);
                    end;
                }
                field("MATRIX_CellData[20]"; MATRIX_CellData[20])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [20].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[20];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(20);
                    end;
                }
                field("MATRIX_CellData[21]"; MATRIX_CellData[21])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [21].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[21];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(21);
                    end;
                }
                field("MATRIX_CellData[22]"; MATRIX_CellData[22])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [22].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[22];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(22);
                    end;
                }
                field("MATRIX_CellData[23]"; MATRIX_CellData[23])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [23].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[23];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(23);
                    end;
                }
                field("MATRIX_CellData[24]"; MATRIX_CellData[24])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [24].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[24];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(24);
                    end;
                }
                field("MATRIX_CellData[25]"; MATRIX_CellData[25])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [25].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[25];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(25);
                    end;
                }
                field("MATRIX_CellData[26]"; MATRIX_CellData[26])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [26].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[26];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(26);
                    end;
                }
                field("MATRIX_CellData[27]"; MATRIX_CellData[27])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [27].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[27];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(27);
                    end;
                }
                field("MATRIX_CellData[28]"; MATRIX_CellData[28])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [28].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[28];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(28);
                    end;
                }
                field("MATRIX_CellData[29]"; MATRIX_CellData[29])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [29].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[29];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(29);
                    end;
                }
                field("MATRIX_CellData[30]"; MATRIX_CellData[30])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [30].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[30];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(30);
                    end;
                }
                field("MATRIX_CellData[31]"; MATRIX_CellData[31])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [31].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[31];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(31);
                    end;
                }
                field("MATRIX_CellData[32]"; MATRIX_CellData[32])
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cell Data [32].';
                    BlankZero = true;
                    CaptionClass = '3,' + MATRIX_CaptionSet[32];
                    DecimalPlaces = 0 : 0;
                    Editable = false;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        ShowTasks(32);
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Previous Set")
            {
                ApplicationArea = All;
                Caption = 'Previous Set';
                Tooltip = 'Previous Set';
                Image = PreviousSet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::Previous);
                end;
            }
            action("Previous Column")
            {
                ApplicationArea = All;
                Caption = 'Previous Column';
                Tooltip = 'Previous Column';
                Image = PreviousRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::PreviousColumn);
                end;
            }
            action("Next Column")
            {
                ApplicationArea = All;
                Caption = 'Next Column';
                Tooltip = 'Next Column';
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::NextColumn);
                end;
            }
            action("Next Set")
            {
                ApplicationArea = All;
                Caption = 'Next Set';
                Tooltip = 'Next Set';
                Image = NextSet;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    SetColumns(MATRIX_SetWanted::Next);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
        MATRIX_CurrentColumnOrdinal_L: Integer;
    begin
        // Berechnung der einzelnen Spaltenwerte
        MATRIX_CurrentColumnOrdinal_L := 0;
        while MATRIX_CurrentColumnOrdinal_L < MATRIX_CurrSetLength do begin
            MATRIX_CurrentColumnOrdinal_L := MATRIX_CurrentColumnOrdinal_L + 1;
            MATRIX_OnAfterGetRecord(MATRIX_CurrentColumnOrdinal_L);
        end;

        // Berechnung des Zeilenwertes
        if MatrixRecord_GT."Period Start" = MatrixRecord_GT."Period End" then
            PurchPerson_GT.SetRange("Date Filter", MatrixRecord_GT."Period Start")
        else
            PurchPerson_GT.SetRange("Date Filter", MatrixRecord_GT."Period Start", MatrixRecord_GT."Period End");

        ModProcLine_LT.Reset();
        ModProcLine_LT.SetRange(Status, ModProcLine_LT.Status::Open);
        ModProcLine_LT.SetRange(Responsibility, Rec.Code);
        TotalNosTasks_G := ModProcLine_LT.Count();
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
        PurchPerson_GT.Reset();
        SetColumns(MATRIX_SetWanted::Initial);
    end;

    var
        PurchPerson_GT: Record "Salesperson/Purchaser";
        MatrixRecord_GT: Record Date;
        MatrixRecords_GT: array[32] of Record Date;
        PeriodType_G: Option Day,Week,Month,Quarter,Year,"Accounting Period";
        QtyType_G: Option "Net Change","Balance at Date";
        RoundingFactor_G: Option "None","1","1000","1000000";
        TotalNosTasks_G: Decimal;
        MATRIX_SetWanted: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn;
        MATRIX_CellData: array[32] of Decimal;
        MATRIX_CaptionSet: array[32] of Text[100];
        MATRIX_PKFirstRecInCurrSet: Text[100];
        MATRIX_CaptionRange: Text[100];
        MATRIX_CurrSetLength: Integer;

    local procedure SetDateFilter(ColumnID_P: Integer)
    begin
        if QtyType_G = QtyType_G::"Net Change" then
            if MatrixRecords_GT[ColumnID_P]."Period Start" = MatrixRecords_GT[ColumnID_P]."Period End" then
                PurchPerson_GT.SetRange("Date Filter", MatrixRecords_GT[ColumnID_P]."Period Start")
            else
                PurchPerson_GT.SetRange("Date Filter", MatrixRecords_GT[ColumnID_P]."Period Start", MatrixRecords_GT[ColumnID_P]."Period End")
        else
            PurchPerson_GT.SetRange("Date Filter", 0D, MatrixRecords_GT[ColumnID_P]."Period End");
    end;

    local procedure FormatAmount(var Text: Text[250])
    var
        Amount_L: Decimal;
    begin
        if (Text = '') or (RoundingFactor_G = RoundingFactor_G::None) then
            exit;
        Evaluate(Amount_L, Text);
        case RoundingFactor_G of
            RoundingFactor_G::"1":
                Amount_L := Round(Amount_L, 1);
            RoundingFactor_G::"1000":
                Amount_L := Round(Amount_L / 1000, 0.1);
            RoundingFactor_G::"1000000":
                Amount_L := Round(Amount_L / 1000000, 0.1);
        end;
        if Amount_L = 0 then
            Text := ''
        else
            case RoundingFactor_G of
                RoundingFactor_G::"1":
                    Text := Format(Amount_L);
                RoundingFactor_G::"1000", RoundingFactor_G::"1000000":
                    Text := Format(Amount_L, 0, '<Sign><Integer Thousand><Decimals,2>');
            end;
    end;

    [Scope('OnPrem')]
    procedure SetColumns(SetWanted_P: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn)
    var
        MatrixMgt_LC: Codeunit "Matrix Management";
    begin
        MatrixMgt_LC.GeneratePeriodMatrixData(SetWanted_P, 32, false, PeriodType_G, '',
          MATRIX_PKFirstRecInCurrSet, MATRIX_CaptionSet, MATRIX_CaptionRange, MATRIX_CurrSetLength, MatrixRecords_GT);
    end;

    local procedure MATRIX_OnAfterGetRecord(ColumnID_P: Integer)
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
    begin
        PurchPerson_GT.Reset();
        PurchPerson_GT.Get(Rec.Code);

        SetDateFilter(ColumnID_P);

        ModProcLine_LT.Reset();
        ModProcLine_LT.SetRange(Status, ModProcLine_LT.Status::Open);
        ModProcLine_LT.SetRange(Responsibility, Rec.Code);
        ModProcLine_LT.SetFilter("Due Date", PurchPerson_GT.GetFilter("Date Filter"));
        MATRIX_CellData[ColumnID_P] := ModProcLine_LT.Count();
    end;

    local procedure ShowTasks(ColumnID_P: Integer)
    var
        ModProcLine_LT: Record "BET FN Model Procedure Line";
    begin
        SetDateFilter(ColumnID_P);
        ModProcLine_LT.Reset();
        ModProcLine_LT.SetCurrentKey(Status, Responsibility, "Due Date");
        ModProcLine_LT.SetRange(Status, ModProcLine_LT.Status::Open);
        ModProcLine_LT.SetRange(Responsibility, Rec.Code);
        ModProcLine_LT.SetFilter("Due Date", PurchPerson_GT.GetFilter("Date Filter"));

        Page.Run(Page::"BET FN Model Procedure Cal", ModProcLine_LT);
    end;
}

