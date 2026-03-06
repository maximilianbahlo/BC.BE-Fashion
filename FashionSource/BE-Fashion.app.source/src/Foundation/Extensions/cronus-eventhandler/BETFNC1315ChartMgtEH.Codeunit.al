/// <summary>
/// Codeunit contains event subscribers for codeunit 1315 "Chart Management".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407742 "BET FN C1315ChartMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Chart Management", OnBeforeChartDescription, '', false, false)]
    local procedure OnBeforeChartDescription_FN(ChartDefinition: Record "Chart Definition"; var ChartDescription: Text; var IsHandled: Boolean)
    var
        ChartManagementFunctions_LC: Codeunit "BET FN Chart Mgt Functions";
    begin
        // [cronus-object-functions]
        ChartManagementFunctions_LC.ChartDescription_FN(ChartDefinition, ChartDescription, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Chart Management", OnBeforeDataPointClicked, '', false, false)]
    local procedure OnBeforeDataPointClicked_FN(var BusinessChartBuffer: Record "Business Chart Buffer"; var ChartDefinition: Record "Chart Definition"; var IsHandled: Boolean)
    var
        ChartManagementFunctions_LC: Codeunit "BET FN Chart Mgt Functions";
    begin
        // [cronus-object-functions]
        ChartManagementFunctions_LC.DataPointClicked_FN(BusinessChartBuffer, ChartDefinition, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Chart Management", OnAfterPopulateChartDefinitionTable, '', false, false)]
    local procedure OnAfterPopulateChartDefinitionTable_FN()
    var
        ChartManagementFunctions_LC: Codeunit "BET FN Chart Mgt Functions";
    begin
        // [cronus-object-functions]
        ChartManagementFunctions_LC.PopulateChartDefinitionTable_FN();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Chart Management", OnBeforeSetPeriodLength, '', false, false)]
    local procedure OnBeforeSetPeriodLength_FN(ChartDefinition: Record "Chart Definition"; PeriodLength: Option; var IsHandled: Boolean)
    var
        ChartManagementFunctions_LC: Codeunit "BET FN Chart Mgt Functions";
    begin
        // [cronus-object-functions]
        ChartManagementFunctions_LC.SetPeriodLength_FN(ChartDefinition, PeriodLength, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Chart Management", OnBeforeUpdateChart, '', false, false)]
    local procedure OnBeforeUpdateChart_FN(var ChartDefinition: Record "Chart Definition"; var BusinessChartBuffer: Record "Business Chart Buffer"; Period: Option; var IsHandled: Boolean)
    var
        ChartManagementFunctions_LC: Codeunit "BET FN Chart Mgt Functions";
    begin
        // [cronus-object-functions]
        ChartManagementFunctions_LC.UpdateChart_FN(ChartDefinition, BusinessChartBuffer, Period, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Chart Management", OnBeforeUpdateNextPrevious, '', false, false)]
    local procedure OnBeforeUpdateNextPrevious_FN(var ChartDefinition: Record "Chart Definition"; var Result: Boolean; var IsHandled: Boolean)
    var
        ChartManagementFunctions_LC: Codeunit "BET FN Chart Mgt Functions";
    begin
        // [cronus-object-functions]
        ChartManagementFunctions_LC.UpdateNextPrevious_FN(ChartDefinition, Result, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Chart Management", OnBeforeUpdateStatusText, '', false, false)]
    local procedure OnBeforeUpdateStatusText_FN(ChartDefinition: Record "Chart Definition"; BusinessChartBuffer: Record "Business Chart Buffer"; var StatusText: Text; var IsHandled: Boolean)
    var
        ChartManagementFunctions_LC: Codeunit "BET FN Chart Mgt Functions";
    begin
        // [cronus-object-functions]
        ChartManagementFunctions_LC.UpdateStatusText_FN(ChartDefinition, BusinessChartBuffer, StatusText, IsHandled);
    end;
}

