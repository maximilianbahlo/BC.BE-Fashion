codeunit 5079335 "BET FN Consgt. Return Mgt"
{
    SingleInstance = true;

    var
        TempItemLedgerEntry: Record "Item Ledger Entry" temporary;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNC22ItemJnlPostLineManEH: Codeunit "BET FN C22ItemJnlPostLineManEH";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";

    procedure ClearBuffer()
    var
        EventSubscription: Record "Event Subscription";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if not BETFNFashionSetup."Advanced Consignment Handling" then
            exit;

        TempItemLedgerEntry.Reset();
        TempItemLedgerEntry.DeleteAll();

        EventSubscription.Reset();
        EventSubscription.SetRange("Subscriber Codeunit ID", Codeunit::"BET FN C22ItemJnlPostLineManEH");
        EventSubscription.SetRange(Active, true);
        EventSubscription.SetFilter("Active Manual Instances", '<>%1', 0);

        if not EventSubscription.IsEmpty() then
            if UnbindSubscription(BETFNC22ItemJnlPostLineManEH) then;

        BindSubscription(BETFNC22ItemJnlPostLineManEH);
    end;

    procedure AddItemLedgerEntryToBuffer(ItemLedgerEntry: Record "Item Ledger Entry")
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if not BETFNFashionSetup."Advanced Consignment Handling" then
            exit;

        if (ItemLedgerEntry."BET FN Retail Consignment Type" = ItemLedgerEntry."BET FN Retail Consignment Type"::"Consignment (Inventory)")
         and (ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Sale) and (ItemLedgerEntry.Quantity > 0) then begin
            TempItemLedgerEntry.Init();
            TempItemLedgerEntry := ItemLedgerEntry;
            TempItemLedgerEntry.Insert();
        end;
    end;

    procedure PostShipmentAndReceive()
    var
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        TempBETFNEDIExportEntry: Record "BET FN EDI Export Entry" temporary;
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if not BETFNFashionSetup."Advanced Consignment Handling" then
            exit;

        UnbindSubscription(BETFNC22ItemJnlPostLineManEH);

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
            BETFNConsignmentMgt.CreateAndPostShipReceivePurchHeader(TempBETFNEDIExportEntry, '', '', '', '');
    end;
}