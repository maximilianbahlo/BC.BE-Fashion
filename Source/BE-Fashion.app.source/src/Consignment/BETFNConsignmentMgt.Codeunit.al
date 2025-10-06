/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
codeunit 5407705 "BET FN Consignment Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Consignment Invoice Ent" = rd,
                              tabledata "BET FN EDI Export Entry" = rimd,
                              tabledata "BET FN EDI Setup" = r,
                              tabledata "BET FN Fashion Setup" = r,
                              tabledata "BET FN Vendor Consgt Condition" = r,
                              tabledata "Event Subscription" = r,
                              tabledata "Item" = rm,
                              tabledata "Item Application Entry" = r,
                              tabledata "Item Category" = r,
                              tabledata "Item Journal Line" = r,
                              tabledata "Item Ledger Entry" = rm,
                              tabledata "Item Variant" = r,
                              tabledata "Location" = r,
                              tabledata "Phys. Invt. Order Line" = r,
                              tabledata "Posted Whse. Receipt Header" = rm,
                              tabledata "Posted Whse. Receipt Line" = rm,
                              tabledata "Posted Whse. Shipment Header" = rm,
                              tabledata "Posted Whse. Shipment Line" = rm,
                              tabledata "Purch. Cr. Memo Hdr." = rm,
                              tabledata "Purch. Cr. Memo Line" = rm,
                              tabledata "Purch. Inv. Header" = rm,
                              tabledata "Purch. Inv. Line" = rm,
                              tabledata "Purch. Rcpt. Header" = rm,
                              tabledata "Purch. Rcpt. Line" = rm,
                              tabledata "Purchase Header" = rmid,
                              tabledata "Purchase Line" = rmi,
                              tabledata "Return Receipt Header" = rm,
                              tabledata "Return Receipt Line" = rm,
                              tabledata "Return Shipment Header" = rm,
                              tabledata "Return Shipment Line" = rm,
                              tabledata "Sales Cr.Memo Header" = rm,
                              tabledata "Sales Cr.Memo Line" = rm,
                              tabledata "Sales Invoice Header" = rm,
                              tabledata "Sales Invoice Line" = rm,
                              tabledata "Sales Line" = r,
                              tabledata "Sales Shipment Header" = rm,
                              tabledata "Sales Shipment Line" = rm,
                              tabledata "Transfer Line" = r,
                              tabledata "Value Entry" = rm,
                              tabledata "Vendor" = r,
                              tabledata "Warehouse Receipt Header" = rm,
                              tabledata "Warehouse Receipt Line" = rm,
                              tabledata "Warehouse Shipment Header" = rm,
                              tabledata "Warehouse Shipment Line" = rm;


    /// <summary>
    /// ChangePostingGroupsForItemConsignment.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="CheckExistingEntries_P">Boolean.</param>
    procedure ChangePostingGroupsForItemConsignment(var Item_PT: Record Item; CheckExistingEntries_P: Boolean)
    var
        ItemCategory_LT: Record "Item Category";
        LineModify_L: Boolean;
        IsHandled_L: Boolean;
    begin
        if (Item_PT."Item Category Code" = '') then
            exit;

        if (Item_PT."Inventory Posting Group" = '') and (Item_PT."Gen. Prod. Posting Group" = '') then
            CheckExistingEntries_P := false;

        LineModify_L := false;

        ItemCategory_LT.Get(Item_PT."Item Category Code");

        case true of
            Item_PT."BET FN Retail Consignment Type" = Item_PT."BET FN Retail Consignment Type"::"Consignment (Inventory)",       //--> Konsignation
            Item_PT."BET FN Retail Consignment Type" = Item_PT."BET FN Retail Consignment Type"::"Consignment (No Inventory)":
                begin
                    ItemCategory_LT.TestField("BET FN Rtl Con Def Gen Prod PG");
                    ItemCategory_LT.TestField("BET FN Rtl Con Def Inv Prod PG");

                    if Item_PT."Gen. Prod. Posting Group" <> ItemCategory_LT."BET FN Rtl Con Def Gen Prod PG" then begin
                        Item_PT.Validate("Gen. Prod. Posting Group", ItemCategory_LT."BET FN Rtl Con Def Gen Prod PG");
                        LineModify_L := true;
                    end;

                    if Item_PT."Inventory Posting Group" <> ItemCategory_LT."BET FN Rtl Con Def Inv Prod PG" then begin
                        Item_PT.Validate("Inventory Posting Group", ItemCategory_LT."BET FN Rtl Con Def Inv Prod PG");
                        LineModify_L := true;
                    end;

                    Item_PT.Validate("Costing Method", ItemCategory_LT."BET FN Def Cost. M. Rtl. Cons.");
                end;

            Item_PT."BET FN Retail Consignment Type" = Item_PT."BET FN Retail Consignment Type"::" ":    //--> Keine Konsignation
                begin
                    OnChangePostingGroupsNoConsignment2(Item_PT, LineModify_L, IsHandled_L);
                    if not IsHandled_L then begin
                        ItemCategory_LT.TestField("BET FN Def Gen Prod Post Gr");
                        ItemCategory_LT.TestField("BET FN Def Inventory Post Gr");

                        if Item_PT."Gen. Prod. Posting Group" <> ItemCategory_LT."BET FN Def Gen Prod Post Gr" then begin
                            Item_PT.Validate("Gen. Prod. Posting Group", ItemCategory_LT."BET FN Def Gen Prod Post Gr");
                            LineModify_L := true;
                        end;

                        if Item_PT."Inventory Posting Group" <> ItemCategory_LT."BET FN Def Inventory Post Gr" then begin
                            Item_PT.Validate("Inventory Posting Group", ItemCategory_LT."BET FN Def Inventory Post Gr");
                            LineModify_L := true;
                        end;

                        Item_PT.Validate("Costing Method", ItemCategory_LT."BET FN Def Costing Method");
                    end;
                end;
        end;

        if CheckExistingEntries_P and LineModify_L then
            CheckEntriesForItemExists(Item_PT, true);
    end;

    /// <summary>
    /// CheckEntriesForItemExists.
    /// </summary>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <param name="ShowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckEntriesForItemExists(var Item_PT: Record Item; ShowError_P: Boolean): Boolean
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        PhysInventoryOrderLine_LT: Record "Phys. Invt. Order Line";
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        TransferLine_LT: Record "Transfer Line";
        ExistingEntriesErr: Label 'The following entries exist for this item: %1.', Comment = '%1';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckEntriesForItemExists(Item_PT, ShowError_P, IsHandled);
        if IsHandled then
            exit(false);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey(Type, "No.", "Variant Code");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", Item_PT."No.");
        if not PurchaseLine_LT.IsEmpty() then
            if ShowError_P then
                Error(ExistingEntriesErr, PurchaseLine_LT.TableCaption())
            else
                exit(true);

        PurchRcptLine_LT.Reset();
        PurchRcptLine_LT.SetCurrentKey(Type, "No.", "Variant Code");
        PurchRcptLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchRcptLine_LT.SetRange("No.", Item_PT."No.");
        PurchRcptLine_LT.SetRange("BET FN Complete In Invoice", false);
        if not PurchRcptLine_LT.IsEmpty() then
            if ShowError_P then
                Error(ExistingEntriesErr, PurchRcptLine_LT.TableCaption())
            else
                exit(true);

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey(Type, "No.", "Variant Code");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", Item_PT."No.");
        if not SalesLine_LT.IsEmpty() then
            if ShowError_P then
                Error(ExistingEntriesErr, SalesLine_LT.TableCaption())
            else
                exit(true);

        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetCurrentKey(Type, "No.", "Variant Code");
        SalesShipmentLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        SalesShipmentLine_LT.SetRange("No.", Item_PT."No.");
        SalesShipmentLine_LT.SetRange("BET FN Complete In Invoice", false);
        if not SalesShipmentLine_LT.IsEmpty() then
            if ShowError_P then
                Error(ExistingEntriesErr, SalesShipmentLine_LT.TableCaption())
            else
                exit(true);

        TransferLine_LT.Reset();
        TransferLine_LT.SetCurrentKey("Item No.", "Variant Code");
        TransferLine_LT.SetRange("Item No.", Item_PT."No.");
        if not TransferLine_LT.IsEmpty() then
            if ShowError_P then
                Error(ExistingEntriesErr, TransferLine_LT.TableCaption())
            else
                exit(true);

        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.SetCurrentKey("Item No.", "Variant Code");
        ItemJournalLine_LT.SetRange("Item No.", Item_PT."No.");
        if not ItemJournalLine_LT.IsEmpty() then
            if ShowError_P then
                Error(ExistingEntriesErr, ItemJournalLine_LT.TableCaption())
            else
                exit(true);

        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open, "Variant Code");
        ItemLedgerEntry_LT.SetRange("Item No.", Item_PT."No.");
        ItemLedgerEntry_LT.SetRange(Open, true);
        if not ItemLedgerEntry_LT.IsEmpty() then
            if ShowError_P then
                Error(ExistingEntriesErr, ItemLedgerEntry_LT.TableCaption())
            else
                exit(true);

        PhysInventoryOrderLine_LT.Reset();
        PhysInventoryOrderLine_LT.SetCurrentKey("Item No.", "Variant Code");
        PhysInventoryOrderLine_LT.SetRange("Item No.", Item_PT."No.");
        if not PhysInventoryOrderLine_LT.IsEmpty() then
            if ShowError_P then
                Error(ExistingEntriesErr, PhysInventoryOrderLine_LT.TableCaption())
            else
                exit(true);
        // ggf. weitere Tabellen hier erfassen...

        exit(false);
    end;

    local procedure SetConsignmentValues(ItemNo_P: Code[20]; var RetailConsignmentType_P: Enum "BET FN Retail Consignment Type"; var GenProdPostingGroup_P: Code[20]; var InventoryPostingGroup_P: Code[20])
    var
        Item_LT: Record Item;
    begin
        // eine universale Allgemeine Fkt. um den Retail Consignment Typ und ggf. abweichende Buchungsgruppen zu holen
        // Achtung: aktuell wird der REtail Consignmenttype NUR vom Artikel geholt und auch KEINE abweichenden Buchungsgruppen!!!


        Clear(RetailConsignmentType_P);
        Clear(GenProdPostingGroup_P);
        Clear(InventoryPostingGroup_P);

        if not Item_LT.Get(ItemNo_P) then
            exit;

        RetailConsignmentType_P := Item_LT."BET FN Retail Consignment Type";
        GenProdPostingGroup_P := Item_LT."Gen. Prod. Posting Group";
        InventoryPostingGroup_P := Item_LT."Inventory Posting Group";


        // hier ggf. abweichende Fkt. um den Retail Consignement Type und Buchungsgruppen zu füllen. Aktuell könnten diese nur für Artikelvariante / Lagerort geholt werden, wobei dies nach akt. Einschätzung die maximalen Ausprägungen wären
    end;

    /// <summary>
    /// SetConsignmentValuesOnPurchLine.
    /// </summary>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetConsignmentValuesOnPurchLine(var PurchaseLine_PT: Record "Purchase Line"; CurrFieldNo_P: Integer)
    var
        GenProdPostingGroup_L: Code[20];
        InventoryPostingGroup_L: Code[20];
        RetailConsignmentType_L: Enum "BET FN Retail Consignment Type";
    begin
        if PurchaseLine_PT.Type <> PurchaseLine_PT.Type::Item then
            exit;

        if PurchaseLine_PT."No." = '' then
            exit;
        // ACHTUNG: Aktuell wird alles nur vom Artikel geholt und KEINE Abweichenden Buchungsgruppen, so dass es hier Projektspezifisch ein SKIP für Aufrufe vom Lagerort / Variante gibt!!!
        if CurrFieldNo_P <> PurchaseLine_PT.FieldNo(PurchaseLine_PT."No.") then
            exit;

        SetConsignmentValues(PurchaseLine_PT."No.", RetailConsignmentType_L, GenProdPostingGroup_L, InventoryPostingGroup_L);

        if RetailConsignmentType_L <> PurchaseLine_PT."BET FN Retail Consignment Type" then
            PurchaseLine_PT.Validate(PurchaseLine_PT."BET FN Retail Consignment Type", RetailConsignmentType_L);

        if GenProdPostingGroup_L <> PurchaseLine_PT."Gen. Prod. Posting Group" then
            PurchaseLine_PT.Validate(PurchaseLine_PT."Gen. Prod. Posting Group", GenProdPostingGroup_L);

        if InventoryPostingGroup_L <> PurchaseLine_PT."Posting Group" then
            PurchaseLine_PT.Validate(PurchaseLine_PT."Posting Group", InventoryPostingGroup_L);

    end;

    /// <summary>
    /// SetConsignmentValuesOnSalesLine.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetConsignmentValuesOnSalesLine(var SalesLine_PT: Record "Sales Line"; CurrFieldNo_P: Integer)
    var
        GenProdPostingGroup_L: Code[20];
        InventoryPostingGroup_L: Code[20];
        RetailConsignmentType_L: Enum "BET FN Retail Consignment Type";
    begin
        if SalesLine_PT.Type <> SalesLine_PT.Type::Item then
            exit;

        if SalesLine_PT."No." = '' then
            exit;
        // ACHTUNG: Aktuell wird alles nur vom Artikel geholt und KEINE Abweichenden Buchungsgruppen, so dass es hier Projektspezifisch ein SKIP für Aufrufe vom Lagerort / Variante gibt!!!
        if CurrFieldNo_P <> SalesLine_PT.FieldNo(SalesLine_PT."No.") then
            exit;

        SetConsignmentValues(SalesLine_PT."No.", RetailConsignmentType_L, GenProdPostingGroup_L, InventoryPostingGroup_L);

        if RetailConsignmentType_L <> SalesLine_PT."BET FN Retail Consignment Type" then
            SalesLine_PT.Validate(SalesLine_PT."BET FN Retail Consignment Type", RetailConsignmentType_L);

        if GenProdPostingGroup_L <> SalesLine_PT."Gen. Prod. Posting Group" then
            SalesLine_PT.Validate(SalesLine_PT."Gen. Prod. Posting Group", GenProdPostingGroup_L);

        if InventoryPostingGroup_L <> SalesLine_PT."Posting Group" then
            SalesLine_PT.Validate(SalesLine_PT."Posting Group", InventoryPostingGroup_L);

    end;

    /// <summary>
    /// SetConsignmentValuesOnItemJnlLine.
    /// </summary>
    /// <param name="ItemJournalLine_PT">VAR Record "Item Journal Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetConsignmentValuesOnItemJnlLine(var ItemJournalLine_PT: Record "Item Journal Line"; CurrFieldNo_P: Integer)
    var
        Location: Record Location;
        GenProdPostingGroup_L: Code[20];
        InventoryPostingGroup_L: Code[20];
        RetailConsignmentType_L: Enum "BET FN Retail Consignment Type";
    begin
        if ItemJournalLine_PT."Item No." = '' then
            exit;
        // ACHTUNG: Aktuell wird alles nur vom Artikel geholt und KEINE Abweichenden Buchungsgruppen, so dass es hier Projektspezifisch ein SKIP für Aufrufe vom Lagerort / Variante gibt!!!
        if CurrFieldNo_P <> ItemJournalLine_PT.FieldNo(ItemJournalLine_PT."Item No.") then
            exit;

        if Location.Get(ItemJournalLine_PT."Location Code") then
            if Location."BET FN Shadow Location" then
                exit;

        SetConsignmentValues(ItemJournalLine_PT."Item No.", RetailConsignmentType_L, GenProdPostingGroup_L, InventoryPostingGroup_L);

        if RetailConsignmentType_L <> ItemJournalLine_PT."BET FN Retail Consignment Type" then
            ItemJournalLine_PT.Validate(ItemJournalLine_PT."BET FN Retail Consignment Type", RetailConsignmentType_L);

        if GenProdPostingGroup_L <> ItemJournalLine_PT."Gen. Prod. Posting Group" then
            ItemJournalLine_PT.Validate(ItemJournalLine_PT."Gen. Prod. Posting Group", GenProdPostingGroup_L);

        if InventoryPostingGroup_L <> ItemJournalLine_PT."Inventory Posting Group" then
            ItemJournalLine_PT.Validate(ItemJournalLine_PT."Inventory Posting Group", InventoryPostingGroup_L);

    end;

    /// <summary>
    /// SetConsignmentValuesOnTransferLine.
    /// </summary>
    /// <param name="TransferLine_PT">VAR Record "Transfer Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetConsignmentValuesOnTransferLine(var TransferLine_PT: Record "Transfer Line"; CurrFieldNo_P: Integer)
    var
        GenProdPostingGroup_L: Code[20];
        InventoryPostingGroup_L: Code[20];
        RetailConsignmentType_L: Enum "BET FN Retail Consignment Type";
    begin
        if TransferLine_PT."Item No." = '' then
            exit;
        // ACHTUNG: Aktuell wird alles nur vom Artikel geholt und KEINE Abweichenden Buchungsgruppen, so dass es hier Projektspezifisch ein SKIP für Aufrufe vom Lagerort / Variante gibt!!!
        // ACHTUNG: Aktuell KEINE Unterscheidung nach Lagerort aus Umlag. von und Umlag nach...
        if CurrFieldNo_P <> TransferLine_PT.FieldNo(TransferLine_PT."Item No.") then
            exit;

        SetConsignmentValues(TransferLine_PT."Item No.", RetailConsignmentType_L, GenProdPostingGroup_L, InventoryPostingGroup_L);

        if RetailConsignmentType_L <> TransferLine_PT."BET FN Retail Consignment Type" then
            TransferLine_PT.Validate(TransferLine_PT."BET FN Retail Consignment Type", RetailConsignmentType_L);

        if GenProdPostingGroup_L <> TransferLine_PT."Gen. Prod. Posting Group" then
            TransferLine_PT.Validate(TransferLine_PT."Gen. Prod. Posting Group", GenProdPostingGroup_L);

        if InventoryPostingGroup_L <> TransferLine_PT."Inventory Posting Group" then
            TransferLine_PT.Validate(TransferLine_PT."Inventory Posting Group", InventoryPostingGroup_L);

    end;

    /// <summary>
    /// SetConsignmentValuesOnPhyInventoryOrderLine.
    /// </summary>
    /// <param name="PhysInventoryOrderLine_PT">VAR Record "Phys. Invt. Order Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetConsignmentValuesOnPhyInventoryOrderLine(var PhysInventoryOrderLine_PT: Record "Phys. Invt. Order Line"; CurrFieldNo_P: Integer)
    var
        GenProdPostingGroup_L: Code[20];
        InventoryPostingGroup_L: Code[20];
        RetailConsignmentType_L: Enum "BET FN Retail Consignment Type";
        ItemWithConsignmentTypeNotAvailableErr: Label 'Item %1 with Consign type "%2" cannot be used in inventory order.', Comment = '%1 %2';
    begin
        if PhysInventoryOrderLine_PT."Item No." = '' then
            exit;
        // ACHTUNG: Aktuell wird alles nur vom Artikel geholt und KEINE Abweichenden Buchungsgruppen, so dass es hier Projektspezifisch ein SKIP für Aufrufe vom Lagerort / Variante gibt!!!
        // ACHTUNG: Aktuell KEINE Unterscheidung nach Lagerort aus Umlag. von und Umlag nach...
        if CurrFieldNo_P <> PhysInventoryOrderLine_PT.FieldNo(PhysInventoryOrderLine_PT."Item No.") then
            exit;

        SetConsignmentValues(PhysInventoryOrderLine_PT."Item No.", RetailConsignmentType_L, GenProdPostingGroup_L, InventoryPostingGroup_L);
        // Inventur für [consignment] Artikel vom Typ "Konsignation OHNE Bestand" darf nicht einen Inventurauftrag überführt werden!!!
        if RetailConsignmentType_L = RetailConsignmentType_L::"Consignment (No Inventory)" then
            Error(ItemWithConsignmentTypeNotAvailableErr, PhysInventoryOrderLine_PT."Item No.", Format(RetailConsignmentType_L));

        if RetailConsignmentType_L <> PhysInventoryOrderLine_PT."BET FN Retail Consignment Type" then
            PhysInventoryOrderLine_PT.Validate(PhysInventoryOrderLine_PT."BET FN Retail Consignment Type", RetailConsignmentType_L);

        if GenProdPostingGroup_L <> PhysInventoryOrderLine_PT."Gen. Prod. Posting Group" then
            PhysInventoryOrderLine_PT.Validate(PhysInventoryOrderLine_PT."Gen. Prod. Posting Group", GenProdPostingGroup_L);

        if InventoryPostingGroup_L <> PhysInventoryOrderLine_PT."Inventory Posting Group" then
            PhysInventoryOrderLine_PT.Validate(PhysInventoryOrderLine_PT."Inventory Posting Group", InventoryPostingGroup_L);

    end;

    /// <summary>
    /// SetConsignmentValuesOnPhyInventoryRecordingOrderLine.
    /// </summary>
    /// <param name="PhysInvtRecordingLine_PT">VAR Record "Phys. Invt. Record Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure SetConsignmentValuesOnPhyInventoryRecordingOrderLine(var PhysInvtRecordingLine_PT: Record "Phys. Invt. Record Line"; CurrFieldNo_P: Integer)
    var
        GenProdPostingGroup_L: Code[20];
        InventoryPostingGroup_L: Code[20];
        RetailConsignmentType_L: Enum "BET FN Retail Consignment Type";
        CouldNotUseItemWithConsignmentTypeErr: Label 'Item %1 with consignment type "%2" cannot be used in inventory order.', Comment = '%1 %2';
    begin
        if PhysInvtRecordingLine_PT."Item No." = '' then
            exit;
        // ACHTUNG: Aktuell wird alles nur vom Artikel geholt und KEINE Abweichenden Buchungsgruppen, so dass es hier Projektspezifisch ein SKIP für Aufrufe vom Lagerort / Variante gibt!!!
        // ACHTUNG: Aktuell KEINE Unterscheidung nach Lagerort aus Umlag. von und Umlag nach...
        if CurrFieldNo_P <> PhysInvtRecordingLine_PT.FieldNo(PhysInvtRecordingLine_PT."Item No.") then
            exit;


        SetConsignmentValues(PhysInvtRecordingLine_PT."Item No.", RetailConsignmentType_L, GenProdPostingGroup_L, InventoryPostingGroup_L);
        // Inventur für [consignment] Artikel vom Typ "Konsignation OHNE Bestand" darf nicht einen Inventurauftrag überführt werden!!!
        if RetailConsignmentType_L = RetailConsignmentType_L::"Consignment (No Inventory)" then
            Error(CouldNotUseItemWithConsignmentTypeErr, PhysInvtRecordingLine_PT."Item No.", Format(RetailConsignmentType_L));

        if RetailConsignmentType_L <> PhysInvtRecordingLine_PT."BET FN Retail Consignment Type" then
            PhysInvtRecordingLine_PT.Validate(PhysInvtRecordingLine_PT."BET FN Retail Consignment Type", RetailConsignmentType_L);

    end;

    /// <summary>
    /// ResetConsignmentInvoice_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    procedure ResetConsignmentInvoice_FN(var PurchaseHeader: Record "Purchase Header")
    var
        BETFNConsignmentInvoiceEnt: Record "BET FN Consignment Invoice Ent";
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        // Reset consignment invoice entries
        // Orig: TAB38 Purchase Header
        if not ((PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Invoice) and (PurchaseHeader."BET FN Purchase Type" = PurchaseHeader."BET FN Purchase Type"::"Consigned Goods")) then
            exit;

        BETFNConsignmentInvoiceEnt.Reset();
        BETFNConsignmentInvoiceEnt.SetRange(BETFNConsignmentInvoiceEnt."Document Type", PurchaseHeader."Document Type");
        BETFNConsignmentInvoiceEnt.SetRange(BETFNConsignmentInvoiceEnt."Document No.", PurchaseHeader."No.");

        if BETFNConsignmentInvoiceEnt.FindSet(true) then
            repeat
                ItemLedgerEntry.ReadIsolation := ItemLedgerEntry.ReadIsolation::UpdLock;
                ItemLedgerEntry.Get(BETFNConsignmentInvoiceEnt."Item Ledger Entry No.");

                if ItemLedgerEntry."BET FN Consignment Invoice Qty" <= BETFNConsignmentInvoiceEnt."Consigm. Invoice Qty." then
                    ItemLedgerEntry."BET FN Consignment Invoice Qty" := ItemLedgerEntry."BET FN Consignment Invoice Qty" - BETFNConsignmentInvoiceEnt."Consigm. Invoice Qty."
                else
                    ItemLedgerEntry."BET FN Consignment Invoice Qty" := 0;

                if (ItemLedgerEntry.Quantity + ItemLedgerEntry."BET FN Consignment Invoice Qty" <> 0) then
                    ItemLedgerEntry."BET FN Consignment Done" := false;

                ItemLedgerEntry.Modify();

                BETFNConsignmentInvoiceEnt.Delete();
            until BETFNConsignmentInvoiceEnt.Next() = 0;

    end;

    /// <summary>
    /// ResetConsigInvLine_FN.
    /// </summary>
    /// <param name="PurchaseLine_PT">Record "Purchase Line".</param>
    procedure ResetConsigInvLine_FN(PurchaseLine: Record "Purchase Line")
    var
        BETFNConsignmentInvoiceEnt: Record "BET FN Consignment Invoice Ent";
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        // Reset consignment entries
        if not ((PurchaseLine."Document Type" = PurchaseLine."Document Type"::Invoice) and (PurchaseLine."BET FN Purchase Type" = PurchaseLine."BET FN Purchase Type"::"Consigned Goods")) then
            exit;

        BETFNConsignmentInvoiceEnt.Reset();
        BETFNConsignmentInvoiceEnt.SetRange("Document Type", PurchaseLine."Document Type");
        BETFNConsignmentInvoiceEnt.SetRange("Document No.", PurchaseLine."Document No.");
        BETFNConsignmentInvoiceEnt.SetRange("Document Line No.", PurchaseLine."Line No.");

        if BETFNConsignmentInvoiceEnt.FindSet(true) then
            repeat
                ItemLedgerEntry.ReadIsolation := ItemLedgerEntry.ReadIsolation::UpdLock;
                ItemLedgerEntry.Get(BETFNConsignmentInvoiceEnt."Item Ledger Entry No.");

                if ItemLedgerEntry."BET FN Consignment Invoice Qty" <= BETFNConsignmentInvoiceEnt."Consigm. Invoice Qty." then
                    ItemLedgerEntry."BET FN Consignment Invoice Qty" :=
                      ItemLedgerEntry."BET FN Consignment Invoice Qty" - BETFNConsignmentInvoiceEnt."Consigm. Invoice Qty."
                else
                    ItemLedgerEntry."BET FN Consignment Invoice Qty" := 0;

                if (ItemLedgerEntry.Quantity + ItemLedgerEntry."BET FN Consignment Invoice Qty" <> 0) then
                    ItemLedgerEntry."BET FN Consignment Done" := false;

                ItemLedgerEntry.Modify();
                BETFNConsignmentInvoiceEnt.Delete();
            until BETFNConsignmentInvoiceEnt.Next() = 0;
    end;

    /// <summary>
    /// CheckVendorConsignmentVendor.
    /// </summary>
    /// <param name="VendorNo_P">Code[20].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckVendorConsignmentVendor(VendorNo_P: Code[20]; ThrowError_P: Boolean): Boolean
    var
        Vendor_LT: Record Vendor;
        NotAvailableErr: Label '%1 ''%2'' is not available. Identifiying fields and values: %3 = ''%4''', Comment = '%1 %2 %3 %4';
        VendorTxt: Label 'Vendor %1-%2. %3 %4 %5 %6', Comment = '%1 %2 %3 %4 %5 %6';
        ErrorText_L: Text;
    begin
        // Prüfung, ob es sich um einen Konsignationswarelieferanten handelt
        // Vendor_LT.Get(VendorNo_P);
        if not Vendor_LT.Get(VendorNo_P) then
            if ThrowError_P then
                Error(NotAvailableErr, Vendor_LT.TableCaption(), VendorNo_P, Vendor_LT.FieldCaption("No."), VendorNo_P)
            else
                exit(false);
        if not (Vendor_LT."BET FN Retail Consignment Type" in [Vendor_LT."BET FN Retail Consignment Type"::"Consignment (Inventory)", Vendor_LT."BET FN Retail Consignment Type"::"Consignment (No Inventory)"]) then begin
            if ThrowError_P then begin
                ErrorText_L := StrSubstNo(VendorTxt, Vendor_LT."No.", Vendor_LT.Name, Vendor_LT.FieldCaption("BET FN Retail Consignment Type"),
                Vendor_LT."BET FN Retail Consignment Type"::"Consignment (Inventory)", Vendor_LT."BET FN Retail Consignment Type"::"Consignment (No Inventory)",
                Vendor_LT."BET FN Retail Consignment Type");
                Error(ErrorText_L);
            end;

            exit(false);
        end;

        exit(true);
    end;

    /// <summary>
    /// CheckPostItemJnlLine.
    /// </summary>
    /// <param name="ItemJnlLine">Record "Item Journal Line".</param>
    procedure CheckPostItemJnlLine(ItemJnlLine: Record "Item Journal Line")
    var
        ConsignmentPositiveAdjErr: Label 'Positive adjustment with positive quantity can''t be posted for consignment items.';
        ConsignmentPurchaseErr: Label 'Purchase without document type and document no. can''t be posted for consignment items.';
        ConsignmentTransferErr: Label 'Transfer with positive or negative quantity can''t be posted for consignment (no inventory) items.';
    begin
        if ItemJnlLine."BET FN Retail Consignment Type" <> ItemJnlLine."BET FN Retail Consignment Type"::" " then begin
            if (ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::"Positive Adjmt.") and (ItemJnlLine.Quantity > 0) then
                Error(ConsignmentPositiveAdjErr);
            if (ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::Purchase) and ((ItemJnlLine."Document Type" = ItemJnlLine."Document Type"::" ") or (ItemJnlLine."Document No." = '')) then
                Error(ConsignmentPurchaseErr);
        end;
        if ItemJnlLine."BET FN Retail Consignment Type" = ItemJnlLine."BET FN Retail Consignment Type"::"Consignment (No Inventory)" then
            if (ItemJnlLine."Entry Type" = ItemJnlLine."Entry Type"::Transfer) and (ItemJnlLine.Quantity <> 0) then
                Error(ConsignmentTransferErr);
    end;

    /// <summary>
    /// CheckPostUndoReturnShptLn.
    /// </summary>
    /// <param name="ReturnShptLine">Record "Return Shipment Line".</param>
    procedure CheckPostUndoReturnShptLn(ReturnShptLine: Record "Return Shipment Line")
    var
        ConsignmentUndoReturnShipmentErr: Label 'Undo return shipment can''t be posted for consignment items.';
    begin
        if ReturnShptLine."BET FN Retail Consignment Type" <> ReturnShptLine."BET FN Retail Consignment Type"::" " then
            Error(ConsignmentUndoReturnShipmentErr);
    end;

    /// <summary>
    /// CheckPostUndoSalesShptLn.
    /// </summary>
    /// <param name="SalesShptLine">Record "Sales Shipment Line".</param>
    procedure CheckPostUndoSalesShptLn(SalesShptLine: Record "Sales Shipment Line")
    var
        Item: Record Item;
        ConsignmentUndoSalesShipmentErr: Label 'Undo sales shipment can''t be posted for consignment items.';
    begin
        if SalesShptLine.Type = SalesShptLine.Type::Item then begin
            Item.Get(SalesShptLine."No.");
            if Item."BET FN Retail Consignment Type" <> Item."BET FN Retail Consignment Type"::" " then
                Error(ConsignmentUndoSalesShipmentErr);
        end;
    end;

    procedure CalcPropertiesOutSlsrptEntryEx(var EDIExportEntry: Record "BET FN EDI Export Entry"; GrossSalesPriceLCY: Decimal)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        TempPurchaseLine: Record "Purchase Line" temporary;
        ItemVariant: Record "Item Variant";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
    begin
        // Berechnet div. Eigenschaften für OUT SLSRPT Entry
        ItemLedgerEntry.Get(EDIExportEntry."Item Ledger Entry No.");

        // exit if the item is not a consignment item, SLSRPTs may be exported for non-consignment items, too
        if ItemLedgerEntry."BET FN Retail Consignment Type" = ItemLedgerEntry."BET FN Retail Consignment Type"::" " then
            exit;

        BETFNConsgtCalcMgtDef.CalcVendorConsignmentCondition(EDIExportEntry."Vendor No.", EDIExportEntry."Item No.", EDIExportEntry."Posting Date", BETFNVendorConsgtCondition);

        case BETFNVendorConsgtCondition."Calc Method Fixed Price" of
            BETFNVendorConsgtCondition."Calc Method Fixed Price"::" ": // For Margin > 0
                EDIExportEntry."Exp. Direct Unit Cost" := BETFNConsgtCalcMgtDef.CalcPurchasePriceFromSalesPriceInclVAT(EDIExportEntry."Vendor No.", '', EDIExportEntry."Posting Date", EDIExportEntry."VAT Bus. Posting Gr. (Price)", EDIExportEntry."VAT Prod. Posting Group", GrossSalesPriceLCY, EDIExportEntry."Realized Gross Sales Price");

            BETFNVendorConsgtCondition."Calc Method Fixed Price"::"Purchase Price on Purchase Date":
                EDIExportEntry."Exp. Direct Unit Cost" := 0; // no calc needed

            BETFNVendorConsgtCondition."Calc Method Fixed Price"::"Purchase Price on Sales Date":
                begin
                    ItemVariant.Get(EDIExportEntry."Item No.", EDIExportEntry."Variant Code"); // has to exist
                    BETFNPurchasePrCalcFuncs.GetPurchPrice_FN(TempPurchaseLine, EDIExportEntry."Vendor No.", EDIExportEntry."Item No.", ItemVariant, '', EDIExportEntry."Posting Date", '', '');
                    EDIExportEntry."Exp. Direct Unit Cost" := TempPurchaseLine."Direct Unit Cost";
                end;
            else begin
#pragma warning disable AL0432                
                OnCalcExpDirectUnitCost(EDIExportEntry, ItemLedgerEntry, BETFNVendorConsgtCondition);
#pragma warning restore AL0432

                OnCalcExpDirectUnitCostEx(EDIExportEntry, ItemLedgerEntry, BETFNVendorConsgtCondition, GrossSalesPriceLCY);
            end;
        end;

        UpdateCostAmountExpected(EDIExportEntry);

        SetCreatePurchDiffOrder(EDIExportEntry);
    end;

    /// <summary>
    /// CalcPropertiesOutSlsrptEntry.
    /// </summary>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    [Obsolete('#32254: use CalcPropertiesOutSlsrptEntryEx instead', '25.0')]
    procedure CalcPropertiesOutSlsrptEntry(var EDIExportEntry_PT: Record "BET FN EDI Export Entry")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        TempPurchaseLine: Record "Purchase Line" temporary;
        ItemVariant: Record "Item Variant";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
    begin
        // Berechnet div. Eigenschaften für OUT SLSRPT Entry
        ItemLedgerEntry.Get(EDIExportEntry_PT."Item Ledger Entry No.");

        // exit if the item is not a consignment item, SLSRPTs may be exported for non-consignment items, too
        if ItemLedgerEntry."BET FN Retail Consignment Type" = ItemLedgerEntry."BET FN Retail Consignment Type"::" " then
            exit;

        BETFNConsgtCalcMgtDef.CalcVendorConsignmentCondition(EDIExportEntry_PT."Vendor No.", EDIExportEntry_PT."Item No.", EDIExportEntry_PT."Posting Date", BETFNVendorConsgtCondition);

        case BETFNVendorConsgtCondition."Calc Method Fixed Price" of
            BETFNVendorConsgtCondition."Calc Method Fixed Price"::" ": // For Margin > 0
                EDIExportEntry_PT."Exp. Direct Unit Cost" := BETFNConsgtCalcMgtDef.CalcPurchasePriceFromSalesPriceInclVAT(EDIExportEntry_PT."Vendor No.", '', EDIExportEntry_PT."Posting Date", EDIExportEntry_PT."VAT Bus. Posting Gr. (Price)", EDIExportEntry_PT."VAT Prod. Posting Group",
                    ItemLedgerEntry."BET FN Gross Sales Price LCY", EDIExportEntry_PT."Realized Gross Sales Price");

            BETFNVendorConsgtCondition."Calc Method Fixed Price"::"Purchase Price on Purchase Date":
                EDIExportEntry_PT."Exp. Direct Unit Cost" := 0; // no calc needed

            BETFNVendorConsgtCondition."Calc Method Fixed Price"::"Purchase Price on Sales Date":
                begin
                    ItemVariant.Get(EDIExportEntry_PT."Item No.", EDIExportEntry_PT."Variant Code"); // has to exist
                    BETFNPurchasePrCalcFuncs.GetPurchPrice_FN(TempPurchaseLine, EDIExportEntry_PT."Vendor No.", EDIExportEntry_PT."Item No.", ItemVariant, '', EDIExportEntry_PT."Posting Date", '', '');
                    EDIExportEntry_PT."Exp. Direct Unit Cost" := TempPurchaseLine."Direct Unit Cost";
                end;
            else
#pragma warning disable AL0432
                OnCalcExpDirectUnitCost(EDIExportEntry_PT, ItemLedgerEntry, BETFNVendorConsgtCondition);
#pragma warning restore AL0432
        end;

        UpdateCostAmountExpected(EDIExportEntry_PT);

        SetCreatePurchDiffOrder(EDIExportEntry_PT);
    end;

    /// <summary>
    /// SetCreatePurchDiffOrder.
    /// </summary>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    procedure SetCreatePurchDiffOrder(var EDIExportEntry_PT: Record "BET FN EDI Export Entry")
    begin
        // Kundenreklamation für Depotware

        if EDIExportEntry_PT."Purch. Diff. Order Created" then
            exit;

        if (EDIExportEntry_PT.Quantity > 0) and
           (EDIExportEntry_PT."Retail Consigment Type" in [EDIExportEntry_PT."Retail Consigment Type"::"Consignment (Inventory)"])
        then
            EDIExportEntry_PT."Create Purch. Diff. Order" := true
        else
            EDIExportEntry_PT."Create Purch. Diff. Order" := false;
    end;

    /// <summary>
    /// UpdateCostAmountExpected.
    /// </summary>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    procedure UpdateCostAmountExpected(var EDIExportEntry_PT: Record "BET FN EDI Export Entry")
    begin
        // Berechnet den erw. Einstandsbetrag

        EDIExportEntry_PT."Cost Amount (Expected)" := Round(EDIExportEntry_PT.Quantity * EDIExportEntry_PT."Exp. Direct Unit Cost");
    end;

    /// <summary>
    /// UpdateCostAmountActual.
    /// </summary>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    procedure UpdateCostAmountActual(var EDIExportEntry_PT: Record "BET FN EDI Export Entry")
    begin
        // Berechnet den tats. Einstandsbetrag

        EDIExportEntry_PT."Cost Amount (Expected)" := 0;
        EDIExportEntry_PT."Real. Direct Unit Cost" := Round(EDIExportEntry_PT."Cost Amount (Actual)" / EDIExportEntry_PT.Quantity);
    end;

    /// <summary>
    /// UpateItemsAssignedConsignment.
    /// </summary>
    /// <param name="Vendor_PT">Record Vendor.</param>
    /// <param name="AksQuestion_P">Boolean.</param>
    procedure UpateItemsAssignedConsignment(Vendor_PT: Record Vendor; AksQuestion_P: Boolean)
    var
        Item_LT: Record Item;
        ConfirmManagement: Codeunit "Confirm Management";
        ChangeRetailConsignmentTypeQst: Label 'Change Retail Consignment type for items of current Vendor. Continue?';
        QuitErr: Label 'Quit.';
    begin
        Item_LT.Reset();
        Item_LT.SetCurrentKey("Vendor No.");
        Item_LT.SetRange("Vendor No.", Vendor_PT."No.");
        if Item_LT.IsEmpty() then
            exit;

        Item_LT.SetFilter("BET FN Retail Consignment Type", '<>%1', Vendor_PT."BET FN Retail Consignment Type");
        if Item_LT.IsEmpty() then
            exit;

        if AksQuestion_P then
            if not ConfirmManagement.GetResponse(ChangeRetailConsignmentTypeQst, false) then
                Error(QuitErr);

        Item_LT.FindSet(true);
        repeat
            Item_LT.Validate("BET FN Retail Consignment Type", Vendor_PT."BET FN Retail Consignment Type");
            Item_LT.Modify();

        until Item_LT.Next() = 0;
    end;

    /// <summary>
    /// CheckPurchLineConsignementDiffPostingGroups.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="ShowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckPurchLineConsignementDiffPostingGroups(var PurchaseHeader_PT: Record "Purchase Header"; ShowError_P: Boolean): Boolean
    var
        RetailConignPurchlineCheck_LQ: Query "BET FN Rtl Consgt Purch Ln Chk";
        IsHandled: Boolean;
        Result: Boolean;
        PostingGroupsAreNotTheSameErr: Label 'Item %1 is a Consignment Item. Prod. Posting Group / Inventor Posting Group are not the same as the base datas.', Comment = '%1';
    begin
        IsHandled := false;
        Result := false;

        OnBeforeCheckPurchLineConsignementDiffPostingGroups(PurchaseHeader_PT, ShowError_P, Result, IsHandled);

        if IsHandled then
            exit(Result);

        Clear(RetailConignPurchlineCheck_LQ);
        RetailConignPurchlineCheck_LQ.SetRange(Document_Type_Filter, PurchaseHeader_PT."Document Type");
        RetailConignPurchlineCheck_LQ.SetRange(Document_No_Filter, PurchaseHeader_PT."No.");
        RetailConignPurchlineCheck_LQ.SetFilter(Retail_Consigment_Type_Filter, '%1|%2', RetailConignPurchlineCheck_LQ.Retail_Consigment_Type::"Consignment (Inventory)", RetailConignPurchlineCheck_LQ.Retail_Consigment_Type::"Consignment (No Inventory)");
        RetailConignPurchlineCheck_LQ.Open();

        while RetailConignPurchlineCheck_LQ.Read() do
            if (RetailConignPurchlineCheck_LQ.T39_Gen_Prod_Posting_Group <> RetailConignPurchlineCheck_LQ.T27_Gen_Prod_Posting_Group) or
             (RetailConignPurchlineCheck_LQ.T39_Gen_Prod_Posting_Group <> RetailConignPurchlineCheck_LQ.Retail_Con_Def_Gen_P_P_G) or
             (RetailConignPurchlineCheck_LQ.T39_Inventory_Posting_Group <> RetailConignPurchlineCheck_LQ.T27_Inventory_Posting_Group) or
             (RetailConignPurchlineCheck_LQ.T39_Inventory_Posting_Group <> RetailConignPurchlineCheck_LQ.Retail_Con_Def_Inv_Post_G)
            then
                if ShowError_P then
                    Error(PostingGroupsAreNotTheSameErr, RetailConignPurchlineCheck_LQ.Vendor_Item_No)
                else
                    exit(true);

        RetailConignPurchlineCheck_LQ.Close();

        exit(false);
    end;

    /// <summary>
    /// CheckPurchInvoiceCrMemoConsignmentLines.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure CheckPurchInvoiceCrMemoConsignmentLines(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseLine_LT: Record "Purchase Line";
        ConsignmentWithoutRelationToPostedDocumentErr: Label 'In Line %1 is a conisgnment item wihtout relation to a posted document. %2 - %3 - %4', Comment = '%1 %2 %3 %4';
    begin
        // In EK-RG / EK-GS Beleg darf es keine Zeilen mit [consignment] Artikeln geben, welche nicht über "Lieferzeilen holen" "Rücklieferzeilen holen" übernommen wurden
        if not (PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice, PurchaseHeader_PT."Document Type"::"Credit Memo"]) then
            exit;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", Type, "No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("No.", '<>%1', '');
        PurchaseLine_LT.SetRange("BET FN Retail Consignment Type", PurchaseLine_LT."BET FN Retail Consignment Type"::"Consignment (Inventory)");

        case PurchaseHeader_PT."Document Type" of
            PurchaseHeader_PT."Document Type"::Invoice:
                begin
                    PurchaseLine_LT.SetRange("Receipt No.", '');
                    PurchaseLine_LT.SetRange("Receipt Line No.", 0);

                end;
            PurchaseHeader_PT."Document Type"::"Credit Memo":
                begin
                    PurchaseLine_LT.SetRange("Return Shipment No.", '');
                    PurchaseLine_LT.SetRange("Return Shipment Line No.", 0);
                end;
        end;

        if PurchaseLine_LT.FindFirst() then
            Error(ConsignmentWithoutRelationToPostedDocumentErr, PurchaseLine_LT."Line No.", PurchaseLine_LT."Vendor Item No.", PurchaseLine_LT."BET FN Colour", PurchaseLine_LT."BET FN Size");
    end;

    /// <summary>
    /// CheckValueEntryConsignmentIsAllowed.
    /// </summary>
    /// <param name="ValueEntry">Record "Value Entry".</param>
    procedure CheckValueEntryConsignmentIsAllowed(ValueEntry: Record "Value Entry")
    var
        PostingNotAllowedErr: Label 'Posting with Type %1 for Item %2 with Consignment Type %3 is not allowed.', Comment = '%1 %2 %3';
    begin
        // Nur für Wertposten mit einem Mengen Artikelposten dazu.....
        if ValueEntry."Item Ledger Entry Quantity" = 0 then
            exit;


        // Nur für Konsignationsartikel........
        if ValueEntry."BET FN Retail Consignment Type" = ValueEntry."BET FN Retail Consignment Type"::" " then
            exit;

        // Prüfung der Buchung für Konsignationsart...
        case true of
            // Prüfung für Konsignation MIT Bestand...
            ValueEntry."BET FN Retail Consignment Type" = ValueEntry."BET FN Retail Consignment Type"::"Consignment (Inventory)":
                case true of
                    // Posten vom Typ Zugang darf es nicht geben, diese müssen über eine EK-Lieferung gebucht werden...
                    ValueEntry."Item Ledger Entry Type" = ValueEntry."Item Ledger Entry Type"::"Positive Adjmt.":
                        Error(PostingNotAllowedErr, Format(ValueEntry."Item Ledger Entry Type"), ValueEntry."Item No.", Format(ValueEntry."BET FN Retail Consignment Type"));

                // Artikelpostenart = Einkaufs & Verkauf muss erlaubt sein.
                // Für einen Verkauf als Bestandszugang aus POS (Kundenretoure) wird im Prozess anschließend eine abzuarbeitende Postentabelle geschrieben, aus welcher per Scheduler EK-Bestellungen mengenneutral ( + / - Menge) gebucht werden

                // Weitere Postenarten wie Verbrauch, Produktion,... wird nicht geprüft, da zu erwarten ist, dass es diese Postenart nicht für Retail [consignment] Artikel gibt...
                end;

            // Artikelpostenart = Einkaufs & Verkauf muss erlaubt sein.
            // Für einen Verkauf als Bestandszugang aus POS (Kundenretoure) wird im Prozess anschließend eine abzuarbeitende Postentabelle geschrieben, aus welcher per Scheduler EK-Bestellungen mengenneutral ( + / - Menge) gebucht werden

            // Prüfung für Konsignation OHNE Bestand...
            ValueEntry."BET FN Retail Consignment Type" = ValueEntry."BET FN Retail Consignment Type"::"Consignment (No Inventory)":
                case true of
                    // Es darf KEINE Umlagerungen geben, da es nicht positiven Bestand geben kann, da dieser IMMER ins MINUS verkauft wird...
                    ValueEntry."Item Ledger Entry Type" = ValueEntry."Item Ledger Entry Type"::"Positive Adjmt.":
                        Error(PostingNotAllowedErr, Format(ValueEntry."Item Ledger Entry Type"), ValueEntry."Item No.", Format(ValueEntry."BET FN Retail Consignment Type"));

                // Posten vom Typ Zugang darf es geben, da Abverkäufe und ggf. Abgänge per SLSRPT gemeldet werden und die EK-Rechnung immer inkl. Lieferung gebucht wird...

                // Artikelpostenart = Einkaufs & Verkauf muss erlaubt sein.
                // Für einen Verkauf als Bestandszugang aus POS (Kundenretoure) wird im Prozess anschließend eine abzuarbeitende Postentabelle geschrieben, aus welcher per Scheduler EK-Bestellungen mengenneutral ( + / - Menge) gebucht werden
                // Posten vom Typ Zugang darf es geben, da Abverkäufe und ggf. Abgänge per SLSRPT gemeldet werden und die EK-Rechnung immer inkl. Lieferung gebucht wird...
                // Weitere Postenarten wie Verbrauch, Produktion,... wird nicht geprüft, da zu erwarten ist, dass es diese Postenart nicht für Retail [consignment] Artikel gibt...
                // Artikelpostenart = Einkaufs & Verkauf muss erlaubt sein.
                // Für einen Verkauf als Bestandszugang aus POS (Kundenretoure) wird im Prozess anschließend eine abzuarbeitende Postentabelle geschrieben, aus welcher per Scheduler EK-Bestellungen mengenneutral ( + / - Menge) gebucht werden
                end;
        end;
    end;

    /// <summary>
    /// StartCalcSlsrptEntries.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    procedure StartCalcSlsrptEntries(var PurchaseHeader_PT: Record "Purchase Header")
    var
        TempEDIExportEntry_LTT: Record "BET FN EDI Export Entry" temporary;
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        OUTSLSRPTEntryList_LP: Page "BET FN OUT SLSRPT Entry List";
        FilterPageBuilder: FilterPageBuilder;
        PageCaptionLbl: Label 'Posting Date Filter Page';
        FilterPageCaptionLbl: Label 'Posting Date';
        FromDate: Date;
        ToDate: Date;
        FilterString: Text;
    begin
        // Startet die Berchnung der Temp. OUT SLSRPT Liste aus dem EK-Rechnungsbeleg/EK-Gutschriftsbeleg heraus
        Clear(ConsignmentMgt_LC);
        ConsignmentMgt_LC.CalcSlsrptEntries(PurchaseHeader_PT, TempEDIExportEntry_LTT);

        Clear(OUTSLSRPTEntryList_LP);
        OUTSLSRPTEntryList_LP.SetTempRecord(TempEDIExportEntry_LTT);
        OUTSLSRPTEntryList_LP.LookupMode(true);

        Clear(FilterPageBuilder);
        FilterPageBuilder.AddRecord(FilterPageCaptionLbl, TempEDIExportEntry_LTT);
        FromDate := CalcDate('<-CM>', WorkDate());
        ToDate := CalcDate('<CM>', WorkDate());
        FilterString := Format(FromDate) + '..' + Format(ToDate);
        FilterPageBuilder.AddField(FilterPageCaptionLbl, TempEDIExportEntry_LTT."Posting Date", FilterString);
        FilterPageBuilder.PageCaption := PageCaptionLbl;
        if FilterPageBuilder.RunModal() then begin
            TempEDIExportEntry_LTT.Reset();
            TempEDIExportEntry_LTT.SetView(FilterPageBuilder.GetView(FilterPageCaptionLbl));
            OUTSLSRPTEntryList_LP.SetTableView(TempEDIExportEntry_LTT);
        end;

        if OUTSLSRPTEntryList_LP.RunModal() = Action::LookupOK then begin
            OUTSLSRPTEntryList_LP.GetFocusTempRec(TempEDIExportEntry_LTT);
            ConsignmentMgt_LC.StartCallFromPurchDocuments(PurchaseHeader_PT, TempEDIExportEntry_LTT, false, false);
        end;
    end;

    /// <summary>
    /// CalcSlsrptEntries.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    procedure CalcSlsrptEntries(PurchaseHeader_PT: Record "Purchase Header"; var EDIExportEntry_PT: Record "BET FN EDI Export Entry")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateEntriesTxt: Label 'Calculate Entries: ';
        DocTypeInvalidErr: Label 'Doc. Type has to be %1 or %2. Current Value is %3.', Comment = '%1 %2 %3';
    begin
        // Berechnet OUT SLSRPT Posten

        // Bei EK-Beleg muss es sich um einen Gutschrift oder eine EK-Rechnung handeln
        if not (PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice, PurchaseHeader_PT."Document Type"::"Credit Memo"]) then
            Error(DocTypeInvalidErr, PurchaseHeader_PT."Document Type"::"Credit Memo", PurchaseHeader_PT."Document Type"::Invoice, PurchaseHeader_PT."Document Type");

        // Prüfen, ob es sich um einen Konsignationswarelieferanten handelt
        CheckVendorConsignmentVendor(PurchaseHeader_PT."Buy-from Vendor No.", true);

        EDIExportEntry_LT.Reset();
        EDIExportEntry_LT.SetCurrentKey("Vendor No.", "EDI Export Entry Type", "OUT Document Exported", Invoiced);
        EDIExportEntry_LT.SetRange("Vendor No.", PurchaseHeader_PT."Buy-from Vendor No.");
        EDIExportEntry_LT.SetRange("EDI Export Entry Type", EDIExportEntry_LT."EDI Export Entry Type"::"OUT SLSRPT");
        EDIExportEntry_LT.SetRange("OUT Document Exported", true);
        EDIExportEntry_LT.SetRange(Invoiced, false);


        if BETFNConsgtCalcMgtDef.CalcProcessEndCustomerReturns(PurchaseHeader_PT."Buy-from Vendor No.", '', PurchaseHeader_PT."Posting Date") = Enum::"BET FN Procs End Cust Rets as"::"Purchase Return Order" then  // Es sollen die Kundenrückgaben in einer EK-Gutschrift verarbeitet werden
            case PurchaseHeader_PT."Document Type" of
                PurchaseHeader_PT."Document Type"::Invoice:
                    EDIExportEntry_LT.SetFilter(Quantity, '<%1', 0);   // Verkäufe
                PurchaseHeader_PT."Document Type"::"Credit Memo":
                    EDIExportEntry_LT.SetFilter(Quantity, '>%1', 0);   // Kundenrückgaben am POS
            end;

        if EDIExportEntry_LT.FindSet() then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(EDIExportEntry_LT.Count(), CalculateEntriesTxt);
            repeat
                DialogMgt_LC.UpdateDialog(20);
                if not EDIExportEntry_PT.Get(EDIExportEntry_LT."Entry No.") and
                   CheckOutSlsrptPurchLineExists(PurchaseHeader_PT, EDIExportEntry_LT)
                then begin
                    EDIExportEntry_PT.Init();
                    EDIExportEntry_PT.TransferFields(EDIExportEntry_LT);
                    EDIExportEntry_PT.Insert();
                end;
            until EDIExportEntry_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    /// <summary>
    /// CheckOutSlsrptPurchLineExists.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckOutSlsrptPurchLineExists(PurchaseHeader_PT: Record "Purchase Header"; var EDIExportEntry_PT: Record "BET FN EDI Export Entry"): Boolean
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // Prüft, ob ein OUT SLSRPT Posten bereits in einer EK-Zeile enthalten ist
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("BET FN Source Entry No", "BET FN Source Type");
        PurchaseLine_LT.SetRange("BET FN Source Entry No", EDIExportEntry_PT."Entry No.");
        PurchaseLine_LT.SetRange("BET FN Source Type", Database::"BET FN EDI Export Entry");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        exit(PurchaseLine_LT.IsEmpty());
    end;

    /// <summary>
    /// StartCallFromPurchDocuments.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    /// <param name="ShowRequest_P">Boolean.</param>
    /// <param name="CreateRcptReturnShptLines_P">Boolean.</param>
    procedure StartCallFromPurchDocuments(PurchaseHeader_PT: Record "Purchase Header"; var EDIExportEntry_PT: Record "BET FN EDI Export Entry"; ShowRequest_P: Boolean; CreateRcptReturnShptLines_P: Boolean)
    var
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
    begin
        // Liste der OUT SLSRPT Posten wurde im NAV im Beleg EK-Rechnung/EK-Gutschrift über "OUT SLSRPT Posten holen" gestartet
        // Startet die Verarbeitung dafür
        TempPurchaseHeader_LTT.Reset();
        TempPurchaseHeader_LTT.DeleteAll();

        TempPurchaseHeader_LTT.Init();
        TempPurchaseHeader_LTT.TransferFields(PurchaseHeader_PT);
        TempPurchaseHeader_LTT.Insert();

        StartCreatePurchInvFromOutSlsrptEntry(TempPurchaseHeader_LTT, EDIExportEntry_PT, ShowRequest_P, CreateRcptReturnShptLines_P);
    end;

    /// <summary>
    /// StartCreatePurchInvFromOutSlsrptEntry.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    /// <param name="ShowRequest_P">Boolean.</param>
    /// <param name="CreateRcptReturnShptLines_P">Boolean.</param>
    procedure StartCreatePurchInvFromOutSlsrptEntry(var PurchaseHeader: Record "Purchase Header"; var BETFNEDIExportEntry: Record "BET FN EDI Export Entry"; ShowRequest_P: Boolean; CreateRcptReturnShptLines_P: Boolean)
    var
        BETFNEDIExportEntry2: Record "BET FN EDI Export Entry";
        TempBETFNEDIExportEntry: Record "BET FN EDI Export Entry" temporary;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TempPurchRcptLine: Record "Purch. Rcpt. Line" temporary;
        BETFNEDIExportEntry3: Record "BET FN EDI Export Entry";
        Vendor: Record Vendor;
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NextLineNo: Integer;
    begin
        // Start der Konsignationsabrechnung über OUT SLSRPT Posten

        // Prüfen, ob es sich um einen Konsignationswarelieferanten handelt
        CheckVendorConsignmentVendor(PurchaseHeader."Buy-from Vendor No.", true);

        // 0. Einen Lauf durchführen, s.d. alle Kundenreklamationen für diesen Lieferanten per geb. EK-Lieferung wieder reingehen (Bestandsneutral)
        Clear(BETFNConsignmentMgt);
        BETFNConsignmentMgt.CreateAndPostShipReceivePurchHeaderEx(BETFNEDIExportEntry2, '', PurchaseHeader."Buy-from Vendor No.", PurchaseHeader."Location Code", '', false);

        // 1. Komprimieren der OUT SLSRPT Posten
        CompressOutSlsrptEntries(PurchaseHeader, BETFNEDIExportEntry, TempBETFNEDIExportEntry);

        Vendor.Get(PurchaseHeader."Buy-from Vendor No.");

        // 2. aus Komprimierten Zeilen die EK-Rechnung/EK-Gutschrift erstellen
        TempBETFNEDIExportEntry.Reset();
        if TempBETFNEDIExportEntry.FindSet() then begin

            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(TempBETFNEDIExportEntry.Count(), 'Übernehme Posten: ');

            repeat

                BETFNDialogMgt.UpdateDialog(20);

                BETFNEDIExportEntry3.ReadIsolation := BETFNEDIExportEntry3.ReadIsolation::UpdLock;
                BETFNEDIExportEntry3.Get(TempBETFNEDIExportEntry."Entry No.");    // must exist
                RecalcGrossSalesPrice(BETFNEDIExportEntry3);
                TempBETFNEDIExportEntry := BETFNEDIExportEntry3; // RecalcGrossSalesPrice may change the record

                // !Achtung: Es können nur Geb. Lieferungen mit Währungscode aus dem EK-Beleg hinzugefügt werden
                // !         Geb. EK-Lieferungen mit einen anderen Währungscode werden ignoriert

                // !         Je nach Einrichtung am Kreditor mit Verarbeitungsart der Kundenrückgaben am POS als
                // !         neg. EK-Bestellungen können geb. EK-Lieferzeilen sowohl mit pos. als auch neg. Menge in die EK-Rechnung gezogen!

                // !! PurchaseHeader_PT.Reset();
                // !! PurchaseHeader_PT.SetRange("Document Type",PurchaseHeader_PT."Document Type"::Invoice);
                // !! PurchaseHeader_PT.FindFirst();
                BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

                if TempBETFNEDIExportEntry."Retail Consigment Type" = TempBETFNEDIExportEntry."Retail Consigment Type"::"Consignment (Inventory)" then
                    // Bestandsgeführter Konsignationswarelieferant
                    case PurchaseHeader."Document Type" of
                        PurchaseHeader."Document Type"::Invoice:
#pragma warning disable AL0432
                            if BETFNFashionSetup."Advanced Consignment Handling" then
#pragma warning restore AL0432
                                CreateInvoiceLinesFromSLSRPTEntryEx(PurchaseHeader, TempBETFNEDIExportEntry);

                        PurchaseHeader."Document Type"::"Credit Memo":
#pragma warning disable AL0432
                            if BETFNFashionSetup."Advanced Consignment Handling" then
#pragma warning restore AL0432
                                CreateCrMemoLinesFromSLSRPTEntryEx(PurchaseHeader, TempBETFNEDIExportEntry);
                    end
                else
                    // Nicht Bestandsgeführter Konsignationswarelieferant
                    // Erstelle EK-Rechnungszeile:
                    CreatePurchInvLine(PurchaseHeader, TempPurchRcptLine, -TempBETFNEDIExportEntry.Quantity, TempBETFNEDIExportEntry."Exp. Direct Unit Cost", NextLineNo, TempBETFNEDIExportEntry, false, false);
            until TempBETFNEDIExportEntry.Next() = 0;

            BETFNDialogMgt.CloseDialog();
        end;
    end;

    /// <summary>
    /// CompressOutSlsrptEntries.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    /// <param name="EDIExportEntry2_PT">VAR Record "BET FN EDI Export Entry".</param>
    procedure CompressOutSlsrptEntries(var PurchaseHeader_PT: Record "Purchase Header"; var EDIExportEntry_PT: Record "BET FN EDI Export Entry"; var EDIExportEntry2_PT: Record "BET FN EDI Export Entry")
    var
        TempEDIExportEntry_LTT: Record "BET FN EDI Export Entry" temporary;
    begin
        // Komprimieren der OUT SLSRPT Entries auf Artikelnr., Variante, Lagerort, Gar. EK-Preis

        TempEDIExportEntry_LTT.Reset();
        TempEDIExportEntry_LTT.DeleteAll();

        if EDIExportEntry_PT.FindSet() then
            repeat

                EDIExportEntry2_PT.Reset();
                EDIExportEntry2_PT.SetRange("Entry No.", EDIExportEntry_PT."Entry No.");

                // !Es sollen 1 zu 1 die OUT SLSRPT Posten in die EK-Rechnung gezogen werden...
                // !Dies ermöglicht einen besseren Abgleich im System

                if not EDIExportEntry2_PT.FindFirst() and
                   CheckOutSlsrptPurchLineExists(PurchaseHeader_PT, EDIExportEntry_PT)
                then begin
                    EDIExportEntry2_PT.Init();
                    EDIExportEntry2_PT.TransferFields(EDIExportEntry_PT);
                    EDIExportEntry2_PT.Insert();
                end;

            until EDIExportEntry_PT.Next() = 0;
    end;

    local procedure CreateInvoiceLinesFromSLSRPTEntryEx(PurchaseHeader: Record "Purchase Header"; EDIExportEntry: Record "BET FN EDI Export Entry")
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
        TempPurchRcptLine: Record "Purch. Rcpt. Line" temporary;
        TempReturnShipmentLine: Record "Return Shipment Line" temporary;
        BETFNConsgtInvMgtDef: Codeunit "BET FN Consgt. Inv. Mgt. Def";
        NextLineNo: Integer;
    begin
        BETFNConsgtInvMgtDef.FindPurchRcptLinesFromEDIExportEntry(PurchaseHeader, EDIExportEntry, TempPurchRcptLine, TempReturnShipmentLine);
        TempPurchRcptLine.FindSet(true);

        repeat
            PurchRcptLine.Get(TempPurchRcptLine."Document No.", TempPurchRcptLine."Line No.");
            CreatePurchInvLine(PurchaseHeader, PurchRcptLine, TempPurchRcptLine.Quantity, EDIExportEntry."Exp. Direct Unit Cost", NextLineNo, EDIExportEntry, true, false);
        until TempPurchRcptLine.Next() = 0;
    end;

    /// <summary>
    /// CreatePurchInvLine.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="PurchRcptLine_PT">VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="Quantity_P">Decimal.</param>
    /// <param name="DirectUnitCost_P">Decimal.</param>
    /// <param name="LineNo_P">VAR Integer.</param>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    /// <param name="InsertFromRcptLine_P">Boolean.</param>
    /// <param name="InsertGLAccount_P">Boolean.</param>
    procedure CreatePurchInvLine(PurchaseHeader_PT: Record "Purchase Header"; var PurchRcptLine_PT: Record "Purch. Rcpt. Line"; Quantity_P: Decimal; DirectUnitCost_P: Decimal; var LineNo_P: Integer; var EDIExportEntry_PT: Record "BET FN EDI Export Entry"; InsertFromRcptLine_P: Boolean; InsertGLAccount_P: Boolean)
    var
        PurchaseLine2_LT: Record "Purchase Line";
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // Erstellt eine EK-Rechnungszeile
        PurchaseLine2_LT.Reset();
        PurchaseLine2_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine2_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        if PurchaseLine2_LT.FindLast() then
            LineNo_P := PurchaseLine2_LT."Line No."
        else
            LineNo_P := 0;

        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchaseHeader_PT."Document Type";
        PurchaseLine_LT."Document No." := PurchaseHeader_PT."No.";

        case true of
            not InsertGLAccount_P and InsertFromRcptLine_P:                     // Bestandsgeführte Konsigntion mit Lieferzeilen
                begin

                    PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
                    PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
                    PurchRcptLine_PT.InsertInvLineFromRcptLine(PurchaseLine_LT);

                    PurchaseLine_LT.Validate(Quantity, Quantity_P);
                    if DirectUnitCost_P > 0 then
                        PurchaseLine_LT.Validate("Direct Unit Cost", DirectUnitCost_P);

                end;
            not InsertGLAccount_P and not InsertFromRcptLine_P:
                begin
                    LineNo_P := LineNo_P + 10000;
                    PurchaseLine_LT."Line No." := LineNo_P;
                    PurchaseLine_LT.Type := PurchaseLine_LT.Type::Item;
                    PurchaseLine_LT.Insert();

                    PurchaseLine_LT.Validate("No.", EDIExportEntry_PT."Item No.");
                    PurchaseLine_LT.Validate("Variant Code", EDIExportEntry_PT."Variant Code");
                    PurchaseLine_LT.Validate("Location Code", EDIExportEntry_PT."Location Code");
                    PurchaseLine_LT.Validate(Quantity, Quantity_P);

                    if DirectUnitCost_P > 0 then
                        PurchaseLine_LT.Validate("Direct Unit Cost", DirectUnitCost_P);

                end;
            else
                Error('Fehler');
        end;

        PurchaseLine_LT."BET FN Source Type" := Database::"BET FN EDI Export Entry";
        PurchaseLine_LT."BET FN Source Subtype" := 0;
        PurchaseLine_LT."BET FN Source No" := EDIExportEntry_PT."OUT Document No.";
        PurchaseLine_LT."BET FN Source Line No" := 0;
        PurchaseLine_LT."BET FN Source Entry No" := EDIExportEntry_PT."Entry No.";

        PurchaseLine_LT.Modify();
    end;

    local procedure CreateCrMemoLinesFromSLSRPTEntryEx(PurchaseHeader: Record "Purchase Header"; EDIExportEntry: Record "BET FN EDI Export Entry")
    var
        TempPurchRcptLine: Record "Purch. Rcpt. Line" temporary;
        ReturnShipmentLine: Record "Return Shipment Line";
        TempReturnShipmentLine: Record "Return Shipment Line" temporary;
        BETFNConsgtInvMgtDef: Codeunit "BET FN Consgt. Inv. Mgt. Def";
        NextLineNo: Integer;
    begin
        BETFNConsgtInvMgtDef.FindPurchRcptLinesFromEDIExportEntry(PurchaseHeader, EDIExportEntry, TempPurchRcptLine, TempReturnShipmentLine);
        TempReturnShipmentLine.FindSet(true);

        repeat
            ReturnShipmentLine.Get(TempReturnShipmentLine."Document No.", TempReturnShipmentLine."Line No.");
            CreatePurchCrMemoLine(PurchaseHeader, ReturnShipmentLine, TempReturnShipmentLine.Quantity, EDIExportEntry."Exp. Direct Unit Cost", NextLineNo, EDIExportEntry, true, false);
        until TempReturnShipmentLine.Next() = 0;
    end;

    /// <summary>
    /// CreatePurchCrMemoLine.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="ReturnShipmentLine_PT">VAR Record "Return Shipment Line".</param>
    /// <param name="Quantity_P">Decimal.</param>
    /// <param name="DirectUnitCost_P">Decimal.</param>
    /// <param name="LineNo_P">VAR Integer.</param>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    /// <param name="InsertFromRcptLine_P">Boolean.</param>
    /// <param name="InsertGLAccount_P">Boolean.</param>
    procedure CreatePurchCrMemoLine(PurchaseHeader_PT: Record "Purchase Header"; var ReturnShipmentLine_PT: Record "Return Shipment Line"; Quantity_P: Decimal; DirectUnitCost_P: Decimal; var LineNo_P: Integer; var EDIExportEntry_PT: Record "BET FN EDI Export Entry"; InsertFromRcptLine_P: Boolean; InsertGLAccount_P: Boolean)
    var
        PurchaseLine2_LT: Record "Purchase Line";
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // Erstellt eine EK-Rechnungszeile
        PurchaseLine2_LT.Reset();
        PurchaseLine2_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine2_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        if PurchaseLine2_LT.FindLast() then
            LineNo_P := PurchaseLine2_LT."Line No."
        else
            LineNo_P := 0;

        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchaseHeader_PT."Document Type";
        PurchaseLine_LT."Document No." := PurchaseHeader_PT."No.";

        case true of
            not InsertGLAccount_P and InsertFromRcptLine_P:                     // Bestandsgeführte Konsigntion mit Lieferzeilen
                begin

                    PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
                    PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
                    ReturnShipmentLine_PT.InsertInvLineFromRetShptLine(PurchaseLine_LT);

                    PurchaseLine_LT.Validate(Quantity, Quantity_P);
                    if DirectUnitCost_P > 0 then
                        PurchaseLine_LT.Validate("Direct Unit Cost", DirectUnitCost_P);

                end;
            else
                Error('Fehler');
        end;

        PurchaseLine_LT."BET FN Source Type" := Database::"BET FN EDI Export Entry";
        PurchaseLine_LT."BET FN Source Subtype" := 0;
        PurchaseLine_LT."BET FN Source No" := EDIExportEntry_PT."OUT Document No.";
        PurchaseLine_LT."BET FN Source Line No" := 0;
        PurchaseLine_LT."BET FN Source Entry No" := EDIExportEntry_PT."Entry No.";

        PurchaseLine_LT.Modify();
    end;

    /// <summary>
    /// CreateAndPostShipReceivePurchHeader.
    /// </summary>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    /// <param name="EntryNoFilter_P">Text.</param>
    /// <param name="VendorNoFilter_P">Text.</param>
    /// <param name="LocationCodeFilter_P">Text.</param>
    /// <param name="PostingDateFilter_P">Text.</param>
    [Obsolete('#33886: replaced by CreateAndPostShipReceivePurchHeaderEx', '25.5')]
    procedure CreateAndPostShipReceivePurchHeader(var EDIExportEntry_PT: Record "BET FN EDI Export Entry"; EntryNoFilter_P: Text; VendorNoFilter_P: Text; LocationCodeFilter_P: Text; PostingDateFilter_P: Text)
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        TempPurchOrdHeader_LTT: Record "Purchase Header" temporary;
        TempRetPurchOrdHeader_LTT: Record "Purchase Header" temporary;
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
    begin
        // Erstellt EK-Reklamation/EK-Bestellung

        TempRetPurchOrdHeader_LTT.Reset();
        TempRetPurchOrdHeader_LTT.DeleteAll();

        TempPurchOrdHeader_LTT.Reset();
        TempPurchOrdHeader_LTT.DeleteAll();

        EDISetup_LT.Get();

        EDIExportEntry_PT.SetCurrentKey("Vendor No.", "Location Code", "Create Purch. Diff. Order", "Posting Date");
        EDIExportEntry_PT.SetFilter("Vendor No.", VendorNoFilter_P);
        EDIExportEntry_PT.SetFilter("Location Code", LocationCodeFilter_P);
        EDIExportEntry_PT.SetRange("Create Purch. Diff. Order", true);
        EDIExportEntry_PT.SetFilter("Posting Date", PostingDateFilter_P);
        EDIExportEntry_PT.SetFilter("Entry No.", EntryNoFilter_P);
        if EDIExportEntry_PT.FindSet(true) then
            // Pro Kreditorennr., Buchungsdatum und Lagerort wird eine EK-Reklamation erstellt und alle Posten werden zur EK-Reklamation hinzugefügt ...
            // Anschließend wird die EK-Reklamation gebucht ...
            repeat
                // Für Kundenretouren werden je nach Einstellung am Kreditor EK-Reklamationen oder EK-Bestellungen angelegt.
                // 1. Erstellt den EK-Bestellkopf/EK-Reklamationskopf ...
                CreatePurchHeaderEx(TempPurchOrdHeader_LTT, EDIExportEntry_PT."Vendor No.", EDIExportEntry_PT."Location Code", EDIExportEntry_PT."Posting Date",
                                  TempPurchOrdHeader_LTT."Document Type"::Order, Database::"BET FN EDI Export Entry", '', 0);

                // 2. Prüfen, ob EK-Reklamation zu erstellen ist ...
                if BETFNConsgtCalcMgtDef.CalcProcessEndCustomerReturns(EDIExportEntry_PT."Vendor No.", '', EDIExportEntry_PT."Posting Date") = Enum::"BET FN Procs End Cust Rets as"::"Purchase Return Order" then
                    CreatePurchHeaderEx(TempPurchOrdHeader_LTT, EDIExportEntry_PT."Vendor No.", EDIExportEntry_PT."Location Code", EDIExportEntry_PT."Posting Date",
                                      TempPurchOrdHeader_LTT."Document Type"::"Return Order", Database::"BET FN EDI Export Entry", '', 0);

#pragma warning disable AL0432
                // 3. Erstellt EK-Belegzeilen
                CreatePurchLineEx(TempPurchOrdHeader_LTT, EDIExportEntry_PT, EDISetup_LT."Def. Return Reason Code");
#pragma warning restore AL0432                

            until EDIExportEntry_PT.Next() = 0;

        // 4. Buchen der EK-Bestellungen ...
        PostPurchHeader(TempPurchOrdHeader_LTT);
    end;

    /// <summary>
    /// creates and posts neg. purchase receipts/purchase return shipments for customer return EDI Export Entries
    /// </summary>
    /// <param name="BETFNEDIExportEntry">prefiltered EDI Export entries with customer returns, will be filtered additionally with "Create Purch. Diff. Order" true</param>
    /// <param name="EntryNoFilter">additional entry no filter, can be empty</param>
    /// <param name="VendorNoFilter">additional vendor filter, can be empty</param>
    /// <param name="LocationCodeFilter">additional location code filter, can be empty</param>
    /// <param name="PostingDateFilter">additional posting date filter, can be empty</param>
    /// <param name="IsDirectPosting">true if the call is out of a posting process, otherwise false</param>
    procedure CreateAndPostShipReceivePurchHeaderEx(var BETFNEDIExportEntry: Record "BET FN EDI Export Entry"; EntryNoFilter: Text; VendorNoFilter: Text; LocationCodeFilter: Text; PostingDateFilter: Text; IsDirectPosting: Boolean)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        TempPurchaseHeader: Record "Purchase Header" temporary;
        //TempRetPurchOrdHeader_LTT: Record "Purchase Header" temporary;
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
    begin
        // Erstellt EK-Reklamation/EK-Bestellung
        /*
                TempRetPurchOrdHeader_LTT.Reset();
                TempRetPurchOrdHeader_LTT.DeleteAll();
        */

        TempPurchaseHeader.Reset();
        TempPurchaseHeader.DeleteAll();

        BETFNEDISetup.Get();

        BETFNEDIExportEntry.SetCurrentKey("Vendor No.", "Location Code", "Create Purch. Diff. Order", "Posting Date");
        BETFNEDIExportEntry.SetFilter("Vendor No.", VendorNoFilter);
        BETFNEDIExportEntry.SetFilter("Location Code", LocationCodeFilter);
        BETFNEDIExportEntry.SetRange("Create Purch. Diff. Order", true);
        BETFNEDIExportEntry.SetFilter("Posting Date", PostingDateFilter);
        BETFNEDIExportEntry.SetFilter("Entry No.", EntryNoFilter);

        if BETFNEDIExportEntry.FindSet(true) then
            // Pro Kreditorennr., Buchungsdatum und Lagerort wird eine EK-Reklamation erstellt und alle Posten werden zur EK-Reklamation hinzugefügt ...
            // Anschließend wird die EK-Reklamation gebucht ...
            repeat
                // Für Kundenretouren werden je nach Einstellung am Kreditor EK-Reklamationen oder EK-Bestellungen angelegt.
                // 1. Erstellt den EK-Bestellkopf/EK-Reklamationskopf ...
                CreatePurchHeaderEx(TempPurchaseHeader, BETFNEDIExportEntry."Vendor No.", BETFNEDIExportEntry."Location Code", BETFNEDIExportEntry."Posting Date", TempPurchaseHeader."Document Type"::Order, Database::"BET FN EDI Export Entry", '', 0);

                // 2. Prüfen, ob EK-Reklamation zu erstellen ist ...
                if BETFNConsgtCalcMgtDef.CalcProcessEndCustomerReturns(BETFNEDIExportEntry."Vendor No.", '', BETFNEDIExportEntry."Posting Date") = Enum::"BET FN Procs End Cust Rets as"::"Purchase Return Order" then
                    CreatePurchHeaderEx(TempPurchaseHeader, BETFNEDIExportEntry."Vendor No.", BETFNEDIExportEntry."Location Code", BETFNEDIExportEntry."Posting Date", TempPurchaseHeader."Document Type"::"Return Order", Database::"BET FN EDI Export Entry", '', 0);

                // 3. Erstellt EK-Belegzeilen
                CreatePurchLineInternal(TempPurchaseHeader, BETFNEDIExportEntry, BETFNEDISetup."Def. Return Reason Code", IsDirectPosting);

            until BETFNEDIExportEntry.Next() = 0;

        // 4. Buchen der EK-Bestellungen ...
        PostPurchHeader(TempPurchaseHeader);
    end;

    /// <summary>
    /// CreatePurchHeader.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="VendorNo_P">Code[20].</param>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="PostingDate_P">Date.</param>
    /// <param name="DocumentType_P">Enum "Purchase Document Type".</param>
    /// <param name="SourceType_P">Integer.</param>
    /// <param name="SourceNo_P">Code[20].</param>
    /// <param name="SourceSubType_P">Integer.</param>
    /// <param name="Brand_P">Code[10].</param>
    [Obsolete('replaced by CreatePurchHeaderEx', '25.2')]
    procedure CreatePurchHeader(var PurchaseHeader_PT: Record "Purchase Header"; VendorNo_P: Code[20]; LocationCode_P: Code[10]; PostingDate_P: Date; DocumentType_P: Enum "Purchase Document Type"; SourceType_P: Integer; SourceNo_P: Code[20]; SourceSubType_P: Integer; Brand_P: Code[10])
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        PurchaseHeader_PT.Reset();
        PurchaseHeader_PT.SetCurrentKey("Buy-from Vendor No.");
        PurchaseHeader_PT.SetRange("Buy-from Vendor No.", VendorNo_P);
        PurchaseHeader_PT.SetRange("Document Type", DocumentType_P);
        PurchaseHeader_PT.SetRange("Location Code", LocationCode_P);
        PurchaseHeader_PT.SetRange("Posting Date", PostingDate_P);

        if not PurchaseHeader_PT.FindFirst() then begin

            // Erstellt den EK-Reklamationskopf/EK-Bestellkopf
            EDISetup_LT.Get();
            if EDISetup_LT."Def. Order Type Purch. Diff" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("Def. Order Type Purch. Diff"));

            PurchaseHeader_LT.Init();
            PurchaseHeader_LT."Document Type" := DocumentType_P;
            PurchaseHeader_LT."No." := '';
            PurchaseHeader_LT.Insert(true);

            PurchaseHeader_LT."BET FN Source Type" := SourceType_P;
            PurchaseHeader_LT."BET FN Source Subtype" := SourceSubType_P;
            PurchaseHeader_LT."BET FN Source No" := SourceNo_P;

            PurchaseHeader_LT.Validate("Buy-from Vendor No.", VendorNo_P);
            PurchaseHeader_LT.Validate("Location Code", LocationCode_P);
            PurchaseHeader_LT.Validate("Expected Receipt Date", PostingDate_P);
            PurchaseHeader_LT.Validate("Posting Date", PostingDate_P);

            PurchaseHeader_LT.Validate("BET FN Order Type Variable", EDISetup_LT."Def. Order Type Purch. Diff");

            PurchaseHeader_LT.Modify();

            if not PurchaseHeader_PT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.") then begin
                PurchaseHeader_PT.Init();
                PurchaseHeader_PT.TransferFields(PurchaseHeader_LT);
                PurchaseHeader_PT.Insert();
            end;
        end;
    end;

    /// <summary>
    /// Finds or create a purchase header
    /// </summary>
    /// <param name="TempPurchaseHeader">temporary table for the search</param>
    /// <param name="VendorNo">vendor number</param>
    /// <param name="LocationCode">location code</param>
    /// <param name="PostingDate">posting date</param>
    /// <param name="DocumentType">document type to find order create</param>
    /// <param name="SourceType">source type for the purchase header</param>
    /// <param name="SourceNo">source no for the purchase header</param>
    /// <param name="SourceSubType">source sub type for the purchase header</param>
    procedure CreatePurchHeaderEx(var TempPurchaseHeader: Record "Purchase Header" temporary; VendorNo: Code[20]; LocationCode: Code[10]; PostingDate: Date; DocumentType: Enum "Purchase Document Type"; SourceType: Integer; SourceNo: Code[20]; SourceSubType: Integer)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.SetCurrentKey("Buy-from Vendor No.");
        TempPurchaseHeader.SetRange("Buy-from Vendor No.", VendorNo);
        TempPurchaseHeader.SetRange("Document Type", DocumentType);
        TempPurchaseHeader.SetRange("Location Code", LocationCode);
        TempPurchaseHeader.SetRange("Posting Date", PostingDate);

        if TempPurchaseHeader.FindFirst() then
            exit;

        // Erstellt den EK-Reklamationskopf/EK-Bestellkopf
        BETFNEDISetup.Get();

        if BETFNEDISetup."Def. Order Type Purch. Diff" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("Def. Order Type Purch. Diff"));

        PurchaseHeader.Init();
        PurchaseHeader."Document Type" := DocumentType;
        PurchaseHeader."No." := '';
        PurchaseHeader.Insert(true);

        PurchaseHeader."BET FN Source Type" := SourceType;
        PurchaseHeader."BET FN Source Subtype" := SourceSubType;
        PurchaseHeader."BET FN Source No" := SourceNo;

        PurchaseHeader.Validate("Buy-from Vendor No.", VendorNo);
        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", PostingDate);
        PurchaseHeader.Validate("Posting Date", PostingDate);
        PurchaseHeader.Validate("BET FN Order Type Variable", BETFNEDISetup."Def. Order Type Purch. Diff");
        PurchaseHeader.Modify();

        TempPurchaseHeader := PurchaseHeader;
        TempPurchaseHeader.Insert();
    end;

    /// <summary>
    /// CreatePurchLine.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="NextLineNo_P">VAR Integer.</param>
    /// <param name="EDIExportEntry_PT">VAR Record "BET FN EDI Export Entry".</param>
    /// <param name="ReturnReasonCode_P">Code[10].</param>
    [Obsolete('replaced by CreatePurchLineEx', '25.2')]
    procedure CreatePurchLine(var PurchaseHeader_PT: Record "Purchase Header"; var NextLineNo_P: Integer; var EDIExportEntry_PT: Record "BET FN EDI Export Entry"; ReturnReasonCode_P: Code[10])
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        PurchaseLine_LT: Record "Purchase Line";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
    begin
        PurchaseHeader_PT.Reset();
        PurchaseHeader_PT.SetRange("Document Type", PurchaseHeader_PT."Document Type"::Order);
        PurchaseHeader_PT.SetRange("Buy-from Vendor No.", EDIExportEntry_PT."Vendor No.");
        PurchaseHeader_PT.SetRange("Location Code", EDIExportEntry_PT."Location Code");
        PurchaseHeader_PT.SetRange("Posting Date", EDIExportEntry_PT."Posting Date");
        PurchaseHeader_PT.FindFirst();

        // Erstellt die EK-Reklamationszeilen/EK-Bestellzeilen
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.ReadIsolation := PurchaseLine_LT.ReadIsolation::UpdLock;

        if PurchaseLine_LT.FindLast() then
            NextLineNo_P := PurchaseLine_LT."Line No." + 10000
        else
            NextLineNo_P := 10000;

        // 1. Zeile für Bestandszubuchung
        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchaseHeader_PT."Document Type";
        PurchaseLine_LT."Document No." := PurchaseHeader_PT."No.";
        PurchaseLine_LT."Line No." := NextLineNo_P;

        PurchaseLine_LT.Type := PurchaseLine_LT.Type::Item;
        PurchaseLine_LT.Validate("No.", EDIExportEntry_PT."Item No.");
        PurchaseLine_LT.Validate("Variant Code", EDIExportEntry_PT."Variant Code");
        PurchaseLine_LT.Validate(Quantity, Abs(EDIExportEntry_PT.Quantity));

        if EDIExportEntry_PT."Exp. Direct Unit Cost" > 0 then
            PurchaseLine_LT.Validate("Direct Unit Cost", EDIExportEntry_PT."Exp. Direct Unit Cost");
        if EDIExportEntry_PT."Realized Gross Sales Price" <> 0 then
            PurchaseLine_LT.Validate("BET FN Gross Sales Price LCY", Abs(EDIExportEntry_PT."Realized Gross Sales Price"));

        PurchaseLine_LT."BET FN Source Type" := Database::"BET FN EDI Export Entry";
        PurchaseLine_LT."BET FN Source Subtype" := 0;
        PurchaseLine_LT."BET FN Source No" := '';
        PurchaseLine_LT."BET FN Source Line No" := 0;
        PurchaseLine_LT."BET FN Source Entry No" := EDIExportEntry_PT."Entry No.";

        PurchaseLine_LT."Return Reason Code" := ReturnReasonCode_P;

        PurchaseLine_LT.Validate("Qty. to Receive", PurchaseLine_LT."Outstanding Quantity");

        OnBeforePurchaseLineInsert_CreatePurchLine(PurchaseLine_LT, PurchaseHeader_PT, EDIExportEntry_PT);

        PurchaseLine_LT.Insert();

        NextLineNo_P := NextLineNo_P + 10000;

        // 2. Zeile für Bestandsrückbuchung
        if BETFNConsgtCalcMgtDef.CalcProcessEndCustomerReturns(EDIExportEntry_PT."Vendor No.", '', EDIExportEntry_PT."Posting Date") = Enum::"BET FN Procs End Cust Rets as"::"Purchase Return Order" then begin
            // Für Kundenretouren werden je nach Einstellung am Kreditor EK-Reklamationen oder EK-Bestellungen angelegt.
            // Für Inventurdifferenzen werden immer EK-Bestellungen angelegt.

            PurchaseHeader_PT.Reset();
            PurchaseHeader_PT.SetRange("Document Type", PurchaseHeader_PT."Document Type"::"Return Order");
            PurchaseHeader_PT.SetRange("Buy-from Vendor No.", EDIExportEntry_PT."Vendor No.");
            PurchaseHeader_PT.SetRange("Location Code", EDIExportEntry_PT."Location Code");
            PurchaseHeader_PT.SetRange("Posting Date", EDIExportEntry_PT."Posting Date");
            PurchaseHeader_PT.FindFirst();

            // Erstellt die EK-Reklamationszeilen/EK-Bestellzeilen
            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
            PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
            PurchaseLine_LT.ReadIsolation := PurchaseLine_LT.ReadIsolation::UpdLock;

            if PurchaseLine_LT.FindLast() then
                NextLineNo_P := PurchaseLine_LT."Line No." + 10000
            else
                NextLineNo_P := 10000;
        end;

        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchaseHeader_PT."Document Type";
        PurchaseLine_LT."Document No." := PurchaseHeader_PT."No.";
        PurchaseLine_LT."Line No." := NextLineNo_P;

        PurchaseLine_LT.Type := PurchaseLine_LT.Type::Item;
        PurchaseLine_LT.Validate("No.", EDIExportEntry_PT."Item No.");
        PurchaseLine_LT.Validate("Variant Code", EDIExportEntry_PT."Variant Code");

        case PurchaseHeader_PT."Document Type" of
            PurchaseHeader_PT."Document Type"::Order:
                PurchaseLine_LT.Validate(Quantity, -Abs(EDIExportEntry_PT.Quantity));
            PurchaseHeader_PT."Document Type"::"Return Order":
                PurchaseLine_LT.Validate(Quantity, Abs(EDIExportEntry_PT.Quantity));
        end;


        if EDIExportEntry_PT."Exp. Direct Unit Cost" > 0 then
            PurchaseLine_LT.Validate("Direct Unit Cost", EDIExportEntry_PT."Exp. Direct Unit Cost");
        if EDIExportEntry_PT."Realized Gross Sales Price" <> 0 then
            PurchaseLine_LT.Validate("BET FN Gross Sales Price LCY", Abs(EDIExportEntry_PT."Realized Gross Sales Price"));

        PurchaseLine_LT."BET FN Source Type" := Database::"BET FN EDI Export Entry";
        PurchaseLine_LT."BET FN Source Subtype" := 0;
        PurchaseLine_LT."BET FN Source No" := '';
        PurchaseLine_LT."BET FN Source Line No" := 0;
        PurchaseLine_LT."BET FN Source Entry No" := EDIExportEntry_PT."Entry No.";

        PurchaseLine_LT."Return Reason Code" := ReturnReasonCode_P;

        if PurchaseLine_LT."Document Type" = PurchaseLine_LT."Document Type"::Order then
            PurchaseLine_LT.Validate("Qty. to Receive", PurchaseLine_LT."Outstanding Quantity")
        else
            PurchaseLine_LT.Validate("Return Qty. to Ship", PurchaseLine_LT."Outstanding Quantity");

        EDIExportEntry_PT.TestField("Item Ledger Entry No.");
        ItemLedgerEntry.Get(EDIExportEntry_PT."Item Ledger Entry No.");
        if ItemLedgerEntry."Remaining Quantity" = ItemLedgerEntry.Quantity then
            PurchaseLine_LT.Validate("Appl.-to Item Entry", ItemLedgerEntry."Entry No.");

        OnBeforePurchaseLineInsert_CreatePurchLine(PurchaseLine_LT, PurchaseHeader_PT, EDIExportEntry_PT);

        PurchaseLine_LT.Insert();
    end;

    /// <summary>
    /// create a negative and a postive purchase line for consignment adjustment
    /// </summary>
    /// <param name="TempPurchaseHeader">holds the purchase headers</param>
    /// <param name="BETFNEDIExportEntry">EDI Export Entry to adjust</param>
    /// <param name="ReturnReasonCode">return reason code</param>
    [Obsolete('#33886: procedure will be removed with no public replacement', '25.5')]
    procedure CreatePurchLineEx(var TempPurchaseHeader: Record "Purchase Header" temporary; BETFNEDIExportEntry: Record "BET FN EDI Export Entry"; ReturnReasonCode: Code[10])
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        PurchaseLine: Record "Purchase Line";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        NextLineNo: Integer;
    begin
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.SetRange("Document Type", TempPurchaseHeader."Document Type"::Order);
        TempPurchaseHeader.SetRange("Buy-from Vendor No.", BETFNEDIExportEntry."Vendor No.");
        TempPurchaseHeader.SetRange("Location Code", BETFNEDIExportEntry."Location Code");
        TempPurchaseHeader.SetRange("Posting Date", BETFNEDIExportEntry."Posting Date");
        TempPurchaseHeader.FindFirst();

        // Erstellt die EK-Reklamationszeilen/EK-Bestellzeilen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", TempPurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", TempPurchaseHeader."No.");
        PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;

        if PurchaseLine.FindLast() then
            NextLineNo := PurchaseLine."Line No." + 10000
        else
            NextLineNo := 10000;

        // 1. Zeile für Bestandszubuchung
        PurchaseLine.Init();
        PurchaseLine."Document Type" := TempPurchaseHeader."Document Type";
        PurchaseLine."Document No." := TempPurchaseHeader."No.";
        PurchaseLine."Line No." := NextLineNo;

        PurchaseLine.Type := PurchaseLine.Type::Item;
        PurchaseLine.Validate("No.", BETFNEDIExportEntry."Item No.");
        PurchaseLine.Validate("Variant Code", BETFNEDIExportEntry."Variant Code");
        PurchaseLine.Validate(Quantity, Abs(BETFNEDIExportEntry.Quantity));

        if BETFNEDIExportEntry."Exp. Direct Unit Cost" > 0 then
            PurchaseLine.Validate("Direct Unit Cost", BETFNEDIExportEntry."Exp. Direct Unit Cost");

        if BETFNEDIExportEntry."Realized Gross Sales Price" <> 0 then
            PurchaseLine.Validate("BET FN Gross Sales Price LCY", Abs(BETFNEDIExportEntry."Realized Gross Sales Price"));

        PurchaseLine."BET FN Source Type" := Database::"BET FN EDI Export Entry";
        PurchaseLine."BET FN Source Subtype" := 0;
        PurchaseLine."BET FN Source No" := '';
        PurchaseLine."BET FN Source Line No" := 0;
        PurchaseLine."BET FN Source Entry No" := BETFNEDIExportEntry."Entry No.";
        PurchaseLine."Return Reason Code" := ReturnReasonCode;
        PurchaseLine.Validate("Qty. to Receive", PurchaseLine."Outstanding Quantity");

        OnBeforePurchaseLineInsert_CreatePurchLine(PurchaseLine, TempPurchaseHeader, BETFNEDIExportEntry);

        PurchaseLine.Insert();

        NextLineNo := NextLineNo + 10000;

        // 2. Zeile für Bestandsrückbuchung
        if BETFNConsgtCalcMgtDef.CalcProcessEndCustomerReturns(BETFNEDIExportEntry."Vendor No.", '', BETFNEDIExportEntry."Posting Date") = Enum::"BET FN Procs End Cust Rets as"::"Purchase Return Order" then begin
            // Für Kundenretouren werden je nach Einstellung am Kreditor EK-Reklamationen oder EK-Bestellungen angelegt.
            // Für Inventurdifferenzen werden immer EK-Bestellungen angelegt.

            TempPurchaseHeader.Reset();
            TempPurchaseHeader.SetRange("Document Type", TempPurchaseHeader."Document Type"::"Return Order");
            TempPurchaseHeader.SetRange("Buy-from Vendor No.", BETFNEDIExportEntry."Vendor No.");
            TempPurchaseHeader.SetRange("Location Code", BETFNEDIExportEntry."Location Code");
            TempPurchaseHeader.SetRange("Posting Date", BETFNEDIExportEntry."Posting Date");
            TempPurchaseHeader.FindFirst();

            // Erstellt die EK-Reklamationszeilen/EK-Bestellzeilen
            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", TempPurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", TempPurchaseHeader."No.");
            PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;

            if PurchaseLine.FindLast() then
                NextLineNo := PurchaseLine."Line No." + 10000
            else
                NextLineNo := 10000;
        end;

        PurchaseLine.Init();
        PurchaseLine."Document Type" := TempPurchaseHeader."Document Type";
        PurchaseLine."Document No." := TempPurchaseHeader."No.";
        PurchaseLine."Line No." := NextLineNo;
        PurchaseLine.Type := PurchaseLine.Type::Item;
        PurchaseLine.Validate("No.", BETFNEDIExportEntry."Item No.");
        PurchaseLine.Validate("Variant Code", BETFNEDIExportEntry."Variant Code");

        case TempPurchaseHeader."Document Type" of
            TempPurchaseHeader."Document Type"::Order:
                PurchaseLine.Validate(Quantity, -Abs(BETFNEDIExportEntry.Quantity));

            TempPurchaseHeader."Document Type"::"Return Order":
                PurchaseLine.Validate(Quantity, Abs(BETFNEDIExportEntry.Quantity));
        end;

        if BETFNEDIExportEntry."Exp. Direct Unit Cost" > 0 then
            PurchaseLine.Validate("Direct Unit Cost", BETFNEDIExportEntry."Exp. Direct Unit Cost");

        if BETFNEDIExportEntry."Realized Gross Sales Price" <> 0 then
            PurchaseLine.Validate("BET FN Gross Sales Price LCY", Abs(BETFNEDIExportEntry."Realized Gross Sales Price"));

        PurchaseLine."BET FN Source Type" := Database::"BET FN EDI Export Entry";
        PurchaseLine."BET FN Source Subtype" := 0;
        PurchaseLine."BET FN Source No" := '';
        PurchaseLine."BET FN Source Line No" := 0;
        PurchaseLine."BET FN Source Entry No" := BETFNEDIExportEntry."Entry No.";

        PurchaseLine."Return Reason Code" := ReturnReasonCode;

        if PurchaseLine."Document Type" = PurchaseLine."Document Type"::Order then
            PurchaseLine.Validate("Qty. to Receive", PurchaseLine."Outstanding Quantity")
        else
            PurchaseLine.Validate("Return Qty. to Ship", PurchaseLine."Outstanding Quantity");

        BETFNEDIExportEntry.TestField("Item Ledger Entry No.");
        ItemLedgerEntry.Get(BETFNEDIExportEntry."Item Ledger Entry No.");   // must exist

        if ItemLedgerEntry."Remaining Quantity" = ItemLedgerEntry.Quantity then
            PurchaseLine.Validate("Appl.-to Item Entry", ItemLedgerEntry."Entry No.");

        OnBeforePurchaseLineInsert_CreatePurchLine(PurchaseLine, TempPurchaseHeader, BETFNEDIExportEntry);

        PurchaseLine.Insert();
    end;

    local procedure CreatePurchLineInternal(var TempPurchaseHeader: Record "Purchase Header" temporary; BETFNEDIExportEntry: Record "BET FN EDI Export Entry"; ReturnReasonCode: Code[10]; IsDirectPosting: Boolean)
    var
        PurchaseLine: Record "Purchase Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNConsgtCalcMgtDef: Codeunit "BET FN Consgt Calc Mgt Def";
        NextLineNo: Integer;
    begin
        TempPurchaseHeader.Reset();
        TempPurchaseHeader.SetRange("Document Type", TempPurchaseHeader."Document Type"::Order);
        TempPurchaseHeader.SetRange("Buy-from Vendor No.", BETFNEDIExportEntry."Vendor No.");
        TempPurchaseHeader.SetRange("Location Code", BETFNEDIExportEntry."Location Code");
        TempPurchaseHeader.SetRange("Posting Date", BETFNEDIExportEntry."Posting Date");
        TempPurchaseHeader.FindFirst();

        // Erstellt die EK-Reklamationszeilen/EK-Bestellzeilen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", TempPurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", TempPurchaseHeader."No.");
        PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;

        if PurchaseLine.FindLast() then
            NextLineNo := PurchaseLine."Line No." + 10000
        else
            NextLineNo := 10000;

        // 1. Zeile für Bestandszubuchung
        PurchaseLine.Init();
        PurchaseLine."Document Type" := TempPurchaseHeader."Document Type";
        PurchaseLine."Document No." := TempPurchaseHeader."No.";
        PurchaseLine."Line No." := NextLineNo;

        PurchaseLine.Type := PurchaseLine.Type::Item;
        PurchaseLine.Validate("No.", BETFNEDIExportEntry."Item No.");
        PurchaseLine.Validate("Variant Code", BETFNEDIExportEntry."Variant Code");
        PurchaseLine.Validate(Quantity, Abs(BETFNEDIExportEntry.Quantity));

        if BETFNEDIExportEntry."Exp. Direct Unit Cost" > 0 then
            PurchaseLine.Validate("Direct Unit Cost", BETFNEDIExportEntry."Exp. Direct Unit Cost");

        if BETFNEDIExportEntry."Realized Gross Sales Price" <> 0 then
            PurchaseLine.Validate("BET FN Gross Sales Price LCY", Abs(BETFNEDIExportEntry."Realized Gross Sales Price"));

        PurchaseLine."BET FN Source Type" := Database::"BET FN EDI Export Entry";
        PurchaseLine."BET FN Source Subtype" := 0;
        PurchaseLine."BET FN Source No" := '';
        PurchaseLine."BET FN Source Line No" := 0;
        PurchaseLine."BET FN Source Entry No" := BETFNEDIExportEntry."Entry No.";
        PurchaseLine."Return Reason Code" := ReturnReasonCode;
        PurchaseLine.Validate("Qty. to Receive", PurchaseLine."Outstanding Quantity");

        OnBeforePurchaseLineInsert_CreatePurchLine(PurchaseLine, TempPurchaseHeader, BETFNEDIExportEntry);

        PurchaseLine.Insert();

        NextLineNo := NextLineNo + 10000;

        // 2. Zeile für Bestandsrückbuchung
        if BETFNConsgtCalcMgtDef.CalcProcessEndCustomerReturns(BETFNEDIExportEntry."Vendor No.", '', BETFNEDIExportEntry."Posting Date") = Enum::"BET FN Procs End Cust Rets as"::"Purchase Return Order" then begin
            // Für Kundenretouren werden je nach Einstellung am Kreditor EK-Reklamationen oder EK-Bestellungen angelegt.
            // Für Inventurdifferenzen werden immer EK-Bestellungen angelegt.

            TempPurchaseHeader.Reset();
            TempPurchaseHeader.SetRange("Document Type", TempPurchaseHeader."Document Type"::"Return Order");
            TempPurchaseHeader.SetRange("Buy-from Vendor No.", BETFNEDIExportEntry."Vendor No.");
            TempPurchaseHeader.SetRange("Location Code", BETFNEDIExportEntry."Location Code");
            TempPurchaseHeader.SetRange("Posting Date", BETFNEDIExportEntry."Posting Date");
            TempPurchaseHeader.FindFirst();

            // Erstellt die EK-Reklamationszeilen/EK-Bestellzeilen
            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", TempPurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", TempPurchaseHeader."No.");
            PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;

            if PurchaseLine.FindLast() then
                NextLineNo := PurchaseLine."Line No." + 10000
            else
                NextLineNo := 10000;
        end;

        PurchaseLine.Init();
        PurchaseLine."Document Type" := TempPurchaseHeader."Document Type";
        PurchaseLine."Document No." := TempPurchaseHeader."No.";
        PurchaseLine."Line No." := NextLineNo;
        PurchaseLine.Type := PurchaseLine.Type::Item;
        PurchaseLine.Validate("No.", BETFNEDIExportEntry."Item No.");
        PurchaseLine.Validate("Variant Code", BETFNEDIExportEntry."Variant Code");

        case TempPurchaseHeader."Document Type" of
            TempPurchaseHeader."Document Type"::Order:
                PurchaseLine.Validate(Quantity, -Abs(BETFNEDIExportEntry.Quantity));

            TempPurchaseHeader."Document Type"::"Return Order":
                PurchaseLine.Validate(Quantity, Abs(BETFNEDIExportEntry.Quantity));
        end;

        if BETFNEDIExportEntry."Exp. Direct Unit Cost" > 0 then
            PurchaseLine.Validate("Direct Unit Cost", BETFNEDIExportEntry."Exp. Direct Unit Cost");

        if BETFNEDIExportEntry."Realized Gross Sales Price" <> 0 then
            PurchaseLine.Validate("BET FN Gross Sales Price LCY", Abs(BETFNEDIExportEntry."Realized Gross Sales Price"));

        PurchaseLine."BET FN Source Type" := Database::"BET FN EDI Export Entry";
        PurchaseLine."BET FN Source Subtype" := 0;
        PurchaseLine."BET FN Source No" := '';
        PurchaseLine."BET FN Source Line No" := 0;
        PurchaseLine."BET FN Source Entry No" := BETFNEDIExportEntry."Entry No.";

        PurchaseLine."Return Reason Code" := ReturnReasonCode;

        if PurchaseLine."Document Type" = PurchaseLine."Document Type"::Order then
            PurchaseLine.Validate("Qty. to Receive", PurchaseLine."Outstanding Quantity")
        else
            PurchaseLine.Validate("Return Qty. to Ship", PurchaseLine."Outstanding Quantity");

        BETFNEDIExportEntry.TestField("Item Ledger Entry No.");

        // We can only force the correct ledger entry application if we are called directly out of the posting process or if the ledger entry is still open.
        // If we are not called out of the posting process, the customer return entry might have been applied to a transfer shipment entry and in this
        // case the ledger entry application cannot be reversed.
        ItemLedgerEntry.Get(BETFNEDIExportEntry."Item Ledger Entry No.");   // must exist

        if (ItemLedgerEntry."Remaining Quantity" = ItemLedgerEntry.Quantity) or IsDirectPosting then
            PurchaseLine.Validate("Appl.-to Item Entry", BETFNEDIExportEntry."Item Ledger Entry No.");

        OnBeforePurchaseLineInsert_CreatePurchLine(PurchaseLine, TempPurchaseHeader, BETFNEDIExportEntry);

        PurchaseLine.Insert();
    end;

    /// <summary>
    /// CheckApplToItemLedgEntry.
    /// </summary>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <returns>Return variable Result of type Code[10].</returns>
    procedure CheckApplToItemLedgEntry(var PurchaseLine: Record "Purchase Line") Result: Code[10]
    var
        ApplyRec: Record "Item Application Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
        UOMMgt: Codeunit "Unit of Measure Management";
        RemainingtobeReturnedQty: Decimal;
        ReturnedQty: Decimal;
        Text001Lbl: Label 'must be positive.';
        Text002Lbl: Label 'must be negative.';
        Text003Lbl: Label '%1 units for %2 %3 have already been returned or transferred. Therefore, only %4 units can be returned.', Comment = '%1 %2 %3 %4';
        Text004Lbl: Label 'You cannot return more than the %1 units that you have received for %2 %3.', Comment = '%1 %2 %3';
    begin
        if PurchaseLine."Appl.-to Item Entry" = 0 then
            exit;

        if PurchaseLine."Receipt No." <> '' then
            exit;

        PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
        PurchaseLine.TestField(Quantity);
        if PurchaseLine.Signed(PurchaseLine.Quantity) > 0 then
            PurchaseLine.TestField("Prod. Order No.", '');
        if PurchaseLine.IsCreditDocType() then begin
            if PurchaseLine.Quantity < 0 then
                PurchaseLine.FieldError(Quantity, Text001Lbl);
        end else
            if PurchaseLine.Quantity > 0 then
                PurchaseLine.FieldError(Quantity, Text002Lbl);
        ItemLedgEntry.Get(PurchaseLine."Appl.-to Item Entry");
        ItemLedgEntry.TestField(Positive, true);
        ItemLedgEntry.CheckTrackingDoesNotExist(PurchaseLine.RecordId, PurchaseLine.FieldCaption("Appl.-to Item Entry"));

        ItemLedgEntry.TestField("Item No.", PurchaseLine."No.");
        ItemLedgEntry.TestField("Variant Code", PurchaseLine."Variant Code");

        // Track qty in both alternative and base UOM for better error checking and reporting
        if Abs(PurchaseLine."Quantity (Base)") > ItemLedgEntry.Quantity then
            Error(
              Text004Lbl,
              ItemLedgEntry.Quantity, ItemLedgEntry.FieldCaption("Document No."),
              ItemLedgEntry."Document No.");

        if PurchaseLine.IsCreditDocType() and (PurchaseLine."BET FN Retail Consignment Type" <> PurchaseLine."BET FN Retail Consignment Type"::"Consignment (Inventory)") then
            if Abs(PurchaseLine."Outstanding Qty. (Base)") > ItemLedgEntry."Remaining Quantity" then begin
                ReturnedQty := ApplyRec.Returned(ItemLedgEntry."Entry No.");
                RemainingtobeReturnedQty := ItemLedgEntry.Quantity - ReturnedQty;
                if not (PurchaseLine."Qty. per Unit of Measure" = 0) then begin
                    ReturnedQty := Round(ReturnedQty / PurchaseLine."Qty. per Unit of Measure", UOMMgt.QtyRndPrecision());
                    RemainingtobeReturnedQty := Round(RemainingtobeReturnedQty / PurchaseLine."Qty. per Unit of Measure", UOMMgt.QtyRndPrecision());
                end;

                if (((PurchaseLine."Qty. per Unit of Measure" = 0) and (RemainingtobeReturnedQty < Abs(PurchaseLine."Outstanding Qty. (Base)"))) or
                    ((PurchaseLine."Qty. per Unit of Measure" <> 0) and (RemainingtobeReturnedQty < Abs(PurchaseLine."Outstanding Quantity"))))
                then
                    Error(
                      Text003Lbl,
                      ReturnedQty, ItemLedgEntry.FieldCaption("Document No."),
                      ItemLedgEntry."Document No.", RemainingtobeReturnedQty);
            end;

        exit(ItemLedgEntry."Location Code");
    end;

    /// <summary>
    /// PostPurchHeader.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    procedure PostPurchHeader(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
    begin
        // Buchen der EK-Köpfe auf zu liefern ( Ship := True (EK-Bestellung) oder Receive := True (EK-Reklamation) )
        PurchaseHeader_PT.Reset();
        if PurchaseHeader_PT.FindSet() then
            repeat
                PurchaseHeader_LT.Get(PurchaseHeader_PT."Document Type", PurchaseHeader_PT."No.");
                PurchaseHeader_LT.SetRecFilter();

                // Freigeben der EK-Köpfe !!
                Clear(ReleasePurchaseDocument_LC);
                PurchaseHeader_LT."BET FN Send As EDI" := false;
                PurchaseHeader_LT.Modify();
                ReleasePurchaseDocument_LC.PerformManualRelease(PurchaseHeader_LT);

                case PurchaseHeader_PT."Document Type" of
                    PurchaseHeader_PT."Document Type"::Order:
                        PurchaseHeader_LT.Receive := true;
                    PurchaseHeader_PT."Document Type"::"Return Order":
                        PurchaseHeader_LT.Ship := true;
                end;

                BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader_LT);
            until PurchaseHeader_PT.Next() = 0;
    end;

    /// <summary>
    /// Check if purchase document is a consignment document and prevent manual posting
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    /// <param name="PurchaseLine">Record "Purchase Line".</param>
    procedure PreventPostingConsignmentDocuments(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line")
    var
        NoCorresOUTSLSRPTErr: Label 'For line no. %1 no corresponding OUT SLSRPT entry or Consignment cleanup entry could be found. Posting is therefore not possible.', Comment = '%1 Line No.';
    begin
        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit;

        if (PurchaseLine."BET FN Retail Consignment Type" = PurchaseLine."BET FN Retail Consignment Type"::" ") then
            exit;

        if (PurchaseLine."BET FN Source Type" = Database::"BET FN EDI Export Entry") and (PurchaseLine."BET FN Source Entry No" <> 0) then
            exit;

        if (PurchaseLine."BET FN Source Type" = Database::"BET FN Cons. Cleanup Entry") and (PurchaseLine."BET FN Source Entry No" <> 0) then
            exit;

        Error(NoCorresOUTSLSRPTErr, PurchaseLine."Line No.")
    end;

    /// <summary>
    /// SetProcessedOnEDIExportEntry.
    /// </summary>
    /// <param name="PurchRcptLine_PT">Record "Purch. Rcpt. Line".</param>
    procedure SetProcessedOnEDIExportEntry(PurchRcptLine_PT: Record "Purch. Rcpt. Line")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
    begin
        // EDI Export Posten als verarbeitet markieren bei Buchung der EK-Lieferung
        if (PurchRcptLine_PT."BET FN Source Type" = Database::"BET FN EDI Export Entry") then begin
            EDIExportEntry_LT.ReadIsolation := EDIExportEntry_LT.ReadIsolation::UpdLock;

            if EDIExportEntry_LT.Get(PurchRcptLine_PT."BET FN Source Entry No") then
                if EDIExportEntry_LT."Create Purch. Diff. Order" then begin
                    EDIExportEntry_LT."Create Purch. Diff. Order" := false;
                    EDIExportEntry_LT."Purch. Diff. Order Created" := true;
                    EDIExportEntry_LT.Modify();
                end;
        end;
    end;

    /// <summary>
    /// CheckConsignmentApplication.
    /// </summary>
    /// <param name="ItemLedgerEntry">Record "Item Ledger Entry".</param>
    procedure CheckConsignmentApplication(ItemLedgerEntry: Record "Item Ledger Entry")
    var
        EventSubscription: Record "Event Subscription";
        ConsignmentApplicationNotInPlaceErr: Label 'This way of posting customer returns is not supported by BE-terna Fashion.';
    begin
        // nur Kundenrückgaben Konsi
        if (ItemLedgerEntry."BET FN Retail Consignment Type" <> ItemLedgerEntry."BET FN Retail Consignment Type"::"Consignment (Inventory)") or (ItemLedgerEntry."Entry Type" <> ItemLedgerEntry."Entry Type"::Sale) or (ItemLedgerEntry.Quantity <= 0) then
            exit;

        EventSubscription.Reset();
        EventSubscription.SetRange("Subscriber Codeunit ID", Codeunit::"BET FN C22ItemJnlPostLineManEH");
        EventSubscription.SetRange(Active, true);
        EventSubscription.SetFilter("Active Manual Instances", '<>%1', 0);

        if EventSubscription.IsEmpty() then
            Error(ConsignmentApplicationNotInPlaceErr);
    end;

    /// <summary>
    /// PurchDiffOrderEntryNoOnBETFNEDIExportEntry.
    /// </summary>
    /// <param name="ItemLedgerEntry">Record "Item Ledger Entry".</param>
    /// <param name="ItemLedgerDocumentType">Enum "Item Ledger Document Type".</param>
    /// <param name="DocumentNo">Code[20].</param>
    /// <param name="LineNo">Integer.</param>
    /// <param name="Quantity">Decimal.</param>
    procedure PurchDiffOrderEntryNoOnBETFNEDIExportEntry(ItemLedgerEntry: Record "Item Ledger Entry"; ItemLedgerDocumentType: Enum "Item Ledger Document Type"; DocumentNo: Code[20]; LineNo: Integer; Quantity: Decimal)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
#pragma warning disable AL0432
        if not BETFNFashionSetup."Advanced Consignment Handling" then
#pragma warning restore AL0432
            exit;

        if Quantity = 0 then
            exit;

        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetCurrentKey("Document No.", "Document Type", "Document Line No.");

        case ItemLedgerDocumentType of
            ItemLedgerDocumentType::"Purchase Receipt":
                ItemLedgerEntry.SetRange("Document Type", ItemLedgerEntry."Document Type"::"Purchase Receipt");
            ItemLedgerDocumentType::"Purchase Return Shipment":
                ItemLedgerEntry.SetRange("Document Type", ItemLedgerEntry."Document Type"::"Purchase Return Shipment");
        end;

        ItemLedgerEntry.SetRange("Document No.", DocumentNo);
        ItemLedgerEntry.SetRange("Document Line No.", LineNo);
        ItemLedgerEntry.FindFirst();

        PurchDiffOrderEntryNoOnBETFNEDIExportEntry(ItemLedgerEntry);
    end;

    /// <summary>
    /// PurchDiffOrderEntryNoOnBETFNEDIExportEntry.
    /// </summary>
    /// <param name="ItemLedgerEntry">Record "Item Ledger Entry".</param>
    procedure PurchDiffOrderEntryNoOnBETFNEDIExportEntry(ItemLedgerEntry: Record "Item Ledger Entry")
    var
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseLine: Record "Purchase Line";
        ReturnShipmentLine: Record "Return Shipment Line";
    begin
        if ItemLedgerEntry.Positive and (ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Receipt") then begin
            PurchRcptLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");
            if (PurchRcptLine."Order No." <> '') and (PurchRcptLine."Order Line No." <> 0) then begin
                PurchaseLine.Get(PurchaseLine."Document Type"::Order, PurchRcptLine."Order No.", PurchRcptLine."Order Line No.");
                if PurchaseLine."BET FN Source Type" = Database::"BET FN EDI Export Entry" then begin
                    BETFNEDIExportEntry.Get(PurchaseLine."BET FN Source Entry No");
                    BETFNEDIExportEntry."Purch. Diff. Ord pos. Entry No" := ItemLedgerEntry."Entry No.";
                    BETFNEDIExportEntry.Modify();
                end;
            end;
        end else
            if not ItemLedgerEntry.Positive and (ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Receipt") then begin
                PurchRcptLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");
                if (PurchRcptLine."Order No." <> '') and (PurchRcptLine."Order Line No." <> 0) then begin
                    PurchaseLine.Get(PurchaseLine."Document Type"::Order, PurchRcptLine."Order No.", PurchRcptLine."Order Line No.");
                    if PurchaseLine."BET FN Source Type" = Database::"BET FN EDI Export Entry" then begin
                        BETFNEDIExportEntry.Get(PurchaseLine."BET FN Source Entry No");
                        BETFNEDIExportEntry."Purch. Diff. Ord neg. Entry No" := ItemLedgerEntry."Entry No.";
                        BETFNEDIExportEntry.Modify();
                    end;
                end;
            end else
                if not ItemLedgerEntry.Positive and (ItemLedgerEntry."Document Type" = ItemLedgerEntry."Document Type"::"Purchase Return Shipment") then begin
                    ReturnShipmentLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");
                    if (ReturnShipmentLine."Return Order No." <> '') and (ReturnShipmentLine."Return Order Line No." <> 0) then begin
                        PurchaseLine.Get(PurchaseLine."Document Type"::"Return Order", ReturnShipmentLine."Return Order No.", ReturnShipmentLine."Return Order Line No.");
                        if PurchaseLine."BET FN Source Type" = Database::"BET FN EDI Export Entry" then begin
                            BETFNEDIExportEntry.Get(PurchaseLine."BET FN Source Entry No");
                            BETFNEDIExportEntry."Purch. Diff. Ord neg. Entry No" := ItemLedgerEntry."Entry No.";
                            BETFNEDIExportEntry.Modify();
                        end;
                    end;
                end;
    end;

    /// <summary>
    /// CreateTempPurchLine.
    /// </summary>
    /// <param name="PhysInvtOrderLine">Record "Phys. Invt. Order Line".</param>
    /// <param name="TempPurchaseLine">Temporary VAR Record "Purchase Line".</param>
    procedure CreateTempPurchLine(PhysInvtOrderLine: Record "Phys. Invt. Order Line"; var TempPurchaseLine: Record "Purchase Line" temporary)
    var
        Item: Record Item;
        LineNo: Integer;
    begin
        // Erstellt eine Temp. EK-Bestellzeile für eine positive Inventurdifferenz von Konsignationsartikeln
        Item.Get(PhysInvtOrderLine."Item No."); // must exist

        TempPurchaseLine.Reset();

        if TempPurchaseLine.FindLast() then
            LineNo := TempPurchaseLine."Line No." + 100
        else
            LineNo := 100;

        Clear(TempPurchaseLine);
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Document No." := '';
        TempPurchaseLine."Line No." := LineNo;
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;

        TempPurchaseLine."BET FN Source Type" := Database::"Phys. Invt. Order Line";
        TempPurchaseLine."BET FN Source Subtype" := 0;
        TempPurchaseLine."BET FN Source No" := PhysInvtOrderLine."Document No.";
        TempPurchaseLine."BET FN Source Line No" := PhysInvtOrderLine."Line No.";

        TempPurchaseLine."No." := PhysInvtOrderLine."Item No.";
        TempPurchaseLine."Variant Code" := PhysInvtOrderLine."Variant Code";
        TempPurchaseLine."Buy-from Vendor No." := Item."Vendor No.";
        TempPurchaseLine."BET FN Brand" := Item."BET FN Brand";

        TempPurchaseLine."Location Code" := PhysInvtOrderLine."Location Code";

        TempPurchaseLine."BET FN Phys. Inventory" := true;
        TempPurchaseLine."BET FN Phys. Inv. Doc. No." := PhysInvtOrderLine."Document No.";
        TempPurchaseLine."BET FN Phys. Qty. (Calculated)" := PhysInvtOrderLine."Qty. Expected (Base)";

        TempPurchaseLine.Quantity := PhysInvtOrderLine."Pos. Qty. (Base)";
        TempPurchaseLine."BET FN Phys. Qty. (Phys. Inv.)" := TempPurchaseLine."BET FN Phys. Qty. (Calculated)" + TempPurchaseLine.Quantity;
        TempPurchaseLine."BET FN Last Item Ledg. E. No." := PhysInvtOrderLine."Last Item Ledger Entry No.";

        TempPurchaseLine."Bin Code" := PhysInvtOrderLine."Bin Code";
        TempPurchaseLine.Insert();
    end;

    procedure CreateTempPurchLineFromTranfer(ItemJournalLine: Record "Item Journal Line"; var PurchaseLineToCollect: Record "Purchase Line"): Boolean
    var
        Item: Record Item;
        LineNo: Integer;
    begin
        // Für eine positive Bestandskorrektur auf Grund von Umlagerungsabgangsdifferenzen
        // Erstellt eine Temp. EK-Bestellzeile für nicht Ausgleichsbuchungen für Umlagerung von Konsignationsartikeln

        if (ItemJournalLine."BET FN Retail Consignment Type" <> ItemJournalLine."BET FN Retail Consignment Type"::"Consignment (Inventory)") or
           (ItemJournalLine.Quantity = 0) or
           (not (ItemJournalLine."Entry Type" in [ItemJournalLine."Entry Type"::"Positive Adjmt."]))
        then
            exit(false);

        Item.Get(ItemJournalLine."Item No."); // must exist

        PurchaseLineToCollect.Reset();

        if PurchaseLineToCollect.FindLast() then
            LineNo := PurchaseLineToCollect."Line No." + 100
        else
            LineNo := 100;

        Clear(PurchaseLineToCollect);
        PurchaseLineToCollect."Document Type" := PurchaseLineToCollect."Document Type"::Order;
        PurchaseLineToCollect."Document No." := '';
        PurchaseLineToCollect."Line No." := LineNo;
        PurchaseLineToCollect.Type := PurchaseLineToCollect.Type::Item;

        PurchaseLineToCollect."BET FN Source Type" := Database::"Transfer Shipment Header";
        PurchaseLineToCollect."BET FN Source Subtype" := 0;
        PurchaseLineToCollect."BET FN Source No" := ItemJournalLine."Document No.";
        PurchaseLineToCollect."BET FN Source Line No" := 0;

        PurchaseLineToCollect."No." := ItemJournalLine."Item No.";
        PurchaseLineToCollect."Variant Code" := ItemJournalLine."Variant Code";
        PurchaseLineToCollect."Buy-from Vendor No." := Item."Vendor No.";
        PurchaseLineToCollect."BET FN Brand" := Item."BET FN Brand";

        PurchaseLineToCollect."Location Code" := ItemJournalLine."Location Code";
        PurchaseLineToCollect."Unit of Measure Code" := ItemJournalLine."Unit of Measure Code";
        case ItemJournalLine."Entry Type" of
            ItemJournalLine."Entry Type"::"Positive Adjmt.":
                PurchaseLineToCollect.Quantity := ItemJournalLine.Quantity;
        end;

        PurchaseLineToCollect."Bin Code" := ItemJournalLine."Bin Code";
        PurchaseLineToCollect.Insert();
        exit(true);
    end;



    /// <summary>
    /// CreatePurchRcptFromPhysInventory.
    /// </summary>
    /// <param name="PstdPhysInvtOrderHdr">Record "Pstd. Phys. Invt. Order Hdr".</param>
    /// <param name="TempPurchaseLine">Temporary VAR Record "Purchase Line".</param>
    procedure CreatePurchRcptFromPhysInventory(PstdPhysInvtOrderHdr: Record "Pstd. Phys. Invt. Order Hdr"; var TempPurchaseLine: Record "Purchase Line" temporary)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        TempPurchaseHeader: Record "Purchase Header" temporary;
        PurchaseLine: Record "Purchase Line";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        LineNo: Integer;
    begin
        // Erstellt nach verbuchen des Inventurauftrages eine EK-Bestellung und verbucht diese ...
        TempPurchaseLine.Reset();

        if TempPurchaseLine.IsEmpty() then
            exit;

        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("Def. Order Type Purch. Diff");

        if not TempPurchaseLine.Find('-') then
            exit;

        Clear(LineNo);

        TempPurchaseHeader.Reset();
        TempPurchaseHeader.DeleteAll();

        repeat
            TempPurchaseHeader.Reset();
            TempPurchaseHeader.SetRange("BET FN Source Type", Database::"Pstd. Phys. Invt. Order Hdr");
            TempPurchaseHeader.SetRange("BET FN Source No", PstdPhysInvtOrderHdr."No.");
            TempPurchaseHeader.SetRange("Buy-from Vendor No.", TempPurchaseLine."Buy-from Vendor No.");
            TempPurchaseHeader.SetRange("Location Code", TempPurchaseLine."Location Code");

            if TempPurchaseHeader.Find('-') then
                PurchaseHeader := TempPurchaseHeader
            else begin
                Clear(PurchaseHeader);
                PurchaseHeader.SetHideValidationDialog(true);
                PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
                PurchaseHeader.Insert(true);

                PurchaseHeader.Validate("Buy-from Vendor No.", TempPurchaseLine."Buy-from Vendor No.");
                PurchaseHeader.Validate("Posting Date", PstdPhysInvtOrderHdr."Posting Date");
                PurchaseHeader.Validate("BET FN Shipment Date Ex Work", PstdPhysInvtOrderHdr."Posting Date");
                PurchaseHeader.Validate("Expected Receipt Date", PstdPhysInvtOrderHdr."Posting Date");
                PurchaseHeader.Validate("Location Code", TempPurchaseLine."Location Code");
                PurchaseHeader."BET FN Source Type" := Database::"Pstd. Phys. Invt. Order Hdr";
                PurchaseHeader."BET FN Source No" := PstdPhysInvtOrderHdr."No.";
                PurchaseHeader.Validate("BET FN Order Type Variable", BETFNEDISetup."Def. Order Type Purch. Diff");
                PurchaseHeader."BET FN Send As EDI" := false;
                PurchaseHeader.Modify();

                TempPurchaseHeader := PurchaseHeader;
                TempPurchaseHeader.Insert();
            end;

            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;

            if PurchaseLine.FindLast() then
                LineNo := PurchaseLine."Line No." + 10000
            else
                LineNo := 10000;

            Clear(PurchaseLine);
            PurchaseLine."Document Type" := PurchaseHeader."Document Type";
            PurchaseLine."Document No." := PurchaseHeader."No.";
            PurchaseLine."Line No." := LineNo;
            PurchaseLine.Insert();

            PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
            PurchaseLine.Validate("No.", TempPurchaseLine."No.");
            PurchaseLine.Validate("Variant Code", TempPurchaseLine."Variant Code");
            PurchaseLine.Validate(Quantity, TempPurchaseLine.Quantity);

            PurchaseLine."BET FN Phys. Inventory" := TempPurchaseLine."BET FN Phys. Inventory";
            PurchaseLine."BET FN Phys. Inv. Doc. No." := PstdPhysInvtOrderHdr."No.";
            PurchaseLine."BET FN Phys. Qty. (Calculated)" := TempPurchaseLine."BET FN Phys. Qty. (Calculated)";
            PurchaseLine."BET FN Phys. Qty. (Phys. Inv.)" := TempPurchaseLine."BET FN Phys. Qty. (Phys. Inv.)";
            PurchaseLine."BET FN Last Item Ledg. E. No." := TempPurchaseLine."BET FN Last Item Ledg. E. No.";
            PurchaseLine."BET FN Source Type" := Database::"Pstd. Phys. Invt. Order Line";
            PurchaseLine."BET FN Source No" := PstdPhysInvtOrderHdr."No.";
            PurchaseLine."BET FN Source Line No" := TempPurchaseLine."BET FN Source Line No";   // die Zeilennr. ist im Imventurauftrag und geb. Inventurauftrag identisch

            if TempPurchaseLine."Bin Code" <> '' then
                PurchaseLine.Validate("Bin Code", TempPurchaseLine."Bin Code");

            PurchaseLine.Validate("Qty. to Receive", PurchaseLine."Outstanding Quantity");
            PurchaseLine.Modify();
        until TempPurchaseLine.Next() = 0;

        TempPurchaseHeader.Reset();

        if not TempPurchaseHeader.Find('-') then
            exit;

        repeat
            PurchaseHeader.Get(TempPurchaseHeader."Document Type", TempPurchaseHeader."No.");   // must exist

            Clear(ReleasePurchaseDocument);
            ReleasePurchaseDocument.Run(PurchaseHeader);

            PurchaseHeader.Ship := false;
            PurchaseHeader.Receive := true;
            PurchaseHeader.Invoice := false;

            Clear(BETFNPurchasePostingFuncs);
            BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
        until TempPurchaseHeader.Next() = 0;
    end;


    procedure CreatePurchRcptFromTranfer(TransferHeader: Record "Transfer Header"; var
    PurchaseLineToPost: Record "Purchase Line")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        TempPurchaseHeader: Record "Purchase Header" temporary;
        PurchaseLine: Record "Purchase Line";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        LineNo: Integer;
    begin
        // For a positive inventory adjustment due to stock transfer issues differences
        // Creates a purchase order before posting the stock transfer order and posts it...
        PurchaseLineToPost.Reset();

        if PurchaseLineToPost.IsEmpty() then
            exit;

        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("Def. Order Type Purch. Diff");

        if not PurchaseLineToPost.Find('-') then
            exit;

        Clear(LineNo);

        TempPurchaseHeader.Reset();
        TempPurchaseHeader.DeleteAll();

        repeat
            TempPurchaseHeader.Reset();
            TempPurchaseHeader.SetRange("BET FN Source Type", Database::"Transfer Shipment Header");
            TempPurchaseHeader.SetRange("BET FN Source No", TransferHeader."BET FN Shipment No.");
            TempPurchaseHeader.SetRange("Buy-from Vendor No.", PurchaseLineToPost."Buy-from Vendor No.");
            TempPurchaseHeader.SetRange("Location Code", PurchaseLineToPost."Location Code");

            if TempPurchaseHeader.Find('-') then
                PurchaseHeader := TempPurchaseHeader
            else begin
                Clear(PurchaseHeader);
                PurchaseHeader.SetHideValidationDialog(true);
                PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
                PurchaseHeader.Insert(true);

                PurchaseHeader.Validate("Buy-from Vendor No.", PurchaseLineToPost."Buy-from Vendor No.");
                PurchaseHeader.Validate("Posting Date", TransferHeader."Posting Date");
                PurchaseHeader.Validate("BET FN Shipment Date Ex Work", TransferHeader."Posting Date");
                PurchaseHeader.Validate("Expected Receipt Date", TransferHeader."Posting Date");
                PurchaseHeader.Validate("Location Code", PurchaseLineToPost."Location Code");
                PurchaseHeader."BET FN Source Type" := Database::"Transfer Shipment Header";
                PurchaseHeader."BET FN Source No" := TransferHeader."BET FN Shipment No.";
                PurchaseHeader.Validate("BET FN Order Type Variable", BETFNEDISetup."Def. Order Type Purch. Diff");
                PurchaseHeader."BET FN Send As EDI" := false;
                PurchaseHeader.Modify();

                TempPurchaseHeader := PurchaseHeader;
                TempPurchaseHeader.Insert();
            end;

            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;

            if PurchaseLine.FindLast() then
                LineNo := PurchaseLine."Line No." + 10000
            else
                LineNo := 10000;

            Clear(PurchaseLine);
            PurchaseLine."Document Type" := PurchaseHeader."Document Type";
            PurchaseLine."Document No." := PurchaseHeader."No.";
            PurchaseLine."Line No." := LineNo;
            PurchaseLine.Insert();

            PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
            PurchaseLine.Validate("No.", PurchaseLineToPost."No.");
            PurchaseLine.Validate("Variant Code", PurchaseLineToPost."Variant Code");
            if PurchaseLine."Unit of Measure Code" <> PurchaseLineToPost."Unit of Measure Code" then
                PurchaseLine.Validate("Unit of Measure Code", PurchaseLineToPost."Unit of Measure Code");
            PurchaseLine.Validate(Quantity, PurchaseLineToPost.Quantity);

            PurchaseLine."BET FN Source Type" := Database::"Transfer Shipment Header";
            PurchaseLine."BET FN Source No" := TransferHeader."BET FN Shipment No.";
            PurchaseLine."BET FN Source Line No" := PurchaseLineToPost."BET FN Source Line No";

            if PurchaseLineToPost."Bin Code" <> '' then
                PurchaseLine.Validate("Bin Code", PurchaseLineToPost."Bin Code");

            PurchaseLine.Validate("Qty. to Receive", PurchaseLine."Outstanding Quantity");
            PurchaseLine.Modify();
        until PurchaseLineToPost.Next() = 0;

        TempPurchaseHeader.Reset();

        if not TempPurchaseHeader.Find('-') then
            exit;

        repeat
            PurchaseHeader.Get(TempPurchaseHeader."Document Type", TempPurchaseHeader."No.");   // must exist

            Clear(ReleasePurchaseDocument);
            ReleasePurchaseDocument.Run(PurchaseHeader);

            PurchaseHeader.Ship := false;
            PurchaseHeader.Receive := true;
            PurchaseHeader.Invoice := false;

            Clear(BETFNPurchasePostingFuncs);
            BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
        until TempPurchaseHeader.Next() = 0;
    end;

    local procedure RecalcGrossSalesPrice(var BETFNEDIExportEntry: Record "BET FN EDI Export Entry")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        SalesShipmentLine: Record "Sales Shipment Line";
        ReturnReceiptLine: Record "Return Receipt Line";
        SalesLine: Record "Sales Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        GrossSalesPriceLCY: Decimal;
        IsHandled: Boolean;
    begin
        if BETFNEDIExportEntry."Realized Gross Sales Price" <> 0 then
            exit;

        BETFNEDIExportEntry.TestField("Entry No.");
        BETFNEDIExportEntry.TestField("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");

        IsHandled := false;
        OnBeforeRecalcGrossSalesPrice(BETFNEDIExportEntry, IsHandled);

        if IsHandled then
            exit;

        ItemLedgerEntry.Get(BETFNEDIExportEntry."Item Ledger Entry No.");   // has to exists

        if not (ItemLedgerEntry."Document Type" in [ItemLedgerEntry."Document Type"::"Sales Shipment", ItemLedgerEntry."Document Type"::"Sales Return Receipt"]) then
            exit;

        GrossSalesPriceLCY := ItemLedgerEntry."BET FN Gross Sales Price LCY";

        case ItemLedgerEntry."Document Type" of
            "Item Ledger Document Type"::"Sales Shipment":
                begin
                    SalesShipmentLine.SetLoadFields("BET FN Real Gs Sales Pr LCY", "BET FN Gross Sales Price LCY");

                    if SalesShipmentLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.") then begin
                        BETFNEDIExportEntry."Realized Gross Sales Price" := SalesShipmentLine."BET FN Real Gs Sales Pr LCY";
                        GrossSalesPriceLCY := SalesShipmentLine."BET FN Gross Sales Price LCY";
                    end;
                end;

            "Item Ledger Document Type"::"Sales Return Receipt":
                begin
                    ReturnReceiptLine.SetLoadFields("Document No.", "Line No.", "BET FN Gross Sales Price LCY", "Quantity Invoiced", "Return Order No.", "Return Order Line No.");

                    if ReturnReceiptLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.") then begin
                        // since the field "BET FN Real Gs Sales Pr LCY" is not part of the Return Receipt Line, we must get this from the sales line or sales cr.memo line
                        if ReturnReceiptLine."Quantity Invoiced" <> 0 then begin
                            SalesCrMemoLine.Reset();
                            SalesCrMemoLine.SetCurrentKey("Return Receipt No.", "Return Receipt Line No.");
                            SalesCrMemoLine.SetRange("Return Receipt No.", ReturnReceiptLine."Document No.");
                            SalesCrMemoLine.SetRange("Return Receipt Line No.", ReturnReceiptLine."Line No.");
                            SalesCrMemoLine.SetLoadFields("BET FN Real Gs Sales Pr LCY");

                            if SalesCrMemoLine.FindFirst() then
                                BETFNEDIExportEntry."Realized Gross Sales Price" := SalesCrMemoLine."BET FN Real Gs Sales Pr LCY";
                        end else begin
                            SalesLine.SetLoadFields("BET FN Real Gs Sales Pr LCY");

                            if SalesLine.Get(SalesLine."Document Type"::"Return Order", ReturnReceiptLine."Return Order No.", ReturnReceiptLine."Return Order Line No.") then
                                BETFNEDIExportEntry."Realized Gross Sales Price" := SalesLine."BET FN Real Gs Sales Pr LCY";
                        end;

                        GrossSalesPriceLCY := ReturnReceiptLine."BET FN Gross Sales Price LCY";
                    end;
                end;
        end;

        if BETFNEDIExportEntry."Realized Gross Sales Price" <> 0 then
            CalcPropertiesOutSlsrptEntryEx(BETFNEDIExportEntry, GrossSalesPriceLCY);

        OnBeforeModifyEDIExportEntryRecalcGrossSalesPrice(BETFNEDIExportEntry);
        BETFNEDIExportEntry.Modify();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPurchLineConsignementDiffPostingGroups(PurchaseHeader: Record "Purchase Header"; ShowError: Boolean; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#32254: use OnCalcExpDirectUnitCostEx instead', '25.0')]
    [IntegrationEvent(false, false)]
    local procedure OnCalcExpDirectUnitCost(var EDIExportEntry_PT: Record "BET FN EDI Export Entry"; ItemLedgerEntry: Record "Item Ledger Entry"; BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcExpDirectUnitCostEx(var EDIExportEntry_PT: Record "BET FN EDI Export Entry"; ItemLedgerEntry: Record "Item Ledger Entry"; BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition"; GrossSalesPriceLCY: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#32678 Pending removal - parameter must be var', '24.4')]
    local procedure OnChangePostingGroupsNoConsignment(var Item_PT: Record Item; LineModify_L: Boolean; IsHandled_L: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnChangePostingGroupsNoConsignment2(var Item_PT: Record Item; var LineModify_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRecalcGrossSalesPrice(var BETFNEDIExportEntry: Record "BET FN EDI Export Entry"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyEDIExportEntryRecalcGrossSalesPrice(var BETFNEDIExportEntry: Record "BET FN EDI Export Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEntriesForItemExists(var Item: Record Item; var ShowError: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePurchaseLineInsert_CreatePurchLine(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; BETFNEDIExportEntry: Record "BET FN EDI Export Entry")
    begin
    end;
}

