/// <summary>
/// Codeunit contains event subscribers for codeunit 7301 "Whse. Jnl.-Register Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407752 "BET FN C7301WhseJnlRegLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", OnInitWhseEntryCopyFromWhseJnlLine, '', false, false)]
    local procedure OnInitWhseEntryCopyFromWhseJnlLine(var WarehouseEntry: Record "Warehouse Entry"; var WarehouseJournalLine: Record "Warehouse Journal Line"; OnMovement: Boolean)
    var
        WarehouseEntryFunctions_LC: Codeunit "BET FN Warehouse Entry Funcs";
    begin
        // [cronus-object-functions] Fill FN fields on WarehouseEntry.
        WarehouseEntryFunctions_LC.FillFNFieldsOnWhseEntry(WarehouseEntry, WarehouseJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", OnBeforeBinContentInsert, '', false, false)]
    local procedure OnBeforeBinContentInsert(var BinContent: Record "Bin Content"; WarehouseEntry: Record "Warehouse Entry")
    var
        WarehouseEntryFunctions_LC: Codeunit "BET FN Warehouse Entry Funcs";
    begin
        // [cronus-object-functions] FN Felder füllen in InsertToBinContent().
        WarehouseEntryFunctions_LC.FillFNFieldsInInsertToBinContent(BinContent, WarehouseEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", OnAfterCode, '', false, false)]
    local procedure OnAfterCode(var WarehouseJournalLine: Record "Warehouse Journal Line"; var WhseEntryNo: Integer; var WarehouseRegister: Record "Warehouse Register")
    var
        WhseGoodDataMgt_LC: Codeunit "BET FN Whse Good Data Mgt";
    begin
        WhseGoodDataMgt_LC.SetInventoryDataFromRegisteredWhseJnlLine(WarehouseJournalLine);
    end;
}

