/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138694 "BET FN General Jnl Bat Funcs"
{
    // beterna KWE 19.07.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetCommit_FN()
    begin
        // beterna KWE 19.07.2019
        // Commit nach Buchung setzen
        // Ursprünglich aus COD234 "Gen. Jnl.-B.Post+Print" Code()
        Commit();  // Fashion BEDAV TK 16.10.2016 Ticket 559
    end;
}

