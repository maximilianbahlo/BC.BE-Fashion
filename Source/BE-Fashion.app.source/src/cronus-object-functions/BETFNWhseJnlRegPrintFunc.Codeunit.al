/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138692 "BET FN Whse Jnl Reg Print Func"
{
    // beterna KWE 22.07.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetCommit()
    begin
        // beterna KWE 22.07.2019
        // Commit nach RegisterBatch setzen
        // Ursprünglich aus COD7309 "Whse. Jnl.-Register+Print" Code()
        Commit(); //BEDAV TK 16.10.2016 Ticket 559
    end;
}

