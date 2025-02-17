codeunit 92074 "BET FN Lazy Setup"
{
    Access = Internal;

    trigger OnRun()
    var
        BETFNFixCronus: Codeunit "BET FN FIX Cronus";
    begin
        BETFNFixCronus.Run();
    end;
}