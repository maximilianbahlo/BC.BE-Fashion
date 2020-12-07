/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138663 "BET FN Chart Mgt Functions"
{
    // Fashion COD1315:
    // BEDAV FD 16.03.16  - Top Five Items (Pie-Chart)
    //                    - Top Ten Items (Bar-Chart)
    //                    - Item Sales by Brand (Bar-Line-Chart)
    // BEDAV FD 17.03.16  - Adviced No. of Boxes by Transport Method (Bar-Line-Chart)
    //                    - Adviced Volume by Transport Method (Bar-Line-Chart)
    // BEDAV FD 18.03.16  - Volume = Cubage
    // 
    // 
    // beterna CLI 20.05.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD1315 ausgelagert

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure ChartDescription_FN(ChartDefinition_PT: Record "Chart Definition"; var ChartDescription_P: Text; var IsHandled_P: Boolean)
    var
        TopFiveItemsChartDescriptionTxt: Label 'This Pie chart shows the five items with the highest total sales value.';
        TopTenItemsChartDescriptionTxt: Label 'This chart shows the ten  items with the highest total sales value.';
        SalesByBrandDescriptionTxt: Label 'This chart shows sales trends by brands in the selected period.';
        BoxesByTransportMethodDescriptionTxt: Label 'This chart shows expected no. of boxes by transport method in the selected period.';
        CubageByTransportMethodDescriptionTxt: Label 'This chart shows the expected cubage by transport method in the selected period.';
    begin
        // beterna CLI 20.05.19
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
        end;
    end;

    [Scope('OnPrem')]
    procedure DataPointClicked_FN(var BusinessChartBuffer_PT: Record "Business Chart Buffer"; var ChartDefinition_PT: Record "Chart Definition"; var IsHandled_P: Boolean)
    var
        TopFiveItemsChartMgt_LC: Codeunit "BET FN Top Five Items Cht Mgt";
        TopTenItemsChartMgt_LC: Codeunit "BET FN Top Ten Items Chart Mgt";
        SalesByBrandChartMgt_LC: Codeunit "BET FN Sales By Brand Cht Mgt";
        AdvicedBoxesChartMgt_LC: Codeunit "BET FN Adviced Boxes Chart Mgt";
        AdvicedVolumeChartMgt_LC: Codeunit "BET FN Adviced Cubage Cht Mgt";
    begin
        // beterna CLI 20.05.19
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
        end;
    end;

    [Scope('OnPrem')]
    procedure PopulateChartDefinitionTable_FN()
    var
        TopFiveItemsChartNameTxt: Label 'Top Five Items by Sales Value';
        TopTenItemsChartNameTxt: Label 'Top ten Items by Sales Value';
        SalesByBrandNameTxt: Label 'Sales Trends by Brands';
        BoxesByTransportMethodNameTxt: Label 'No. of boxes by transport method';
        CubageByTransportMethodNameTxt: Label 'Cubage by transport method';
    begin
        // beterna CLI 20.05.19
        // analog COD1315
        InsertChartDefinition_FN(Codeunit::"BET FN Top Five Items Cht Mgt", TopFiveItemsChartNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Top Ten Items Chart Mgt", TopTenItemsChartNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Sales By Brand Cht Mgt", SalesByBrandNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Adviced Boxes Chart Mgt", BoxesByTransportMethodNameTxt);
        InsertChartDefinition_FN(Codeunit::"BET FN Adviced Cubage Cht Mgt", CubageByTransportMethodNameTxt);
    end;

    [Scope('OnPrem')]
    procedure SetPeriodLength_FN(ChartDefinition_PT: Record "Chart Definition"; PeriodLength_P: Option; var IsHandled_P: Boolean)
    var
        UserChartPeriodSetup_LT: Record "BET FN User Chart Period Setup";
    begin
        // beterna CLI 20.05.19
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
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateChart_FN(var ChartDefinition_PT: Record "Chart Definition"; var BusinessChartBuffer_PT: Record "Business Chart Buffer"; Period_P: Option; var IsHandled_P: Boolean)
    var
        UserChartPeriodSetup_LT: Record "BET FN User Chart Period Setup";
        TopFiveItemsChartMgt_LC: Codeunit "BET FN Top Five Items Cht Mgt";
        TopTenItemsChartMgt_LC: Codeunit "BET FN Top Ten Items Chart Mgt";
        SalesByBrandChartMgt_LC: Codeunit "BET FN Sales By Brand Cht Mgt";
        AdvicedBoxesChartMgt_LC: Codeunit "BET FN Adviced Boxes Chart Mgt";
        AdvicedVolumeChartMgt_LC: Codeunit "BET FN Adviced Cubage Cht Mgt";
    begin
        // beterna CLI 20.05.19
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
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateNextPrevious_FN(var ChartDefinition_PT: Record "Chart Definition"; var UpdateNextPrevious_P: Boolean; var IsHandled_P: Boolean)
    begin
        // beterna CLI 20.05.19
        if ChartDefinition_PT."Code Unit ID" in
          [Codeunit::"BET FN Sales By Brand Cht Mgt",
           Codeunit::"BET FN Adviced Boxes Chart Mgt",
           Codeunit::"BET FN Adviced Cubage Cht Mgt"
           ]
        then begin
            UpdateNextPrevious_P := true;
            IsHandled_P := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateStatusText_FN(var ChartDefinition_PT: Record "Chart Definition"; var BusinessChartBuffer_PT: Record "Business Chart Buffer"; var StatusText_P: Text; var IsHandled_P: Boolean)
    var
        MediumStatusTxt: Label '%1 | View by %2', Comment = '%1 Account Schedule Chart Setup Name, %2 Period Length, %3 Current time';
    begin
        // beterna CLI 20.05.19
        case ChartDefinition_PT."Code Unit ID" of
            Codeunit::"BET FN Sales By Brand Cht Mgt",
            Codeunit::"BET FN Adviced Boxes Chart Mgt",
            Codeunit::"BET FN Adviced Cubage Cht Mgt":
                begin
                    StatusText_P := StrSubstNo(MediumStatusTxt, ChartDefinition_PT."Chart Name", BusinessChartBuffer_PT."Period Length");
                    IsHandled_P := true;
                end;
        end;
    end;

    local procedure InsertChartDefinition_FN(ChartCodeunitId: Integer; ChartName: Text[60])
    var
        ChartDefinition: Record "Chart Definition";
    begin
        // beterna CLI 20.05.19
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
        // beterna CLI 20.05.19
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
}

