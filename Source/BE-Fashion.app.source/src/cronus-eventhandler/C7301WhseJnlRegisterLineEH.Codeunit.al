codeunit 5407752 C_7301_WhseJnlRegisterLine_EH
{
    // Fashion WHS
    // 
    // BEDAV YB 25.11.16 Erstellung und Verwendung von Schlüssel("Location Code","Bin Code","Item No.","Variant Code",Open) in Tabelle 7312 (Ticket ID - 756)
    // beterna MTH 13.03.18 Anp. Kennzeichen "Open"
    // beterna CLI 07.05.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD7301 ausgelagert
    // beterna CLI 07.05.19 Code-Isolierung COD7301: nicht genutzte Fkt. "UpdateToBinContent" und "SetDontCheckNegativeInventory" gelöscht
    // beterna CLI 13.09.2019 - EventFunction in Subscriber OnBeforeModifyBin_FN nach Upgrade auf BC140CU3 angepasst
    // beterna KWE 07.01.2020 - Event aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", 'OnInitWhseEntryCopyFromWhseJnlLine', '', false, false)]
    local procedure OnInitWhseEntryCopyFromWhseJnlLine(var WarehouseEntry: Record "Warehouse Entry"; WarehouseJournalLine: Record "Warehouse Journal Line"; OnMovement: Boolean)
    var
        WarehouseEntryFunctions_LC: Codeunit "Warehouse Entry Functions";
    begin
        WarehouseEntryFunctions_LC.OnInitWhseEntryCopyFromWhseJnlLine(WarehouseEntry, WarehouseJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", 'OnAfterInitWhseEntryCopyFromWhseJnlLine_FN', '', false, false)]
    local procedure OnAfterInitWhseEntryCopyFromWhseJnlLine_FN(var WarehouseEntry: Record "Warehouse Entry")
    var
        WarehouseEntryFunctions_LC: Codeunit "Warehouse Entry Functions";
    begin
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

