namespace BeTerna.Fashion.Test.EDI;
codeunit 92051 "BET FN EDI Sngl Inst Buffer"
{
    Access = Public;
    SingleInstance = true;

    var
        FillEDIUnitOfMeasure: Boolean;
        EDIUnitOfMeasure: Text[3];

    procedure SetFillEDIUnitOfMeasure(FillEDIUnitOfMeasureParam: Boolean)
    begin
        FillEDIUnitOfMeasure := FillEDIUnitOfMeasureParam;
    end;

    procedure SetEDIUnitOfMeasure(EDIUoM: Text[3])
    begin
        EDIUnitOfMeasure := EDIUoM;
    end;

    procedure GetFillEDIUnitOfMeasure(): Boolean
    begin
        exit(FillEDIUnitOfMeasure);
    end;

    procedure GetEDIUnitOfMeasure(): Text[3]
    begin
        exit(EDIUnitOfMeasure);
    end;

    procedure ClearEDISingleInstBuffer()
    begin
        FillEDIUnitOfMeasure := false;
        EDIUnitOfMeasure := '';
    end;
}