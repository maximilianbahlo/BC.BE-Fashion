/// <summary>
/// Codeunit contains event subscribers for codeunit 5884 "Phys. Invt. Order-Post".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407900 "BET FN C5884PhysInvtOrdPostEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post", 'OnAfterOnRun', '', false, false)]
    local procedure OnAfterOnRun_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header"; var PstdPhysInvtOrderHdr: Record "Pstd. Phys. Invt. Order Hdr")
    var
        PhysInvtOrderPostFunct_LC: Codeunit "BET FN Phys Invt Ord Post Func";
    begin
        // [cronus-object-functions] Inventurterminverwaltung aktualisieren.
        PhysInvtOrderPostFunct_LC.CalcDifferenceValue(PhysInvtOrderHeader, PstdPhysInvtOrderHdr);

        // [cronus-object-functions] Differenzbetrag berechnen.
        PhysInvtOrderPostFunct_LC.UpdatePhysInventoryManagement(PhysInvtOrderHeader, PstdPhysInvtOrderHdr);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Phys. Invt. Order-Post", 'OnBeforeItemJnlPostLine', '', false, false)]
    local procedure OnBeforeItemJnlPostLine_FN(var ItemJournalLine: Record "Item Journal Line"; PhysInvtOrderLine: Record "Phys. Invt. Order Line")
    var
        PhysInvtOrderPostFunct_LC: Codeunit "BET FN Phys Invt Ord Post Func";
    begin
        // [cronus-object-functions] Fill additional FN fields.
        PhysInvtOrderPostFunct_LC.FillFNFieldsOnItemJnlPostLine(ItemJournalLine, PhysInvtOrderLine);
    end;
}

