codeunit 5079329 "BET FN IN EDI Msg. Def. Impl." implements "BET FN IN EDI Message"
{
    trigger OnRun()
    begin
    end;

    procedure Import(FileName: Text; HideDialog: Boolean)
    begin
        Error(NotImplementedErr);
    end;

    procedure Check(var RecordVariant: Variant; HideDialog: Boolean)
    begin
        Error(NotImplementedErr);
    end;

    procedure Process(var RecordVariant: Variant; IgnoreErrorLines: Boolean; AutomaticFileImport: Boolean; HideDialog: Boolean)
    begin
        Error(NotImplementedErr);
    end;

    procedure Archive(var RecordVariant: Variant; HideDialog: Boolean): Boolean
    begin
        Error(NotImplementedErr);
    end;

    var
        NotImplementedErr: Label 'The default implementation of the IN EDI Message interface does not implement anything an must not be used.';
}