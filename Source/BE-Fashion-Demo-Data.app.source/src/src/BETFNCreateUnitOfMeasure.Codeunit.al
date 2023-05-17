codeunit 50533 "BET FN Create Unit of Measure"
{
    trigger OnRun()
    begin
        CreateUnitOfMeasureCodes();
    end;

    /// <summary>
    /// Create Unit Of Measure Code.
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
    /// Creates FN Unit of Measure codes
    /// </summary>
    local procedure CreateUnitOfMeasureCodes()
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        Clear(UnitOfMeasure);
        CreateUnitOfMeasureCode(UnitOfMeasure, 'METER', 'Meter', 'MTR');
        Clear(UnitOfMeasure);
        CreateUnitOfMeasureCode(UnitOfMeasure, 'PAAR', 'Paar', 'PR');
    end;
}