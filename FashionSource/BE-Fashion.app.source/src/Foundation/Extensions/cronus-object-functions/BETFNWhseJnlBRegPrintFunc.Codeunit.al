/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138693 "BET FN WhseJnlB Reg Print Func"
{
    Access = Public;

    /// <summary>
    /// SetCommit.
    /// </summary>
    procedure SetCommit()
    begin
        // Commit nach RegisterBatch setzen
        // Ursprünglich aus COD7300 "Whse. Jnl.-B.Register+Print" Code()
        Commit(); // persist the warehouse journal batch registration before printing
    end;
}

