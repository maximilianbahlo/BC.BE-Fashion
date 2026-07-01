/// <summary>
/// [edi]
/// Modules:
/// </summary>
codeunit 5407825 "BET FN Unit Of Measure Funct"
{
    Access = Public;
    Permissions = tabledata "Unit of Measure" = r;

    procedure ValidateEDIUnitOfMeasureCode(var UnitOfMeasure_PT: Record "Unit of Measure")
    var
        UnitOfMeasure: Record "Unit of Measure";
        IsAlreadyInUseErr: Label '%1 %2 is already in use for %3 %4.', Comment = '%1, %2, %3, %4';
    begin
        if UnitOfMeasure_PT."BET FN EDI Unit Of Meas Code" <> '' then begin
            UnitOfMeasure.Reset();
            UnitOfMeasure.SetFilter(Code, '<>%1', UnitOfMeasure_PT.Code);
            UnitOfMeasure.SetRange("BET FN EDI Unit Of Meas Code", UnitOfMeasure_PT."BET FN EDI Unit Of Meas Code");
            if UnitOfMeasure.FindFirst() then
                Error(IsAlreadyInUseErr, UnitOfMeasure_PT.FieldCaption("BET FN EDI Unit Of Meas Code"), UnitOfMeasure_PT."BET FN EDI Unit Of Meas Code", UnitOfMeasure_PT.TableCaption(), UnitOfMeasure.Code);
        end;
    end;
}
