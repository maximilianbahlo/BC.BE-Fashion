/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232565 "BET FN Whse Jnl Reg Functions"
{
    Access = Public;

    /// <summary>
    /// Suppress commit in Codeunit 7304 "Whse. Jnl.-Register Batch".
    /// </summary>
    /// <param name="SuppressCommit_P">Specifies if commit is supressed.</param>
    /// <param name="IsHandled_P">Specifies if the event has already been handled</param>
#pragma warning disable AA0150
    procedure SetSuppressCommit(var SuppressCommit_P: Boolean; var IsHandled_P: Boolean)
#pragma warning restore AA0150
    begin
        if not IsHandled_P then
            SuppressCommit_P := true;
    end;
}

