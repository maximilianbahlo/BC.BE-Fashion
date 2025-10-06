/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
report 5079335 "BET FN Create Consignment Inv"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Create Consignment Invoice';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Consignment Invoice Ent" = ri,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Entry Relation" = r,
                      tabledata "Item Ledger Entry" = rmid,
                      tabledata "Purch. Rcpt. Line" = r,
                      tabledata "Purchase Header" = rmi,
                      tabledata "Purchase Line" = rmi,
                      tabledata "Purchases & Payables Setup" = r,
                      tabledata "Reservation Entry" = rmid,
                      tabledata "Tracking Specification" = r,
                      tabledata Vendor = r;

    dataset
    {
        dataitem(Vendor; Vendor)
        {
            RequestFilterFields = "No.";
            dataitem(Item; Item)
            {
                DataItemTableView = sorting("No.");
                dataitem("Purch. Rcpt. Line"; "Purch. Rcpt. Line")
                {
                    DataItemTableView = sorting("Document No.", "Line No.");

                    trigger OnAfterGetRecord()
                    var
                        ItemEntryRelation_LT: Record "Item Entry Relation";
                        PurchReceiptLine_LT: Record "Purch. Rcpt. Line";
                        GetReceipts_LC: Codeunit "Purch.-Get Receipt";
                        QtyBase_L: Decimal;
                        LineNo_L: Integer;
                    begin
                        DialWindow_G.Update(3, "Document No.");
                        DialWindow_G.Update(4, "Line No.");
                        SalesLineSum_G := 0;
                        TrackingLinesSum_G := 0;
                        InvLineInserted_G := false;
                        TrackingLinesExists_G := false;
                        TempSalesLedgEntry_GT.DeleteAll();
                        TempReservEntry_GT.DeleteAll();
                        CalcFields("BET FN Consgt Inv Qty Base");
                        if ("Qty. Rcd. Not Invoiced" - "BET FN Consgt Inv Qty Base") > 0 then begin
                            ReadyToInvoice_G := ("Qty. Rcd. Not Invoiced" - "BET FN Consgt Inv Qty Base");
                            OrdLine_GT.Get(OrdLine_GT."Document Type"::Order, "Order No.", "Order Line No.");
                            // Zurück zum Lieferanten?...
                            if (ReadyToInvoice_G > 0) and RestBackToVendor_G then
                                FindOpenEntries(OrdLine_GT);
                            ItemEntryRelation_LT.SetCurrentKey("Source ID", "Source Type");
                            ItemEntryRelation_LT.SetRange("Source Type", Database::"Purch. Rcpt. Line");
                            ItemEntryRelation_LT.SetRange("Source Subtype", 0);
                            ItemEntryRelation_LT.SetRange("Source ID", "Document No.");
                            ItemEntryRelation_LT.SetRange("Source Batch Name", '');
                            ItemEntryRelation_LT.SetRange("Source Prod. Order Line", 0);
                            ItemEntryRelation_LT.SetRange("Source Ref. No.", "Line No.");
                            if not ItemEntryRelation_LT.Find('-') then begin
                                // keine IDNR's
                                ItemEntryRelation_LT.Init();
                                ItemEntryRelation_LT."Item Entry No." := "Item Rcpt. Entry No.";
                            end;
                            repeat
                                ItemLedgEntry_GT.Get(ItemEntryRelation_LT."Item Entry No.");
                                // Jetzt Verkauf prüfen
                                QtyBase_L := ItemLedgEntry_GT.Quantity - ItemLedgEntry_GT."Invoiced Quantity";
                                if QtyBase_L <> 0 then begin
                                    SalesLedgEntry_GT.Reset();
                                    SalesLedgEntry_GT.SetCurrentKey("Item No.", "Entry Type");
                                    SalesLedgEntry_GT.SetRange("Entry Type", SalesLedgEntry_GT."Entry Type"::Sale);
                                    SalesLedgEntry_GT.SetRange("Item No.", ItemLedgEntry_GT."Item No.");
                                    SalesLedgEntry_GT.SetRange("Variant Code", ItemLedgEntry_GT."Variant Code");
                                    SalesLedgEntry_GT.SetRange("Lot No.", ItemLedgEntry_GT."Lot No.");
                                    SalesLedgEntry_GT.SetRange("Serial No.", ItemLedgEntry_GT."Serial No.");
                                    SalesLedgEntry_GT.SetRange("BET FN Consignment Done", false);
                                    if SalesLedgEntry_GT.Find('-') then
                                        repeat
                                            // Zusammenrechnen, ob die Gesamtmenge positiv ist
                                            // Erst nach dem letzten Verkaufsposten ist klar, welche Posten als erledigt gekennzeichnet werden können.
                                            TempSalesLedgEntry_GT.Init();
                                            TempSalesLedgEntry_GT.TransferFields(SalesLedgEntry_GT);
                                            if ReadyToInvoice_G < -(TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" + TempSalesLedgEntry_GT.Quantity) then begin
                                                TempSalesLedgEntry_GT."Invoiced Quantity" := ReadyToInvoice_G;                     // nur merken letzte Teilmenge
                                                SalesLineSum_G := SalesLineSum_G + ReadyToInvoice_G;
                                                TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" := TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" + ReadyToInvoice_G;
                                                ReadyToInvoice_G := 0;
                                            end else begin
                                                TempSalesLedgEntry_GT."Invoiced Quantity" :=
                                                  // nur merken letzte Teilmenge
                                                  -(TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" + TempSalesLedgEntry_GT.Quantity);
                                                SalesLineSum_G := SalesLineSum_G - (TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" + TempSalesLedgEntry_GT.Quantity);
                                                ReadyToInvoice_G := ReadyToInvoice_G + (TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" + TempSalesLedgEntry_GT.Quantity);
                                                TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" := TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" -
                                                (TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" + TempSalesLedgEntry_GT.Quantity);
                                            end;
                                            TempSalesLedgEntry_GT."Applies-to Entry" := ItemEntryRelation_LT."Item Entry No.";
                                            TempSalesLedgEntry_GT.Insert();
                                        until (ReadyToInvoice_G = 0) or (SalesLedgEntry_GT.Next() = 0);
                                end;
                            until ItemEntryRelation_LT.Next() = 0;

                            if SalesLineSum_G > 0 then begin
                                TempSalesLedgEntry_GT.Find('-');
                                CreateInvoiceHeader();
                                InvLine_GT.Reset();
                                InvLine_GT.SetRange("Document Type", InvHead_GT."Document Type");
                                InvLine_GT.SetRange("Document No.", InvHead_GT."No.");
                                InvLine_GT.SetRange("Receipt No.", "Document No.");
                                InvLine_GT.SetRange("Receipt Line No.", "Line No.");
                                if not InvLine_GT.Find('-') then begin
                                    PurchReceiptLine_LT.Reset();
                                    PurchReceiptLine_LT.SetRange("Document No.", "Document No.");
                                    PurchReceiptLine_LT.SetRange("Line No.", "Line No.");
                                    PurchReceiptLine_LT.Find('-');
                                    GetReceipts_LC.SetPurchHeader(InvHead_GT);
                                    GetReceipts_LC.CreateInvLines(PurchReceiptLine_LT);
                                    InvLineInserted_G := true;
                                end;
                                if InvLine_GT.Find('-') then
                                    repeat
                                        CopyHandledItemTrkgToInvLine_G(InvLine_GT, TempSalesLedgEntry_GT);
                                        SalesLedgEntry2_GT.Get(TempSalesLedgEntry_GT."Entry No.");
                                        SalesLedgEntry2_GT."BET FN Consignment Invoice Qty" := TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty";
                                        if (TempSalesLedgEntry_GT."BET FN Consignment Invoice Qty" + TempSalesLedgEntry_GT.Quantity) = 0 then
                                            SalesLedgEntry2_GT."BET FN Consignment Done" := true;
                                        SalesLedgEntry2_GT.Modify();
                                        // sichern der Mengen für den Fall manueller Löschung der Rechnung
                                        ConsignInvEntry_GT.Reset();
                                        ConsignInvEntry_GT.SetRange("Document Type", ConsignInvEntry_GT."Document Type"::Invoice);
                                        ConsignInvEntry_GT.SetRange("Document No.", InvLine_GT."Document No.");
                                        ConsignInvEntry_GT.SetRange("Document Line No.", InvLine_GT."Line No.");
                                        if ConsignInvEntry_GT.Find('+') then
                                            LineNo_L := ConsignInvEntry_GT."Line No."
                                        else
                                            LineNo_L := 0;
                                        ConsignInvEntry_GT.Init();
                                        ConsignInvEntry_GT."Document Type" := ConsignInvEntry_GT."Document Type"::Invoice;
                                        ConsignInvEntry_GT."Document No." := InvLine_GT."Document No.";
                                        ConsignInvEntry_GT."Document Line No." := InvLine_GT."Line No.";
                                        LineNo_L := LineNo_L + 1;
                                        ConsignInvEntry_GT."Line No." := LineNo_L;
                                        ConsignInvEntry_GT."Item Ledger Entry No." := TempSalesLedgEntry_GT."Entry No.";
                                        ConsignInvEntry_GT."Consigm. Invoice Qty." := TempSalesLedgEntry_GT."Invoiced Quantity";
                                        ConsignInvEntry_GT.Insert();
                                    until TempSalesLedgEntry_GT.Next() = 0;
                            end;
                        end;
                        if InvLineInserted_G then
                            if TrackingLinesExists_G then begin
                                InvLine_GT.Validate(Quantity, TrackingLinesSum_G);
                                InvLine_GT.Modify();
                                TempReservEntry_GT.Reset();
                                TempReservEntry_GT.SetCurrentKey("Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name",
                                "Source Prod. Order Line", "Reservation Status", "Shipment Date", "Expected Receipt Date");
                                TempReservEntry_GT.SetRange("Source ID", InvLine_GT."Document No.");
                                TempReservEntry_GT.SetRange("Source Ref. No.", InvLine_GT."Line No.");
                                TempReservEntry_GT.SetRange("Source Type", Database::"Purchase Line");
                                TempReservEntry_GT.SetRange("Source Subtype", InvLine_GT."Document Type");
                                TempReservEntry_GT.SetRange("Reservation Status", TempReservEntry_GT."Reservation Status"::Prospect);
                                TempReservEntry_GT.Find('-');
                                repeat
                                    if TempReservEntry_GT.Positive then begin
                                        ReservEntry_GT.Init();
                                        ReservEntry_GT.TransferFields(TempReservEntry_GT);
                                        ReservEntry_GT."Entry No." := TempReservEntry_GT."Entry No.";
                                        ReservEntry_GT.Insert();
                                    end;
                                    TempReservEntry_GT.Delete();
                                until TempReservEntry_GT.Next() = 0;
                            end else begin
                                InvLine_GT.Validate(InvLine_GT.Quantity, SalesLineSum_G);
                                InvLine_GT.Modify();
                            end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        SetCurrentKey(Type, "No.", "Qty. Rcd. Not Invoiced", "Posting Date");
                        SetRange(Type, "Purch. Rcpt. Line".Type::Item);
                        SetRange("No.", Item."No.");
                        SetRange("Buy-from Vendor No.", Vendor."No.");
                        SetFilter("Qty. Rcd. Not Invoiced", '>0');

                        ReservEntry_GT.Reset();
                        ReservEntry_GT.ReadIsolation := ReservEntry_GT.ReadIsolation::UpdLock;

                        if ReservEntry_GT.FindLast() then
                            LastEntryNo_G := ReservEntry_GT."Entry No."
                        else
                            LastEntryNo_G := 0;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    DialWindow_G.Update(2, "No.");
                end;

                trigger OnPreDataItem()
                begin
                    SetCurrentKey("Vendor No.");
                    SetRange("Vendor No.", Vendor."No.");
                    SetRange("BET FN Purchase Type", "BET FN Purchase Type"::"Consigned Goods");
                end;
            }

            trigger OnAfterGetRecord()
            begin
                DialWindow_G.Update(1, "No.");
                RetOrdHead_GT.Init();
                RetOrdHead_GT."No." := '';
            end;

            trigger OnPostDataItem()
            begin
                DialWindow_G.Close();
            end;

            trigger OnPreDataItem()
            var
                ItemLbl: Label 'Item          #2########\', Comment = '%2';
                LineNoLbl: Label 'Line No.     #4########.', Comment = '%4';
                ReceiptNoLbl: Label 'Receipt No.    #3########\', Comment = '%3';
                VendorLbl: Label 'Vendor      #1########\', Comment = '%1';
            begin
                DialWindow_G.Open(VendorLbl +
                                ItemLbl +
                                ReceiptNoLbl +
                                LineNoLbl);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Rest Back To Vendor"; RestBackToVendor_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Remaining Quantities back to Vendor';
                        ToolTip = 'Specifies the value of the Remaining Quantities back to Vendor field.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        ConsignInvEntry_GT: Record "BET FN Consignment Invoice Ent";
        FashSetup_GT: Record "BET FN Fashion Setup";
        ItemLedgEntry_GT: Record "Item Ledger Entry";
        SalesLedgEntry2_GT: Record "Item Ledger Entry";
        SalesLedgEntry_GT: Record "Item Ledger Entry";
        TempSalesLedgEntry_GT: Record "Item Ledger Entry" temporary;
        InvHead_GT: Record "Purchase Header";
        OrdHead_GT: Record "Purchase Header";
        RetOrdHead_GT: Record "Purchase Header";
        InvLine_GT: Record "Purchase Line";
        OrdLine_GT: Record "Purchase Line";
        RetOrdLine_GT: Record "Purchase Line";
        PurchSetup_GT: Record "Purchases & Payables Setup";
        ReservEntry_GT: Record "Reservation Entry";
        TempReservEntry_GT: Record "Reservation Entry" temporary;
        InvLineInserted_G: Boolean;
        RestBackToVendor_G: Boolean;
        TrackingLinesExists_G: Boolean;
        ReadyToInvoice_G: Decimal;
        SalesLineSum_G: Decimal;
        TrackingLinesSum_G: Decimal;
        DialWindow_G: Dialog;
        LastEntryNo_G: Integer;
        RetOrdLineNo_G: Integer;

    /// <summary>
    /// CreateInvoiceHeader.
    /// </summary>
    procedure CreateInvoiceHeader()
    begin
        InvHead_GT.SetRange("Document Type", InvHead_GT."Document Type"::Invoice);
        InvHead_GT.SetRange("Buy-from Vendor No.", "Purch. Rcpt. Line"."Buy-from Vendor No.");
        InvHead_GT.SetRange("BET FN Purchase Type", InvHead_GT."BET FN Purchase Type"::"Consigned Goods");
        if not InvHead_GT.Find('-') then begin
            FashSetup_GT.Get();
            FashSetup_GT.TestField("Consignment Invoices");
            OrdHead_GT.Get(OrdHead_GT."Document Type"::Order, "Purch. Rcpt. Line"."Order No.");
            InvHead_GT.Init();
            InvHead_GT."Document Type" := InvHead_GT."Document Type"::Invoice;
            InvHead_GT."No. Series" := FashSetup_GT."Consignment Invoices";
            InvHead_GT."BET FN Purchase Type" := InvHead_GT."BET FN Purchase Type"::"Consigned Goods";
            InvHead_GT.Insert(true);
            InvHead_GT.Validate("Buy-from Vendor No.", OrdHead_GT."Buy-from Vendor No.");
            InvHead_GT.Validate("Pay-to Vendor No.", OrdHead_GT."Pay-to Vendor No.");
            InvHead_GT.Validate("Location Code", OrdHead_GT."Location Code");
            InvHead_GT.Validate("Posting Date", WorkDate());
            InvHead_GT.Modify();
        end;
    end;

    /// <summary>
    /// CopyHandledItemTrkgToInvLine_G.
    /// </summary>
    /// <param name="ToPurchInvLine_GT_PT">Record "Purchase Line".</param>
    /// <param name="SalesEntryLine_PT">Record "Item Ledger Entry".</param>
    procedure CopyHandledItemTrkgToInvLine_G(ToPurchInvLine_GT_PT: Record "Purchase Line"; SalesEntryLine_PT: Record "Item Ledger Entry")
    var
        TrackingSpecification_LT: Record "Tracking Specification";
        QtyBase_L: Decimal;
    begin
        QtyBase_L := SalesEntryLine_PT."Invoiced Quantity";
        if (QtyBase_L <> 0) and ((SalesEntryLine_PT."Lot No." <> '') or (SalesEntryLine_PT."Serial No." <> '')) then begin
            TrackingSpecification_LT.Get(SalesEntryLine_PT."Applies-to Entry");
            TempReservEntry_GT.Reset();
            TempReservEntry_GT.SetCurrentKey("Source ID", "Source Ref. No.", "Source Type", "Source Subtype", "Source Batch Name",
              "Source Prod. Order Line", "Reservation Status", "Shipment Date", "Expected Receipt Date");

            TempReservEntry_GT.SetRange("Source ID", ToPurchInvLine_GT_PT."Document No.");
            TempReservEntry_GT.SetRange("Source Ref. No.", ToPurchInvLine_GT_PT."Line No.");
            TempReservEntry_GT.SetRange("Source Type", Database::"Purchase Line");
            TempReservEntry_GT.SetRange("Source Subtype", ToPurchInvLine_GT_PT."Document Type");
            TempReservEntry_GT.SetRange("Reservation Status", TempReservEntry_GT."Reservation Status"::Prospect);
            TempReservEntry_GT.SetRange("Appl.-to Item Entry", TrackingSpecification_LT."Appl.-to Item Entry");
            TempReservEntry_GT.SetRange("Item No.", TrackingSpecification_LT."Item No.");
            TempReservEntry_GT.SetRange("Location Code", TrackingSpecification_LT."Location Code");
            TempReservEntry_GT.SetRange("Variant Code", TrackingSpecification_LT."Variant Code");
            TempReservEntry_GT.SetRange("Lot No.", TrackingSpecification_LT."Lot No.");
            TempReservEntry_GT.SetRange("Serial No.", TrackingSpecification_LT."Serial No.");
            if not TempReservEntry_GT.Find('-') then begin
                TempReservEntry_GT.Init();
                TempReservEntry_GT.TransferFields(TrackingSpecification_LT);
                TempReservEntry_GT."Appl.-to Item Entry" := TrackingSpecification_LT."Appl.-to Item Entry";
                TempReservEntry_GT."Item No." := TrackingSpecification_LT."Item No.";
                TempReservEntry_GT."Location Code" := TrackingSpecification_LT."Location Code";
                TempReservEntry_GT."Variant Code" := TrackingSpecification_LT."Variant Code";
                TempReservEntry_GT."Lot No." := TrackingSpecification_LT."Lot No.";
                TempReservEntry_GT."Serial No." := TrackingSpecification_LT."Serial No.";
                TempReservEntry_GT."Source Type" := Database::"Purchase Line";
                TempReservEntry_GT."Source Subtype" := ToPurchInvLine_GT_PT."Document Type".AsInteger();
                TempReservEntry_GT."Source ID" := ToPurchInvLine_GT_PT."Document No.";
                TempReservEntry_GT."Source Ref. No." := ToPurchInvLine_GT_PT."Line No.";
                TempReservEntry_GT."Reservation Status" := TempReservEntry_GT."Reservation Status"::Prospect;
                TempReservEntry_GT."Quantity Invoiced (Base)" := 0;
                TempReservEntry_GT.Validate("Quantity (Base)", QtyBase_L);
                TempReservEntry_GT.Positive := (TempReservEntry_GT."Quantity (Base)" > 0);
                TempReservEntry_GT."BET FN Size Run" := SalesEntryLine_PT."BET FN Size Run";
                TempReservEntry_GT."BET FN Size" := SalesEntryLine_PT."BET FN Size";
                TempReservEntry_GT."BET FN Colour" := SalesEntryLine_PT."BET FN Colour";
                TempReservEntry_GT."Entry No." := LastEntryNo_G + 1;
                TempReservEntry_GT.Insert();
                LastEntryNo_G := TempReservEntry_GT."Entry No.";
                TrackingLinesExists_G := true;
            end else begin
                TempReservEntry_GT."Quantity Invoiced (Base)" := 0;
                TempReservEntry_GT.Validate("Quantity (Base)", TempReservEntry_GT."Quantity (Base)" + QtyBase_L);
                if (TempReservEntry_GT."Quantity (Base)" <= 0) then
                    TempReservEntry_GT.Delete()
                else
                    TempReservEntry_GT.Modify();
            end;
            TrackingLinesSum_G := TrackingLinesSum_G + QtyBase_L;
        end;
    end;

    /// <summary>
    /// CreateReturnOrderHeader.
    /// </summary>
    procedure CreateReturnOrderHeader()
    begin
        if RetOrdHead_GT."No." = '' then begin
            PurchSetup_GT.Get();
            PurchSetup_GT.TestField("Return Order Nos.");
            OrdHead_GT.Get(OrdHead_GT."Document Type"::Order, "Purch. Rcpt. Line"."Order No.");
            RetOrdHead_GT.Init();
            RetOrdHead_GT."Document Type" := RetOrdHead_GT."Document Type"::"Return Order";
            RetOrdHead_GT."No. Series" := PurchSetup_GT."Return Order Nos.";
            RetOrdHead_GT.Insert(true);
            RetOrdHead_GT.Validate("Buy-from Vendor No.", OrdHead_GT."Buy-from Vendor No.");
            RetOrdHead_GT.Validate("Pay-to Vendor No.", OrdHead_GT."Pay-to Vendor No.");
            RetOrdHead_GT.Validate("Location Code", OrdHead_GT."Location Code");
            RetOrdHead_GT.Validate("Posting Date", WorkDate());
            RetOrdHead_GT."BET FN Purchase Type" := RetOrdHead_GT."BET FN Purchase Type"::"Consigned Goods";
            RetOrdHead_GT.Modify();
        end;
    end;

    /// <summary>
    /// FindOpenEntries.
    /// </summary>
    /// <param name="OrdLine_GT_PT">Record "Purchase Line".</param>
    procedure FindOpenEntries(OrdLine_GT_PT: Record "Purchase Line")
    var
        Item_LT: Record Item;
        InventEntry_LT: Record "Item Ledger Entry";
        ReservEntry_GT_LT: Record "Reservation Entry";
    begin
        InventEntry_LT.Reset();
        InventEntry_LT.SetRange("Item No.", OrdLine_GT_PT."No.");
        InventEntry_LT.SetRange("Variant Code", OrdLine_GT_PT."Variant Code");
        InventEntry_LT.SetRange("BET FN Source Supplier Code", OrdLine_GT_PT."Buy-from Vendor No.");
        InventEntry_LT.SetRange("BET FN Source Document No", OrdLine_GT_PT."Document No.");
        InventEntry_LT.SetRange(Open, true);
        if InventEntry_LT.Find('-') then
            repeat
                CreateReturnOrderHeader();
                Item_LT.Get(InventEntry_LT."Item No.");
                RetOrdLine_GT.Reset();
                RetOrdLine_GT.SetRange("Document Type", RetOrdLine_GT."Document Type"::"Return Order");
                RetOrdLine_GT.SetRange("Document No.", RetOrdHead_GT."No.");
                RetOrdLine_GT.SetRange(Type, RetOrdLine_GT.Type::Item);
                RetOrdLine_GT.SetRange("No.", InventEntry_LT."Item No.");
                RetOrdLine_GT.SetRange("Location Code", InventEntry_LT."Location Code");
                RetOrdLine_GT.SetRange("Variant Code", InventEntry_LT."Variant Code");
                RetOrdLine_GT.SetRange("BET FN Identification Nos Type", Item_LT."BET FN Identification Nos Type");
                if RetOrdLine_GT.Find('-') then begin
                    RetOrdLine_GT.Validate(Quantity, RetOrdLine_GT.Quantity + InventEntry_LT."Remaining Quantity");
                    RetOrdLine_GT.Modify();
                end else begin
                    RetOrdLineNo_G := RetOrdLineNo_G + 10000;
                    RetOrdLine_GT.Init();
                    RetOrdLine_GT."Document Type" := RetOrdLine_GT."Document Type"::"Return Order";
                    RetOrdLine_GT."Document No." := RetOrdHead_GT."No.";
                    RetOrdLine_GT."Line No." := RetOrdLineNo_G;
                    RetOrdLine_GT."Buy-from Vendor No." := RetOrdHead_GT."Buy-from Vendor No.";
                    RetOrdLine_GT.Type := RetOrdLine_GT.Type::Item;
                    RetOrdLine_GT.Validate("No.", InventEntry_LT."Item No.");
                    RetOrdLine_GT.Validate("Variant Code", InventEntry_LT."Variant Code");
                    RetOrdLine_GT.Validate("Location Code", InventEntry_LT."Location Code");
                    RetOrdLine_GT.Validate("Direct Unit Cost", OrdLine_GT_PT."Direct Unit Cost");
                    RetOrdLine_GT.Validate("Line Discount %", OrdLine_GT_PT."Line Discount %");
                    RetOrdLine_GT.Validate(Quantity, InventEntry_LT."Remaining Quantity");
                    RetOrdLine_GT.Insert();
                end;
                if (InventEntry_LT."Lot No." <> '') or (InventEntry_LT."Serial No." <> '') then begin
                    // Reservierungsposten erstellen
                    ReservEntry_GT_LT.Reset();
                    ReservEntry_GT_LT.SetRange("Reservation Status", ReservEntry_GT_LT."Reservation Status"::Prospect);
                    ReservEntry_GT_LT.SetRange("Source Type", Database::"Purchase Line");
                    ReservEntry_GT_LT.SetRange("Source Subtype", RetOrdLine_GT."Document Type");
                    ReservEntry_GT_LT.SetRange("Source ID", RetOrdLine_GT."Document No.");
                    ReservEntry_GT_LT.SetRange("Source Batch Name", '');
                    ReservEntry_GT_LT.SetRange("Source Prod. Order Line", 0);
                    ReservEntry_GT_LT.SetRange("Source Ref. No.", RetOrdLine_GT."Line No.");
                    ReservEntry_GT_LT.SetRange("Item No.", RetOrdLine_GT."No.");
                    ReservEntry_GT_LT.SetRange("Location Code", InventEntry_LT."Location Code");
                    ReservEntry_GT_LT.SetRange("Variant Code", RetOrdLine_GT."Variant Code");
                    ReservEntry_GT_LT.SetRange("Lot No.", InventEntry_LT."Lot No.");
                    ReservEntry_GT_LT.SetRange("Serial No.", InventEntry_LT."Serial No.");
                    ReservEntry_GT_LT.SetRange("Qty. per Unit of Measure", InventEntry_LT."Qty. per Unit of Measure");
                    ReservEntry_GT_LT.SetRange(Positive, not InventEntry_LT.Positive);
                    if (InventEntry_LT."Serial No." = '') and (ReservEntry_GT_LT.Find('-')) then begin
                        ReservEntry_GT_LT."Quantity (Base)" := -InventEntry_LT."Remaining Quantity" + ReservEntry_GT_LT."Quantity (Base)";
                        ReservEntry_GT_LT.Quantity := -InventEntry_LT."Remaining Quantity" + ReservEntry_GT_LT.Quantity;
                        ReservEntry_GT_LT."Qty. to Handle (Base)" := -InventEntry_LT."Remaining Quantity" + ReservEntry_GT_LT.
                  "Qty. to Handle (Base)";
                        ReservEntry_GT_LT."Qty. to Invoice (Base)" := -InventEntry_LT."Remaining Quantity" + ReservEntry_GT_LT.
                  "Qty. to Invoice (Base)";
                        ReservEntry_GT_LT.Modify();
                    end else begin
                        ReservEntry_GT_LT.Init();
                        LastEntryNo_G := LastEntryNo_G + 1;
                        ReservEntry_GT_LT."Entry No." := LastEntryNo_G;
                        ReservEntry_GT_LT.Positive := not InventEntry_LT.Positive;
                        ReservEntry_GT_LT."Reservation Status" := ReservEntry_GT_LT."Reservation Status"::Prospect;
                        ReservEntry_GT_LT."Source Type" := Database::"Purchase Line";
                        ReservEntry_GT_LT."Source Subtype" := RetOrdLine_GT."Document Type".AsInteger();
                        ReservEntry_GT_LT."Source ID" := RetOrdLine_GT."Document No.";
                        ReservEntry_GT_LT."Source Batch Name" := '';
                        ReservEntry_GT_LT."Source Prod. Order Line" := 0;
                        ReservEntry_GT_LT."Source Ref. No." := RetOrdLine_GT."Line No.";
                        ReservEntry_GT_LT."Item No." := RetOrdLine_GT."No.";
                        ReservEntry_GT_LT."Location Code" := InventEntry_LT."Location Code";
                        ReservEntry_GT_LT."Variant Code" := RetOrdLine_GT."Variant Code";
                        ReservEntry_GT_LT."Lot No." := InventEntry_LT."Lot No.";
                        ReservEntry_GT_LT."Serial No." := InventEntry_LT."Serial No.";
                        ReservEntry_GT_LT."Qty. per Unit of Measure" := InventEntry_LT."Qty. per Unit of Measure";
                        ReservEntry_GT_LT."Quantity (Base)" := -InventEntry_LT."Remaining Quantity";
                        ReservEntry_GT_LT.Quantity := -InventEntry_LT."Remaining Quantity";
                        ReservEntry_GT_LT."Qty. to Handle (Base)" := -InventEntry_LT."Remaining Quantity";
                        ReservEntry_GT_LT."Qty. to Invoice (Base)" := -InventEntry_LT."Remaining Quantity";
                        ReservEntry_GT_LT.Insert();
                    end;
                end;
            until InventEntry_LT.Next() = 0;
    end;
}

