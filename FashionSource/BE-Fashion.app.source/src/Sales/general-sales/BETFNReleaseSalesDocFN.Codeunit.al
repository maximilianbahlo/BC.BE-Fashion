/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5079427 "BET FN Release Sales Doc FN"
{

    TableNo = "Sales Header";
    Access = Public;

    trigger OnRun()
    var
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
    begin
        ReleaseSalesDocument_LC.PerformManualRelease(Rec);
    end;
}

