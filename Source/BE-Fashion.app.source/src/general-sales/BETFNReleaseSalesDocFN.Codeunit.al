/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5079427 "BET FN Release Sales Doc FN"
{
    // beterna SKe 27.06.2019 - erstellt.

    TableNo = "Sales Header";

    trigger OnRun()
    var
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
    begin
        ReleaseSalesDocument_LC.PerformManualRelease(Rec);
    end;
}

