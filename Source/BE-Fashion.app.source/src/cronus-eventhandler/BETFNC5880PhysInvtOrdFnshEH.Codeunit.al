/// <summary>
/// Codeunit contains event subscribers for codeunit 5880 "Phys. Invt. Order-Finish".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407898 "BET FN C5880PhysInvtOrdFnshEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Finish", 'OnAfterOnRun', '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInvtOrderFinishFcts_LC: Codeunit "BET FN Phys Invt OrdFnsh Funcs";
    begin
        // [cronus-object-functions] Inventurterminverwaltung aktualisieren.
        PhysInvtOrderFinishFcts_LC.UpdatePhysInventoryManagement(PhysInvtOrderHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Finish", 'OnBeforeCheckOrderLine', '', false, false)]
    local procedure OnBeforeCheckOrderLine(PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; PhysInvtOrderLine: Record "Phys. Invt. Order Line"; var Item: Record Item; var IsHandled: Boolean)
    var
        PhysInvtOrderFinishFcts_LC: Codeunit "BET FN Phys Invt OrdFnsh Funcs";
    begin
        // [cronus-object-functions] Allow Phys. Inventory Order Lines without recording
        PhysInvtOrderFinishFcts_LC.CheckPhysInventoryOrderLine(PhysInvtOrderHeader,PhysInvtOrderLine,Item,IsHandled);
    end;
}

