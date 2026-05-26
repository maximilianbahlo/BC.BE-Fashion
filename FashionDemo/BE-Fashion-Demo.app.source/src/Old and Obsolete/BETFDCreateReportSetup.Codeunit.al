#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594470 "BET FD Create Report Setup"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        SetupReports();
    end;

    /// <summary>
    /// Sets up single reports
    /// </summary>
    /// <param name="Usage"></param>
    /// <param name="ReportID"></param>
    local procedure SetupSingleReport(Usage: Enum "Report Selection Usage"; ReportID: Integer)
    var
        ReportSelections: Record "Report Selections";
    begin
        ReportSelections.Reset();
        ReportSelections.SetRange(Usage, Usage);
        ReportSelections.SetRange(Sequence, '1');
        ReportSelections.SetFilter("Report ID", '<>%1', ReportID);
        if ReportSelections.FindFirst() then begin
            ReportSelections.Delete(true);

            ReportSelections.Init();
            ReportSelections.Usage := Usage;
            ReportSelections.Sequence := '1';
            ReportSelections.Validate("Report ID", ReportID);
            ReportSelections.Insert(true);
        end;
    end;

    /// <summary>
    /// Sets up fashion reports
    /// </summary>
    local procedure SetupReports()
    var
    begin
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Ret.Rcpt.", Report::"BET FN Sales Return Receipt FN");
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Order", Report::"BET FN Purchase Order Fashion");
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Return", Report::"BET FN Return Order Fashion");
        SetupSingleReport(Enum::"Report Selection Usage"::"Inv1", Report::"BET FN Transfer Order Fashion");
        SetupSingleReport(Enum::"Report Selection Usage"::"Inv2", Report::"BET FN Transfer Shipment FN");
        SetupSingleReport(Enum::"Report Selection Usage"::"Inv3", Report::"BET FN Transfer Receipt FN");
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Order", Report::"BET FN Sales Order Cnfrmn FN");
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Invoice", Report::"BET FN Sales Invoice Fashion");
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Shipment", Report::"BET FN Sales Shipment Fashion");
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Cr.Memo", Report::"BET FN Sales Credit Memo FN");
        SetupSingleReport(Enum::"Report Selection Usage"::"S.Return", Report::"BET FN Return Order Cnfrmn FN");
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Invoice", Report::"BET FN Purchase Invoice FN");
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Cr.Memo", Report::"BET FN Purchase Credit Memo FN");
        SetupSingleReport(Enum::"Report Selection Usage"::"P.Ret.Shpt.", Report::"BET FN Purchase Return Shpt FN");
    end;
}