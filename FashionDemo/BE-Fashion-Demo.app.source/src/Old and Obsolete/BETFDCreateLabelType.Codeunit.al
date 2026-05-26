#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594464 "BET FD Create Label Type"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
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
        CreateLabelType(BETFNLabelType, 'HG', 'Hanging big', 0);
        Clear(BETFNLabelType);
        CreateLabelType(BETFNLabelType, 'HK', 'Hanging small', 0);
        Clear(BETFNLabelType);
        CreateLabelType(BETFNLabelType, 'KK', 'Stick-on small', 0);
    end;
}