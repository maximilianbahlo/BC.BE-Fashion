codeunit 92069 "BET FN Over Receipt Helper"
{
    Access = Internal;

    SingleInstance = true;

    var
        CronusOverReceiptEnabled: Boolean;

    procedure SetOverReceiptEnabled(Enabled: Boolean) //Aufgerufen aus Testfällen
    begin
        CronusOverReceiptEnabled := Enabled;
    end;

    procedure GetOverReceiptEnabled(var Enabled: Boolean) //Aufgerufen aus Eventsubscriber
    begin
        Enabled := CronusOverReceiptEnabled;
    end;

    internal procedure ClearBuffer()
    begin
        CronusOverReceiptEnabled := false;
    end;
}