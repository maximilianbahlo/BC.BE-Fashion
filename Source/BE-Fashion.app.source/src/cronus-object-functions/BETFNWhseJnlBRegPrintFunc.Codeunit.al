/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138693 "BET FN WhseJnlB Reg Print Func"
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
        // Ursprünglich aus COD7300 "Whse. Jnl.-B.Register+Print" Code()
        Commit(); //BEDAV TK 16.10.2016 Ticket 559
    end;
}

