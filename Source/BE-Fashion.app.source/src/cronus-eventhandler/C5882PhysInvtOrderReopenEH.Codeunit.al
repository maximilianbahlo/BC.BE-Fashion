/// <summary>
/// Codeunit contains event subscribers for codeunit 5882 "Phys. Invt. Order-Reopen".
/// </summary>
codeunit 5407899 C_5882_PhysInvtOrderReopen_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Reopen", 'OnAfterOnRun', '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtOrderReopenFcts_LC: Codeunit "Phys. Invt. Order-Reopen Fcts.";
    begin
        // beterna SKe 19.07.2019
        // Inventurterminverwaltung aktualisieren
        PhysInvtOrderReopenFcts_LC.UpdatePhysInventoryManagement(PhysInvtOrderHeader);
    end;
}

