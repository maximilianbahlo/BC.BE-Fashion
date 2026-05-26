#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594431 "BET FD Create Unit of Measure"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateUnitOfMeasureCodes();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo units of measure
    /// </summary>
    /// <param name="UnitOfMeasure"></param>
    /// <param name="UOMCode"></param>
    /// <param name="Description"></param>
    /// <param name="EDIUOMCode"></param>
    local procedure CreateUnitOfMeasureCode(var UnitOfMeasure: Record "Unit of Measure"; UOMCode: Code[10]; Description: Text[50]; EDIUOMCode: Code[3])
    begin
        UnitOfMeasure.Init();
        UnitOfMeasure.Code := UOMCode;
        UnitOfMeasure.Description := Description;
        UnitOfMeasure."BET FN EDI Unit Of Meas Code" := EDIUOMCode;
        UnitOfMeasure."International Standard Code" := UnitOfMeasure.Code;
        UnitOfMeasure.Insert();
    end;

    /// <summary>
    /// Creates fashion units of measure
    /// </summary>
    local procedure CreateUnitOfMeasureCodes()
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        Clear(UnitOfMeasure);
        CreateUnitOfMeasureCode(UnitOfMeasure, 'METER', 'Meter', 'MTR');
        Clear(UnitOfMeasure);
        CreateUnitOfMeasureCode(UnitOfMeasure, 'PAAR', 'Pair', 'PR');
    end;
}