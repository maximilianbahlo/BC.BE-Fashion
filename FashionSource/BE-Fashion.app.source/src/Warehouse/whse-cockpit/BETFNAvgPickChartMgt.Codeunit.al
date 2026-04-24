codeunit 5594063 "BET FN Avg. Pick Chart Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Package Line" = rid,
                      tabledata "BET FN Package Line Archive" = r,
                      tabledata "BET FN User Chart Period Setup" = rmi,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Warehouse Shipment Header" = r;

    var
        UserChartPeriodSetup_GT: Record "BET FN User Chart Period Setup";

    procedure OnInitPage()
    begin
        GetChartSetupForCurrentUser();
    end;

    procedure UpdateChart(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        NoOfPeriods_L: Integer;
    begin
        GetChartSetupForCurrentUser();

        BusChartBuf_PT.Initialize();
        BusChartBuf_PT."Period Length" := UserChartPeriodSetup_GT."Period Length"::Week;
        BusChartBuf_PT."Period Filter Start Date" := UserChartPeriodSetup_GT."Start Date";
        BusChartBuf_PT."Period Filter End Date" := 0D;

        NoOfPeriods_L := 10;
        CalculatPicks(BusChartBuf_PT, NoOfPeriods_L);
    end;

    procedure DrillDown(var BusChartBuf_PT: Record "Business Chart Buffer")
    var
        BETFNPackageLine_LT: Record "BET FN Package Line";
        TempBETFNPackageLine_LTT: Record "BET FN Package Line" temporary;
        BETFNPackageLineArchive_LT: Record "BET FN Package Line Archive";
        FromDate_L: Date;
        ToDate_L: Date;
        MeasureValueString_L: Text;
    begin
        GetChartSetupForCurrentUser();

        BusChartBuf_PT."Period Length" := UserChartPeriodSetup_GT."Period Length";
        ToDate_L := BusChartBuf_PT.GetXValueAsDate(BusChartBuf_PT."Drill-Down X Index");
        FromDate_L := BusChartBuf_PT.CalcFromDate(ToDate_L);
        MeasureValueString_L := BusChartBuf_PT.GetMeasureValueString(BusChartBuf_PT."Drill-Down Measure Index");

        TempBETFNPackageLine_LTT.Reset();
        TempBETFNPackageLine_LTT.DeleteAll();

        BETFNPackageLine_LT.Reset();
        BETFNPackageLine_LT.SetRange("Create at Date", FromDate_L, ToDate_L);
        if BETFNPackageLine_LT.FindSet() then
            repeat
                if not TempBETFNPackageLine_LTT.Get(BETFNPackageLine_LT."Document No.", BETFNPackageLine_LT."Line No.") then begin
                    TempBETFNPackageLine_LTT.Init();
                    TempBETFNPackageLine_LTT.TransferFields(BETFNPackageLine_LT);
                    TempBETFNPackageLine_LTT.Insert();
                end;
            until BETFNPackageLine_LT.Next() = 0;

        BETFNPackageLineArchive_LT.Reset();
        BETFNPackageLineArchive_LT.SetRange("Create at Date", FromDate_L, ToDate_L);
        if BETFNPackageLineArchive_LT.FindSet() then
            repeat
                if not TempBETFNPackageLine_LTT.Get(BETFNPackageLineArchive_LT."Document No.", BETFNPackageLineArchive_LT."Line No.") then begin
                    TempBETFNPackageLine_LTT.Init();
                    TempBETFNPackageLine_LTT.TransferFields(BETFNPackageLineArchive_LT);
                    TempBETFNPackageLine_LTT.Insert();
                end;
            until BETFNPackageLineArchive_LT.Next() = 0;

        Commit(); // persist the current changes before opening the page
        Page.RunModal(Page::"BET FN Package Line List", TempBETFNPackageLine_LTT);
    end;

    local procedure CalculatPicks(var BusChartBuf_PT: Record "Business Chart Buffer"; NoOfPeriods_P: Decimal)
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
        NoOfPicks_L: array[100] of Integer;
        TotalNoOfPicks_L: array[100] of Integer;
        LocationFilter_L: Text;
    begin
        BusChartBuf_PT.SetPeriodXAxis();

        LocationFilter_L := WMSManagementFunctions_LC.GetLocationFilterFromWhseEmployee_FN(CopyStr(UserId(), 1, 50));

        PostedWhseShipmentHeader_LT.Reset();
        PostedWhseShipmentHeader_LT.SetFilter("Location Code", LocationFilter_L);

        WarehouseShipmentHeader_LT.Reset();
        WarehouseShipmentHeader_LT.SetFilter("Location Code", LocationFilter_L);
        if WarehouseShipmentHeader_LT.IsEmpty() and PostedWhseShipmentHeader_LT.IsEmpty() then begin
            BusChartBuf_PT.SetXAxis('Empty', BusChartBuf_PT."Data Type"::String);
            exit;
        end;

        AddMeasure(BusChartBuf_PT, 'Scan', 'Scan', BusChartBuf_PT."Chart Type"::Column);
        AddType(BusChartBuf_PT, NoOfPicks_L, TotalNoOfPicks_L, NoOfPeriods_P, LocationFilter_L);
        AddValues(BusChartBuf_PT, 'Scan', NoOfPicks_L, NoOfPeriods_P);
    end;

    local procedure AddType(var BusChartBuf_PT: Record "Business Chart Buffer"; var NoOfPicks_P: array[100] of Integer; var TotalNoOfPicks_P: array[100] of Integer; NoOfPeriods_P: Integer; LocationFilter_P: Text)
    var
        FromDate_L: Date;
        ToDate_L: Date;
        PeriodNo_L: Integer;
    begin
        FromDate_L := BusChartBuf_PT.CalcFromDate(BusChartBuf_PT."Period Filter Start Date");
        for PeriodNo_L := 1 to NoOfPeriods_P do begin
            ToDate_L := BusChartBuf_PT.CalcToDate(FromDate_L);
            NoOfPicks_P[PeriodNo_L] := GetAvgPicksPerPeriod(FromDate_L, ToDate_L, LocationFilter_P);
            TotalNoOfPicks_P[PeriodNo_L] += NoOfPicks_P[PeriodNo_L];
            FromDate_L := CalcDate('<1D>', ToDate_L);
        end;

        if BusChartBuf_PT."Period Filter End Date" = 0D then begin
            BusChartBuf_PT."Period Filter End Date" := ToDate_L;
            BusChartBuf_PT.AddPeriods(BusChartBuf_PT.CalcFromDate(BusChartBuf_PT."Period Filter Start Date"), ToDate_L);
        end;
    end;

    local procedure AddMeasure(var BusChartBuf_PT: Record "Business Chart Buffer"; Measure_P: Text; MeasureValue_P: Text; ChartType_P: Enum "Business Chart Type")
    begin
        BusChartBuf_PT.AddDecimalMeasure(Measure_P, MeasureValue_P, ChartType_P);
    end;

    local procedure AddValues(var BusChartBuf_PT: Record "Business Chart Buffer"; Measure_P: Text; var Values_P: array[100] of Integer; NoOfPeriods_P: Integer)
    var
        PeriodNo_L: Integer;
    begin
        for PeriodNo_L := 1 to NoOfPeriods_P do begin
            BusChartBuf_PT.SetValue(Measure_P, PeriodNo_L - 1, Values_P[PeriodNo_L]);
            Values_P[PeriodNo_L] := 0;
        end;
    end;

    local procedure GetChartSetupForCurrentUser()
    begin
        if not UserChartPeriodSetup_GT.Get(UserId()) then begin
            UserChartPeriodSetup_GT.Init();
            UserChartPeriodSetup_GT."User ID" := CopyStr(UserId(), 1, MaxStrLen(UserChartPeriodSetup_GT."User ID"));
            UserChartPeriodSetup_GT."Start Date" := WorkDate() - 63;
            UserChartPeriodSetup_GT."Period Length" := UserChartPeriodSetup_GT."Period Length"::Week;
            UserChartPeriodSetup_GT.Insert();
        end else begin
            UserChartPeriodSetup_GT."Start Date" := WorkDate() - 63; //Fokus letzte 10 Wochen
            UserChartPeriodSetup_GT."Period Length" := UserChartPeriodSetup_GT."Period Length"::Week;
            UserChartPeriodSetup_GT.Modify();
        end;
    end;

    local procedure GetPicksPerDate(FromDate_P: Date; ToDate_P: Date; LocationFilter_P: Text): Integer
    var
        PackagesArchive_LQ: Query "BET FN Package Arch. Per Date";
        Packages_LQ: Query "BET FN Package Per Date";
        PickPerDayPackage_L: Decimal;
        PickPerDayPackageArchive_L: Decimal;
    begin
        Clear(Packages_LQ);
        Packages_LQ.SetRange(CreateDateFilter, FromDate_P, ToDate_P);
        Packages_LQ.SetFilter(LocationFilter, LocationFilter_P);
        if Packages_LQ.Open() then
            while Packages_LQ.Read() do
                PickPerDayPackage_L += Packages_LQ.Sum_Quantity;

        Clear(PackagesArchive_LQ);
        PackagesArchive_LQ.SetRange(CreateDateFilter, FromDate_P, ToDate_P);
        PackagesArchive_LQ.SetFilter(LocationFilter, LocationFilter_P);
        if PackagesArchive_LQ.Open() then
            while PackagesArchive_LQ.Read() do
                PickPerDayPackageArchive_L += PackagesArchive_LQ.Sum_Quantity;

        exit(Round(PickPerDayPackage_L + PickPerDayPackageArchive_L, 1));
    end;

    procedure GetAvgPicksPerPeriod(FromDate_P: Date; ToDate_P: Date; LocationFilter_P: Text): Integer
    var
        TotalPicksPeriod_L: Integer;
        DayCount_L: Integer;
    begin
        DayCount_L := ToDate_P - FromDate_P;
        TotalPicksPeriod_L := GetPicksPerDate(FromDate_P, ToDate_P, LocationFilter_P);

        if DayCount_L > 0 then
            exit(Round(TotalPicksPeriod_L / DayCount_L, 1))
        else
            exit(0);
    end;
}

