codeunit 5407897 C_5878_PhysInvtRecReopen_EH
{
    // beterna SKe 19.07.2019 - erstellt.
    // beterna KWE 06.01.2020 - Event aus bc15cu2 angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Reopen", 'OnAfterOnRun', '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtRecordHeader: Record "Phys. Invt. Record Header")
    var
        PhysInvtRecReopenFct_LC: Codeunit "Phys. Invt. Rec.-Reopen Fct.";
    begin
        // beterna SKe 19.07.2019
        // Inventurterminverwaltung aktualisieren, wenn alle Inventurerfassungen abgeschlossen sind
        PhysInvtRecReopenFct_LC.UpdatePhysInventoryManagement(PhysInvtRecordHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Rec.-Reopen", 'OnBeforePhysInvtOrderLineModify', '', false, false)]
    local procedure OnBeforePhysInvtOrderLineModify_FN(var PhysInvtOrderLine: Record "Phys. Invt. Order Line"; PhysInvtRecordLine: Record "Phys. Invt. Record Line")
    var
        PhysInvtRecReopenFct_LC: Codeunit "Phys. Invt. Rec.-Reopen Fct.";
    begin
        // beterna SKe 19.07.2019
        // Neuberechnung der Inventurdifferenzen
        PhysInvtRecReopenFct_LC.FillFNFieldsInPhysInvtOrderLine(PhysInvtOrderLine);
    end;
}

