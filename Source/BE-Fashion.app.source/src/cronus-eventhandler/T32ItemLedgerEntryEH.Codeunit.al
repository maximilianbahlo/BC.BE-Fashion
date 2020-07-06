codeunit 5407845 T_32_ItemLedgerEntry_EH
{
    // BE-terna TK 20.04.2018 als Platzhalter angelegt
    // beterna KWE 20.08.2019 - "OnBeforeVerifyOnInventory" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Ledger Entry", 'OnBeforeVerifyOnInventory', '', false, false)]
    local procedure OnBeforeVerifyOnInventory(var ItemLedgerEntry: Record "Item Ledger Entry"; var IsHandled: Boolean)
    var
        ItemLedgerEntryFunctions_LC: Codeunit "Item Ledger Entry Functions";
    begin
        // beterna KWE 20.08.2019
        ItemLedgerEntryFunctions_LC.OnBeforeVerifyOnInventory_FN(ItemLedgerEntry, IsHandled);
    end;
}

