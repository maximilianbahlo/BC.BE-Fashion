/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138692 "BET FN Whse Jnl Reg Print Func"
{
    Access = Public;

    /// <summary>
    /// SetCommit.
    /// </summary>
    procedure SetCommit()
    begin
        // Commit nach RegisterBatch setzen
        // Ursprünglich aus COD7309 "Whse. Jnl.-Register+Print" Code()
        Commit(); // persist the warehouse journal registration before printing
    end;
}

