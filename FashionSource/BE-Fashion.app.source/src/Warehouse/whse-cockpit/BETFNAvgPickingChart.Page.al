page 5594131 "BET FN Avg. Picking Chart"
{
    Caption = 'Avg. Picking Performance by Week';
    PageType = CardPart;
    SourceTable = "Business Chart Buffer";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Chart Definition" = ri;

    layout
    {
        area(Content)
        {
            field("Status Text"; StatusText_G)
            {
                Caption = 'Status Text';
                ToolTip = 'Specifies the status of the chart.';
                Editable = false;
                ShowCaption = false;
                Style = StrongAccent;
                StyleExpr = true;
            }
            usercontrol(BusinessChart; BusinessChart)
            {

                trigger DataPointClicked(point: JsonObject)
                var
                    BETFNChartMgtFunctions_LC: Codeunit "BET FN Chart Mgt Functions";
                    YValue_L: Decimal;
                    MeasureName_L: Text[249];
                    XValueString_L: Text[249];
                begin
                    BETFNChartMgtFunctions_LC.GetJsonTokenFromJsonObjectPoint(point, MeasureName_L, XValueString_L, YValue_L);
                    Rec.SetDrillDownIndexesByCoordinate(MeasureName_L, XValueString_L, YValue_L);
                    ChartManagement_GC.DataPointClicked(Rec, SelectedChartDefinition_GT);
                end;

                trigger AddInReady()
                begin
                    IsChartAddInReady_G := true;
                    InitializeSelectedChart();
                end;

                trigger Refresh()
                begin
                    InitializeSelectedChart();
                end;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Refresh2)
            {
                Caption = 'Refresh';
                Image = Refresh;
                ToolTip = 'Refresh.';

                trigger OnAction()
                begin
                    InitializeSelectedChart();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        InitializeSelectedChart();
    end;

    var
        SelectedChartDefinition_GT: Record "Chart Definition";
        ChartManagement_GC: Codeunit "Chart Management";
        IsChartAddInReady_G: Boolean;
        Period_G: Option " ",Next,Previous;
        StatusText_G: Text;

    local procedure InitializeSelectedChart()
    begin
        Clear(ChartManagement_GC);
        SetChartID(Codeunit::"BET FN Avg. Pick Chart Mgt.");
        ChartManagement_GC.SetDefaultPeriodLength(SelectedChartDefinition_GT, Rec);
        ChartManagement_GC.UpdateChart(SelectedChartDefinition_GT, Rec, Period_G::" ");
        ChartManagement_GC.UpdateStatusText(SelectedChartDefinition_GT, Rec, StatusText_G);
        UpdateChart();
    end;

    local procedure UpdateChart()
    begin
        if not IsChartAddInReady_G then
            exit;
        Rec.UpdateChart(CurrPage.BusinessChart);
    end;

    procedure SetChartID(CodeunitID_P: Integer)
    var
        AvgPicksPerPeriodNameTxt_Lbl: Label 'Avg. Picks by Period', MaxLength = 60;
    begin
        SelectedChartDefinition_GT.Reset();
        if CodeunitID_P <> 0 then
            SelectedChartDefinition_GT.SetRange("Code Unit ID", CodeunitID_P);
        if not SelectedChartDefinition_GT.FindFirst() then begin
            SelectedChartDefinition_GT.Init();
            SelectedChartDefinition_GT."Code Unit ID" := Codeunit::"BET FN Avg. Pick Chart Mgt.";
            SelectedChartDefinition_GT."Chart Name" := AvgPicksPerPeriodNameTxt_Lbl;
            SelectedChartDefinition_GT.Enabled := true;
            SelectedChartDefinition_GT.Insert();
        end;
    end;
}

