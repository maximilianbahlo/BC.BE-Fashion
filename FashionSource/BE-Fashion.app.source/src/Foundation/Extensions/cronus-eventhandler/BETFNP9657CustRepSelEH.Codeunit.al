codeunit 5407661 "BET FN P 9657 CustRepSel EH"
{
    Access = Internal;
    [EventSubscriber(ObjectType::Page, Page::"Customer Report Selections", OnAfterOnMapTableUsageValueToPageValue, '', false, false)]
    local procedure CustomerReportSelections_OnAfterOnMapTableUsageValueToPageValue(CustomReportSelection: Record "Custom Report Selection"; var Usage2: Enum "Custom Report Selection Sales")
    begin
        case CustomReportSelection.Usage of
            "Report Selection Usage"::"BET FN Inh.Coll.":
                Usage2 := Enum::"Custom Report Selection Sales"::"BET FN Inh.Coll.";
            "Report Selection Usage"::"BET FN Pack.Rec.":
                Usage2 := Enum::"Custom Report Selection Sales"::"BET FN Pack.Rec.";
            "Report Selection Usage"::"BET FN Req.Start":
                Usage2 := Enum::"Custom Report Selection Sales"::"BET FN Req.Start";
            "Report Selection Usage"::"BET FN Req.Fail":
                Usage2 := Enum::"Custom Report Selection Sales"::"BET FN Req.Fail";
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Customer Report Selections", OnValidateUsage2OnCaseElse, '', false, false)]
    local procedure CustomerReportSelections_OnValidateUsage2OnCaseElse(var CustomReportSelection: Record "Custom Report Selection"; ReportUsage: Option)
    begin
        case ReportUsage of
            "Custom Report Selection Sales"::"BET FN Inh.Coll.".AsInteger():
                CustomReportSelection.Usage := "Report Selection Usage"::"BET FN Inh.Coll.";
            "Custom Report Selection Sales"::"BET FN Pack.Rec.".AsInteger():
                CustomReportSelection.Usage := "Report Selection Usage"::"BET FN Pack.Rec.";
            "Custom Report Selection Sales"::"BET FN Req.Start".AsInteger():
                CustomReportSelection.Usage := "Report Selection Usage"::"BET FN Req.Start";
            "Custom Report Selection Sales"::"BET FN Req.Fail".AsInteger():
                CustomReportSelection.Usage := "Report Selection Usage"::"BET FN Req.Fail";
        end;
    end;
}