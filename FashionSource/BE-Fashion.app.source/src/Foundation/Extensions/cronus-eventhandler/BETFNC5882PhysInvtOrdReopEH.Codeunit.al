/// <summary>
/// Codeunit contains event subscribers for codeunit 5882 "Phys. Invt. Order-Reopen".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407899 "BET FN C5882PhysInvtOrdReopEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Reopen", OnAfterOnRun, '', false, false)]
    local procedure PhysInvtOrderReopen_OnAfterOnRun(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtOrderReopenFcts_LC: Codeunit "BET FN Phys Invt OrdReop Funcs";
    begin
        // [cronus-object-functions] Inventurterminverwaltung aktualisieren.
        PhysInvtOrderReopenFcts_LC.UpdatePhysInventoryManagement(PhysInvtOrderHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Reopen", OnBeforePhysInvtOrderLineModify, '', false, false)]
    local procedure PhysInvtOrderReopen_OnBeforePhysInvtOrderLineModify(var PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        PhysInvtOrderReopenFcts_LC: Codeunit "BET FN Phys Invt OrdReop Funcs";
    begin
        // [cronus-object-functions] Reset check on phys. inventory order lines
        PhysInvtOrderReopenFcts_LC.CheckOnRecordingLines(PhysInvtOrderLine);
    end;
}