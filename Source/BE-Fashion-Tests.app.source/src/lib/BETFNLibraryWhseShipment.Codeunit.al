codeunit 92067 "BET FN Library - Whse Shipment"
{
    Access = Internal;
    EventSubscriberInstance = Manual;

    var
        BETFNLibraryWhseShipment: Codeunit "BET FN Library - Whse Shipment";
        LibraryInventory: Codeunit "Library - Inventory";

    procedure DisableCronusWarehouseShipmentPosting()
    begin
        // turn off codeunit 5763
        UnbindSubscription(BETFNLibraryWhseShipment);
    end;

    procedure EnableCronusWarehouseShipmentPosting()
    begin
        // turn on codeunit 5763
        UnbindSubscription(BETFNLibraryWhseShipment);
        BindSubscription(BETFNLibraryWhseShipment);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Feature Key Mgt", 'OnIsCronusWhseShipmentPostingEnabled', '', false, false)]
    local procedure CronusWarehouseShipmentPostingEnabledHandler(var Result: Boolean);
    begin
        Result := true;
    end;

    /// <summary>
    /// Post whse shipment using cronus posting codeunit based on the source document no.
    /// </summary>
    procedure ShipWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung        
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        if WarehouseShipmentHeader."Shipping Agent Code" = '' then begin
            LibraryInventory.CreateShippingAgent(ShippingAgent);
            WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
            WarehouseShipmentHeader.Modify();
        end;

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);  // FN Buchungsfunktion
    end;

    /// <summary>
    /// Post whse shipment using cronus posting codeunit based on the source document no.
    /// </summary>
    procedure ShipWarehouseDocumentCronus(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung        
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        if WarehouseShipmentHeader."Shipping Agent Code" = '' then begin
            LibraryInventory.CreateShippingAgent(ShippingAgent);
            WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
            WarehouseShipmentHeader.Modify();
        end;

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice_P);
        BETFNWhsePostShptFlags.SetPrintDocuments(false);
        WhsePostShipment.SetPostingSettings(CreateInvoice_P);
        WhsePostShipment.Run(WarehouseShipmentLine);
        BETFNWhsePostShptFlags.ClearBufferAndFlags();
    end;

    /// <summary>
    /// Post whse shipment using cronus posting codeunit based on the source document no.
    /// </summary>
    procedure ShipWarehouseDocumentCronusWithoutRelease(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindFirst();

        WhsePostShipment.Run(WarehouseShipmentLine);
    end;

    procedure PostWarehouseShipment(DocumentNo: Code[20]; CreateInvoice_P: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
    begin
        LibraryInventory.CreateShippingAgent(ShippingAgent);
        WarehouseShipmentHeader.Get(DocumentNo);
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify();
        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", DocumentNo);
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", DocumentNo);
        WarehouseShipmentLine.FindFirst();
        BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice_P);
        WhsePostShipment.Run(WarehouseShipmentLine);
    end;

    procedure CreateWhseShipmentFromSO(SalesHeader: Record "Sales Header")
    var
        BETFNPickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
    begin
        BETFNPickingProposalMgt.CreatePickingPropFromSalesOrder(SalesHeader, false, false, false);
    end;

    procedure CreateInventory(SalesHeader: Record "Sales Header")
    var
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
        ItemJournalTemplate: Record "Item Journal Template";
        SalesLine: Record "Sales Line";
        ItemJournalTemplateType: Enum "Item Journal Template Type";
        ItemLedgerEntryType: Enum "Item Ledger Entry Type";
    begin
        LibraryInventory.CreateItemJournalTemplate(ItemJournalTemplate);
        LibraryInventory.CreateItemJournalTemplateByType(ItemJournalTemplate, ItemJournalTemplateType::Item);
        LibraryInventory.CreateItemJournalBatch(ItemJournalBatch, ItemJournalTemplate.Name);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("Outstanding Quantity", '<>%1', 0);
        SalesLine.FindSet(false);
        repeat
            LibraryInventory.CreateItemJournalLine(ItemJournalLine, ItemJournalTemplate.Name, ItemJournalBatch.Name, ItemLedgerEntryType::"Positive Adjmt.", SalesLine."No.", SalesLine.Quantity);
            ItemJournalLine.Validate("Variant Code", SalesLine."Variant Code");
            ItemJournalLine.Validate("Location Code", SalesLine."Location Code");
            ItemJournalLine.Validate("Unit Cost", 10);  // for example            
            ItemJournalLine.Modify();
        until SalesLine.Next() = 0;
        LibraryInventory.PostItemJournalBatch(ItemJournalBatch);
    end;
}
