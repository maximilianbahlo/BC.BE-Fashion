/// <summary>
/// Codeunit contains event subscribers for codeunit 5878 "BET FN Phys. Invt. Rec.-Reopen".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407897 "BET FN C5878PhysInvtRecReopEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Reopen", OnAfterOnRun, '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtRecordHeader: Record "Phys. Invt. Record Header")
    var
        PhysInvtRecReopenFct_LC: Codeunit "BET FN Phys Invt Rec Reop Func";
    begin
        // [cronus-object-functions] Inventurterminverwaltung aktualisieren, wenn alle Inventurerfassungen abgeschlossen sind.
        PhysInvtRecReopenFct_LC.UpdatePhysInventoryManagement(PhysInvtRecordHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Reopen", OnBeforePhysInvtOrderLineModify, '', false, false)]
    local procedure OnBeforePhysInvtOrderLineModify_FN(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; PhysInvtRecordLine: Record "Phys. Invt. Record Line")
    var
        PhysInvtRecReopenFct_LC: Codeunit "BET FN Phys Invt Rec Reop Func";
    begin
        // [cronus-object-functions] Neuberechnung der Inventurdifferenzen.
        PhysInvtRecReopenFct_LC.FillFNFieldsInPhysInvtOrderLine(PhysInvtOrderLine);
    end;
}

