/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079317 "BET FN Report Selection Funcs"
{
    procedure SetUsageFilterForSalesExt(var ReportSelections: Record "Report Selections"; ReportUsage2: Option)
    begin
        case ReportUsage2 of
            "Report Selection Usage Sales"::"BET FN Pack.Rec.".AsInteger():
                ReportSelections.SetRange(Usage, "Report Selection Usage"::"BET FN Pack.Rec.");
        end;
    end;

    procedure InitUsageFilterForSalesExt(ReportUsage: Enum "Report Selection Usage"; var ReportUsage2: Enum "Report Selection Usage Sales")
    begin
        case ReportUsage of
            "Report Selection Usage"::"BET FN Pack.Rec.":
                ReportUsage2 := "Report Selection Usage Sales"::"BET FN Pack.Rec.";
        end;
    end;
}
