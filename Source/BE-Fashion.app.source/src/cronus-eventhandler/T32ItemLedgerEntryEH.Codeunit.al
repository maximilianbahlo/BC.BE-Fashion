/// <summary>
/// Codeunit contains event subscribers for table 32 "Item Ledger Entry".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407845 T_32_ItemLedgerEntry_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Item Ledger Entry", 'OnBeforeVerifyOnInventory', '', false, false)]
    local procedure OnBeforeVerifyOnInventory(var ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean)
    var
        ItemLedgerEntryFunctions_LC: Codeunit "Item Ledger Entry Functions";
    begin
        // [cronus-object-functions] Check if item variant has inventory.
        ItemLedgerEntryFunctions_LC.CheckIfItemVariantHasInventory(ItemLedgerEntry, IsHandled);
    end;
}

