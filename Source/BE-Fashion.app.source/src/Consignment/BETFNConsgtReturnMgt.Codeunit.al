/// <summary>
/// Codeunit BET FN Consgt. Return Mgt (ID 5079335).
/// </summary>
codeunit 5079335 "BET FN Consgt. Return Mgt"
{
    Access = Public;
    SingleInstance = true;
    Permissions = tabledata "BET FN EDI Export Entry" = rid,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Event Subscription" = r,
                      tabledata "Item Ledger Entry" = rid;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TempItemLedgerEntry: Record "Item Ledger Entry" temporary;
        BETFNC22ItemJnlPostLineManEH: Codeunit "BET FN C22ItemJnlPostLineManEH";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        FromC22: Boolean;

    /// <summary>
    /// ClearBuffer.
    /// </summary>
    procedure ClearBuffer()
    var
        EventSubscription: Record "Event Subscription";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

#pragma warning disable AL0432
        if not BETFNFashionSetup."Advanced Consignment Handling" then
#pragma warning restore AL0432
            exit;

        TempItemLedgerEntry.Reset();
        TempItemLedgerEntry.DeleteAll();

        FromC22 := false;

        EventSubscription.Reset();
        EventSubscription.SetRange("Subscriber Codeunit ID", Codeunit::"BET FN C22ItemJnlPostLineManEH");
        EventSubscription.SetRange(Active, true);
        EventSubscription.SetFilter("Active Manual Instances", '<>%1', 0);

        if not EventSubscription.IsEmpty() then
            if UnbindSubscription(BETFNC22ItemJnlPostLineManEH) then;

        BindSubscription(BETFNC22ItemJnlPostLineManEH);
    end;

    /// <summary>
    /// ClearBufferWithC22Check.
    /// </summary>
    /// <param name="ItemJournalLine">Record "Item Journal Line".</param>
    procedure ClearBufferWithC22Check(ItemJournalLine: Record "Item Journal Line")
    var
        EventSubscription: Record "Event Subscription";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

#pragma warning disable AL0432
        if not BETFNFashionSetup."Advanced Consignment Handling" then
#pragma warning restore AL0432
            exit;

        EventSubscription.Reset();
        EventSubscription.SetRange("Subscriber Codeunit ID", Codeunit::"BET FN C22ItemJnlPostLineManEH");
        EventSubscription.SetRange(Active, true);
        EventSubscription.SetFilter("Active Manual Instances", '<>%1', 0);

        if not EventSubscription.IsEmpty() then
            exit;

        if (ItemJournalLine."BET FN Retail Consignment Type" <> ItemJournalLine."BET FN Retail Consignment Type"::"Consignment (Inventory)") or (ItemJournalLine."Entry Type" <> ItemJournalLine."Entry Type"::Sale) or (ItemJournalLine.Quantity >= 0) then
            exit;

        ClearBuffer();
        FromC22 := true;
    end;

    /// <summary>
    /// AddItemLedgerEntryToBuffer.
    /// </summary>
    /// <param name="ItemLedgerEntry">Record "Item Ledger Entry".</param>
    procedure AddItemLedgerEntryToBuffer(ItemLedgerEntry: Record "Item Ledger Entry")
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
#pragma warning disable AL0432
        if not BETFNFashionSetup."Advanced Consignment Handling" then
#pragma warning restore AL0432
            exit;

        if (ItemLedgerEntry."BET FN Retail Consignment Type" = ItemLedgerEntry."BET FN Retail Consignment Type"::"Consignment (Inventory)")
         and (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Sale) and (ItemLedgerEntry.Quantity > 0) then begin
            TempItemLedgerEntry.Init();
            TempItemLedgerEntry := ItemLedgerEntry;
            TempItemLedgerEntry.Insert();
        end;
    end;

    /// <summary>
    /// PostShipmentAndReceive.
    /// </summary>
    procedure PostShipmentAndReceive()
    var
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        TempBETFNEDIExportEntry: Record "BET FN EDI Export Entry" temporary;
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

#pragma warning disable AL0432
        if not BETFNFashionSetup."Advanced Consignment Handling" then
#pragma warning restore AL0432
            exit;

        UnbindSubscription(BETFNC22ItemJnlPostLineManEH);
        FromC22 := false;

        TempBETFNEDIExportEntry.Reset();
        TempBETFNEDIExportEntry.DeleteAll();

        if TempItemLedgerEntry.Find('-') then
            repeat
                BETFNEDIExportEntry.Reset();
                BETFNEDIExportEntry.SetCurrentKey("Item Ledger Entry No.");
                BETFNEDIExportEntry.SetRange("Item Ledger Entry No.", TempItemLedgerEntry."Entry No.");
                BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
                BETFNEDIExportEntry.FindFirst();

                TempBETFNEDIExportEntry.Init();
                TempBETFNEDIExportEntry := BETFNEDIExportEntry;
                TempBETFNEDIExportEntry.Insert();
            until TempItemLedgerEntry.Next() = 0;

        TempBETFNEDIExportEntry.Reset();

        if not TempBETFNEDIExportEntry.IsEmpty() then
            BETFNConsignmentMgt.CreateAndPostShipReceivePurchHeaderEx(TempBETFNEDIExportEntry, '', '', '', '', true);

        TempItemLedgerEntry.Reset();
        TempItemLedgerEntry.DeleteAll();
    end;

    /// <summary>
    /// PostShipmentAndReceiveWithC22Check.
    /// </summary>
    procedure PostShipmentAndReceiveWithC22Check()
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
#pragma warning disable AL0432
        if not BETFNFashionSetup."Advanced Consignment Handling" then
#pragma warning restore AL0432n
            exit;

        if not FromC22 then
            exit;

        PostShipmentAndReceive();
    end;
}