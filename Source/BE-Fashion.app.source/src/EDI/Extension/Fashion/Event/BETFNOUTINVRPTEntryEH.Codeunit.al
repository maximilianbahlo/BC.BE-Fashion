codeunit 5232677 "BET FN OUT INVRPT Entry EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN C22ItemJnlPostLineEH", OnAfterFillFNFieldsInInsertPhysInvEntry, '', false, false)]
    local procedure "BET FN C22ItemJnlPostLineEH_OnAfterFillFNFieldsInInsertPhysInvEntry"(var PhysInventoryLedgerEntry: Record "Phys. Inventory Ledger Entry")
    var
        BETFNOUTINVRPTMgt: Codeunit "BET FN OUT INVRPT Mgt";
    begin
        // [edi] Create EDI Export Entry for OUT INVRPT.
        BETFNOUTINVRPTMgt.CreateOutInvrptEntryPhysInventoryFromPhysEntry(PhysInventoryLedgerEntry);
    end;

}