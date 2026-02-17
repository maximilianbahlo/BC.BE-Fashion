/// <summary>
/// Codeunit contains event subscribers for codeunit 7301 "Whse. Jnl.-Register Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407752 "BET FN C7301WhseJnlRegLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", OnInitWhseEntryCopyFromWhseJnlLine, '', false, false)]
    local procedure OnInitWhseEntryCopyFromWhseJnlLine(var WarehouseEntry: Record "Warehouse Entry"; WarehouseJournalLine: Record "Warehouse Journal Line"; OnMovement: Boolean)
    var
        WarehouseEntryFunctions_LC: Codeunit "BET FN Warehouse Entry Funcs";
    begin
        // [cronus-object-functions] Fill FN fields on WarehouseEntry.
        WarehouseEntryFunctions_LC.FillFNFieldsOnWhseEntry(WarehouseEntry, WarehouseJournalLine);

        // [cronus-object-functions] Set Open = false if entry is closed.
        WarehouseEntryFunctions_LC.CloseEntry(WarehouseEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", OnBeforeBinContentInsert, '', false, false)]
    local procedure OnBeforeBinContentInsert(var BinContent: Record "Bin Content"; WarehouseEntry: Record "Warehouse Entry")
    var
        WarehouseEntryFunctions_LC: Codeunit "BET FN Warehouse Entry Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in InsertToBinContent().
        WarehouseEntryFunctions_LC.FillFNFieldsInInsertToBinContent(BinContent, WarehouseEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", OnBeforeUpdateBinEmpty, '', false, false)]
    local procedure OnBeforeModifyBin_FN(WarehouseEntry: Record "Warehouse Entry"; var Bin: Record Bin; var IsHandled: Boolean)
    begin
        // [cronus-object-functions] FN Bin Update per FN Postenausgleich.
        // WarehouseEntryFunctions_LC.UpdateBinIsEmpty(WarehouseEntry, Bin, IsHandled); <- this function from 2016 was nice in BC14 - but now the base app is even faster, since "BET FN Open" and "BET FN Remaining" are not in the same table anymore. So we can´t have a nice key for that. But don´t worry the base app seems quite fast.
    end;
}

