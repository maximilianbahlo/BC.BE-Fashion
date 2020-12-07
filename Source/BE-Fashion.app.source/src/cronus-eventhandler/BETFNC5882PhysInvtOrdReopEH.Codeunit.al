/// <summary>
/// Codeunit contains event subscribers for codeunit 5882 "Phys. Invt. Order-Reopen".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407899 "BET FN C5882PhysInvtOrdReopEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Reopen", 'OnAfterOnRun', '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtOrderReopenFcts_LC: Codeunit "BET FN Phys Invt OrdReop Funcs";
    begin
        // [cronus-object-functions] Inventurterminverwaltung aktualisieren.
        PhysInvtOrderReopenFcts_LC.UpdatePhysInventoryManagement(PhysInvtOrderHeader);
    end;
}

