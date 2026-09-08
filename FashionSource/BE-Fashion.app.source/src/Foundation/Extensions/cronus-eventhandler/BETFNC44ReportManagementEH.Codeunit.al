/// <summary>
/// Codeunit contains event subscribers for codeunit 44 "Report Management".
/// Modules: [fn-reports]
/// </summary>
codeunit 5079280 "BET FN C44ReportManagementEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ReportManagement, OnAfterSubstituteReport, '', false, false)]
    local procedure ReportManagement_OnAfterSubstituteReport(ReportId: Integer; var NewReportId: Integer)
    var
        BETFNReportSubstitutionMgt: Codeunit "BET FN Report Substitution Mgt";
    begin
        // [fn-reports] replace cronus report calls.
        BETFNReportSubstitutionMgt.FindReportSubstitution(ReportId, NewReportId);
    end;
}
