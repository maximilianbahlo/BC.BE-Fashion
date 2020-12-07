/// <summary>
/// [shipping-agent-label]
/// Modules: 
/// </summary>
codeunit 5232556 "BET FN Shpg Agt Servs Funcs"
{
    // beterna KWE 20.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckIfDeletionIsAllowed(var ShippingAgentServices_PT: Record "Shipping Agent Services")
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB5790 "Shipping Agent Services" OnDelete().

        // BEDAV THK 10.02.16...
        RecRefToCheck_LTR.GetTable(ShippingAgentServices_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
        // ...BEDAV THK 10.02.16
    end;
}

