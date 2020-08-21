/// <summary>
/// Codeunit contains event subscribers for codeunit 5880 "Phys. Invt. Order-Finish".
/// </summary>
codeunit 5407898 C_5880_PhysInvtOrderFinish_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Finish", 'OnAfterOnRun', '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtOrderFinishFcts_LC: Codeunit "Phys. Invt. Order-Finish Fcts.";
    begin
        // beterna SKe 19.07.2019
        // Inventurterminverwaltung aktualisieren
        PhysInvtOrderFinishFcts_LC.UpdatePhysInventoryManagement(PhysInvtOrderHeader);
    end;
}

