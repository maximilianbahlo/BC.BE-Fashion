/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232547 "BET FN Shipping Agent Funcs"
{
    Access = Public;

    /// <summary>
    /// CheckIfDeletionIsAllowed.
    /// </summary>
    /// <param name="ShippingAgent_PT">VAR Record "Shipping Agent".</param>
    procedure CheckIfDeletionIsAllowed(var ShippingAgent_PT: Record "Shipping Agent")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // Übernommen aus TAB291 OnDelete().
        RecRefToCheck_LTR.GetTable(ShippingAgent_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}

