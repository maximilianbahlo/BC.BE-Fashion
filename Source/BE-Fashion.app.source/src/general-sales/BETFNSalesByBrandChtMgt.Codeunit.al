/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5407512 "BET FN Sales By Brand Cht Mgt"
{
    // BEDAV FD 16.03.16 New object to display sales by item (bar chart) with total sales trend (line chart)
    // BEDAV FD 08.02.17 Query Performance


    trigger OnRun()
    begin
    end;

    var
        UserChartPeriodSetup_GT: Record "BET FN User Chart Period Setup";
        TotalSalesLCYTxt: Label 'Total Sales (LCY)';

    [Scope('OnPrem')]
    procedure OnInitPage()
    begin
        GetChartSetupForCurrentUser();
    end;

    [Scope('OnPrem')]
    procedure UpdateChart(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        NoOfPeriods_L: Integer;
    begin
        GetChartSetupForCurrentUser();

        BusChartBuf_PT.Initialize();
        BusChartBuf_PT."Period Length" := UserChartPeriodSetup_GT."Period Length";
        BusChartBuf_PT."Period Filter Start Date" := UserChartPeriodSetup_GT."Start Date";
        BusChartBuf_PT."Period Filter End Date" := 0D;

        NoOfPeriods_L := 5;
        CalcBrandSales(BusChartBuf_PT, NoOfPeriods_L);

    end;

    [Scope('OnPrem')]
    procedure DrillDown(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        Item_LT: Record Item;
        ToDate_L: Date;
        FromDate_L: Date;
        MeasureValueString_L: Text;
    begin
        GetChartSetupForCurrentUser();

        BusChartBuf_PT."Period Length" := UserChartPeriodSetup_GT."Period Length";
        ToDate_L := BusChartBuf_PT.GetXValueAsDate(BusChartBuf_PT."Drill-Down X Index");
        FromDate_L := BusChartBuf_PT.CalcFromDate(ToDate_L);
        MeasureValueString_L := BusChartBuf_PT.GetMeasureValueString(BusChartBuf_PT."Drill-Down Measure Index");


        if MeasureValueString_L <> '' then
            Item_LT.SetRange("BET FN Brand", MeasureValueString_L);
        Item_LT.SetRange("Date Filter", FromDate_L, ToDate_L);
        Page.RunModal(Page::"Item List", Item_LT);
    end;

    local procedure CalcBrandSales(var BusChartBuf_PT: Record "Business Chart Buffer"; NoOfPeriods_P: Decimal)
    var
        Brand_LT: Record "BET FN Brand";
        TotalSalesValue_L: array[100] of Decimal;
        SalesValue_L: array[100] of Decimal;
    begin
        //BEDAV AS FD 08.02.17
        BusChartBuf_PT.SetPeriodXAxis();

        AddSalesMeasure(BusChartBuf_PT, TotalSalesLCYTxt, '', BusChartBuf_PT."Chart Type"::Line.AsInteger());

        if Brand_LT.IsEmpty() then begin
            BusChartBuf_PT.SetXAxis('Empty', BusChartBuf_PT."Data Type"::String);
            exit;
        end;

        Brand_LT.FindSet();
        repeat
            AddBrandSales(BusChartBuf_PT, Brand_LT, SalesValue_L, TotalSalesValue_L, NoOfPeriods_P);
            AddSalesMeasure(
                BusChartBuf_PT,
                Brand_LT.Code,
                Brand_LT.Code,
                BusChartBuf_PT."Chart Type"::Column.AsInteger());
            AddSalesValues(BusChartBuf_PT, Brand_LT.Code, SalesValue_L, NoOfPeriods_P);
        until Brand_LT.Next() = 0;

        AddSalesValues(BusChartBuf_PT, TotalSalesLCYTxt, TotalSalesValue_L, NoOfPeriods_P);
    end;

    local procedure AddBrandSales(var BusChartBuf_PT: Record "Business Chart Buffer"; Brand_PT: Record "BET FN Brand"; var SalesValues_P: array[100] of Decimal; var TotalSalesValues_P: array[100] of Decimal; NoOfPeriods_P: Integer)
    var
        SalesPerBrand_LQ: Query "BET FN Sales Per Brand";
        FromDate_L: Date;
        ToDate_L: Date;
        PeriodNo_L: Integer;
    begin
        //BEDAV FD 08.02.17
        FromDate_L := BusChartBuf_PT.CalcFromDate(BusChartBuf_PT."Period Filter Start Date");
        for PeriodNo_L := 1 to NoOfPeriods_P do begin
            ToDate_L := BusChartBuf_PT.CalcToDate(FromDate_L);

            Clear(SalesPerBrand_LQ);
            SalesPerBrand_LQ.SetRange(Posting_Date_QF, FromDate_L, ToDate_L);
            SalesPerBrand_LQ.SetRange(Brand_QF, Brand_PT.Code);
            SalesPerBrand_LQ.Open();
            while SalesPerBrand_LQ.Read() do begin
                SalesValues_P[PeriodNo_L] += SalesPerBrand_LQ.Sum_Sales_Amount_Actual;
                TotalSalesValues_P[PeriodNo_L] += SalesPerBrand_LQ.Sum_Sales_Amount_Actual;
            end;
            SalesPerBrand_LQ.Close();

            FromDate_L := CalcDate('<1D>', ToDate_L);
        end;

        if BusChartBuf_PT."Period Filter End Date" = 0D then begin
            BusChartBuf_PT."Period Filter End Date" := ToDate_L;
            BusChartBuf_PT.AddPeriods(BusChartBuf_PT.CalcFromDate(BusChartBuf_PT."Period Filter Start Date"), ToDate_L);
        end;
    end;

    local procedure AddSalesMeasure(var BusChartBuf_PT: Record "Business Chart Buffer"; Measure_P: Text; MeasureValue_P: Text; ChartType_P: Integer)
    begin
        BusChartBuf_PT.AddMeasure(Measure_P, MeasureValue_P, BusChartBuf_PT."Data Type"::Decimal, ChartType_P);
    end;

    local procedure AddSalesValues(var BusChartBuf_PT: Record "Business Chart Buffer"; Measure_P: Text; var SalesValues_P: array[100] of Decimal; NoOfPeriods_P: Integer)
    var
        PeriodNo_L: Integer;
    begin
        for PeriodNo_L := 1 to NoOfPeriods_P do begin
            BusChartBuf_PT.SetValue(Measure_P, PeriodNo_L - 1, SalesValues_P[PeriodNo_L]);
            SalesValues_P[PeriodNo_L] := 0;
        end;
    end;

    local procedure GetChartSetupForCurrentUser()
    begin
        if not UserChartPeriodSetup_GT.Get(UserId()) then begin
            UserChartPeriodSetup_GT."User ID" := UserId();
            UserChartPeriodSetup_GT."Start Date" := WorkDate();
            UserChartPeriodSetup_GT."Period Length" := UserChartPeriodSetup_GT."Period Length"::Week;
            UserChartPeriodSetup_GT.Insert();
        end;
    end;
}

