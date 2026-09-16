/// <summary>
/// Codeunit BET FN Consgt. Invoicing Mgt (ID 5079337) implements Interface BET FN Consignment Invoicing.
/// </summary>
codeunit 5079337 "BET FN Consgt. Invoicing Mgt" implements "BET FN Consignment Invoicing"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Export Entry" = r,
        tabledata "BET FN Item Ledger Entry Temp" = rmid,
        tabledata "Item Application Entry" = r,
        tabledata "Item Ledger Entry" = r,
        tabledata "Purch. Rcpt. Line" = r,
        tabledata "Return Shipment Line" = r;

    /// <summary>
    /// FindPurchRcptLinesFromEDIExportEntry.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    /// <param name="EDIExportEntry">Record "BET FN EDI Export Entry".</param>
    /// <param name="TempPurchRcptLine">Temporary VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="TempReturnShptLine">Temporary VAR Record "Return Shipment Line".</param>
    procedure FindPurchRcptLinesFromEDIExportEntry(PurchaseHeader: Record "Purchase Header"; EDIExportEntry: Record "BET FN EDI Export Entry"; var TempPurchRcptLine: Record "Purch. Rcpt. Line" temporary; var TempReturnShptLine: Record "Return Shipment Line" temporary)
    var
        TempBETFNItemLedgerEntryTemp: Record "BET FN Item Ledger Entry Temp" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        ReturnShipmentLine: Record "Return Shipment Line";
        UnknownDocumentTypeErr: Label 'Document type is unknown.';
        NoApplicationFoundErr: Label 'The application for OUT SLSRPT Entry No. %1 (item no. %2, colour %3, size run %4, size %5, item ledger entry no. %6, quantity %7) is not complete. Please check the following:\ \customer sale: are there open negative entries for the vendor?\customer return: is the document type (negative invoice/credit memo) correct for the vendor?', Comment = '%1 out slsrpt entry no., %2 item no., %3 colour code, %4 size run, %5 size, %6 item ledger entry no., %7 quantity';
    begin
        EDIExportEntry.TestField("EDI Export Entry Type", EDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        EDIExportEntry.TestField(Invoiced, false);
        EDIExportEntry.TestField("Item Ledger Entry No.");
        PurchaseHeader.TestField("No.");
        PurchaseHeader.TestField("Buy-from Vendor No.");

        ItemLedgerEntry.Get(EDIExportEntry."Item Ledger Entry No.");
        ItemLedgerEntry.TestField(Open, false);

        TempBETFNItemLedgerEntryTemp.Reset();
        TempBETFNItemLedgerEntryTemp.DeleteAll();
        TempPurchRcptLine.Reset();
        TempPurchRcptLine.DeleteAll();
        TempReturnShptLine.Reset();
        TempReturnShptLine.DeleteAll();

        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::Invoice:
                begin
                    FindAllAppliedEntries(ItemLedgerEntry, TempBETFNItemLedgerEntryTemp, Enum::"Item Ledger Document Type"::"Purchase Receipt");

                    if not TempBETFNItemLedgerEntryTemp.FindSet() then
                        Error(NoApplicationFoundErr, EDIExportEntry."Entry No.", EDIExportEntry."Item No.", EDIExportEntry.Colour, EDIExportEntry."Size Run", EDIExportEntry."Size", EDIExportEntry."Item Ledger Entry No.", EDIExportEntry.Quantity);

                    repeat
                        ItemLedgerEntry.Get(TempBETFNItemLedgerEntryTemp."Item Ledger Entry No.");
                        ItemLedgerEntry.TestField("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
                        ItemLedgerEntry.TestField("Document Type", ItemLedgerEntry."Document Type"::"Purchase Receipt");
                        ItemLedgerEntry.TestField("Document No.");
                        ItemLedgerEntry.TestField("Document Line No.");
                        PurchRcptLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");

                        if not TempPurchRcptLine.Get(PurchRcptLine."Document No.", PurchRcptLine."Line No.") then begin
                            TempPurchRcptLine.Init();
                            TempPurchRcptLine := PurchRcptLine;

                            if PurchRcptLine.Quantity > 0 then
                                TempPurchRcptLine.Quantity := TempBETFNItemLedgerEntryTemp."Applied Quantity"
                            else
                                TempPurchRcptLine.Quantity := -TempBETFNItemLedgerEntryTemp."Applied Quantity";

                            TempPurchRcptLine.Insert();
                        end else begin
                            if PurchRcptLine.Quantity > 0 then
                                TempPurchRcptLine.Quantity += TempBETFNItemLedgerEntryTemp."Applied Quantity"
                            else
                                TempPurchRcptLine.Quantity -= TempBETFNItemLedgerEntryTemp."Applied Quantity";

                            TempPurchRcptLine.Modify();
                        end;
                    until TempBETFNItemLedgerEntryTemp.Next() = 0;
                end;

            PurchaseHeader."Document Type"::"Credit Memo":
                begin
                    FindAllAppliedEntries(ItemLedgerEntry, TempBETFNItemLedgerEntryTemp, Enum::"Item Ledger Document Type"::"Purchase Return Shipment");

                    if not TempBETFNItemLedgerEntryTemp.FindSet() then
                        Error(NoApplicationFoundErr, EDIExportEntry."Entry No.", EDIExportEntry."Item No.", EDIExportEntry.Colour, EDIExportEntry."Size Run", EDIExportEntry."Size", EDIExportEntry."Item Ledger Entry No.", EDIExportEntry.Quantity);

                    repeat
                        ItemLedgerEntry.Get(TempBETFNItemLedgerEntryTemp."Item Ledger Entry No.");
                        ItemLedgerEntry.TestField("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
                        ItemLedgerEntry.TestField("Document Type", ItemLedgerEntry."Document Type"::"Purchase Return Shipment");
                        ItemLedgerEntry.TestField("Document No.");
                        ItemLedgerEntry.TestField("Document Line No.");
                        ReturnShipmentLine.Get(ItemLedgerEntry."Document No.", ItemLedgerEntry."Document Line No.");

                        if not TempReturnShptLine.Get(ReturnShipmentLine."Document No.", ReturnShipmentLine."Line No.") then begin
                            TempReturnShptLine.Init();
                            TempReturnShptLine := ReturnShipmentLine;
                            TempReturnShptLine.Quantity := TempBETFNItemLedgerEntryTemp."Applied Quantity";
                            TempReturnShptLine.Insert();
                        end else begin
                            TempReturnShptLine.Quantity += TempBETFNItemLedgerEntryTemp."Applied Quantity";
                            TempReturnShptLine.Modify();
                        end;
                    until TempBETFNItemLedgerEntryTemp.Next() = 0;
                end;

            else
                Error(UnknownDocumentTypeErr);
        end;
    end;

    local procedure FindAllAppliedEntries(ItemLedgerEntry: Record "Item Ledger Entry"; var BETFNItemLedgerEntryTemp: Record "BET FN Item Ledger Entry Temp"; ItemLedgerDocumentTypeReturn: Enum "Item Ledger Document Type")
    var
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        ItemApplicationEntry: Record "Item Application Entry";
        ItemApplicationEntry2: Record "Item Application Entry";
        InboundItemLedgerEntry: Record "Item Ledger Entry";
        OutboundItemLedgerEntry: Record "Item Ledger Entry";
        AppliedQuantity: Decimal;
    begin
        if ItemLedgerEntry.Positive then begin
            // if we have the correct ledger entry no. on the edi export entry, there is no need to look at the ledger entry application here
            BETFNEDIExportEntry.Reset();
            BETFNEDIExportEntry.SetCurrentKey("Item Ledger Entry No.");
            BETFNEDIExportEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
            BETFNEDIExportEntry.FindFirst();    // must exist

            if BETFNEDIExportEntry."Purch. Diff. Ord pos. Entry No" = 0 then begin
                ItemLedgerEntry.TestField("Entry Type", ItemLedgerEntry."Entry Type"::Sale);

                ItemApplicationEntry.Reset();
                ItemApplicationEntry.SetCurrentKey("Inbound Item Entry No.", "Outbound Item Entry No.");
                ItemApplicationEntry.SetRange("Inbound Item Entry No.", ItemLedgerEntry."Entry No.");
                ItemApplicationEntry.SetFilter("Outbound Item Entry No.", '<>0');
                ItemApplicationEntry.FindSet(); // must exist

                repeat
                    OutboundItemLedgerEntry.Get(ItemApplicationEntry."Outbound Item Entry No.");

                    // see codeunit 5801 "Show Applied Entries"
                    if ItemApplicationEntry.Quantity * OutboundItemLedgerEntry.Quantity >= 0 then
                        // a check on the entry type is not enough here. There can be an application with the wrong document type, too.
                        if (OutboundItemLedgerEntry."Entry Type" = OutboundItemLedgerEntry."Entry Type"::Purchase) and (OutboundItemLedgerEntry."Document Type" = ItemLedgerDocumentTypeReturn) then begin
                            if not BETFNItemLedgerEntryTemp.Get(ItemApplicationEntry."Outbound Item Entry No.") then begin
                                BETFNItemLedgerEntryTemp.Init();
                                BETFNItemLedgerEntryTemp."Item Ledger Entry No." := ItemApplicationEntry."Outbound Item Entry No.";
                                BETFNItemLedgerEntryTemp."Applied Quantity" := -ItemApplicationEntry.Quantity;
                                BETFNItemLedgerEntryTemp.Insert()
                            end;
                        end else begin
                            BETFNEDIExportEntry.Reset();
                            BETFNEDIExportEntry.SetCurrentKey("Item Ledger Entry No.");
                            BETFNEDIExportEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                            BETFNEDIExportEntry.FindFirst();
                            BETFNEDIExportEntry.TestField("Purch. Diff. Ord neg. Entry No");
                            BETFNItemLedgerEntryTemp.Init();

                            if not BETFNItemLedgerEntryTemp.Get(BETFNEDIExportEntry."Purch. Diff. Ord neg. Entry No") then begin
                                BETFNItemLedgerEntryTemp.Init();
                                BETFNItemLedgerEntryTemp."Item Ledger Entry No." := BETFNEDIExportEntry."Purch. Diff. Ord neg. Entry No";
                                BETFNItemLedgerEntryTemp."Applied Quantity" := BETFNEDIExportEntry.Quantity;
                                BETFNItemLedgerEntryTemp.Insert();
                            end;
                        end;
                until ItemApplicationEntry.Next() = 0;
            end else begin
                OutboundItemLedgerEntry.Get(BETFNEDIExportEntry."Purch. Diff. Ord neg. Entry No");  // must exist

                if (OutboundItemLedgerEntry."Document Type" = ItemLedgerDocumentTypeReturn) and not BETFNItemLedgerEntryTemp.Get(BETFNEDIExportEntry."Purch. Diff. Ord neg. Entry No") then begin
                    BETFNItemLedgerEntryTemp.Init();
                    BETFNItemLedgerEntryTemp."Item Ledger Entry No." := BETFNEDIExportEntry."Purch. Diff. Ord neg. Entry No";
                    BETFNItemLedgerEntryTemp."Applied Quantity" := BETFNEDIExportEntry.Quantity;
                    BETFNItemLedgerEntryTemp.Insert();
                end;
            end;
        end else begin
            ItemApplicationEntry.Reset();
            ItemApplicationEntry.SetCurrentKey("Outbound Item Entry No.");
            ItemApplicationEntry.SetRange("Outbound Item Entry No.", ItemLedgerEntry."Entry No.");
            ItemApplicationEntry.SetFilter("Inbound Item Entry No.", '<>0');
            ItemApplicationEntry.FindSet();

            repeat
                InboundItemLedgerEntry.Get(ItemApplicationEntry."Inbound Item Entry No.");
                InboundItemLedgerEntry.TestField(Positive, true);

                // see codeunit 5801 "Show Applied Entries"
                if -ItemApplicationEntry.Quantity * InboundItemLedgerEntry.Quantity >= 0 then
                    if InboundItemLedgerEntry."Entry Type" <> InboundItemLedgerEntry."Entry Type"::Transfer then begin
                        if InboundItemLedgerEntry."Entry Type" = InboundItemLedgerEntry."Entry Type"::Purchase then begin
                            InboundItemLedgerEntry.TestField("Document Type", InboundItemLedgerEntry."Document Type"::"Purchase Receipt");
                            BETFNItemLedgerEntryTemp.Init();
                            BETFNItemLedgerEntryTemp."Item Ledger Entry No." := InboundItemLedgerEntry."Entry No.";
                            BETFNItemLedgerEntryTemp."Applied Quantity" := -ItemApplicationEntry.Quantity;
                            BETFNItemLedgerEntryTemp.Insert();
                        end else begin
                            InboundItemLedgerEntry.TestField("Entry Type", InboundItemLedgerEntry."Entry Type"::Sale);
                            BETFNEDIExportEntry.Reset();
                            BETFNEDIExportEntry.SetCurrentKey("Item Ledger Entry No.");
                            BETFNEDIExportEntry.SetRange("Item Ledger Entry No.", InboundItemLedgerEntry."Entry No.");
                            BETFNEDIExportEntry.FindFirst();
                            BETFNEDIExportEntry.TestField("Purch. Diff. Ord pos. Entry No");
                            BETFNItemLedgerEntryTemp.Init();
                            BETFNItemLedgerEntryTemp."Item Ledger Entry No." := BETFNEDIExportEntry."Purch. Diff. Ord pos. Entry No";
                            BETFNItemLedgerEntryTemp."Applied Quantity" := -ItemApplicationEntry.Quantity;
                            BETFNItemLedgerEntryTemp.Insert();
                        end;
                    end else begin
                        AppliedQuantity := -ItemApplicationEntry.Quantity;

                        ItemApplicationEntry2.Reset();
                        ItemApplicationEntry2.SetCurrentKey("Item Ledger Entry No.", "Inbound Item Entry No.", "Outbound Item Entry No.");
                        ItemApplicationEntry2.SetRange("Item Ledger Entry No.", InboundItemLedgerEntry."Entry No.");
                        ItemApplicationEntry2.SetRange("Inbound Item Entry No.", InboundItemLedgerEntry."Entry No.");
                        ItemApplicationEntry2.SetFilter("Outbound Item Entry No.", '<>0');
                        ItemApplicationEntry2.FindFirst();
                        ItemApplicationEntry2.TestField("BET FN Fashion Old Entry No");

                        if ItemApplicationEntry2.Quantity < AppliedQuantity then
                            AppliedQuantity := ItemApplicationEntry2.Quantity;

                        repeat
                            ItemApplicationEntry2.Reset();
                            ItemApplicationEntry2.SetCurrentKey("Item Ledger Entry No.", "Inbound Item Entry No.");
                            ItemApplicationEntry2.SetRange("Item Ledger Entry No.", ItemApplicationEntry2."BET FN Fashion Old Entry No");
                            ItemApplicationEntry2.SetRange("Inbound Item Entry No.", ItemApplicationEntry2."BET FN Fashion Old Entry No");
                            ItemApplicationEntry2.FindFirst();
                            if ItemApplicationEntry2.Quantity < AppliedQuantity then
                                AppliedQuantity := ItemApplicationEntry2.Quantity;
                        until ItemApplicationEntry2."BET FN Fashion Old Entry No" = 0;

                        ItemLedgerEntry.Get(ItemApplicationEntry2."Item Ledger Entry No.");

                        if ItemLedgerEntry."Entry Type" = ItemLedgerEntry."Entry Type"::Purchase then begin
                            ItemLedgerEntry.TestField("Document Type", ItemLedgerEntry."Document Type"::"Purchase Receipt");

                            if not BETFNItemLedgerEntryTemp.Get(ItemLedgerEntry."Entry No.") then begin
                                BETFNItemLedgerEntryTemp.Init();
                                BETFNItemLedgerEntryTemp."Item Ledger Entry No." := ItemLedgerEntry."Entry No.";
                                BETFNItemLedgerEntryTemp."Applied Quantity" := AppliedQuantity;
                                BETFNItemLedgerEntryTemp.Insert();
                            end else begin
                                BETFNItemLedgerEntryTemp."Applied Quantity" += AppliedQuantity;
                                BETFNItemLedgerEntryTemp.Modify();
                            end;
                        end else begin
                            ItemLedgerEntry.TestField("Entry Type", ItemLedgerEntry."Entry Type"::Sale);

                            BETFNEDIExportEntry.Reset();
                            BETFNEDIExportEntry.SetCurrentKey("Item Ledger Entry No.");
                            BETFNEDIExportEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                            BETFNEDIExportEntry.FindFirst();
                            BETFNEDIExportEntry.TestField("Purch. Diff. Ord pos. Entry No");

                            if not BETFNItemLedgerEntryTemp.Get(BETFNEDIExportEntry."Purch. Diff. Ord pos. Entry No") then begin
                                BETFNItemLedgerEntryTemp.Init();
                                BETFNItemLedgerEntryTemp."Item Ledger Entry No." := BETFNEDIExportEntry."Purch. Diff. Ord pos. Entry No";
                                BETFNItemLedgerEntryTemp."Applied Quantity" := AppliedQuantity;
                                BETFNItemLedgerEntryTemp.Insert();
                            end else begin
                                BETFNItemLedgerEntryTemp."Applied Quantity" += AppliedQuantity;
                                BETFNItemLedgerEntryTemp.Modify();
                            end;
                        end;
                    end;
            until ItemApplicationEntry.Next() = 0;
        end;
    end;
}