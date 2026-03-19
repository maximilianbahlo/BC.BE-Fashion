/// <summary>
/// [availability]
/// Modules: 
/// </summary>
codeunit 5079218 "BET FN Item Check Available FN"
{
    Access = Public;

    /// <summary>
    /// Replace cronus warning with fashion warning.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="OldSalesLine"></param>
    /// <param name="IsHandled"></param>
    procedure SalesLineShowWarning(SalesLine: Record "Sales Line"; OldSalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        BETFNItemJnlLineFuncs2: Codeunit "BET FN Item Jnl Line Funcs 2";
    begin
        IsHandled := true;
        BETFNItemJnlLineFuncs2.CheckSalesLineAvailability_FN(SalesLine, OldSalesLine, true);
    end;

}
