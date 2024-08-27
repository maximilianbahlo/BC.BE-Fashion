/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232547 "BET FN Shipping Agent Funcs"
{


    /// <summary>
    /// CheckIfDeletionIsAllowed.
    /// </summary>
    /// <param name="ShippingAgent_PT">VAR Record "Shipping Agent".</param>
    procedure CheckIfDeletionIsAllowed(var ShippingAgent_PT: Record "Shipping Agent")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 08.08.2019
        // Übernommen aus TAB291 OnDelete().
        // BEDAV THK 10.02.16
        RecRefToCheck_LTR.GetTable(ShippingAgent_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}

