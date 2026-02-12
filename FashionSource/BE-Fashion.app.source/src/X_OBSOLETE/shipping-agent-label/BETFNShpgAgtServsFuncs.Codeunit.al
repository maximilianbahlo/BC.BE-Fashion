/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
codeunit 5232556 "BET FN Shpg Agt Servs Funcs"
{
    Access = Internal;
    ObsoleteState = Pending;
    ObsoleteReason = '#Pending removal - not used anymore (will be removed on version 29)';
    ObsoleteTag = '26.5';


    [Obsolete('Pending removal - not used anymore (will be removed on version 29)', '26.5')]
    procedure CheckIfDeletionIsAllowed(var ShippingAgentServices_PT: Record "Shipping Agent Services")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // Übernommen aus TAB5790 "Shipping Agent Services" OnDelete().
        RecRefToCheck_LTR.GetTable(ShippingAgentServices_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;
}

