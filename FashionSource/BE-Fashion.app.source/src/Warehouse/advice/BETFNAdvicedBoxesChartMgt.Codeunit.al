/// <summary>
/// [advice]
/// Modules: 
/// </summary>
codeunit 5407513 "BET FN Adviced Boxes Chart Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN User Chart Period Setup" = r,
                      tabledata "Transport Method" = ri;


    var
        BETFNChartMgtFunctions: Codeunit "BET FN Chart Mgt Functions";
        TotalBoxesTxt: Label 'Total No. of Boxes';

    /// <summary>
    /// OnInitPage.
    /// </summary>
    [Obsolete('#38521 Pending removal - procedure not used (will be removed on version 29)', '26.1')]
    procedure OnInitPage()
    begin
        BETFNChartMgtFunctions.GetChartSetupForCurrentUser();
    end;

    /// <summary>
    /// UpdateChart.
    /// </summary>
    /// <param name="BusChartBuf_PT">VAR Record "Business Chart Buffer".</param>
    procedure UpdateChart(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        BETFNUserChartPeriodSetup: Record "BET FN User Chart Period Setup";
        NoOfPeriods_L: Integer;
    begin
        BETFNChartMgtFunctions.GetChartSetupForCurrentUser();
        BETFNUserChartPeriodSetup.Get(UserId());

        BusChartBuf_PT.Initialize();
        BusChartBuf_PT."Period Length" := BETFNUserChartPeriodSetup."Period Length";
        BusChartBuf_PT."Period Filter Start Date" := BETFNUserChartPeriodSetup."Start Date";
        BusChartBuf_PT."Period Filter End Date" := 0D;

        NoOfPeriods_L := 5;
        CalcExpectedReceipts(BusChartBuf_PT, NoOfPeriods_L);

    end;

    /// <summary>
    /// DrillDown.
    /// </summary>
    /// <param name="BusChartBuf_PT">VAR Record "Business Chart Buffer".</param>
    procedure DrillDown(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        BETFNUserChartPeriodSetup: Record "BET FN User Chart Period Setup";
        FromDate_L: Date;
        ToDate_L: Date;
        MeasureValueString_L: Text;
    begin
        BETFNChartMgtFunctions.GetChartSetupForCurrentUser();
        BETFNUserChartPeriodSetup.Get(UserId());

        BusChartBuf_PT."Period Length" := BETFNUserChartPeriodSetup."Period Length";
        ToDate_L := BusChartBuf_PT.GetXValueAsDate(BusChartBuf_PT."Drill-Down X Index");
        FromDate_L := BusChartBuf_PT.CalcFromDate(ToDate_L);
        MeasureValueString_L := BusChartBuf_PT.GetMeasureValueString(BusChartBuf_PT."Drill-Down Measure Index");


        if MeasureValueString_L <> '' then begin
            MeasureValueString_L := CopyStr(MeasureValueString_L, 1, StrPos(MeasureValueString_L, '-') - 1);
            BETFNAdviceHeader.SetRange("Transport Method", MeasureValueString_L);
        end;
        BETFNAdviceHeader.SetRange("Expected Receipt Date", FromDate_L, ToDate_L);
        Page.RunModal(Page::"BET FN Advice List", BETFNAdviceHeader);
    end;

    local procedure CalcExpectedReceipts(var BusChartBuf_PT: Record "Business Chart Buffer"; NoOfPeriods_P: Decimal)
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
        TempTransportMethod_LTT: Record "Transport Method" temporary;
        TransportMethod_LT: Record "Transport Method";
        NoOfBoxes_L: array[100] of Decimal;
        TotalNoOfBoxes_L: array[100] of Decimal;
    begin
        BusChartBuf_PT.SetPeriodXAxis();

        AddAdviceMeasure(BusChartBuf_PT, TotalBoxesTxt, '', BusChartBuf_PT."Chart Type"::Line.AsInteger());

        if AdviceHeader_LT.IsEmpty() then begin
            BusChartBuf_PT.SetXAxis('Empty', BusChartBuf_PT."Data Type"::String);
            exit;
        end;

        AdviceHeader_LT.FindSet();
        repeat
            if not TempTransportMethod_LTT.Get(AdviceHeader_LT."Transport Method") then begin
                if TransportMethod_LT.Get(AdviceHeader_LT."Transport Method") then;
                TempTransportMethod_LTT.Init();
                TempTransportMethod_LTT := TransportMethod_LT;
                TempTransportMethod_LTT.Insert();

                AddAdviceMeasure(
                  BusChartBuf_PT,
                  TransportMethod_LT.Code + '-' + TransportMethod_LT.Description,
                  TransportMethod_LT.Code + '-' + TransportMethod_LT.Description,
                  BusChartBuf_PT."Chart Type"::Column.AsInteger());
                AddAdviceBoxes(BusChartBuf_PT, AdviceHeader_LT."Transport Method", NoOfBoxes_L, TotalNoOfBoxes_L, NoOfPeriods_P);
                AddAdviceValues(BusChartBuf_PT, TransportMethod_LT.Code + '-' + TransportMethod_LT.Description, NoOfBoxes_L, NoOfPeriods_P);
            end;
        until AdviceHeader_LT.Next() = 0;

        AddAdviceValues(BusChartBuf_PT, TotalBoxesTxt, TotalNoOfBoxes_L, NoOfPeriods_P);
    end;

    local procedure AddAdviceBoxes(var BusChartBuf_PT: Record "Business Chart Buffer"; TransportMethod_P: Code[10]; var NoOfBoxes_P: array[100] of Decimal; var TotalNoOfBoxes_P: array[100] of Decimal; NoOfPeriods_P: Integer)
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
        FromDate_L: Date;
        ToDate_L: Date;
        PeriodNo_L: Integer;
    begin
        FromDate_L := BusChartBuf_PT.CalcFromDate(BusChartBuf_PT."Period Filter Start Date");
        for PeriodNo_L := 1 to NoOfPeriods_P do begin
            ToDate_L := BusChartBuf_PT.CalcToDate(FromDate_L);

            AdviceHeader_LT.Reset();
            AdviceHeader_LT.SetRange("Expected Receipt Date", FromDate_L, ToDate_L);
            AdviceHeader_LT.SetRange("Transport Method", TransportMethod_P);
            AdviceHeader_LT.CalcSums("No. of Boxes");
            NoOfBoxes_P[PeriodNo_L] := AdviceHeader_LT."No. of Boxes";
            TotalNoOfBoxes_P[PeriodNo_L] += AdviceHeader_LT."No. of Boxes";

            FromDate_L := CalcDate('<1D>', ToDate_L);
        end;

        if BusChartBuf_PT."Period Filter End Date" = 0D then begin
            BusChartBuf_PT."Period Filter End Date" := ToDate_L;
            BusChartBuf_PT.AddPeriods(BusChartBuf_PT.CalcFromDate(BusChartBuf_PT."Period Filter Start Date"), ToDate_L);
        end;
    end;

    local procedure AddAdviceMeasure(var BusChartBuf_PT: Record "Business Chart Buffer"; Measure_P: Text; MeasureValue_P: Text; ChartType_P: Integer)
    begin
        BusChartBuf_PT.AddMeasure(Measure_P, MeasureValue_P, BusChartBuf_PT."Data Type"::Decimal, ChartType_P);
    end;

    local procedure AddAdviceValues(var BusChartBuf_PT: Record "Business Chart Buffer"; Measure_P: Text; var AdviceValues_P: array[100] of Decimal; NoOfPeriods_P: Integer)
    var
        PeriodNo_L: Integer;
    begin
        for PeriodNo_L := 1 to NoOfPeriods_P do begin
            BusChartBuf_PT.SetValue(Measure_P, PeriodNo_L - 1, AdviceValues_P[PeriodNo_L]);
            AdviceValues_P[PeriodNo_L] := 0;
        end;
    end;

}

