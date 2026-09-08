/// <summary>
/// Codeunit contains event subscribers for codeunit 5876 "BET FN Phys. Invt. Rec.-Finish".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407896 "BET FN C5876PhysInvtRecFnshEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Finish", OnAfterOnRun, '', false, false)]
    local procedure PhysInvtRecFinish_OnAfterOnRun(var PhysInvtRecordHeader: Record "Phys. Invt. Record Header")
    var
        PhysInvtRecFinishFunct_LC: Codeunit "BET FN Phys Invt Rec Fnsh Func";
    begin
        // [cronus-object-functions] Inventurterminverwaltung aktualisieren, wenn alle Inventurerfassungen abgeschlossen sind.
        PhysInvtRecFinishFunct_LC.UpdatePhysInventoryManagement(PhysInvtRecordHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Finish", OnBeforePhysInvtOrderLineModify, '', false, false)]
    local procedure PhysInvtRecFinish_OnBeforePhysInvtOrderLineModify(var PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        PhysInvtRecFinishFunct_LC: Codeunit "BET FN Phys Invt Rec Fnsh Func";
    begin
        // [cronus-object-functions] Neuberechnung der Sollmenge in den Zeilen.
        PhysInvtRecFinishFunct_LC.FillFNFieldsInPhysInvtOrderLine(PhysInvtOrderLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Finish", OnBeforeGetSamePhysInvtOrderLine, '', false, false)]
    local procedure PhysInvtRecFinish_OnBeforeGetSamePhysInvtOrderLine(PhysInvtRecordLine: Record "Phys. Invt. Record Line")
    var
        PhysInvtRecFinishFunct_LC: Codeunit "BET FN Phys Invt Rec Fnsh Func";
    begin
        // [cronus-object-functions] Check FN Fields
        PhysInvtRecFinishFunct_LC.CheckPhysInvtRecordLine(PhysInvtRecordLine);
    end;
}

