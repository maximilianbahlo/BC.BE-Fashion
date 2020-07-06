codeunit 5407798 C_22_ItemJnlPostLine_EH
{
    // BEDAV USC 01.07.14 - Übertragung Kennzeichen "Phys. Inventory" korrigiert
    // BEDAV USC 09.10.14 - BruttoLagerwert bei Umlagerung
    // BEDAV FL 15.10.14 - Is IC Sale --> Abgrenzung IC Innenumsätze
    // BEDAV SF 17.04.15 - BC
    // BEDAV FL 20.04.16 - Zugangsbuchungen nur mit Einstandspreis größer 0, außer wenn das entspr. Kennzeichen gesetzt ist
    // BEDAV CZ 26.05.16 Konsignation Retail --> VAT Bus. Posting Group + VAT Prod. Posting Group (Price) für Kalkulation mit merken
    // BEPOS LL 150629 - neue Felder 5053250..5053252, 5053254 durchbuchen
    // BEDAV USC 16.10.15- Anpassungen an neues Farbdatenmodell
    // BEDAV CZ 12.02.16 - Konsignationskennzeichen
    // BEDAV CZ 08.03.16 - EDI Export Posten für OUT SLSRPT mitschreiben
    // BEDAV CZ 11.03.16 - Konsignation Retail
    // BEDAV SF 10.03.16 - LDIFF
    // FN BEDAV TJ 08.02.17 Anp. Fkt. FillItemLedgerEntryFromItemJournalLine_FN,FillValueEntry_FN
    // beterna TSC 21.08.2017 - Anp. Fkt. EDIExportFromItemLedgerEntry_FN
    // beterna USC 01.02.2018 - OnBeforeInsertPhysInvtLedgEntry_FN
    // beterna DAN 06.04.18 - Ändern Subscription OnBeforeInsertValueEntry auf FN-Event und Zuweisung Artikelpostenfelder statt Buchblatt
    // beterna NL 24.08.2018 Erweiterung um Felder von BE-POS
    // beterna FD 05.09.18  - Reintegration In-Season (bisher über eigenen EH realisiert)
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert
    // beterna SKe 03.05.2019 - Grundlegende Renovierung und Auslagerung
    // beterna CLI 13.08.2019 - Funktionsname (alt: OnBeforeInsertItemApplnEntry), Event und Parameter angepasst


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforePostItemJnlLine', '', false, false)]
    local procedure OnBeforePostItemJnlLine_FN(var ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // FN-Prüfungen vor Buchung einer Item Journal Line.
        ItemJnlPostLineFunctions_LC.CheckBeforePostItemJnlLine_FN(ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInitItemLedgEntry', '', false, false)]
    local procedure OnAfterInitItemLedgEntry_FN(var NewItemLedgEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // FN-Felder füllen in InitItemLedgEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInitItemLedgEntry(NewItemLedgEntry, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInsertItemLedgEntry', '', false, false)]
    local procedure OnAfterInsertItemLedgEntry_FN(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        ReplenishmentLineDummy_LT: Record "Replenishment Line";
        InSeasonControllingMgt_LC: Codeunit "In-Season Controlling Mgt.";
        StockValueEntriesMgt_LC: Codeunit "Stock Value Entries Mgt.";
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
        ReplenishmentMgt_LC: Codeunit "Replenishment Mgt.";
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        AdviceMgt_LC: Codeunit "Advice Mgt.";
    begin
        // VK Lagerwertposten errichten
        StockValueEntriesMgt_LC.InsertEntriesFromItemLedgerEntry(ItemLedgerEntry);

        // EDI Export Posten errichten
        ItemJnlPostLineFunctions_LC.CreateEDIExportEntriesFromItemLedgerEntry(ItemLedgerEntry, ItemJournalLine);

        // NOS Abverkaufsposten zum Nachsortieren errichten
        ReplenishmentMgt_LC.InsertSalesQtyToReplenish(true, ItemLedgerEntry, ReplenishmentLineDummy_LT);

        // Webshop Verfügbarkeitsänderung
        WebshopMgt_LC.SetUpdateStock(ItemLedgerEntry);

        // LDIFF Lieferdifferenzen errichten
        AdviceMgt_LC.UpdateStatisticTables(ItemLedgerEntry);  // BEDAV SF 10.03.16 LDIFF

        // In-Season Artikelverfolgung
        InSeasonControllingMgt_LC.InsertInSeasonFromItemLedgerEntry(ItemLedgerEntry);  // beterna FD 05.09.18
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertTransferEntry', '', false, false)]
    local procedure OnBeforeInsertTransferEntry_FN(var NewItemLedgerEntry: Record "Item Ledger Entry"; var OldItemLedgerEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // FN-Felder füllen in InsertTransferEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertTransferEntry(NewItemLedgerEntry, OldItemLedgerEntry, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertValueEntry', '', false, false)]
    local procedure OnBeforeInsertValueEntry_FN(var ValueEntry: Record "Value Entry"; ItemJournalLine: Record "Item Journal Line"; var ItemLedgerEntry: Record "Item Ledger Entry"; var ValueEntryNo: Integer; var InventoryPostingToGL: Codeunit "Inventory Posting To G/L")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // FN-Felder füllen in InsertValueEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertValueEntry(ValueEntry, ItemJournalLine, ItemLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInsertCorrItemLedgEntry', '', false, false)]
    local procedure OnAfterInsertCorrItemLedgEntry_FN(var NewItemLedgerEntry: Record "Item Ledger Entry"; var ItemJournalLine: Record "Item Journal Line")
    var
        StockValueEntriesMgt_LC: Codeunit "Stock Value Entries Mgt.";
    begin
        //VK Lagerwertposten errichten.
        StockValueEntriesMgt_LC.InsertEntriesFromItemLedgerEntry(NewItemLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertCorrValueEntry', '', false, false)]
    local procedure OnBeforeInsertCorrValueEntry_FN(var NewValueEntry: Record "Value Entry"; OldValueEntry: Record "Value Entry"; var ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // FN-Felder füllen in InsertCorrValueEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertCorrValueEntry(NewValueEntry, OldValueEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertPhysInvtLedgEntry', '', false, false)]
    local procedure OnBeforeInsertPhysInvtLedgEntry_FN(var PhysInventoryLedgerEntry: Record "Phys. Inventory Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
        OUTINVRPTMgt_LC: Codeunit "OUT INVRPT Mgt.";
    begin
        // FN-Felder füllen in InsertPhysInventoryEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertPhysInventoryEntry(PhysInventoryLedgerEntry, ItemJournalLine);

        // EDI Export Posten für Out INVRPT erstellen.
        OUTINVRPTMgt_LC.CreateOutInvrptEntryPhysInventoryFromPhysEntry(PhysInventoryLedgerEntry);  // BEDAV CZ 22.02.16
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertCapValueEntry', '', false, false)]
    local procedure OnBeforeInsertCapValueEntry_FN(var ValueEntry: Record "Value Entry"; ItemJnlLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // beterna SKe 02.05.2019
        // FN-Felder füllen in InsertCapValueEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertCapValueEntry(ValueEntry, ItemJnlLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnApplyItemLedgEntryOnBeforeOldItemLedgEntryModify', '', false, false)]
    local procedure OnApplyItemLedgEntryOnBeforeOldItemLedgEntryModify_FN(ItemLedgerEntry: Record "Item Ledger Entry"; var OldItemLedgerEntry: Record "Item Ledger Entry")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // beterna SKe 02.05.2019
        // FN-Felder füllen in FillFNFieldsOnApplyItemLedgEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInApplyItemLedgEntry(ItemLedgerEntry, OldItemLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeInsertItemLedgEntry', '', false, false)]
    local procedure OnBeforeInsertItemLedgEntry_FN(var ItemLedgerEntry: Record "Item Ledger Entry"; ItemJournalLine: Record "Item Journal Line")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // beterna SKe 02.05.2019
        // Prüfung neg. Bestand bei Item Tracking Code.
        ItemJnlPostLineFunctions_LC.CheckIfNegativInventoryallowed(ItemLedgerEntry, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnAfterInitValueEntry', '', false, false)]
    local procedure OnAfterInitValueEntry_FN(var ValueEntry: Record "Value Entry"; ItemJournalLine: Record "Item Journal Line"; var ValueEntryNo: Integer)
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // beterna SKe 03.05.2019
        // FN-Felder füllen in InitValueEntry().
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInitValueEntry(ValueEntry, ItemJournalLine);
    end;

    local procedure OnAfterCheckItemTrackingInfo_FN(var ItemJnlLine_PT: Record "Item Journal Line"; var TrackingSpecification_PT: Record "Tracking Specification"; SNInfoRequired_P: Boolean; LotInfoRequired_P: Boolean)
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // beterna SKe 03.05.2019
        // zusätzliche FN-Prüfungen in CheckItemTrackingInfo().
        ItemJnlPostLineFunctions_LC.CheckItemTrackingInfo_FN(ItemJnlLine_PT, TrackingSpecification_PT, SNInfoRequired_P, LotInfoRequired_P);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", 'OnBeforeItemApplnEntryInsert', '', false, false)]
    local procedure OnBeforeItemApplnEntryInsert_FN(var ItemApplicationEntry: Record "Item Application Entry"; GlobalItemLedgerEntry: Record "Item Ledger Entry"; OldItemLedgerEntry: Record "Item Ledger Entry")
    var
        ItemJnlPostLineFunctions_LC: Codeunit "Item Jnl.-Post Line Functions";
    begin
        // beterna SKe 03.05.2019
        // FN-Felder füllen in ItemApplnEntry().
        // beterna CLI 13.08.2019...
        // ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertApplEntry(ItemApplnEntry,ItemLedgEntry,OldItemLedgEntry);
        ItemJnlPostLineFunctions_LC.FillFNFieldsInInsertApplEntry(ItemApplicationEntry, GlobalItemLedgerEntry, OldItemLedgerEntry);
        // ...beterna CLI 13.08.2019
    end;
}

