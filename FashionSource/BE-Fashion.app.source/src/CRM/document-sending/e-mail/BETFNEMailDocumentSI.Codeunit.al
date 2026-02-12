codeunit 5079480 "BET FN EMail Document SI"
{
    Access = Public;
    SingleInstance = true;

    var
        BodyMode: Boolean;

    procedure SetBodyMode(Mode: Boolean);
    begin
        BodyMode := Mode;
    end;

    procedure GetBodyMode(var Mode: Boolean);
    begin
        Mode := BodyMode;
    end;
}