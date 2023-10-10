codeunit 50522 "BET FN Create Label Type"
{
    trigger OnRun()
    begin
        CreateLabelTypes();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo label types
    /// </summary>
    /// <param name="BETFNLabelType"></param>
    /// <param name="LabelTypeCode"></param>
    /// <param name="LabelTypeDesc"></param>
    /// <param name="LabelTypeProcess"></param>
    local procedure CreateLabelType(var BETFNLabelType: Record "BET FN Label Type"; LabelTypeCode: Code[10]; LabelTypeDesc: Text[30]; LabelTypeProcess: Integer)
    begin
        BETFNLabelType.Init();
        BETFNLabelType.Code := LabelTypeCode;
        BETFNLabelType.Description := LabelTypeDesc;
        BETFNLabelType."Label Type Process" := Enum::"BET FN Label Type Process".FromInteger(LabelTypeProcess);
        BETFNLabelType."Report ID" := Report::"BET FN Item Label";
        BETFNLabelType.Insert(true);
    end;

    /// <summary>
    /// Creates fashion label types
    /// </summary>
    local procedure CreateLabelTypes()
    var
        BETFNLabelType: Record "BET FN Label Type";
    begin
        Clear(BETFNLabelType);
        CreateLabelType(BETFNLabelType, 'HG', 'Hänge groß', 0);
        Clear(BETFNLabelType);
        CreateLabelType(BETFNLabelType, 'HK', 'Hänge klein', 0);
        Clear(BETFNLabelType);
        CreateLabelType(BETFNLabelType, 'KK', 'Klebe klein', 0);
    end;
}