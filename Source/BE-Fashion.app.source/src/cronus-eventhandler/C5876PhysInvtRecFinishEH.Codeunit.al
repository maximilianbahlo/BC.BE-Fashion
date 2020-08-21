/// <summary>
/// Codeunit contains event subscribers for codeunit 5876 "Phys. Invt. Rec.-Finish".
/// </summary>
codeunit 5407896 C_5876_PhysInvtRecFinish_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Finish", 'OnAfterOnRun', '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtRecordHeader: Record "Phys. Invt. Record Header")
    var
        PhysInvtRecFinishFunct_LC: Codeunit "Phys. Invt. Rec.-Finish Funct.";
    begin
        // beterna SKe 19.07.2019
        // Inventurterminverwaltung aktualisieren, wenn alle Inventurerfassungen abgeschlossen sind
        PhysInvtRecFinishFunct_LC.UpdatePhysInventoryManagement(PhysInvtRecordHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Finish", 'OnBeforePhysInvtOrderLineModify', '', false, false)]
    local procedure OnBeforePhysInvtOrderLineModify_FN(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; PhysInvtRecordLine: Record "Phys. Invt. Record Line")
    var
        PhysInvtRecFinishFunct_LC: Codeunit "Phys. Invt. Rec.-Finish Funct.";
    begin
        // beterna SKe 19.07.2019
        // Neuberechnung der Sollmenge in den Zeilen
        PhysInvtRecFinishFunct_LC.FillFNFieldsInPhysInvtOrderLine(PhysInvtOrderLine);
    end;
}

