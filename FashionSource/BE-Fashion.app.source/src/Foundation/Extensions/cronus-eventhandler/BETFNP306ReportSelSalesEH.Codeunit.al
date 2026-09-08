/// <summary>
/// Codeunit contains event subscribers for page 344 "Report Selection - Sales".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079315 "BET FN P306ReportSelSalesEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Page, Page::"Report Selection - Sales", OnSetUsageFilterOnAfterSetFiltersByReportUsage, '', false, false)]
    local procedure ReportSelectionSales_OnSetUsageFilterOnAfterSetFiltersByReportUsage(var Rec: Record "Report Selections"; ReportUsage2: Option)
    var
        BETFNReportSelectionFuncs: Codeunit "BET FN Report Selection Funcs";
    begin
        BETFNReportSelectionFuncs.SetUsageFilterForSalesExt(Rec, ReportUsage2);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Report Selection - Sales", OnInitUsageFilterOnElseCase, '', false, false)]
    local procedure ReportSelectionSales_OnInitUsageFilterOnElseCase(ReportUsage: Enum "Report Selection Usage"; var ReportUsage2: Enum "Report Selection Usage Sales")
    var
        BETFNReportSelectionFuncs: Codeunit "BET FN Report Selection Funcs";
    begin
        BETFNReportSelectionFuncs.InitUsageFilterForSalesExt(ReportUsage, ReportUsage2);
    end;
}
