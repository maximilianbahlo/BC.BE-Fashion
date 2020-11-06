/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138700 "Phys. Invt. Order PP Functions"
{
    // beterna SKe 23.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetCommit_FN()
    begin
        // beterna SKe 23.07.2019
        // Commit nach Buchung setzen
        // Ursprünglich aus COD5885 "Phys. Invt. Order-Post + Print" Code()
        Commit(); //BEDAV TK 16.10.2016 Ticket 559
    end;
}

