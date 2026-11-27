/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079317 "BET FN Report Selection Funcs"
{
    Access = Public;

    /// <summary>
    /// SetUsageFilterForSalesExt.
    /// </summary>
    /// <param name="ReportSelections">VAR Record "Report Selections".</param>
    /// <param name="ReportUsage2">Option.</param>
    procedure SetUsageFilterForSalesExt(var ReportSelections: Record "Report Selections"; ReportUsage2: Option)
    begin
        case ReportUsage2 of
            "Report Selection Usage Sales"::"BET FN Pack.Rec.".AsInteger():
                ReportSelections.SetRange(Usage, "Report Selection Usage"::"BET FN Pack.Rec.");
            "Report Selection Usage Sales"::"BET FN Inh.Coll.".AsInteger():
                ReportSelections.SetRange(Usage, "Report Selection Usage"::"BET FN Inh.Coll.");
            "Report Selection Usage Sales"::"BET FN Req.Start".AsInteger():
                ReportSelections.SetRange(Usage, "Report Selection Usage"::"BET FN Req.Start");
            "Report Selection Usage Sales"::"BET FN Req.Fail".AsInteger():
                ReportSelections.SetRange(Usage, "Report Selection Usage"::"BET FN Req.Fail");
#pragma warning disable AL0432
            "Report Selection Usage Sales"::"BET FN Commission".AsInteger():
                ReportSelections.SetRange(Usage, "Report Selection Usage"::"BET FN Commission");
#pragma warning restore AL0432
        end;
    end;

    /// <summary>
    /// InitUsageFilterForSalesExt.
    /// </summary>
    /// <param name="ReportUsage">Enum "Report Selection Usage".</param>
    /// <param name="ReportUsage2">VAR Enum "Report Selection Usage Sales".</param>
    procedure InitUsageFilterForSalesExt(ReportUsage: Enum "Report Selection Usage"; var ReportUsage2: Enum "Report Selection Usage Sales")
    begin
        case ReportUsage of
            "Report Selection Usage"::"BET FN Pack.Rec.":
                ReportUsage2 := "Report Selection Usage Sales"::"BET FN Pack.Rec.";
            "Report Selection Usage"::"BET FN Inh.Coll.":
                ReportUsage2 := "Report Selection Usage Sales"::"BET FN Inh.Coll.";
            "Report Selection Usage"::"BET FN Req.Start":
                ReportUsage2 := "Report Selection Usage Sales"::"BET FN Req.Start";
            "Report Selection Usage"::"BET FN Req.Fail":
                ReportUsage2 := "Report Selection Usage Sales"::"BET FN Req.Fail";
#pragma warning disable AL0432
            "Report Selection Usage"::"BET FN Commission":
                ReportUsage2 := "Report Selection Usage Sales"::"BET FN Commission";
#pragma warning restore AL0432
        end;
    end;
}
