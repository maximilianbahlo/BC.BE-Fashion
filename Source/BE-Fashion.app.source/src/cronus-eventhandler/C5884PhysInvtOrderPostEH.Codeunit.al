/// <summary>
/// Codeunit contains event subscribers for codeunit 5884 "Phys. Invt. Order-Post".
/// </summary>
codeunit 5407900 C_5884_PhysInvtOrderPost_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post", 'OnAfterOnRun', '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; var PstdPhysInvtOrderHdr: Record "Pstd. Phys. Invt. Order Hdr")
    var
        PhysInvtOrderPostFunct_LC: Codeunit "Phys. Invt. Order-Post Funct.";
    begin
        // beterna SKe 19.07.2019
        // Inventurterminverwaltung aktualisieren
        PhysInvtOrderPostFunct_LC.CalcDifferenceValue(PhysInvtOrderHeader, PstdPhysInvtOrderHdr);

        // Differenzbetrag berechnen
        PhysInvtOrderPostFunct_LC.UpdatePhysInventoryManagement(PhysInvtOrderHeader, PstdPhysInvtOrderHdr);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post", 'OnBeforeItemJnlPostLine', '', false, false)]
    local procedure OnBeforeItemJnlPostLine_FN(var ItemJournalLine: Record "Item Journal Line"; PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        PhysInvtOrderPostFunct_LC: Codeunit "Phys. Invt. Order-Post Funct.";
    begin
        // beterna SKe 29.01.2020
        // Fill additional FN fields
        PhysInvtOrderPostFunct_LC.FillFNFieldsOnItemJnlPostLine(ItemJournalLine, PhysInvtOrderLine);
    end;
}

