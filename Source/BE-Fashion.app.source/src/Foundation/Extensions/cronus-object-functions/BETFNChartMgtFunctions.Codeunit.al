/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138663 "BET FN Chart Mgt Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN User Chart Period Setup" = ri,
                      tabledata "Chart Definition" = ri,
                      tabledata "Last Used Chart" = rmi;

    /// <summary>
    /// ChartDescription_FN.
    /// </summary>
    /// <param name="ChartDefinition_PT">Record "Chart Definition".</param>
    /// <param name="ChartDescription_P">VAR Text.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure ChartDescription_FN(ChartDefinition_PT: Record "Chart Definition"; var ChartDescription_P: Text; var IsHandled_P: Boolean)
    var
        AvgPicksPerPeriodDescriptionTxt_Lbl: Label 'This chart shows the average count of picks in the selected period.';
        BoxesByTransportMethodDescriptionTxt: Label 'This chart shows expected no. of boxes by transport method in the selected period.';
        CubageByTransportMethodDescriptionTxt: Label 'This chart shows the expected cubage by transport method in the selected period.';
        PicksPerPeriodDescriptionTxt_Lbl: Label 'This chart shows the count of picks in the selected period.';
        SalesByBrandDescriptionTxt: Label 'This chart shows sales trends by brands in the selected period.';
        TopFiveItemsChartDescriptionTxt: Label 'This Pie chart shows the five items with the highest total sales value.';
        TopTenItemsChartDescriptionTxt: Label 'This chart shows the ten  items with the highest total sales value.';
    begin
        case ChartDefinition_PT."Code Unit ID" of
            Codeunit::"BET FN Top Five Items Cht Mgt":
                begin
                    ChartDescription_P := TopFiveItemsChartDescriptionTxt;
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Top Ten Items Chart Mgt":
                begin
                    ChartDescription_P := TopTenItemsChartDescriptionTxt;
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Sales By Brand Cht Mgt":
                begin
                    ChartDescription_P := SalesByBrandDescriptionTxt;
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Adviced Boxes Chart Mgt":
                begin
                    ChartDescription_P := BoxesByTransportMethodDescriptionTxt;
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Adviced Cubage Cht Mgt":
                begin
                    ChartDescription_P := CubageByTransportMethodDescriptionTxt;
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Pick Per Day Chart Mgt.":
                begin
                    ChartDescription_P := PicksPerPeriodDescriptionTxt_Lbl;
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Avg. Pick Chart Mgt.":
                begin
                    ChartDescription_P := AvgPicksPerPeriodDescriptionTxt_Lbl;
                    IsHandled_P := true;
                end;
        end;
    end;

    /// <summary>
    /// DataPointClicked_FN.
    /// </summary>
    /// <param name="BusinessChartBuffer_PT">VAR Record "Business Chart Buffer".</param>
    /// <param name="ChartDefinition_PT">VAR Record "Chart Definition".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure DataPointClicked_FN(var BusinessChartBuffer_PT: Record "Business Chart Buffer"; var ChartDefinition_PT: Record "Chart Definition"; var IsHandled_P: Boolean)
    var
        AdvicedBoxesChartMgt_LC: Codeunit "BET FN Adviced Boxes Chart Mgt";
        AdvicedVolumeChartMgt_LC: Codeunit "BET FN Adviced Cubage Cht Mgt";
        BETFNAvgPickChartMgt_LC: Codeunit "BET FN Avg. Pick Chart Mgt.";
        BETFNPickPerDayChartMgt_LC: Codeunit "BET FN Pick Per Day Chart Mgt.";
        SalesByBrandChartMgt_LC: Codeunit "BET FN Sales By Brand Cht Mgt";
        TopFiveItemsChartMgt_LC: Codeunit "BET FN Top Five Items Cht Mgt";
        TopTenItemsChartMgt_LC: Codeunit "BET FN Top Ten Items Chart Mgt";
    begin
        case ChartDefinition_PT."Code Unit ID" of
            Codeunit::"BET FN Top Five Items Cht Mgt":
                begin
                    TopFiveItemsChartMgt_LC.DrillDown(BusinessChartBuffer_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Top Ten Items Chart Mgt":
                begin
                    TopTenItemsChartMgt_LC.DrillDown(BusinessChartBuffer_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Sales By Brand Cht Mgt":
                begin
                    SalesByBrandChartMgt_LC.DrillDown(BusinessChartBuffer_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Adviced Boxes Chart Mgt":
                begin
                    AdvicedBoxesChartMgt_LC.DrillDown(BusinessChartBuffer_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Adviced Cubage Cht Mgt":
                begin
                    AdvicedVolumeChartMgt_LC.DrillDown(BusinessChartBuffer_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Pick Per Day Chart Mgt.":
                begin
                    BETFNPickPerDayChartMgt_LC.DrillDown(BusinessChartBuffer_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Avg. Pick Chart Mgt.":
                begin
                    BETFNAvgPickChartMgt_LC.DrillDown(BusinessChartBuffer_PT);
                    IsHandled_P := true;
                end;
        end;
    end;

    /// <summary>
    /// PopulateChartDefinitionTable_FN.
    /// </summary>
    procedure PopulateChartDefinitionTable_FN()
    var
        AvgPicksPerPeriodNameTxt_Lbl: Label 'Avg. Picks by Period';
        BoxesByTransportMethodNameTxt: Label 'No. of boxes by transport method';
        CubageByTransportMethodNameTxt: Label 'Cubage by transport method';
        PicksPerPeriodNameTxt_Lbl: Label 'Picks by Period';
        SalesByBrandNameTxt: Label 'Sales Trends by Brands';
        TopFiveItemsChartNameTxt: Label 'Top Five Items by Sales Value';
        TopTenItemsChartNameTxt: Label 'Top ten Items by Sales Value';
    begin
        // analog COD1315
        InsertChartDefinition_FN(Codeunit::"BET FN Top Five Items Cht Mgt", TopFiveItemsChartNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Top Ten Items Chart Mgt", TopTenItemsChartNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Sales By Brand Cht Mgt", SalesByBrandNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Adviced Boxes Chart Mgt", BoxesByTransportMethodNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Adviced Cubage Cht Mgt", CubageByTransportMethodNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Pick Per Day Chart Mgt.", PicksPerPeriodNameTxt_Lbl);
        InsertChartDefinition_FN(Codeunit::"BET FN Avg. Pick Chart Mgt.", AvgPicksPerPeriodNameTxt_Lbl);
    end;

    /// <summary>
    /// SetPeriodLength_FN.
    /// </summary>
    /// <param name="ChartDefinition_PT">Record "Chart Definition".</param>
    /// <param name="PeriodLength_P">Option.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure SetPeriodLength_FN(ChartDefinition_PT: Record "Chart Definition"; PeriodLength_P: Option; var IsHandled_P: Boolean)
    var
        UserChartPeriodSetup_LT: Record "BET FN User Chart Period Setup";
    begin
        case ChartDefinition_PT."Code Unit ID" of
            Codeunit::"BET FN Sales By Brand Cht Mgt":
                begin
                    UserChartPeriodSetup_LT.SetPeriodLength(PeriodLength_P);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Adviced Boxes Chart Mgt":
                begin
                    UserChartPeriodSetup_LT.SetPeriodLength(PeriodLength_P);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Adviced Cubage Cht Mgt":
                begin
                    UserChartPeriodSetup_LT.SetPeriodLength(PeriodLength_P);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Pick Per Day Chart Mgt.":
                begin
                    UserChartPeriodSetup_LT.SetPeriodLength(UserChartPeriodSetup_LT."Period Length"::Day);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Avg. Pick Chart Mgt.":
                begin
                    UserChartPeriodSetup_LT.SetPeriodLength(UserChartPeriodSetup_LT."Period Length"::Week);
                    IsHandled_P := true;
                end;
        end;
    end;

    /// <summary>
    /// UpdateChart_FN.
    /// </summary>
    /// <param name="ChartDefinition_PT">VAR Record "Chart Definition".</param>
    /// <param name="BusinessChartBuffer_PT">VAR Record "Business Chart Buffer".</param>
    /// <param name="Period_P">Option.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure UpdateChart_FN(var ChartDefinition_PT: Record "Chart Definition"; var BusinessChartBuffer_PT: Record "Business Chart Buffer"; Period_P: Option; var IsHandled_P: Boolean)
    var
        UserChartPeriodSetup_LT: Record "BET FN User Chart Period Setup";
        AdvicedBoxesChartMgt_LC: Codeunit "BET FN Adviced Boxes Chart Mgt";
        AdvicedVolumeChartMgt_LC: Codeunit "BET FN Adviced Cubage Cht Mgt";
        AvgPickingChartMgt_LC: Codeunit "BET FN Avg. Pick Chart Mgt.";
        PickingPerDayChartMgt_LC: Codeunit "BET FN Pick Per Day Chart Mgt.";
        SalesByBrandChartMgt_LC: Codeunit "BET FN Sales By Brand Cht Mgt";
        TopFiveItemsChartMgt_LC: Codeunit "BET FN Top Five Items Cht Mgt";
        TopTenItemsChartMgt_LC: Codeunit "BET FN Top Ten Items Chart Mgt";
    begin
        case ChartDefinition_PT."Code Unit ID" of
            Codeunit::"BET FN Top Five Items Cht Mgt":
                begin
                    TopFiveItemsChartMgt_LC.UpdateChart(BusinessChartBuffer_PT);
                    UpdateLastUsedChart_FN(ChartDefinition_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Top Ten Items Chart Mgt":
                begin
                    TopTenItemsChartMgt_LC.UpdateChart(BusinessChartBuffer_PT);
                    UpdateLastUsedChart_FN(ChartDefinition_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Sales By Brand Cht Mgt":
                begin
                    UserChartPeriodSetup_LT.SetPeriod(Period_P);
                    SalesByBrandChartMgt_LC.UpdateChart(BusinessChartBuffer_PT);
                    UpdateLastUsedChart_FN(ChartDefinition_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Adviced Boxes Chart Mgt":
                begin
                    UserChartPeriodSetup_LT.SetPeriod(Period_P);
                    AdvicedBoxesChartMgt_LC.UpdateChart(BusinessChartBuffer_PT);
                    UpdateLastUsedChart_FN(ChartDefinition_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Adviced Cubage Cht Mgt":
                begin
                    UserChartPeriodSetup_LT.SetPeriod(Period_P);
                    AdvicedVolumeChartMgt_LC.UpdateChart(BusinessChartBuffer_PT);
                    UpdateLastUsedChart_FN(ChartDefinition_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Pick Per Day Chart Mgt.":
                begin
                    UserChartPeriodSetup_LT.SetPeriod(Period_P);
                    PickingPerDayChartMgt_LC.UpdateChart(BusinessChartBuffer_PT);
                    UpdateLastUsedChart_FN(ChartDefinition_PT);
                    IsHandled_P := true;
                end;
            Codeunit::"BET FN Avg. Pick Chart Mgt.":
                begin
                    UserChartPeriodSetup_LT.SetPeriod(Period_P);
                    AvgPickingChartMgt_LC.UpdateChart(BusinessChartBuffer_PT);
                    UpdateLastUsedChart_FN(ChartDefinition_PT);
                    IsHandled_P := true;
                end;
        end;
    end;

    /// <summary>
    /// UpdateNextPrevious_FN.
    /// </summary>
    /// <param name="ChartDefinition_PT">VAR Record "Chart Definition".</param>
    /// <param name="UpdateNextPrevious_P">VAR Boolean.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure UpdateNextPrevious_FN(var ChartDefinition_PT: Record "Chart Definition"; var UpdateNextPrevious_P: Boolean; var IsHandled_P: Boolean)
    begin
        if ChartDefinition_PT."Code Unit ID" in
            [Codeunit::"BET FN Sales By Brand Cht Mgt",
             Codeunit::"BET FN Adviced Boxes Chart Mgt",
             Codeunit::"BET FN Adviced Cubage Cht Mgt",
             Codeunit::"BET FN Pick Per Day Chart Mgt.",
             Codeunit::"BET FN Avg. Pick Chart Mgt."
            ]
        then begin
            UpdateNextPrevious_P := true;
            IsHandled_P := true;
        end;
    end;

    /// <summary>
    /// UpdateStatusText_FN.
    /// </summary>
    /// <param name="ChartDefinition_PT">VAR Record "Chart Definition".</param>
    /// <param name="BusinessChartBuffer_PT">VAR Record "Business Chart Buffer".</param>
    /// <param name="StatusText_P">VAR Text.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure UpdateStatusText_FN(var ChartDefinition_PT: Record "Chart Definition"; var BusinessChartBuffer_PT: Record "Business Chart Buffer"; var StatusText_P: Text; var IsHandled_P: Boolean)
    var
        MediumStatusTxt: Label '%1 | View by %2', Comment = '%1 Account Schedule Chart Setup Name, %2 Period Length, %3 Current time';
    begin
        case ChartDefinition_PT."Code Unit ID" of
            Codeunit::"BET FN Sales By Brand Cht Mgt",
            Codeunit::"BET FN Adviced Boxes Chart Mgt",
            Codeunit::"BET FN Adviced Cubage Cht Mgt",
            Codeunit::"BET FN Pick Per Day Chart Mgt.",
            Codeunit::"BET FN Avg. Pick Chart Mgt.":
                begin
                    StatusText_P := StrSubstNo(MediumStatusTxt, ChartDefinition_PT."Chart Name", BusinessChartBuffer_PT."Period Length");
                    IsHandled_P := true;
                end;
        end;
    end;

    /// <summary>
    /// GetChartSetupForCurrentUser.
    /// </summary>
    procedure GetChartSetupForCurrentUser()
    var
        BETFNUserChartPeriodSetup: Record "BET FN User Chart Period Setup";
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
    begin
        if not BETFNUserChartPeriodSetup.Get(UserId()) then begin
            BETFNUserChartPeriodSetup.Init();
            BETFNUserChartPeriodSetup."User ID" := BETFNHelpersGeneral.ReturnUserId();
            BETFNUserChartPeriodSetup."Start Date" := WorkDate();
            BETFNUserChartPeriodSetup."Period Length" := BETFNUserChartPeriodSetup."Period Length"::Week;
            BETFNUserChartPeriodSetup.Insert();
        end;
    end;

    local procedure InsertChartDefinition_FN(ChartCodeunitId: Integer; ChartName: Text[60])
    var
        ChartDefinition: Record "Chart Definition";
    begin
        if not ChartDefinition.Get(ChartCodeunitId, ChartName) then begin
            ChartDefinition."Code Unit ID" := ChartCodeunitId;
            ChartDefinition."Chart Name" := ChartName;
            ChartDefinition.Enabled := true;
            ChartDefinition.Insert();
        end;
    end;

    local procedure UpdateLastUsedChart_FN(ChartDefinition_PT: Record "Chart Definition")
    var
        LastUsedChart_LT: Record "Last Used Chart";
    begin
        // analog COD1315
        if LastUsedChart_LT.Get(UserId()) then begin
            LastUsedChart_LT.Validate(LastUsedChart_LT."Code Unit ID", ChartDefinition_PT."Code Unit ID");
            LastUsedChart_LT.Validate(LastUsedChart_LT."Chart Name", ChartDefinition_PT."Chart Name");
            LastUsedChart_LT.Modify();
        end else begin
            LastUsedChart_LT.Validate(LastUsedChart_LT.UID, UserId());
            LastUsedChart_LT.Validate(LastUsedChart_LT."Code Unit ID", ChartDefinition_PT."Code Unit ID");
            LastUsedChart_LT.Validate(LastUsedChart_LT."Chart Name", ChartDefinition_PT."Chart Name");
            LastUsedChart_LT.Insert();
        end;
    end;

    /// <summary>
    /// GetJsonTokenFromJsonObjectPoint.
    /// </summary>
    /// <param name="JsonObject_P">JsonObject.</param>
    /// <param name="MeasureName_P">VAR Text[249].</param>
    /// <param name="XValueString_P">VAR Text[249].</param>
    /// <param name="YValue_P">VAR Decimal.</param>
    procedure GetJsonTokenFromJsonObjectPoint(JsonObject_P: JsonObject; var MeasureName_P: Text[249]; var XValueString_P: Text[249]; var YValue_P: Decimal)
    var
        YValue_L: Decimal;
        JsonTokenMeasureName_L: JsonToken;
        JsonTokenXValueString_L: JsonToken;
        JsonTokenYValue_L: JsonToken;
        YValueString_L: Text;
    begin
        if JsonObject_P.Get('Measures', JsonTokenMeasureName_L) then begin
            MeasureName_P := Format(JsonTokenMeasureName_L);
#pragma warning disable AA0248
#pragma warning disable AA0139
            DeleteChars(MeasureName_P);
#pragma warning restore AA0139
#pragma warning restore AA0248
        end;

        if JsonObject_P.Get('XValueString', JsonTokenXValueString_L) then begin
            XValueString_P := Format(JsonTokenXValueString_L);
#pragma warning disable AA0248
#pragma warning disable AA0139
            DeleteChars(XValueString_P);
#pragma warning restore AA0139
#pragma warning restore AA0248
        end;

        if JsonObject_P.Get('YValues', JsonTokenYValue_L) then begin
            YValueString_L := Format(JsonTokenYValue_L);
            DeleteChars(YValueString_L);
            if Evaluate(YValue_L, YValueString_L) then
                YValue_P := YValue_L;
        end;
    end;

    /// <summary>
    /// DeleteChars.
    /// </summary>
    /// <param name="String_P">VAR Text.</param>
    procedure DeleteChars(var String_P: Text)
    begin
        if String_P <> '' then begin
            String_P := DelChr(String_P, '=', '"');
            String_P := DelChr(String_P, '=', '[');
            String_P := DelChr(String_P, '=', ']');
        end;
    end;
}

