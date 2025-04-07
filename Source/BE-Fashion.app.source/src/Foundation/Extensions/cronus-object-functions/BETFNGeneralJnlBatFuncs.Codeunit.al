/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138694 "BET FN General Jnl Bat Funcs"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#35256. Pending - Security Improvement: Global Commit not allowed!';
    ObsoleteTag = '25.1';

    /// <summary>
    /// SetCommit_FN.
    /// </summary>
    procedure SetCommit_FN()
    begin
        Commit();
    end;
}