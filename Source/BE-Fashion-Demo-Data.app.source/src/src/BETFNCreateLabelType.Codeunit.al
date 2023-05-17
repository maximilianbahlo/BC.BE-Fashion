codeunit 50522 "BET FN Create Label Type"
{
    trigger OnRun()
    begin
        CreateLabelTypes();
    end;

    /// <summary>
    /// creates BE-Fashion Demo label types
    /// </summary>
    local procedure CreateLabelTypeFNDemo(var BETFNLabelType: Record "BET FN Label Type"; LabelTypeCode: Code[10]; LabelTypeDesc: Text[30]; LabelTypeProcess: Integer; LabelTypeWeightingBase: Decimal)
    begin
        BETFNLabelType.Init();
        BETFNLabelType.Code := LabelTypeCode;
        BETFNLabelType.Description := LabelTypeDesc;
        BETFNLabelType."Label Type Process" := Enum::"BET FN Label Type Process".FromInteger(LabelTypeProcess);
        BETFNLabelType."Weighting Base" := LabelTypeWeightingBase;
        BETFNLabelType."Report ID" := Report::"BET FN Item Label";
        BETFNLabelType.Insert(true);
    end;

    /// <summary>
    /// Create label types
    /// </summary>
    local procedure CreateLabelTypes()
    var
        BETFNLabelType: Record "BET FN Label Type";
    begin
        Clear(BETFNLabelType);
        CreateLabelTypeFNDemo(BETFNLabelType, 'HG', 'Hänge groß', 0, 0.00);
        Clear(BETFNLabelType);
        CreateLabelTypeFNDemo(BETFNLabelType, 'HK', 'Hänge klein', 0, 0.00);
        Clear(BETFNLabelType);
        CreateLabelTypeFNDemo(BETFNLabelType, 'KK', 'Klebe klein', 0, 0.00);
    end;
}