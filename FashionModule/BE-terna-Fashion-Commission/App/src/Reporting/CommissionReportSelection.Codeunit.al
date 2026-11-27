namespace BeTerna.Fashion.Commission.Reporting;

using Microsoft.Foundation.Reporting;
using Microsoft.Sales.Setup;
using BeTerna.Fashion.Commission.Setup;

codeunit 5595073 CommissionReportSelection
{
    Access = Internal;

    [EventSubscriber(ObjectType::Page, Page::"Report Selection - Sales", OnSetUsageFilterOnAfterSetFiltersByReportUsage, '', false, false)]
    local procedure "Report Selection - Sales_OnSetUsageFilterOnAfterSetFiltersByReportUsage"(var Rec: Record "Report Selections"; ReportUsage2: Option)
    begin
        if ReportUsage2 = Enum::"Report Selection Usage Sales"::"BETFN Commission Settlement".AsInteger() then
            Rec.SetRange(Usage, Enum::"Report Selection Usage"::"BETFN Commission Settlement");
    end;

    [EventSubscriber(ObjectType::Page, Page::"Report Selection - Sales", OnInitUsageFilterOnElseCase, '', false, false)]
    local procedure "Report Selection - Sales_OnInitUsageFilterOnElseCase"(ReportUsage: Enum "Report Selection Usage"; var ReportUsage2: Enum "Report Selection Usage Sales")
    begin
        if ReportUsage = ReportUsage::"BETFN Commission Settlement" then
            ReportUsage2 := ReportUsage2::"BETFN Commission Settlement";
    end;
}