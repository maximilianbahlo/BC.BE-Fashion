/// <summary>
/// Codeunit contains event subscribers for codeunit 7301 "Whse. Jnl.-Register Line".
/// </summary>
codeunit 5407752 C_7301_WhseJnlRegisterLine_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", 'OnInitWhseEntryCopyFromWhseJnlLine', '', false, false)]
    local procedure OnInitWhseEntryCopyFromWhseJnlLine(var WarehouseEntry: Record "Warehouse Entry"; WarehouseJournalLine: Record "Warehouse Journal Line"; OnMovement: Boolean)
    var
        WarehouseEntryFunctions_LC: Codeunit "Warehouse Entry Functions";
    begin
        WarehouseEntryFunctions_LC.OnInitWhseEntryCopyFromWhseJnlLine(WarehouseEntry, WarehouseJournalLine);
        WarehouseEntryFunctions_LC.CloseEntry(WarehouseEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", 'OnBeforeBinContentInsert', '', false, false)]
    local procedure OnBeforeBinContentInsert(BinContent: Record "Bin Content"; WarehouseEntry: Record "Warehouse Entry")
    var
        WarehouseEntryFunctions_LC: Codeunit "Warehouse Entry Functions";
    begin
        // beterna SKe 24.07.2019
        // FN Felder füllen in InsertToBinContent()
        WarehouseEntryFunctions_LC.FillFNFieldsInInsertToBinContent(BinContent, WarehouseEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", 'OnBeforeUpdateBinEmpty', '', false, false)]
    local procedure OnBeforeModifyBin_FN(WarehouseEntry: Record "Warehouse Entry"; var Bin: Record Bin; var IsHandled: Boolean)
    var
        WarehouseEntryFunctions_LC: Codeunit "Warehouse Entry Functions";
    begin
        // beterna SKe 30.07.2019
        // FN Bin Update per FN Postenausgleich
        WarehouseEntryFunctions_LC.UpdateBinIsEmpty(WarehouseEntry, Bin, IsHandled);
    end;
}

