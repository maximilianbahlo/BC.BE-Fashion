/// <summary>
/// [fn-reports]
/// Replace a cronus report with a fashion report.
/// https://thatnavguy.wordpress.com/2020/03/02/substituting-report-using-reportmanagement-codeunit/
/// </summary>
codeunit 5079278 "BET FN Report Substitution Mgt"
{
    Access = Public;
    Permissions = tabledata "Report Selection Warehouse" = r;

    /// <summary>
    /// Replace a cronus report with a fashion report.
    /// </summary>
    /// <param name="ReportId">current report id</param>
    /// <param name="NewReportId">new report id</param>
    procedure FindReportSubstitution(ReportId: Integer; var NewReportId: Integer)
    var
    begin
        // Check if report is already replaced
        if (NewReportId <> ReportId) and (NewReportId <> -1) then
            exit;

        FindWarehouseReportSubstitution(ReportId, NewReportId);
    end;

    /// <summary>
    /// Get NewReportId from Report Selection - Warehouse.
    /// </summary>
    /// <param name="ReportId">current report id</param>
    /// <param name="NewReportId">new report id</param>
    local procedure FindWarehouseReportSubstitution(ReportId: Integer; var NewReportId: Integer)
    var
        ReportSelectionWarehouse: Record "Report Selection Warehouse";
    begin
        if not (ReportId in [Report::"Whse. - Receipt",
                            Report::"Whse. - Posted Shipment",
                            Report::"Whse. - Posted Receipt",
                            Report::"Put-away List",
                            Report::"Picking List",
                            Report::"Movement List",
                            Report::"Put-away List",
                            Report::"Picking List",
                            Report::"Movement List",
                            Report::"Whse. - Shipment"]) then
            exit;

        // Replace cronus reports with reports from report selection
        ReportSelectionWarehouse.Reset();
        case ReportId of
            Report::"Whse. - Receipt":
                ReportSelectionWarehouse.SetRange(Usage, ReportSelectionWarehouse.Usage::Receipt);
            Report::"Whse. - Posted Shipment":
                ReportSelectionWarehouse.SetRange(Usage, ReportSelectionWarehouse.Usage::"Posted Shipment");
            Report::"Whse. - Posted Receipt":
                ReportSelectionWarehouse.SetRange(Usage, ReportSelectionWarehouse.Usage::"Posted Receipt");
            else
                exit;
        end;

        ReportSelectionWarehouse.SetFilter("Report ID", '<>%1', 0);
        if ReportSelectionWarehouse.FindFirst() then
            NewReportId := ReportSelectionWarehouse."Report ID"
        else
            exit;
    end;

}
