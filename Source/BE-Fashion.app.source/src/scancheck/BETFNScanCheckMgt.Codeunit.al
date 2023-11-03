/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
codeunit 5407673 "BET FN Scan Check Mgt"
{
    var
        TempBETFNScanCheckLine: Record "BET FN Scan Check Line" temporary;
        BETFNScanCheckProcessType: Enum "BET FN Scan Check Process Type";

    #region Erstellen

    procedure CreateScanDocument(Variant: Variant; OpenPage: Boolean): Code[20]
    var
        LabelPrintJobHeader: Record "BET FN Label Print Job Header";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        TransferHeader: Record "Transfer Header";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PurchaseHeader: Record "Purchase Header";
        RecordRef: RecordRef;
        ScanDocumentNo: Code[20];
        TableNotValidErr: Label 'Table %1 has to be implemented.', Comment = '%1';
        InputNoTValidErr: Label 'You can only use tables for input.';
    begin
        if not Variant.IsRecord() then
            Error(InputNoTValidErr);

        RecordRef.GetTable(Variant);

        case RecordRef.Number of
            Database::"Transfer Header":
                begin
                    RecordRef.SetTable(TransferHeader);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Transfer Header", 0, TransferHeader."No.", '');
                    if GetPostingOptionMenuWindow(Database::"Transfer Header", ScanDocumentNo, OpenPage) then
                        if ScanDocumentNo = '' then
                            ScanDocumentNo := CreateDocumentFromTransferOrder(TransferHeader);
                end;
            Database::"Transfer Receipt Header":
                begin
                    RecordRef.SetTable(TransferReceiptHeader);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Transfer Receipt Header", 0, TransferReceiptHeader."No.", '');
                    if ScanDocumentNo = '' then
                        ScanDocumentNo := CreateDocumentFromTransferReceipt(TransferReceiptHeader);
                end;
            Database::"Warehouse Receipt Header":
                begin
                    RecordRef.SetTable(WarehouseReceiptHeader);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Warehouse Receipt Header", 0, WarehouseReceiptHeader."No.", '');
                    if ScanDocumentNo = '' then
                        ScanDocumentNo := CreateDocumentFromWarehouseReceipt(WarehouseReceiptHeader);
                end;
            Database::"BET FN Label Print Job Header":
                begin
                    RecordRef.SetTable(LabelPrintJobHeader);
                    ScanDocumentNo := CheckHeaderCreated(Database::"BET FN Label Print Job Header", 0, LabelPrintJobHeader."No.", '');
                    if ScanDocumentNo = '' then
                        ScanDocumentNo := CreateDocumentFromPrintjob(LabelPrintJobHeader);
                end;
            Database::"Phys. Invt. Record Header":
                begin
                    RecordRef.SetTable(PhysInvtRecordHeader);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Phys. Invt. Record Header", PhysInvtRecordHeader."Recording No.", PhysInvtRecordHeader."Order No.", '');
                    if ScanDocumentNo = '' then
                        ScanDocumentNo := CreateDocumentFromPhysInvRecording(PhysInvtRecordHeader);
                end;
            Database::"Purchase Header":
                begin
                    RecordRef.SetTable(PurchaseHeader);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Purchase Header", GetSourceSubTypeFromPurchaseHeader(PurchaseHeader), PurchaseHeader."No.", '');
                    if GetPostingOptionMenuWindow(Database::"Purchase Header", ScanDocumentNo, OpenPage) then
                        if ScanDocumentNo = '' then
                            ScanDocumentNo := CreateDocumentFromPurchaseHeader(PurchaseHeader);
                end;
            else
                Error(TableNotValidErr, RecordRef.Number);
        end;

        if OpenPage then
            OpenScanCheck(ScanDocumentNo);

        exit(ScanDocumentNo);
    end;

    local procedure CreateDocumentFromTransferOrder(TransferHeader: Record "Transfer Header"): Code[20]
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckLineColour: Record "BET FN Scan Check Line";
        ScanCheckLineItem: Record "BET FN Scan Check Line";
        ScanCheckLineVariant: Record "BET FN Scan Check Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        TransferLine: Record "Transfer Line";
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
        LineNo: Integer;
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
    begin
        ScanCheckSourceTable.Get(Database::"Transfer Header");

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        if TransferLine.IsEmpty() then
            if not ScanCheckSourceTable."Create also for empty document" then
                exit('');

        CreateDocumentHeader(ScanCheckHeader, Database::"Transfer Header", 0, TransferHeader."No.", '');

        ScanCheckHeader."Document Location Code" := TransferHeader."Transfer-from Code";
        ScanCheckHeader."New Document Location Code" := TransferHeader."Transfer-to Code";
        ScanCheckHeader."Store Location Code" := TransferHeader."Transfer-from Code";
        ScanCheckHeader."Only Qty. Recorded avail." := TransferLine.IsEmpty();
        ScanCheckHeader."Origin Source Type" := TransferHeader."BET FN Source Type";
        ScanCheckHeader."Origin Source Type2" := TransferHeader."BET FN Source Type2";
        ScanCheckHeader."Origin Source No." := TransferHeader."BET FN Source No";
        ScanCheckHeader."Origin Source Subtype" := TransferHeader."BET FN Source Subtype";

        case ScanCheckHeader."Origin Source Type" of
            //  [pull-back]
            Database::"BET FN Pull Back Scan Request":
                begin
                    BETFNPullBackHeader.LockTable();
                    if BETFNPullBackHeader.Get(ScanCheckHeader."Origin Source No.") then
                        ScanCheckHeader."Add new Lines allowed" := BETFNPullBackHeader."Scan allow only this Items";
                end;
        end;

        case BETFNScanCheckProcessType of
            BETFNScanCheckProcessType::"Shipment":
                ScanCheckHeader."Scan Check Process Type" := ScanCheckHeader."Scan Check Process Type"::"Shipment";
            BETFNScanCheckProcessType::"Receive":
                ScanCheckHeader."Scan Check Process Type" := ScanCheckHeader."Scan Check Process Type"::Receive;
            else
                Error(NotValidTypeErr, BETFNScanCheckProcessType, TransferHeader."No.");
        end;
        ScanCheckHeader.Modify();

        if TransferLine.FindSet() then
            repeat
                //sum lines 
                case ScanCheckHeader."Scan Check Process Type" of
                    ScanCheckHeader."Scan Check Process Type"::"Shipment": // --> Take Outstanding Quantity
                        begin
                            if ScanCheckSourceTable."Scan Check Sum Item" then
                                CreateItemLine(ScanCheckLineItem, ScanCheckHeader, TransferLine."Item No.", TransferLine."Outstanding Quantity", LineNo);
                            if ScanCheckSourceTable."Scan Check Sum Item Colour" then
                                CreateItemColourLine(ScanCheckLineColour, ScanCheckHeader, TransferLine."Item No.", TransferLine."BET FN Colour", TransferLine."Outstanding Quantity", LineNo);
                            if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                                CreateItemVariantLine(ScanCheckLineVariant, ScanCheckHeader, TransferLine."Item No.", TransferLine."Variant Code", TransferLine."Outstanding Quantity", LineNo);
                            if CreateSKULine(ScanCheckLine, ScanCheckHeader, TransferLine."Item No.", TransferLine."Variant Code", '',
                                          '', TransferLine."Outstanding Quantity", TransferLine."Line No.", LineNo) then begin
                                AddFieldsFromTransOrderLine(ScanCheckLine, TransferLine);
                                AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");
                                ScanCheckLine.Modify();
                            end;
                        end;
                    ScanCheckHeader."Scan Check Process Type"::Receive: // --> Take Quantity Shipped - Quantity Received
                        begin
                            if ScanCheckSourceTable."Scan Check Sum Item" then
                                CreateItemLine(ScanCheckLineItem, ScanCheckHeader, TransferLine."Item No.", TransferLine."Quantity Shipped" - TransferLine."Quantity Received", LineNo);
                            if ScanCheckSourceTable."Scan Check Sum Item Colour" then
                                CreateItemColourLine(ScanCheckLineColour, ScanCheckHeader, TransferLine."Item No.", TransferLine."BET FN Colour", TransferLine."Quantity Shipped" - TransferLine."Quantity Received", LineNo);
                            if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                                CreateItemVariantLine(ScanCheckLineVariant, ScanCheckHeader, TransferLine."Item No.", TransferLine."Variant Code", TransferLine."Quantity Shipped" - TransferLine."Quantity Received", LineNo);
                            if CreateSKULine(ScanCheckLine, ScanCheckHeader, TransferLine."Item No.", TransferLine."Variant Code", '',
                                          '', TransferLine."Quantity Shipped" - TransferLine."Quantity Received", TransferLine."Line No.", LineNo) then begin
                                AddFieldsFromTransOrderLine(ScanCheckLine, TransferLine);
                                AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");
                                ScanCheckLine.Modify();
                            end;
                        end;
                end;
            until TransferLine.Next() = 0;
        exit(ScanCheckHeader."Document No.");
    end;

    // TODO refactor!
    local procedure CreateDocumentFromTransferReceipt(TransferReceiptHeader: Record "Transfer Receipt Header"): Code[20]
    var
        TempItemLedgerEntry: Record "Item Ledger Entry" temporary;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckLineColour: Record "BET FN Scan Check Line";
        ScanCheckLineItem: Record "BET FN Scan Check Line";
        ScanCheckLineVariant: Record "BET FN Scan Check Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        TransferReceiptLine: Record "Transfer Receipt Line";
        LineNo: Integer;
    begin
        ScanCheckSourceTable.Get(Database::"Transfer Receipt Header");

        TransferReceiptLine.Reset();
        TransferReceiptLine.SetRange("Document No.", TransferReceiptHeader."No.");
        if TransferReceiptLine.IsEmpty() then
            if not ScanCheckSourceTable."Create also for empty document" then
                exit('');

        CreateDocumentHeader(ScanCheckHeader, Database::"Transfer Receipt Header", 0, TransferReceiptHeader."No.", '');

        ScanCheckHeader."Document Location Code" := TransferReceiptHeader."Transfer-from Code";
        ScanCheckHeader."New Document Location Code" := TransferReceiptHeader."Transfer-to Code";
        ScanCheckHeader."Store Location Code" := TransferReceiptHeader."Transfer-to Code";
        ScanCheckHeader."Only Qty. Recorded avail." := TransferReceiptLine.IsEmpty();
        ScanCheckHeader.Modify();

        if TransferReceiptLine.FindSet() then
            repeat
                //Summenzeilen
                if ScanCheckSourceTable."Scan Check Sum Item" then
                    CreateItemLine(ScanCheckLineItem, ScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine.Quantity, LineNo);
                if ScanCheckSourceTable."Scan Check Sum Item Colour" then
                    CreateItemColourLine(ScanCheckLineColour, ScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."BET FN Colour", TransferReceiptLine.Quantity, LineNo);
                if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(ScanCheckLineVariant, ScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."Variant Code", TransferReceiptLine.Quantity, LineNo);

                //Prüfe Identnummern
                if TransferReceiptLine."BET FN Identification Nos Type" in [TransferReceiptLine."BET FN Identification Nos Type"::"Single Ident", TransferReceiptLine."BET FN Identification Nos Type"::"Group Ident"] then begin
                    RetrieveEntriesFromShptRcpt(TempItemLedgerEntry, Database::"Transfer Receipt Line", 0, TransferReceiptLine."Document No.", '', 0, TransferReceiptLine."Line No.");
                    if TempItemLedgerEntry.FindSet() then
                        repeat
                            if CreateSKULine(ScanCheckLine, ScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."Variant Code", TempItemLedgerEntry."Serial No.",
                                          TempItemLedgerEntry."Lot No.", TempItemLedgerEntry.Quantity, TransferReceiptLine."Line No.", LineNo) then begin
                                AddFieldsFromItemLedgerEntry(ScanCheckLine, TempItemLedgerEntry, 1);
                                AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");
                                ScanCheckLine.Modify();
                            end;
                        until TempItemLedgerEntry.Next() = 0;
                end else
                    if CreateSKULine(ScanCheckLine, ScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."Variant Code", '',
                                  '', TransferReceiptLine.Quantity, TransferReceiptLine."Line No.", LineNo) then begin
                        AddFieldsFromTransReceiptLine(ScanCheckLine, TransferReceiptLine);
                        AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");
                        ScanCheckLine.Modify();
                    end;
            until TransferReceiptLine.Next() = 0;
        exit(ScanCheckHeader."Document No.");
    end;

    local procedure CreateDocumentFromWarehouseReceipt(WarehouseReceiptHeader: Record "Warehouse Receipt Header"): Code[20]
    var
        Item: Record Item;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckLineColour: Record "BET FN Scan Check Line";
        ScanCheckLineItem: Record "BET FN Scan Check Line";
        ScanCheckLineVariant: Record "BET FN Scan Check Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        LineNo: Integer;
    begin
        ScanCheckSourceTable.Get(Database::"Warehouse Receipt Header");

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        if WarehouseReceiptLine.IsEmpty() then
            if not ScanCheckSourceTable."Create also for empty document" then
                exit('');

        CreateDocumentHeader(ScanCheckHeader, Database::"Warehouse Receipt Header", 0, WarehouseReceiptHeader."No.", '');

        ScanCheckHeader."Document Location Code" := WarehouseReceiptHeader."Location Code";
        ScanCheckHeader."Store Location Code" := WarehouseReceiptHeader."Location Code";
        ScanCheckHeader."Only Qty. Recorded avail." := WarehouseReceiptLine.IsEmpty();
        if WarehouseReceiptHeader."BET FN Source Type" = Database::"Purchase Line" then
            ScanCheckHeader."Vendor Shipment No." := WarehouseReceiptHeader."Vendor Shipment No.";
        ScanCheckHeader."Origin Source Type" := WarehouseReceiptHeader."BET FN Source Type";
        ScanCheckHeader."Origin Source Type2" := WarehouseReceiptHeader."BET FN TO Source Type2";
        ScanCheckHeader."Origin Source No." := WarehouseReceiptHeader."BET FN Source No";
        ScanCheckHeader."Origin Source Subtype" := WarehouseReceiptHeader."BET FN Source Subtype";
        ScanCheckHeader.Modify();

        if WarehouseReceiptLine.FindSet() then
            repeat
                // sum lines
                if ScanCheckSourceTable."Scan Check Sum Item" then
                    CreateItemLine(ScanCheckLineItem, ScanCheckHeader, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Qty. Outstanding", LineNo);
                if ScanCheckSourceTable."Scan Check Sum Item Colour" then
                    CreateItemColourLine(ScanCheckLineColour, ScanCheckHeader, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."BET FN Colour", WarehouseReceiptLine."Qty. Outstanding", LineNo);
                if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(ScanCheckLineVariant, ScanCheckHeader, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Variant Code", WarehouseReceiptLine."Qty. Outstanding", LineNo);

                //check ident nr. 
                Item.Get(WarehouseReceiptLine."Item No.");
                if Item."BET FN Identification Nos Type" in [Item."BET FN Identification Nos Type"::"Single Ident", Item."BET FN Identification Nos Type"::"Group Ident"] then
                    Error('Identnummern für Wareneingang nicht implementiert')
                /*
                if ItemLedgerEntry_LTT.FindSet() then begin
                  repeat
                    if CreateSKULine(ScanCheckLine_LT,ScanCheckHeader_LT,WarehouseReceiptLine_LT."Item No.",WarehouseReceiptLine_LT."Variant Code",ItemLedgerEntry_LTT."Serial No.",
                                  ItemLedgerEntry_LTT."Lot No.",ItemLedgerEntry_LTT."Qty. Outstanding",WarehouseReceiptLine_LT."Line No.",LineNo_L) then begin
                      AddFieldsFromItemLedgerEntry(ScanCheckLine_LT,ItemLedgerEntry_LTT,1);
                      ScanCheckLine_LT.Modify();
                    end;
                  until ItemLedgerEntry_LTT.Next() = 0;
                end;
                */
                else
                    if CreateSKULine(ScanCheckLine, ScanCheckHeader, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Variant Code", '',
                                  '', WarehouseReceiptLine."Qty. Outstanding", WarehouseReceiptLine."Line No.", LineNo) then begin
                        AddFieldsFromWhseReceiptLine(ScanCheckLine, WarehouseReceiptLine);
                        AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");
                        ScanCheckLine.Modify();
                    end;
            until WarehouseReceiptLine.Next() = 0;
        exit(ScanCheckHeader."Document No.");

    end;

    // TODO refactor!
    local procedure CreateDocumentFromPrintjob(BETFNLabelPrintjobHeader: Record "BET FN Label Print Job Header"): Code[20]
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
    begin
        BETFNScanCheckSourceTable.Get(Database::"BET FN Label Print Job Header");

        //Lagerort muss gefüllt sein, sonst keine Zuordnung im Store Manager möglich
        if BETFNLabelPrintjobHeader."Location Code" = '' then
            exit;

        //Haken muss gesetzt sein
        if not BETFNScanCheckSourceTable."Create also for empty document" then
            exit('');

        CreateDocumentHeader(BETFNScanCheckHeader, Database::"BET FN Label Print Job Header", 0, BETFNLabelPrintjobHeader."No.", '');

        BETFNScanCheckHeader."Store Location Code" := BETFNLabelPrintjobHeader."Location Code";
        BETFNScanCheckHeader."Only Qty. Recorded avail." := true;
        BETFNScanCheckHeader.Modify();

        exit(BETFNScanCheckHeader."Document No.");
    end;

    // TODO refactor!
    local procedure CreateDocumentFromPhysInvRecording(PhysInvtRecordHeader: Record "Phys. Invt. Record Header"): Code[20]
    var
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckLineColour: Record "BET FN Scan Check Line";
        ScanCheckLineItem: Record "BET FN Scan Check Line";
        ScanCheckLineVariant: Record "BET FN Scan Check Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        LineNo: Integer;
    begin
        ScanCheckSourceTable.Get(Database::"Phys. Invt. Record Header");

        PhysInvtRecordLine.Reset();
        PhysInvtRecordLine.SetRange("Order No.", PhysInvtRecordHeader."Order No.");
        PhysInvtRecordLine.SetRange("Recording No.", PhysInvtRecordHeader."Recording No.");
        if PhysInvtRecordLine.IsEmpty() then
            if not ScanCheckSourceTable."Create also for empty document" then
                exit('');

        CreateDocumentHeader(ScanCheckHeader, Database::"Phys. Invt. Record Header", PhysInvtRecordHeader."Recording No.", PhysInvtRecordHeader."Order No.", '');

        ScanCheckHeader."Document Location Code" := PhysInvtRecordHeader."Location Code";
        ScanCheckHeader."Store Location Code" := PhysInvtRecordHeader."Location Code";
        ScanCheckHeader."Only Qty. Recorded avail." := PhysInvtRecordLine.IsEmpty();
        ScanCheckHeader.Modify();

        if PhysInvtRecordLine.FindSet() then
            repeat
                //Summenzeilen
                if ScanCheckSourceTable."Scan Check Sum Item" then
                    CreateItemLine(ScanCheckLineItem, ScanCheckHeader, PhysInvtRecordLine."Item No.", PhysInvtRecordLine.Quantity, LineNo);
                if ScanCheckSourceTable."Scan Check Sum Item Colour" then
                    Error('FN: Farbe auf der Ebene nicht vorhanden');
                //CreateItemColourLine(ScanCheckLineColour_LT,ScanCheckHeader_LT,PhysInvtRecordingLine_LT."Item No.",PhysInvtRecordingLine_LT.Colour,PhysInvtRecordingLine_LT.Quantity,LineNo_L);
                if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(ScanCheckLineVariant, ScanCheckHeader, PhysInvtRecordLine."Item No.", PhysInvtRecordLine."Variant Code", PhysInvtRecordLine.Quantity, LineNo);

                //Prüfe Identnummern - nicht in Schritt 1
                /*
                if TransferReceiptLine_LT."Ident Numbers Type" IN [TransferReceiptLine_LT."Ident Numbers Type"::"Single Ident",TransferReceiptLine_LT."Ident Numbers Type"::"Group Ident"] then begin
                  RetrieveEntriesFromShptRcpt(ItemLedgerEntry_LTT,Database::"Transfer Receipt Line",0,TransferReceiptLine_LT."Document No.",'',0,TransferReceiptLine_LT."Line No.");
                  if ItemLedgerEntry_LTT.FindSet() then begin
                    repeat
                      if CreateSKULine(ScanCheckLine_LT,ScanCheckHeader_LT,TransferReceiptLine_LT."Item No.",TransferReceiptLine_LT."Variant Code",ItemLedgerEntry_LTT."Serial No.",
                                    ItemLedgerEntry_LTT."Lot No.",ItemLedgerEntry_LTT.Quantity,TransferReceiptLine_LT."Line No.",LineNo_L) then begin
                        AddFieldsFromItemLedgerEntry(ScanCheckLine_LT,ItemLedgerEntry_LTT,1);
                        AddSumLineFields(ScanCheckLine_LT,ScanCheckLineItem_LT."Line No.",ScanCheckLineColour_LT."Line No.",ScanCheckLineVariant_LT."Line No.");
                        ScanCheckLine_LT.Modify();
                      end;
                    until ItemLedgerEntry_LTT.Next() = 0;
                  end;
                end else begin
                */
                if CreateSKULine(ScanCheckLine, ScanCheckHeader, PhysInvtRecordLine."Item No.", PhysInvtRecordLine."Variant Code", '',
                              '', PhysInvtRecordLine.Quantity, PhysInvtRecordLine."Line No.", LineNo) then begin
                    AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");
                    ScanCheckLine.Modify();
                end;
            //end;
            until PhysInvtRecordLine.Next() = 0;
        exit(ScanCheckHeader."Document No.");
    end;

    local procedure CreateDocumentFromPurchaseHeader(PurchaseHeader: Record "Purchase Header"): Code[20]
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
        PurchaseLine: Record "Purchase Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        ScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckLineColour: Record "BET FN Scan Check Line";
        ScanCheckLineItem: Record "BET FN Scan Check Line";
        ScanCheckLineVariant: Record "BET FN Scan Check Line";
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
        LineNo: Integer;
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
    begin
        ScanCheckSourceTable.Get(Database::"Purchase Header");

        // Find Lines
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.IsEmpty() then
            if not ScanCheckSourceTable."Create also for empty document" then
                exit('');

        // Create Scan Check Header & Modify fields
        CreateDocumentHeader(ScanCheckHeader, Database::"Purchase Header", GetSourceSubTypeFromPurchaseHeader(PurchaseHeader), PurchaseHeader."No.", '');

        ScanCheckHeader."Document Location Code" := PurchaseHeader."Location Code";
        ScanCheckHeader."Store Location Code" := PurchaseHeader."Location Code";
        ScanCheckHeader."Only Qty. Recorded avail." := PurchaseLine.IsEmpty();

        ScanCheckHeader."Vendor Cr. Memo No." := PurchaseHeader."Vendor Cr. Memo No.";
        ScanCheckHeader."Origin Source Type" := PurchaseHeader."BET FN Source Type";
        ScanCheckHeader."Origin Source No." := PurchaseHeader."BET FN Source No";
        ScanCheckHeader."Origin Source Subtype" := PurchaseHeader."BET FN Source Subtype";

        case ScanCheckHeader."Origin Source Type" of
            //  [pull-back]
            Database::"BET FN Pull Back Scan Request":
                begin
                    BETFNPullBackHeader.LockTable();
                    if BETFNPullBackHeader.Get(ScanCheckHeader."Origin Source No.") then
                        ScanCheckHeader."Add new Lines allowed" := BETFNPullBackHeader."Scan allow only this Items";
                end;
        end;

        case BETFNScanCheckProcessType of
            BETFNScanCheckProcessType::"Shipment":
                ScanCheckHeader."Scan Check Process Type" := ScanCheckHeader."Scan Check Process Type"::"Shipment";
            BETFNScanCheckProcessType::"Invoice":
                ScanCheckHeader."Scan Check Process Type" := ScanCheckHeader."Scan Check Process Type"::Invoice;
            BETFNScanCheckProcessType::"Shipment & Invoice":
                ScanCheckHeader."Scan Check Process Type" := ScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice";
            else
                Error(NotValidTypeErr, BETFNScanCheckProcessType, PurchaseHeader."No.");
        end;

        ScanCheckHeader.Modify();

        // Create Scan Check lines 
        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::"Blanket Order":
                exit(''); // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::"Credit Memo":
                exit(''); // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::Invoice:
                exit(''); // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::Order:
                exit(''); // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::Quote:
                exit(''); // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::"Return Order":

                case BETFNScanCheckProcessType of
                    BETFNScanCheckProcessType::"Shipment", BETFNScanCheckProcessType::"Shipment & Invoice":
                        begin
                            if PurchaseLine.FindSet() then
                                repeat
                                    //sum lines 
                                    if ScanCheckSourceTable."Scan Check Sum Item" then
                                        CreateItemLine(ScanCheckLineItem, ScanCheckHeader, PurchaseLine."No.", PurchaseLine."Outstanding Quantity", LineNo);
                                    if ScanCheckSourceTable."Scan Check Sum Item Colour" then
                                        CreateItemColourLine(ScanCheckLineColour, ScanCheckHeader, PurchaseLine."No.", PurchaseLine."BET FN Colour", PurchaseLine."Outstanding Quantity", LineNo);
                                    if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                                        CreateItemVariantLine(ScanCheckLineVariant, ScanCheckHeader, PurchaseLine."No.", PurchaseLine."Variant Code", PurchaseLine."Outstanding Quantity", LineNo);
                                    if CreateSKULine(ScanCheckLine, ScanCheckHeader, PurchaseLine."No.", PurchaseLine."Variant Code", '',
                                                  '', PurchaseLine."Outstanding Quantity", PurchaseLine."Line No.", LineNo) then begin
                                        AddFieldsFromPurchaseLine(ScanCheckLine, PurchaseLine);
                                        AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");
                                        ScanCheckLine.Modify();
                                    end;
                                until PurchaseLine.Next() = 0;
                            exit(ScanCheckHeader."Document No.")
                        end;

                    BETFNScanCheckProcessType::Invoice:
                        begin
                            if PurchaseLine.FindSet() then
                                repeat
                                    //sum lines 
                                    if ScanCheckSourceTable."Scan Check Sum Item" then
                                        CreateItemLine(ScanCheckLineItem, ScanCheckHeader, PurchaseLine."No.", PurchaseLine."Return Qty. Shipped" - PurchaseLine."Quantity Invoiced", LineNo);
                                    if ScanCheckSourceTable."Scan Check Sum Item Colour" then
                                        CreateItemColourLine(ScanCheckLineColour, ScanCheckHeader, PurchaseLine."No.", PurchaseLine."BET FN Colour", PurchaseLine."Return Qty. Shipped" - PurchaseLine."Quantity Invoiced", LineNo);
                                    if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                                        CreateItemVariantLine(ScanCheckLineVariant, ScanCheckHeader, PurchaseLine."No.", PurchaseLine."Variant Code", PurchaseLine."Return Qty. Shipped" - PurchaseLine."Quantity Invoiced", LineNo);
                                    if CreateSKULine(ScanCheckLine, ScanCheckHeader, PurchaseLine."No.", PurchaseLine."Variant Code", '',
                                                  '', PurchaseLine."Return Qty. Shipped" - PurchaseLine."Quantity Invoiced", PurchaseLine."Line No.", LineNo) then begin
                                        AddFieldsFromPurchaseLine(ScanCheckLine, PurchaseLine);
                                        AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");
                                        ScanCheckLine.Modify();
                                    end;
                                until PurchaseLine.Next() = 0;
                            exit(ScanCheckHeader."Document No.")
                        end;
                end;
        end;
    end;

    local procedure CheckHeaderCreated(SourceType: Integer; SourceSubtype: Option; SourceID: Code[20]; SourceBatchName: Code[10]): Code[20]
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
    begin
        ScanCheckHeader.Reset();
        ScanCheckHeader.SetCurrentKey("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
        ScanCheckHeader.SetRange("Source Type", SourceType);
        ScanCheckHeader.SetRange("Source Subtype", SourceSubtype);
        ScanCheckHeader.SetRange("Source No.", SourceID);
        ScanCheckHeader.SetRange("Source Batch Name", SourceBatchName);
        if ScanCheckHeader.FindFirst() then
            exit(ScanCheckHeader."Document No.")
        else
            exit('');
    end;

    local procedure CreateDocumentHeader(var ScanCheckHeader: Record "BET FN Scan Check Header"; SourceType: Integer; SourceSubtype: Option; SourceID: Code[20]; SourceBatchName: Code[10])
    var
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
    begin
        ScanCheckHeader.Init();
        ScanCheckHeader."Document No." := '';
        ScanCheckHeader.Insert(true);
        ScanCheckHeader."Source Type" := SourceType;
        ScanCheckHeader."Source Subtype" := SourceSubtype;
        ScanCheckHeader."Source No." := SourceID;
        ScanCheckHeader."Source Batch Name" := SourceBatchName;
        if ScanCheckSourceTable.Get(ScanCheckHeader."Source Type") then
            ScanCheckHeader."Add new Lines allowed" := ScanCheckSourceTable."Allow unknown SKU" in [ScanCheckSourceTable."Allow unknown SKU"::Yes, ScanCheckSourceTable."Allow unknown SKU"::OptionalYes];
        ScanCheckHeader.Modify();
    end;

    local procedure CreateItemLine(var ScanCheckLine: Record "BET FN Scan Check Line"; ScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; Qty: Decimal; var LineNo: Integer): Boolean
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Item No.", ItemNo);
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::Item);
        if ScanCheckLine.Find('-') then begin
            ScanCheckLine.Validate("Qty. Expected", ScanCheckLine."Qty. Expected" + Qty);
            ScanCheckLine.Modify();
            exit(false);
        end else begin
            ScanCheckLine.Init();
            ScanCheckLine."Document No." := ScanCheckHeader."Document No.";
            LineNo += 10000;
            ScanCheckLine."Line No." := LineNo;
            AddSourceFields(ScanCheckLine, ScanCheckHeader."Source Type", ScanCheckHeader."Source Subtype", ScanCheckHeader."Source No.",
                                              ScanCheckHeader."Source Batch Name", 0, 0);
            ScanCheckLine.Validate("Item No.", ItemNo);
            ScanCheckLine.Validate("Qty. Expected", Qty);
            ScanCheckLine.Validate("Line Type", ScanCheckLine."Line Type"::Item);
            ScanCheckLine.Insert();
            exit(true);
        end;
    end;

    local procedure CreateItemColourLine(var ScanCheckLine: Record "BET FN Scan Check Line"; ScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; ColourCode: Code[35]; Qty: Decimal; var LineNo: Integer): Boolean
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Item No.", ItemNo);
        ScanCheckLine.SetRange(Colour, ColourCode);
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::Colour);
        if ScanCheckLine.Find('-') then begin
            ScanCheckLine.Validate("Qty. Expected", ScanCheckLine."Qty. Expected" + Qty);
            ScanCheckLine.Modify();
            exit(false);
        end else begin
            ScanCheckLine.Init();
            ScanCheckLine."Document No." := ScanCheckHeader."Document No.";
            LineNo += 10000;
            ScanCheckLine."Line No." := LineNo;
            AddSourceFields(ScanCheckLine, ScanCheckHeader."Source Type", ScanCheckHeader."Source Subtype", ScanCheckHeader."Source No.",
                                              ScanCheckHeader."Source Batch Name", 0, 0);
            ScanCheckLine."Item No." := ItemNo;
            ScanCheckLine.Validate(Colour, ColourCode);
            ScanCheckLine.Validate("Qty. Expected", Qty);
            ScanCheckLine.Validate("Line Type", ScanCheckLine."Line Type"::Colour);
            AddFNFields(ScanCheckLine);
            ScanCheckLine.Insert();
            exit(true);
        end;
    end;

    local procedure CreateItemVariantLine(var ScanCheckLine: Record "BET FN Scan Check Line"; ScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; VariantCode: Code[10]; Qty: Decimal; var LineNo: Integer): Boolean
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Item No.", ItemNo);
        ScanCheckLine.SetRange("Variant Code", VariantCode);
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::Variant);
        if ScanCheckLine.Find('-') then begin
            ScanCheckLine.Validate("Qty. Expected", ScanCheckLine."Qty. Expected" + Qty);
            ScanCheckLine.Modify();
            exit(false);
        end else begin
            ScanCheckLine.Init();
            ScanCheckLine."Document No." := ScanCheckHeader."Document No.";
            LineNo += 10000;
            ScanCheckLine."Line No." := LineNo;
            AddSourceFields(ScanCheckLine, ScanCheckHeader."Source Type", ScanCheckHeader."Source Subtype", ScanCheckHeader."Source No.",
                                              ScanCheckHeader."Source Batch Name", 0, 0);
            ScanCheckLine."Item No." := ItemNo;
            ScanCheckLine.Validate("Variant Code", VariantCode);
            ScanCheckLine.Validate("Qty. Expected", Qty);
            ScanCheckLine.Validate("Line Type", ScanCheckLine."Line Type"::Variant);
            AddFNFields(ScanCheckLine);
            ScanCheckLine.Insert();
            exit(true);
        end;
    end;

    local procedure CreateSKULine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; ScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; VariantCode: Code[10]; SerialNo: Code[20]; LotNo: Code[20]; Qty: Decimal; SourceLineNo: Integer; var LineNo: Integer): Boolean
    begin
        ScanCheckLine_PT.Reset();
        ScanCheckLine_PT.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine_PT.SetRange("Item No.", ItemNo);
        ScanCheckLine_PT.SetRange("Variant Code", VariantCode);
        ScanCheckLine_PT.SetRange("Serial No.", SerialNo);
        ScanCheckLine_PT.SetRange("Lot No.", LotNo);
        ScanCheckLine_PT.SetRange("Line Type", ScanCheckLine_PT."Line Type"::SKU);
        if ScanCheckLine_PT.Find('-') then begin
            ScanCheckLine_PT.Validate("Qty. Expected", ScanCheckLine_PT."Qty. Expected" + Qty);
            ScanCheckLine_PT.Modify();
            exit(false);
        end else begin
            ScanCheckLine_PT.Init();
            ScanCheckLine_PT."Document No." := ScanCheckHeader."Document No.";
            LineNo += 10000;
            ScanCheckLine_PT."Line No." := LineNo;
            AddSourceFields(ScanCheckLine_PT, ScanCheckHeader."Source Type", ScanCheckHeader."Source Subtype", ScanCheckHeader."Source No.",
                                              ScanCheckHeader."Source Batch Name", 0, SourceLineNo);
            ScanCheckLine_PT."Item No." := ItemNo;
            ScanCheckLine_PT.Validate("Variant Code", VariantCode);
            AddFNFields(ScanCheckLine_PT);
            ScanCheckLine_PT.Validate("Line Type", ScanCheckLine_PT."Line Type"::SKU);
            ScanCheckLine_PT.Insert();
            exit(true);
        end;
    end;

    local procedure AddSourceFields(var ScanCheckLine: Record "BET FN Scan Check Line"; Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer)
    begin
        ScanCheckLine."Source Type" := Type;
        ScanCheckLine."Source Subtype" := Subtype;
        ScanCheckLine."Source ID" := ID;
        ScanCheckLine."Source Batch Name" := BatchName;
        ScanCheckLine."Source Prod. Order Line" := ProdOrderLine;
        ScanCheckLine."Source Ref. No." := RefNo;
    end;

    local procedure AddFieldsFromTransOrderLine(var ScanCheckLine: Record "BET FN Scan Check Line"; TransferLine: Record "Transfer Line")
    var
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
    begin
        ScanCheckLine."Location Code" := TransferLine."Transfer-from Code";
        ScanCheckLine."New Location Code" := TransferLine."Transfer-to Code";
        ScanCheckLine."EAN-Code" := TransferLine."BET FN EAN Code";

        case BETFNScanCheckProcessType of
            BETFNScanCheckProcessType::"Shipment":
                ScanCheckLine.Validate("Qty. Expected", TransferLine."Outstanding Quantity");

            BETFNScanCheckProcessType::Receive:
                ScanCheckLine.Validate("Qty. Expected", TransferLine."Quantity Shipped" - TransferLine."Quantity Received");

            else
                Error(NotValidTypeErr, BETFNScanCheckProcessType, TransferLine."Document No.");
        end;


    end;

    local procedure AddFieldsFromTransReceiptLine(var ScanCheckLine: Record "BET FN Scan Check Line"; TransferReceiptLine: Record "Transfer Receipt Line")
    begin
        ScanCheckLine."Location Code" := TransferReceiptLine."Transfer-from Code";
        ScanCheckLine."New Location Code" := TransferReceiptLine."Transfer-to Code";
        ScanCheckLine."EAN-Code" := TransferReceiptLine."BET FN EAN Code";
        ScanCheckLine.Validate("Qty. Expected", TransferReceiptLine.Quantity);
    end;

    local procedure AddFieldsFromWhseReceiptLine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
        ScanCheckLine_PT."Location Code" := WarehouseReceiptLine."Location Code";
        ScanCheckLine_PT."EAN-Code" := WarehouseReceiptLine."BET FN EAN Code";
        ScanCheckLine_PT.Validate("Qty. Expected", WarehouseReceiptLine."Qty. Outstanding");
    end;

    local procedure AddFieldsFromItemLedgerEntry(var ScanCheckLine: Record "BET FN Scan Check Line"; ItemLedgerEntry: Record "Item Ledger Entry"; Factor: Integer)
    begin
        ScanCheckLine."Location Code" := ItemLedgerEntry."BET FN Equation Location Code";
        ScanCheckLine."New Location Code" := ItemLedgerEntry."Location Code";
        ScanCheckLine."EAN-Code" := ItemLedgerEntry."BET FN EAN Code";
        ScanCheckLine.Validate("Qty. Expected", ItemLedgerEntry.Quantity * Factor);
        ScanCheckLine."Serial No." := ItemLedgerEntry."Serial No.";
        ScanCheckLine."Lot No." := ItemLedgerEntry."Lot No.";
        ScanCheckLine."Item Ledger Entry No." := ItemLedgerEntry."Entry No.";
    end;

    local procedure AddFieldsFromPurchaseLine(var ScanCheckLine: Record "BET FN Scan Check Line"; PurchaseLine: Record "Purchase Line")
    var
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
    begin
        ScanCheckLine."Location Code" := PurchaseLine."Location Code";
        case BETFNScanCheckProcessType of
            BETFNScanCheckProcessType::"Shipment", BETFNScanCheckProcessType::"Shipment & Invoice":
                ScanCheckLine.Validate("Qty. Expected", PurchaseLine."Outstanding Quantity");

            BETFNScanCheckProcessType::Invoice:
                ScanCheckLine.Validate("Qty. Expected", PurchaseLine."Return Qty. Shipped" - PurchaseLine."Quantity Invoiced");

            else
                Error(NotValidTypeErr, BETFNScanCheckProcessType, PurchaseLine."Document No.");
        end;

    end;

    local procedure AddFNFields(var ScanCheckLine: Record "BET FN Scan Check Line")
    var
        ItemVariant: Record "Item Variant";
    begin
        if ItemVariant.Get(ScanCheckLine."Item No.", ScanCheckLine."Variant Code") then begin
            ScanCheckLine."Size Run" := ItemVariant."BET FN Size Run";
            ScanCheckLine.Size := ItemVariant."BET FN Size";
            ScanCheckLine.Colour := ItemVariant."BET FN Colour";
            ScanCheckLine."Sequence Size" := ItemVariant."BET FN Sequence Size";
            ScanCheckLine.CalcFields("Colour Description");
            ScanCheckLine."Variant Text" := CopyStr(ScanCheckLine.Colour + ' - ' + ScanCheckLine."Colour Description" + ', ' +
                                                    ScanCheckLine."Size Run" + ' ' + ScanCheckLine.Size, 1, 50);
        end else
            if ScanCheckLine."Line Type" = ScanCheckLine."Line Type"::Colour then begin
                ScanCheckLine.CalcFields("Colour Description");
                ScanCheckLine."Variant Text" := CopyStr(ScanCheckLine.Colour + ' - ' + ScanCheckLine."Colour Description", 1, 50);
            end;
    end;

    local procedure AddSumLineFields(var ScanCheckLine: Record "BET FN Scan Check Line"; SumLineItem: Integer; SumLineColour: Integer; SumLineVariant: Integer)
    begin
        ScanCheckLine."Item Line No." := SumLineItem;
        ScanCheckLine."Item Colour Line No." := SumLineColour;
        ScanCheckLine."Item Variant Line No." := SumLineVariant;
    end;

    #endregion Erstellen

    #region Scannen und Komplettbest.

    procedure ControlScan(Barcode: Code[20]; Cancel: Boolean; Qty: Decimal; ScanCheckHeader: Record "BET FN Scan Check Header"): Integer
    var
        IdentCard: Record "BET FN Identification Card";
        ScanCheckLine: Record "BET FN Scan Check Line";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
        BETFNEAN: Record "BET FN EAN";
        BarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
        VarCode: Code[10];
        ItemNo: Code[20];
        Colour: Code[35];
        SizeRun: Code[10];
        Size: Code[10];
        TableID: Integer;
        NoLineFoundErr: Label 'No line found for item "%1" (colour: "%2", size: "%3 - %4").', Comment = '%1 %2 %3 %4';
        QtyNotValidErr: Label 'Quantity must be 1 for single ident items.';
        UnkownBarcodeErr: Label 'Unknown Barcode "%1"', Comment = '%1';
    begin
        ScanCheckHeader.TestField("Scan Finished", false);

        if Qty = 0 then
            Qty := 1;

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");

        Clear(BarcodeScanMgt);
        TableID := BarcodeScanMgt.CheckBarcode(Barcode, ItemNo, VarCode);

        ScanCheckLine.SetRange("Item No.", ItemNo);
        ScanCheckLine.SetRange("Variant Code", VarCode);
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);

        case TableID of
            Database::"BET FN Identification Card":
                begin
                    IdentCard.Get(Barcode);

                    if IdentCard."Ident Numbers Type" = IdentCard."Ident Numbers Type"::"Single Ident" then begin
                        if Qty <> 1 then
                            Error(QtyNotValidErr);
                        ScanCheckLine.SetRange("Serial No.", Barcode);
                        ScanCheckLine.SetRange("Lot No.", IdentCard."Main Ident No.");
                    end else begin
                        ScanCheckLine.SetRange("Serial No.", '');
                        ScanCheckLine.SetRange("Lot No.", Barcode);
                    end;

                    Colour := IdentCard.Colour;
                    SizeRun := IdentCard."Size Run";
                    Size := IdentCard.Size;
                end;
            Database::"BET FN EAN":
                begin
                    ScanCheckLine.SetRange("Serial No.", '');
                    ScanCheckLine.SetRange("Lot No.", '');

                    BETFNEAN.Get(Barcode);
                    Colour := BETFNEAN."Colour Code";
                    SizeRun := BETFNEAN."Size Run";
                    Size := BETFNEAN.Size;
                end;
            Database::"BET FN Whse. Receipt P. Header":
                begin
                    if not TempBETFNScanCheckLine.IsTemporary() then
                        Error('');
                    TempBETFNScanCheckLine.Reset();
                    TempBETFNScanCheckLine.DeleteAll();

                    ScanCheckLine.SetRange("Serial No.", '');
                    ScanCheckLine.SetRange("Lot No.", '');

                    BETFNWhseReceiptPLine.Reset();
                    BETFNWhseReceiptPLine.SetRange("Document No.", Barcode);
                    if BETFNWhseReceiptPLine.FindSet(false) then
                        repeat
                            BETFNWhseReceiptPHeader.Get(BETFNWhseReceiptPLine."Document No.");
                            ScanCheckLine.SetRange("Item No.", BETFNWhseReceiptPLine."Item No.");
                            ScanCheckLine.SetRange("Variant Code", BETFNWhseReceiptPLine."Variant Code");
                            ScanCheckLine.SetRange("Source Type", Database::"Warehouse Receipt Line");
                            ScanCheckLine.SetRange("Source ID", BETFNWhseReceiptPLine."Whse. Receipt No.");
                            ScanCheckLine.SetRange("Source Ref. No.", BETFNWhseReceiptPLine."Whse. Receipt Line No.");
                            if ScanCheckLine.FindFirst() then begin
                                ScanCheckLine.TestField("Line processed", false);
                                if Cancel then
                                    ScanCheckLine.Validate("Qty. Recorded", ScanCheckLine."Qty. Recorded" - BETFNWhseReceiptPLine.Quantity)
                                else
                                    if (ScanCheckLine."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity) <= ScanCheckLine."Qty. Expected" then
                                        ScanCheckLine.Validate("Qty. Recorded", ScanCheckLine."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity)
                                    else
                                        if BETFNWhseReceiptPHeader."Allow Overship" then
                                            ScanCheckLine.Validate("Qty. Recorded", ScanCheckLine."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity)
                                        else
                                            Error('');
                                ScanCheckLine.Modify();
                            end else begin
                                Clear(Barcode);
                                BETFNEAN.Reset();
                                BETFNEAN.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
                                BETFNEAN.SetRange("Item No.", BETFNWhseReceiptPLine."Item No.");
                                BETFNEAN.SetRange("Variant Code", BETFNWhseReceiptPLine."Variant Code");
                                if BETFNEAN.FindFirst() then
                                    Barcode := BETFNEAN.Code;

                                ItemNo := BETFNWhseReceiptPLine."Item No.";
                                VarCode := BETFNWhseReceiptPLine."Variant Code";
                                if ScanCheckHeader."Add new Lines allowed" and not Cancel then
                                    AddNewLineFromControlScan(ScanCheckLine, ScanCheckHeader, TableID, ItemNo, VarCode, Barcode, BETFNWhseReceiptPLine.Quantity)
                                else
                                    Error(NoLineFoundErr, ItemNo, BETFNEAN."Colour Code", BETFNEAN."Size Run", BETFNEAN.Size);
                            end;
                        until BETFNWhseReceiptPLine.Next() = 0;
                    exit(0);
                end;
            else
                Error(UnkownBarcodeErr, Barcode);
        end;

        if not ScanCheckLine.FindFirst() then begin
            if ScanCheckHeader."Add new Lines allowed" and not Cancel then
                AddNewLineFromControlScan(ScanCheckLine, ScanCheckHeader, TableID, ItemNo, VarCode, Barcode, Qty)
            else
                Error(NoLineFoundErr, ItemNo, Colour, SizeRun, Size);
        end else begin
            ScanCheckLine.TestField("Line processed", false);

            if Cancel then
                ScanCheckLine.Validate("Qty. Recorded", ScanCheckLine."Qty. Recorded" - Qty)
            else
                ScanCheckLine.Validate("Qty. Recorded", ScanCheckLine."Qty. Recorded" + Qty);
            ScanCheckLine.Modify();
        end;
        OnAfterControlScan(ScanCheckLine, Barcode);
        exit(ScanCheckLine."Line No.");
    end;

    local procedure AddNewLineFromControlScan(var ScanCheckLine: Record "BET FN Scan Check Line"; ScanCheckHeader: Record "BET FN Scan Check Header"; TableID: Integer; ItemNo: Code[20]; ItemVariant: Code[10]; Barcode: Code[20]; Qty: Decimal)
    var
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        ScanCheckLineItem: Record "BET FN Scan Check Line";
        ScanCheckLineColour: Record "BET FN Scan Check Line";
        ScanCheckLineVariant: Record "BET FN Scan Check Line";
        ItemVariant_LT: Record "Item Variant";
        BETFNIdentificationCard: Record "BET FN Identification Card";
        LineNo: Integer;
        SerialNo: Code[20];
        LotNo: Code[20];
        EAN: Code[20];
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        if ScanCheckLine.FindLast() then
            LineNo := ScanCheckLine."Line No.";

        //Behandle Summen
        if ScanCheckSourceTable.Get(ScanCheckHeader."Source Type") then begin
            if ScanCheckSourceTable."Scan Check Sum Item" then
                CreateItemLine(ScanCheckLineItem, ScanCheckHeader, ItemNo, 0, LineNo);
            if ScanCheckSourceTable."Scan Check Sum Item Colour" then begin
                ItemVariant_LT.Get(ItemNo, ItemVariant);
                CreateItemColourLine(ScanCheckLineColour, ScanCheckHeader, ItemNo, ItemVariant_LT."BET FN Colour", 0, LineNo);
            end;
            if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                CreateItemVariantLine(ScanCheckLineVariant, ScanCheckHeader, ItemNo, ItemVariant, 0, LineNo);
        end;

        case TableID of
            Database::"BET FN Identification Card":
                begin
                    BETFNIdentificationCard.Get(Barcode);
                    if BETFNIdentificationCard."Ident Numbers Type" = BETFNIdentificationCard."Ident Numbers Type"::"Single Ident" then begin
                        SerialNo := BETFNIdentificationCard."No.";
                        LotNo := BETFNIdentificationCard."Main Ident No.";
                    end else begin
                        SerialNo := '';
                        LotNo := BETFNIdentificationCard."No.";
                    end;
                end;
            Database::"BET FN EAN":
                EAN := Barcode;
        end;

        CreateSKULine(ScanCheckLine, ScanCheckHeader, ItemNo, ItemVariant, SerialNo, LotNo, Qty, 0, LineNo);

        ScanCheckLine."Manually created" := true;
        AddSourceFields(ScanCheckLine, ScanCheckHeader."Source Type", ScanCheckHeader."Source Subtype", ScanCheckHeader."Source No.",
                                          ScanCheckHeader."Source Batch Name", 0, 0);
        ScanCheckLine."Location Code" := ScanCheckHeader."Document Location Code";
        ScanCheckLine."New Location Code" := ScanCheckHeader."New Document Location Code";

        ScanCheckLine."Serial No." := SerialNo;
        ScanCheckLine."Lot No." := LotNo;
        ScanCheckLine."EAN-Code" := EAN;

        AddFNFields(ScanCheckLine);
        AddSumLineFields(ScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.");

        ScanCheckLine."Qty. Expected" := 0;
        ScanCheckLine.Validate("Qty. Recorded", Qty);
        ScanCheckLine.Modify();
    end;


    procedure StartCompleteConfirmation(ScanCheckHeader: Record "BET FN Scan Check Header"; WithConfirm: Boolean)
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        QtyCompleteQst: Label 'Confirm complete quantity in document?';
    begin
        if WithConfirm then
            if not Confirm(QtyCompleteQst, false) then
                exit;

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        if ScanCheckLine.FindSet(true) then
            repeat
                ScanCheckLine.Validate("Qty. Recorded", ScanCheckLine."Qty. Expected");
                ScanCheckLine.Modify();
            until ScanCheckLine.Next() = 0;
    end;

    #endregion Scannen und Komplettbest.

    #region Check, Approve and Finish

    /// <summary>
    /// Wrapper to finish the scan check, post the document with the scanned quantity and delete the scan check afterwards. 
    /// </summary>
    /// <param name="ScanCheckHeader"></param>
    /// <param name="ShowDialog"></param>
    procedure FinishScanPostDocDeleteScan(var ScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean): Boolean
    var
        FinalizeQst: Label 'Do you really want to post the %1 "%2"?', Comment = '%1, %2';
    begin

        if ShowDialog then
            if not Confirm(FinalizeQst, false, GetTableCaption(ScanCheckHeader."Source Type"), ScanCheckHeader."Source No.") then
                exit;

        if not ScanCheckHeader."Scan Finished" then
            FinishScanCheck(ScanCheckHeader, false);

        if not ScanCheckHeader."Approval needed" or ScanCheckHeader."Document is approved" then begin
            PostScanCheck(ScanCheckHeader, false);
            DeleteScanCheck(ScanCheckHeader);
            exit(true);
        end else
            exit(false);
    end;

    procedure FinishScanCheck(var ScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean)
    var
        FinishQst: Label 'Do You really want to finish %1 "%2"?', Comment = '%1 %2';
        ScanAlreadyFinishedErr: Label 'Scan is finished already.';
    begin
        //Finish scan and check if approval is nessessary
        if ScanCheckHeader."Scan Finished" then begin
            if ShowDialog then
                Error(ScanAlreadyFinishedErr);
            exit;
        end;

        if ShowDialog then
            if not Confirm(FinishQst, false, ScanCheckHeader.TableCaption, ScanCheckHeader."Document No.") then
                exit;

        case ScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                CheckApprovalTransferHeader(ScanCheckHeader);
            Database::"Transfer Receipt Header":
                CheckApprovalTransferReceipt(ScanCheckHeader);
            Database::"Warehouse Receipt Header":
                CheckApprovalWarehouseReceipt(ScanCheckHeader);
            //Database::"POS Omnichannel Header": Error('Noch zu programmieren');
            Database::"BET FN Label Print Job Header":
                CheckApprovalPrintjob(ScanCheckHeader);
            Database::"Phys. Invt. Record Header":
                CheckApprovalPhysInvRecording(ScanCheckHeader);
            Database::"Purchase Header":
                CheckApprovalPurchaseHeader(ScanCheckHeader);
        end;
        ScanCheckHeader.Validate("Scan Finished", true);
        ScanCheckHeader.Modify();
    end;

    procedure ReOpenScanCheck(var ScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean)
    var
        NotFinishedErr: Label 'The scan page cannot be reopened because the scan page is not finished!';
        AlreadyPostedErr: Label 'The scan page cannot be reopened because the document to scan for is already posted!';
        ReopenQst: Label 'Do You really want to reopen %1 "%2"?', Comment = '%1 %2';
    begin
        if ShowDialog then
            if not ScanCheckHeader."Scan Finished" then
                Error(NotFinishedErr);

        if ShowDialog then
            if ScanCheckHeader."Document Posted" then
                Error(AlreadyPostedErr);

        if ShowDialog then
            if not Confirm(ReopenQst, false, ScanCheckHeader.TableCaption, ScanCheckHeader."Document No.") then
                exit;

        ScanCheckHeader.Validate("Scan Finished", false);
        if ScanCheckHeader."Approval needed" then
            ScanCheckHeader.Validate("Approval needed", false);
        if ScanCheckHeader."Document is approved" then
            ScanCheckHeader.Validate("Document is approved", false);
        if ScanCheckHeader."Approval Reason" <> '' then
            ScanCheckHeader.Validate("Approval Reason", '');
        ScanCheckHeader.Modify();
    end;

    local procedure CheckApprovalTransferHeader(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        UnknownSKUTxt: Label 'Unknown SKU';
    begin
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Manually created", true);
        ScanCheckLine.SetFilter("Qty. Recorded", '>%1', 0);
        if not ScanCheckLine.IsEmpty() then
            SetApprovalReason(ScanCheckHeader, UnknownSKUTxt);
    end;

    local procedure CheckApprovalTransferReceipt(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        UnknownSKUTxt: Label 'Unknown SKU';
        OvershipmentTxt: Label 'Overshipment';
    begin
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Manually created", true);
        ScanCheckLine.SetFilter("Qty. Recorded", '>%1', 0);
        if not ScanCheckLine.IsEmpty() then
            SetApprovalReason(ScanCheckHeader, UnknownSKUTxt);

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Manually created", false);
        ScanCheckLine.SetFilter("Qty. Difference", '>%1', 0);
        if not ScanCheckLine.IsEmpty() then
            SetApprovalReason(ScanCheckHeader, OvershipmentTxt);
    end;

    local procedure CheckApprovalWarehouseReceipt(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        UnknownSKUTxt: Label 'Unknown SKU';
        OvershipmentTxt: Label 'Overshipment';
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Manually created", true);
        ScanCheckLine.SetFilter("Qty. Recorded", '>%1', 0);
        if not ScanCheckLine.IsEmpty() then
            SetApprovalReason(ScanCheckHeader, UnknownSKUTxt);

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Manually created", false);
        ScanCheckLine.SetFilter("Qty. Difference", '>%1', 0);
        if not ScanCheckLine.IsEmpty() then
            SetApprovalReason(ScanCheckHeader, OvershipmentTxt);
    end;

    local procedure CheckApprovalPrintjob(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        NoVariantErr: Label 'No variant chosen for item %1 %2.', Comment = '%1 %2';
        NoLineFoundErr: Label 'No line found.';
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        if ScanCheckLine.IsEmpty() then
            Error(NoLineFoundErr);

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Variant Code", '');
        if ScanCheckLine.FindFirst() then begin
            ScanCheckLine.CalcFields("Item Description");
            Error(NoVariantErr, ScanCheckLine."Item No.", ScanCheckLine."Item Description");
        end;
    end;

    local procedure CheckApprovalPhysInvRecording(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        NoLineFoundErr: Label 'No line found.';
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        if ScanCheckLine.IsEmpty() then
            Error(NoLineFoundErr);
    end;

    local procedure CheckApprovalPurchaseHeader(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        NoLineFoundErr: Label 'No line found.';
        UnknownSKUTxt: Label 'Unknown SKU';
        OvershipmentTxt: Label 'Overshipment';
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Manually created", true);
        ScanCheckLine.SetFilter("Qty. Recorded", '>%1', 0);
        if not ScanCheckLine.IsEmpty() then
            SetApprovalReason(ScanCheckHeader, UnknownSKUTxt);

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Manually created", false);
        ScanCheckLine.SetFilter("Qty. Difference", '>%1', 0);
        if not ScanCheckLine.IsEmpty() then
            SetApprovalReason(ScanCheckHeader, OvershipmentTxt);

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        if ScanCheckLine.IsEmpty() then
            Error(NoLineFoundErr);
    end;

    local procedure SetApprovalReason(var ScanCheckHeader: Record "BET FN Scan Check Header"; Reason: Text)
    begin
        ScanCheckHeader."Approval needed" := true;
        if ScanCheckHeader."Approval Reason" = '' then
            ScanCheckHeader."Approval Reason" := CopyStr(Reason, 1, 100)
        else
            ScanCheckHeader."Approval Reason" := CopyStr(ScanCheckHeader."Approval Reason" + ' ; ' + Reason, 1, MaxStrLen(ScanCheckHeader."Approval Reason"));
    end;

    procedure ApproveScanCheck(var ScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean)
    var
        ConfResultQst: Label 'You will approve %1 \Confirm scan inputs?', Comment = '%1';
        ScanUnfinishedErr: Label 'Scan must be finished.';
        NoAppNeededErr: Label 'No approval needed.';
    begin
        if not ScanCheckHeader."Scan Finished" then
            if ShowDialog then
                Error(ScanUnfinishedErr)
            else
                exit;

        if not ScanCheckHeader."Approval needed" then
            if ShowDialog then
                Error(NoAppNeededErr)
            else
                exit;

        if ShowDialog then
            if not Confirm(ConfResultQst, false, ScanCheckHeader."Approval Reason".Replace(';', 'and')) then
                exit;

        ScanCheckHeader."Document is approved" := true;
        ScanCheckHeader."Approval Date" := CurrentDateTime();
        ScanCheckHeader."Approval User" := CopyStr(UserId(), 1, 50);
        ScanCheckHeader.Modify();
    end;

    #endregion Check, Approve and Finish

    #region Posting
    procedure PostScanCheck(var ScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean)
    var
        DocPostedErr: Label 'Document already posted.';
        DocNotApprErr: Label 'Document not approved.';
        FinishQst: Label 'Do You really want to post document %1 "%2" with %3 "%4"?', Comment = '%1 %2 %3 %4';
        ScanFinishedErr: Label 'Scan must be finished.';
    begin
        if not ScanCheckHeader."Scan Finished" then
            if ShowDialog then
                Error(ScanFinishedErr)
            else
                exit;

        if ScanCheckHeader."Approval needed" and not ScanCheckHeader."Document is approved" then
            if ShowDialog then
                Error(DocNotApprErr)
            else
                exit;

        if ScanCheckHeader."Document Posted" then
            if ShowDialog then
                Error(DocPostedErr)
            else
                exit;

        if ShowDialog then
            if not Confirm(FinishQst, false, ScanCheckHeader."Source Type", ScanCheckHeader."Source No.", ScanCheckHeader.TableCaption, ScanCheckHeader."Document No.") then
                exit;

        case ScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                PostScanDocTransferHeader(ScanCheckHeader);
            Database::"Transfer Receipt Header":
                PostScanDocTransferReceipt(ScanCheckHeader);
            Database::"Warehouse Receipt Header":
                PostScanDocWarehouseReceipt(ScanCheckHeader);
            //Database::"POS Omnichannel Header": Error('Noch zu programmieren');
            Database::"BET FN Label Print Job Header":
                PostScanDocPrintjob(ScanCheckHeader);
            Database::"Phys. Invt. Record Header":
                PostScanDocPhysInvRecording(ScanCheckHeader);
            Database::"Purchase Header":
                case ScanCheckHeader."Source Subtype" of
                    0: // Blanket Order
                        ;
                    1: // Credit Memo
                        ;
                    2: // Invoice
                        ;
                    3: // Order
                        ;
                    4: // Quote
                        ;
                    5: // Return Order
                        PostScanDocPurchaseHeaderReturnOrder(ScanCheckHeader);
                end;
        end;
        ScanCheckHeader.Validate("Document Posted", true);
        ScanCheckHeader.Modify();
    end;

    local procedure PostScanDocTransferHeader(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine2: Record "BET FN Scan Check Line";
        ScanCheckLine: Record "BET FN Scan Check Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNTransOrdPostRcptFct: Codeunit "BET FN Trans Ord Post Rcpt Fct";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
        Assignable, QtyToAssign : Decimal;
        NewLineNo: Integer;
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
        ProcessLineTxt: Label 'Processing lines';
        NotScannedErr: Label 'Please Scan Items first!';
    begin
        ResetQtyOnLines(ScanCheckHeader);

        // Get and go through all needed scan lines  
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        ScanCheckLine.SetRange("Line processed", false);

        if not ScanCheckLine.FindSet(true) then
            Error(NotScannedErr);

        Clear(DialogMgt);
        DialogMgt.OpenDialog(ScanCheckLine.Count(), ProcessLineTxt);

        TransferHeader.LockTable();
        TransferHeader.Get(ScanCheckLine."Source ID");
        if TransferHeader.Status <> TransferHeader.Status::Open then begin
            TransferHeader.Validate(Status, TransferHeader.Status::Open);
            TransferHeader.Modify()
        end;

        repeat
            // Set scanned qty
            QtyToAssign := ScanCheckLine."Qty. Recorded";

            // Get needed transfer line
            TransferLine.Reset();
            TransferLine.LockTable();
            TransferLine.SetRange("Derived From Line No.", 0);
            TransferLine.SetRange("Document No.", ScanCheckLine."Source ID");
            TransferLine.SetRange("Item No.", ScanCheckLine."Item No.");
            TransferLine.SetRange("Variant Code", ScanCheckLine."Variant Code");
            if not TransferLine.FindFirst() then
                if ScanCheckHeader."Add new Lines allowed" and (ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::Shipment) then begin
                    Clear(TransferLine);
                    NewLineNo := AddNewSourcDocLineFromPostScanCheck(ScanCheckHeader, ScanCheckLine, QtyToAssign);
                    TransferLine.Get(ScanCheckLine."Source ID", NewLineNo);
                end;

            // Fill Qty on Transfer Lines depending on ship vs receive 
            case ScanCheckHeader."Scan Check Process Type" of
                ScanCheckHeader."Scan Check Process Type"::"Shipment":
                    begin
                        // Set max. possible assignable qty 
                        Assignable := TransferLine."Outstanding Quantity";

                        if (Assignable >= QtyToAssign) and (Assignable > 0) then begin
                            TransferLine.Validate("Qty. to Ship", QtyToAssign);
                            QtyToAssign := 0;
                        end else begin
                            TransferLine.Validate("Qty. to Ship", Assignable);
                            QtyToAssign := QtyToAssign - Assignable;
                        end;
                        TransferLine.Modify();
                    end;
                ScanCheckHeader."Scan Check Process Type"::Receive:
                    begin
                        // Set max possible assignable qty 
                        Assignable := TransferLine."Quantity Shipped" - TransferLine."Quantity Received";

                        if (Assignable >= QtyToAssign) and (Assignable > 0) then begin
                            TransferLine.Validate("Qty. to Receive", QtyToAssign);
                            QtyToAssign := 0;
                        end else begin
                            TransferLine.Validate("Qty. to Receive", Assignable);
                            QtyToAssign := QtyToAssign - Assignable;
                        end;
                        TransferLine.Modify();
                    end;
            end;

            ScanCheckLine2.Get(ScanCheckLine."Document No.", ScanCheckLine."Line No.");
            ScanCheckLine2."Line processed" := true;
            ScanCheckLine2.Modify();

            DialogMgt.UpdateDialog(0);
        until ScanCheckLine.Next() = 0;

        // Post Transfer Header with the specfied Qties
        TransferHeader.Get(TransferLine."Document No.");
        case ScanCheckHeader."Scan Check Process Type" of
            ScanCheckHeader."Scan Check Process Type"::"Shipment":
                BETFNTransOrdPostShptFct.CallTransOrdPostShipmentWithSupressedCommit(TransferHeader);
            ScanCheckHeader."Scan Check Process Type"::Receive:
                BETFNTransOrdPostRcptFct.CallTransOrdPostReceiptWithSupressedCommit(TransferHeader);
            else
                Error(NotValidTypeErr, ScanCheckHeader."Scan Check Process Type", TransferHeader."No.");
        end;
        DialogMgt.CloseDialog();
    end;
    // TODO refactor!
    local procedure PostScanDocTransferReceipt(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        IdentCard: Record "BET FN Identification Card";
        ItemJournalLine: Record "Item Journal Line";
        ScanCheckLine2: Record "BET FN Scan Check Line";
        ScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        IdentNoMgmt: Codeunit "BET FN Identification No Mgt";
        LineNo: Integer;
        ProcessLineTxt: Label 'Processing lines';
        NotScannedErr: Label 'Please Scan Items first!';
    begin
        ScanCheckSourceTable.Get(ScanCheckHeader."Source Type");
        ScanCheckSourceTable.TestField("Correction Journal Template");
        ScanCheckSourceTable.TestField("Correction Journal Batch");

        ItemJournalLine.Reset();
        ItemJournalLine.SetRange("Journal Template Name", ScanCheckSourceTable."Correction Journal Template");
        ItemJournalLine.SetRange("Journal Batch Name", ScanCheckSourceTable."Correction Journal Batch");
        if ItemJournalLine.FindLast() then
            LineNo := ItemJournalLine."Line No.";

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetRange("Has Difference", true);
        ScanCheckLine.SetRange("Line processed", false);

        if not ScanCheckLine.FindSet(true) then
            Error(NotScannedErr)

        else begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(ScanCheckLine.Count(), ProcessLineTxt);
            repeat
                LineNo += 10000;

                Clear(ItemJournalLine);
                ItemJournalLine.Init();
                ItemJournalLine.Validate("Journal Template Name", ScanCheckSourceTable."Correction Journal Template");
                ItemJournalLine.Validate("Journal Batch Name", ScanCheckSourceTable."Correction Journal Batch");
                ItemJournalLine."Line No." := LineNo;
                ItemJournalLine.Insert(true);

                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Transfer);
                ItemJournalLine.Validate("Posting Date", WorkDate());
                ItemJournalLine.Validate("Item No.", ScanCheckLine."Item No.");
                ItemJournalLine.Validate("Variant Code", ScanCheckLine."Variant Code");
                if ScanCheckLine."Qty. Difference" > 0 then begin
                    ItemJournalLine.Validate("Location Code", ScanCheckLine."Location Code");
                    ItemJournalLine.Validate("New Location Code", ScanCheckLine."New Location Code");
                end else begin
                    ItemJournalLine.Validate("Location Code", ScanCheckLine."New Location Code");
                    ItemJournalLine.Validate("New Location Code", ScanCheckLine."Location Code");
                end;
                ItemJournalLine.Validate(Quantity, Abs(ScanCheckLine."Qty. Difference"));
                ItemJournalLine.Validate("Posting Date", WorkDate());
                ItemJournalLine.Validate("Document No.", ScanCheckHeader."Document No.");
                ItemJournalLine."BET FN Source Document No" := ScanCheckHeader."Source No.";
                //ItemJournalLine_LT.Validate("Gen. Bus. Posting Group",FashionSetup_LT."Gen. Bus. Posting Group Tr. Di");
                ItemJournalLine."BET FN EAN Code" := ScanCheckLine."EAN-Code";
                ItemJournalLine.Modify();

                Clear(IdentCard);
                if ItemJournalLine."BET FN Identification Nos Type" = ItemJournalLine."BET FN Identification Nos Type"::"Single Ident" then
                    IdentCard.Get(ScanCheckLine."Serial No.");

                if ItemJournalLine."BET FN Identification Nos Type" = ItemJournalLine."BET FN Identification Nos Type"::"Group Ident" then
                    IdentCard.Get(ScanCheckLine."Lot No.");

                Clear(IdentNoMgmt);
                IdentNoMgmt.InsertReservationEntry(ItemJournalLine, IdentCard, Abs(ScanCheckLine."Qty. Difference"));

                ScanCheckLine2.Get(ScanCheckLine."Document No.", ScanCheckLine."Line No.");
                ScanCheckLine2."Line processed" := true;
                ScanCheckLine2.Modify();

                DialogMgt.UpdateDialog(0);

            until ScanCheckLine.Next() = 0;
        end;

        DialogMgt.CloseDialog();
    end;

    local procedure PostScanDocWarehouseReceipt(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine2: Record "BET FN Scan Check Line";
        ScanCheckLine: Record "BET FN Scan Check Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        Assignable, QtyToAssign : Decimal;
        NewLineNo: Integer;
        NoLineFoundErr: Label 'No line found for item %1 variant %2. Please change warehouse receipt manually.', Comment = '%1 %2';
        ProcessLineTxt: Label 'Processing lines';
        NotScannedErr: Label 'Please Scan Items first!';
    begin
        ResetQtyOnLines(ScanCheckHeader);

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        ScanCheckLine.SetRange("Line processed", false);

        if not ScanCheckLine.FindSet(true) then
            Error(NotScannedErr);

        if (ScanCheckHeader."Vendor Shipment No." <> '') and WarehouseReceiptHeader.Get(ScanCheckHeader."Source No.") and
           (ScanCheckHeader."Vendor Shipment No." <> WarehouseReceiptHeader."Vendor Shipment No.") and
           (WarehouseReceiptHeader."BET FN Source Type" = Database::"Purchase Line") then begin
            WarehouseReceiptHeader.Validate("Vendor Shipment No.", ScanCheckHeader."Vendor Shipment No.");
            WarehouseReceiptHeader.Modify();
        end;
        Clear(DialogMgt);
        DialogMgt.OpenDialog(ScanCheckLine.Count(), ProcessLineTxt);

        repeat
            QtyToAssign := ScanCheckLine."Qty. Recorded";

            WarehouseReceiptLine.LockTable();
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("No.", ScanCheckLine."Source ID");
            WarehouseReceiptLine.SetRange("Item No.", ScanCheckLine."Item No.");
            WarehouseReceiptLine.SetRange("Variant Code", ScanCheckLine."Variant Code");
            WarehouseReceiptLine.DeleteQtyToReceive(WarehouseReceiptLine);
            if not WarehouseReceiptLine.FindFirst() then // "Over-Receipt Quantity".Validate(): TestField("Source Document", "Source Document"::"Purchase Order"); 
                if ScanCheckHeader."Add new Lines allowed" then begin
                    Clear(WarehouseReceiptLine);
                    NewLineNo := AddNewSourcDocLineFromPostScanCheck(ScanCheckHeader, ScanCheckLine, QtyToAssign);
                    WarehouseReceiptLine.Get(ScanCheckLine."Source ID", NewLineNo);
                end;
            //Prüfen, ob ggf. bereits zugewiesene Mengen
            Assignable := WarehouseReceiptLine.Quantity - WarehouseReceiptLine."Qty. to Receive";

            if (Assignable >= QtyToAssign) and (Assignable > 0) then begin
                WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine."Qty. to Receive" + QtyToAssign);
                QtyToAssign := 0;
            end else begin
                WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
                QtyToAssign := QtyToAssign - Assignable;
            end;
            WarehouseReceiptLine.Modify();

            //Erhöhe Menge auf der letzen Zeile
            if QtyToAssign > 0 then begin
                WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
                WarehouseReceiptHeader."BET FN Allowance Overship" := true;
                WarehouseReceiptHeader.Modify();
                WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine."Qty. to Receive" + QtyToAssign);
                WarehouseReceiptLine.Modify();
                QtyToAssign := 0;
            end;

            //TODO - Neue Zeile einfügen - kann über R5079411 gemacht werden, wenn Preise bekannt sind
            if QtyToAssign > 0 then
                Error(NoLineFoundErr, ScanCheckLine."Item No.", ScanCheckLine."Variant Code");

            ScanCheckLine2.Get(ScanCheckLine."Document No.", ScanCheckLine."Line No.");
            ScanCheckLine2."Line processed" := true;
            ScanCheckLine2.Modify();

            DialogMgt.UpdateDialog(0);

        until ScanCheckLine.Next() = 0;

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", ScanCheckLine."Source ID");
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);

        DialogMgt.CloseDialog();
    end;

    // TODO refactor!
    local procedure PostScanDocPrintjob(var ScanCheckHeader: Record "BET FN Scan Check Header")
    // var
    //     Printjob_LT: Record "BET FN Label Print Job Header";
    //     ScanCheckLine_LT: Record "BET FN Scan Check Line";
    //     DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
    //     Text003_L: Label 'No line found for item %1 variant %2. Please change warehouse receipt manually.';
    //     Text002_L: Label 'Verarbeite Zeilen';
    //      NotScannedErr: Label 'Please Scan Items first!';
    begin
        //wird gerade umgestellt
        // Printjob_LT.Get(ScanCheckHeader_PT."Source ID");
        // ScanCheckLine_LT.Reset();
        // ScanCheckLine_LT.SetRange("Document No.",ScanCheckHeader_PT."Document No.");
        // ScanCheckLine_LT.SetRange("Line Type",ScanCheckLine_LT."Line Type"::SKU);
        // ScanCheckLine_LT.SetFilter("Qty. Recorded",'<>%1',0);
        // ScanCheckLine_LT.SetRange("Line processed",false);
        // if ScanCheckLine_LT.FindSet(true,false) then begin
        //  Clear(DialogMgt_LC);
        //  DialogMgt_LC.OpenDialog(ScanCheckLine_LT.Count(),Text002_L);
        //  repeat
        //    CreatePrintjob_LC.InsertItemToPrintjob(Printjob_LT,ScanCheckLine_LT."Item No.",ScanCheckHeader_PT."Store Location Code",ScanCheckLine_LT.Colour,ScanCheckLine_LT."Size Run",
        //                                           ScanCheckLine_LT.Size,1,ScanCheckLine_LT."Qty. Recorded");
        //    DialogMgt_LC.UpdateDialog(0);
        //  until ScanCheckLine_LT.Next() = 0;
        //  Printjob_LT.Status := Printjob_LT.Status::Prepared;
        //  Printjob_LT.Modify();
        // end;
        // DialogMgt_LC.CloseDialog;
    end;

    // TODO refactor!
    local procedure PostScanDocPhysInvRecording(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        PhysInvtRecordingHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordingLine: Record "Phys. Invt. Record Line";
        ScanCheckLine2: Record "BET FN Scan Check Line";
        ScanCheckLine: Record "BET FN Scan Check Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        Barcode: Code[20];
        QtyToAssign: Decimal;
        BarcodeNotFoundErr: Label 'No Barcode found in line %1', Comment = '%1';
        ProcessLineTxt: Label 'Processing lines';
        NotScannedErr: Label 'Please Scan Items first!';
    begin
        PhysInvtRecordingHeader.Get(ScanCheckHeader."Source No.", ScanCheckHeader."Source Subtype");
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        ScanCheckLine.SetRange("Line processed", false);

        if not ScanCheckLine.FindSet(true) then
            Error(NotScannedErr)

        else begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(ScanCheckLine.Count(), ProcessLineTxt);

            repeat
                QtyToAssign := ScanCheckLine."Qty. Recorded";

                if ScanCheckLine."Source Ref. No." <> 0 then
                    if PhysInvtRecordingLine.Get(ScanCheckLine."Source ID", ScanCheckLine."Source Subtype", ScanCheckLine."Source Ref. No.") then begin
                        PhysInvtRecordingLine.Validate(Quantity, QtyToAssign);
                        PhysInvtRecordingLine.Modify();
                        QtyToAssign := 0;
                    end;

                if QtyToAssign <> 0 then begin  //Neue Zeile oder Zeile nicht gefunden - Einfügen über Scanfunktion
                    Barcode := GetBarcodeFromScanCheckLine(ScanCheckLine);
                    if Barcode = '' then
                        Error(BarcodeNotFoundErr, ScanCheckLine."Line No.");
                    //TODO ??BarcodeScanMgt_LC.InsertEANFromBarcodeToINVRecording(Barcode_L,PhysInvtRecordingHeader_LT,false,'',QtyToAssign_L);
                    QtyToAssign := 0;
                end;

                ScanCheckLine2.Get(ScanCheckLine."Document No.", ScanCheckLine."Line No.");
                ScanCheckLine2."Line processed" := true;
                ScanCheckLine2.Modify();

                DialogMgt.UpdateDialog(0);

            until ScanCheckLine.Next() = 0;
            //TODO ??PhysInvtRecFinish_LC.Run(PhysInvtRecordingHeader_LT);
        end;

        DialogMgt.CloseDialog();
    end;

    local procedure PostScanDocPurchaseHeaderReturnOrder(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        ScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckLine2: Record "BET FN Scan Check Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        PurchPostPrint: Codeunit "Purch.-Post + Print";
        Assignable, QtyToAssign : Decimal;
        NewLineNo: Integer;
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
        ProcessLineTxt: Label 'Processing lines';
        NotScannedErr: Label 'Please Scan Items first!';
    begin
        ResetQtyOnLines(ScanCheckHeader);

        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        ScanCheckLine.SetRange("Line processed", false);

        if not ScanCheckLine.FindSet(true) then
            Error(NotScannedErr);

        Clear(DialogMgt);
        DialogMgt.OpenDialog(ScanCheckLine.Count(), ProcessLineTxt);

        PurchaseHeader.LockTable();
        PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", ScanCheckLine."Source ID");
        if PurchaseHeader.Status <> PurchaseHeader.Status::Open then begin
            PurchaseHeader.Validate(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.Modify()
        end;

        repeat
            QtyToAssign := ScanCheckLine."Qty. Recorded";

            PurchaseLine.Reset();
            PurchaseLine.LockTable();
            PurchaseLine.SetRange("Document No.", ScanCheckLine."Source ID");
            PurchaseLine.SetRange("Document Type", GetPurchaseHeaderTypeFromSourceSubType(ScanCheckHeader));
            PurchaseLine.SetRange("No.", ScanCheckLine."Item No.");
            PurchaseLine.SetRange("Variant Code", ScanCheckLine."Variant Code");

            // Create a new line on the source document if the user is allowed to scan an unknown SKU
            if not PurchaseLine.FindFirst() then
                if ScanCheckHeader."Add new Lines allowed" and (ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::Shipment) then begin
                    PurchaseLine.Reset();
                    NewLineNo := AddNewSourcDocLineFromPostScanCheck(ScanCheckHeader, ScanCheckLine, QtyToAssign);
                    PurchaseLine.Get(GetPurchaseHeaderTypeFromSourceSubType(ScanCheckHeader), ScanCheckLine."Source ID", NewLineNo);
                end;

            // Set the scanned Qty on the Return Order Lines
            case ScanCheckHeader."Scan Check Process Type" of
                ScanCheckHeader."Scan Check Process Type"::"Shipment", ScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice":
                    begin
                        // Set max. possible assignable qty 
                        Assignable := PurchaseLine."Outstanding Quantity";

                        if (Assignable >= QtyToAssign) and (Assignable > 0) then begin
                            PurchaseLine.Validate("Return Qty. to Ship", QtyToAssign);
                            QtyToAssign := 0;
                        end else begin
                            PurchaseLine.Validate("Return Qty. to Ship", Assignable);
                            QtyToAssign := QtyToAssign - Assignable;

                            // if Overshippment is allowed, modify total quantity and add remaining QtyToAssign to Qty. To Ship
                            BETFNScanCheckSourceTable.Get(Database::"Purchase Header");
                            if BETFNScanCheckSourceTable."Allow Overship" then begin
                                PurchaseLine.Validate("BET FN Quantity To Overship", PurchaseLine."BET FN Quantity To Overship" + QtyToAssign);
                                PurchaseLine.Validate(Quantity, PurchaseLine.Quantity + QtyToAssign);
                                QtyToAssign := 0;
                            end;
                        end;
                        PurchaseLine.Modify();
                    end;
                ScanCheckHeader."Scan Check Process Type"::Invoice:
                    begin
                        // Set max possible assignable qty 
                        Assignable := PurchaseLine."Return Qty. Shipped" - PurchaseLine."Quantity Invoiced";
                        if (Assignable >= QtyToAssign) and (Assignable > 0) then begin
                            PurchaseLine.Validate("Qty. to Invoice", QtyToAssign);
                            QtyToAssign := 0;
                        end else begin
                            PurchaseLine.Validate("Qty. to Invoice", Assignable);
                            QtyToAssign := QtyToAssign - Assignable;
                        end;
                        PurchaseLine.Modify();
                    end;
            end;

            ScanCheckLine2.Get(ScanCheckLine."Document No.", ScanCheckLine."Line No.");
            ScanCheckLine2."Line processed" := true;
            ScanCheckLine2.Modify();

            DialogMgt.UpdateDialog(0);
        until ScanCheckLine.Next() = 0;

        // Post the Return Order
        case ScanCheckHeader."Scan Check Process Type" of
            ScanCheckHeader."Scan Check Process Type"::Shipment:
                begin
                    PurchaseHeader.Ship := true;
                    PurchaseHeader.Invoice := false;
                    PurchaseHeader.Modify();

                    BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
                    PurchPostPrint.PrintShip(PurchaseHeader);
                end;
            ScanCheckHeader."Scan Check Process Type"::Invoice:
                begin
                    PurchaseHeader.Ship := false;
                    PurchaseHeader.Invoice := true;
                    PurchaseHeader.Validate("Vendor Cr. Memo No.", ScanCheckHeader."Vendor Cr. Memo No.");
                    PurchaseHeader.Modify();

                    BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
                    PurchPostPrint.PrintInvoice(PurchaseHeader);
                end;
            ScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice":
                begin
                    PurchaseHeader.Ship := true;
                    PurchaseHeader.Invoice := true;
                    PurchaseHeader.Validate("Vendor Cr. Memo No.", ScanCheckHeader."Vendor Cr. Memo No.");
                    PurchaseHeader.Modify();

                    BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
                    PurchPostPrint.PrintShip(PurchaseHeader);
                    PurchPostPrint.PrintInvoice(PurchaseHeader);
                end;
            else
                Error(NotValidTypeErr, ScanCheckHeader."Scan Check Process Type", PurchaseLine."Document No.");
        end;
        DialogMgt.CloseDialog();
    end;

    #endregion Posting


    #region Create new source document lines 

    local procedure AddNewSourcDocLineFromPostScanCheck(var ScanCheckHeader: Record "BET FN Scan Check Header"; var ScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal): Integer
    begin
        case ScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                exit(AddNewLineForTransferHeader(ScanCheckLine, QtyToAssign));
            Database::"Transfer Receipt Header":
                ;// AddNewLineForTransferReceipt(ScanCheckHeader);
            Database::"Warehouse Receipt Header":
                exit(AddNewLineForWarehouseReceipt(ScanCheckLine, QtyToAssign));
            //Database::"POS Omnichannel Header": Error('Noch zu programmieren');
            Database::"BET FN Label Print Job Header":
                ;// AddNewLineForPrintjob(ScanCheckHeader);
            Database::"Phys. Invt. Record Header":
                ;// AddNewLineForPhysInvRecording(ScanCheckHeader);
            Database::"Purchase Header":
                exit(AddNewLineForPurchaseHeader(ScanCheckHeader, ScanCheckLine, QtyToAssign));
        end;
    end;

    local procedure AddNewLineForTransferHeader(var ScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal): Integer
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        NextLineNo: Integer;
    begin
        Clear(TransferLine);
        TransferLine.Reset();
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetRange("Document No.", ScanCheckLine."Source ID");
        TransferLine.SetRange("Item No.", ScanCheckLine."Item No.");
        TransferLine.SetRange("Variant Code", ScanCheckLine."Variant Code");
        if not TransferLine.IsEmpty() then
            exit;

        TransferHeader.Reset();
        TransferHeader.SetRange("No.", ScanCheckLine."Source ID");
        if not TransferHeader.FindFirst() then
            exit;

        if (TransferHeader.Status <> TransferHeader.Status::Open) then begin
            TransferHeader.Validate(Status, TransferHeader.Status::Open);
            TransferHeader.Modify();
        end;

        TransferLine.Reset();
        TransferLine.LockTable();
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetRange("Document No.", ScanCheckLine."Source ID");
        if TransferLine.FindLast() then
            NextLineNo := TransferLine."Line No." + 10000
        else
            NextLineNo := 10000;

        TransferLine.Init();
        TransferLine.Validate("Document No.", ScanCheckLine."Source ID");
        TransferLine.Validate("Line No.", NextLineNo);
        TransferLine.Validate("Item No.", ScanCheckLine."Item No.");
        TransferLine.Validate("Variant Code", ScanCheckLine."Variant Code");
        TransferLine.Validate(Quantity, QtyToAssign);
        TransferLine.Insert();
        exit(TransferLine."Line No.");
    end;

    local procedure AddNewLineForWarehouseReceipt(var ScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal): Integer
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NextLineNo: Integer;
    begin
        Clear(WarehouseReceiptLine);
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", ScanCheckLine."Source ID");
        WarehouseReceiptLine.SetRange("Item No.", ScanCheckLine."Item No.");
        WarehouseReceiptLine.SetRange("Variant Code", ScanCheckLine."Variant Code");
        if not WarehouseReceiptLine.IsEmpty() then
            exit;

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.LockTable();
        WarehouseReceiptLine.SetRange("No.", ScanCheckLine."Source ID");
        if WarehouseReceiptLine.FindLast() then
            NextLineNo := WarehouseReceiptLine."Line No." + 10000
        else
            NextLineNo := 10000;

        WarehouseReceiptLine.Init();
        WarehouseReceiptLine.Validate("No.", ScanCheckLine."Source ID");
        WarehouseReceiptLine.Validate("Line No.", NextLineNo);
        WarehouseReceiptLine.Validate("Item No.", ScanCheckLine."Item No.");
        WarehouseReceiptLine.Validate("Variant Code", ScanCheckLine."Variant Code");
        WarehouseReceiptLine.Validate(Quantity, QtyToAssign);
        WarehouseReceiptLine.Insert();
        exit(WarehouseReceiptLine."Line No.");
    end;

    local procedure AddNewLineForPurchaseHeader(ScanCheckHeader: Record "BET FN Scan Check Header"; var ScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal): Integer
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        NextLineNo: Integer;
        ReturnReasonCode: Code[10];
    begin
        Clear(PurchaseLine);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", ScanCheckLine."Source ID");
        PurchaseLine.SetRange("Document Type", GetPurchaseHeaderTypeFromSourceSubType(ScanCheckHeader));
        PurchaseLine.SetRange("No.", ScanCheckLine."Item No.");
        PurchaseLine.SetRange("Variant Code", ScanCheckLine."Variant Code");
        if not PurchaseLine.IsEmpty() then
            exit;

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("No.", ScanCheckLine."Source ID");
        PurchaseHeader.SetRange("Document Type", GetPurchaseHeaderTypeFromSourceSubType(ScanCheckHeader));
        if not PurchaseHeader.FindFirst() then
            exit;

        if (PurchaseHeader.Status <> PurchaseHeader.Status::Open) then begin
            PurchaseHeader.Validate(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.Modify();
        end;

        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::"Blanket Order":
                exit; // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::"Credit Memo":
                exit; // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::Invoice:
                exit; // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::Order:
                exit; // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::Quote:
                exit; // NOT IMPLEMENTED!
            PurchaseHeader."Document Type"::"Return Order":
                begin
                    PurchaseLine.Reset();
                    PurchaseLine.LockTable();
                    PurchaseLine.SetRange("Document No.", ScanCheckLine."Source ID");
                    PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::"Return Order");
                    if PurchaseLine.FindLast() then begin
                        NextLineNo := PurchaseLine."Line No." + 10000;
                        ReturnReasonCode := PurchaseLine."Return Reason Code";
                    end else
                        NextLineNo := 10000;

                    PurchaseLine.Init();
                    PurchaseLine.Validate("Document No.", ScanCheckLine."Source ID");
                    PurchaseLine.Validate("Document Type", PurchaseLine."Document Type"::"Return Order");
                    PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
                    PurchaseLine.Validate("Line No.", NextLineNo);
                    PurchaseLine.Validate("No.", ScanCheckLine."Item No.");
                    PurchaseLine.Validate("Variant Code", ScanCheckLine."Variant Code");
                    PurchaseLine.Validate("Return Reason Code", ReturnReasonCode);
                    PurchaseLine.Validate(Quantity, QtyToAssign);
                    PurchaseLine.Insert();
                    exit(PurchaseLine."Line No.");
                end;
        end;
    end;

    #endregion Create new source document lines 

    #region Kopiert aus CU 6503

    procedure RetrieveEntriesFromShptRcpt(var TempItemLedgerEntry: Record "Item Ledger Entry"; Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer)
    var
        ItemEntryRelation: Record "Item Entry Relation";
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        // retrieves a data set of Item Ledger Entries (Posted Shipments/Receipts) - ohne Setfunktion

        if not TempItemLedgerEntry.IsTemporary() then
            exit;

        TempItemLedgerEntry.Reset();
        TempItemLedgerEntry.DeleteAll();

        ItemEntryRelation.SetCurrentKey("Source ID", "Source Type");
        ItemEntryRelation.SetRange("Source Type", Type);
        ItemEntryRelation.SetRange("Source Subtype", Subtype);
        ItemEntryRelation.SetRange("Source ID", ID);
        ItemEntryRelation.SetRange("Source Batch Name", BatchName);
        ItemEntryRelation.SetRange("Source Prod. Order Line", ProdOrderLine);
        ItemEntryRelation.SetRange("Source Ref. No.", RefNo);
        if ItemEntryRelation.FindSet() then
            repeat
                ItemLedgerEntry.Get(ItemEntryRelation."Item Entry No.");
                TempItemLedgerEntry := ItemLedgerEntry;
                TempItemLedgerEntry.Insert();
            until ItemEntryRelation.Next() = 0;
    end;

    #endregion Kopiert aus CU 6503

    #region Hilfsfunktionen

    local procedure OpenScanCheck(DocumentNo: Code[20])
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckBrick: Page "BET FN Scan Check Brick";
    begin
        if ScanCheckHeader.Get(DocumentNo) then begin
            ScanCheckBrick.SetHeader(ScanCheckHeader);
            ScanCheckBrick.Run();
        end
    end;

    procedure OpenScanCheckList(SourceTable: Integer; SourceSubType: Option)
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
    begin
        ScanCheckHeader.FilterGroup(2);
        ScanCheckHeader.SetRange("Source Type", SourceTable);
        ScanCheckHeader.SetRange("Source Subtype", SourceSubType);
        ScanCheckHeader.FilterGroup(0);

        Page.Run(0, ScanCheckHeader);
    end;

    procedure GetTableCaption(TableNo: Integer): Text
    var
        RecordRef: RecordRef;
    begin
        if TableNo = 0 then
            exit('');

        RecordRef.Open(TableNo);
        exit(RecordRef.Caption());
    end;

    local procedure GetBarcodeFromScanCheckLine(ScanCheckLine: Record "BET FN Scan Check Line"): Code[20]
    begin
        case true of
            ScanCheckLine."Serial No." <> '':
                exit(ScanCheckLine."Serial No.");
            ScanCheckLine."Lot No." <> '':
                exit(ScanCheckLine."Lot No.");
            ScanCheckLine."EAN-Code" <> '':
                exit(ScanCheckLine."EAN-Code");
            else
                exit('');
        end;
    end;

    procedure ExistsScanDocumentPostAbout(DocumentNo: Code[20]; ShowError: Boolean): Boolean
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
        DocExistingErr: Label 'There is a scan document. Please use it for the posting.';
    begin
        // if scan check lines exists dont post document without the scan check doc
        ScanCheckHeader.Reset();
        ScanCheckHeader.SetCurrentKey("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
        ScanCheckHeader.SetRange("Source No.", DocumentNo);
        if ScanCheckHeader.IsEmpty() then
            exit(false);

        if ShowError then
            Error(DocExistingErr)
        else
            exit(true);
    end;

    procedure DeleteScanCheck(BETFNScanCheckHeader: Record "BET FN Scan Check Header"): Boolean
    begin
        if BETFNScanCheckHeader."Document Posted" and BETFNScanCheckHeader."Scan Finished" then begin
            BETFNScanCheckHeader.Delete(true);
            exit(true)
        end;
        exit(false);
    end;

    procedure DeleteScanCheck(SourceType: Integer; SourceSubType: Option; SourceNo: Code[20]; ShowDialog: Boolean): Boolean
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        DeleteScanDocumentQst: Label 'Do you really want to delete the Scan Check Document %1 for the document no. "%2"', Comment = '%1, %2';
        NoScanDocFoundMsg: Label 'Could not find any Scan Check Document for your current document';
    begin
        BETFNScanCheckHeader.Reset();
        BETFNScanCheckHeader.SetRange("Source Type", SourceType);
        BETFNScanCheckHeader.SetRange("Source Subtype", SourceSubType);
        BETFNScanCheckHeader.SetRange("Source No.", SourceNo);
        if BETFNScanCheckHeader.FindFirst() then
            if Confirm(DeleteScanDocumentQst, false, BETFNScanCheckHeader."Document No.", SourceNo) then
                exit(BETFNScanCheckHeader.Delete(true))
            else
                exit(false)
        else begin
            Message(NoScanDocFoundMsg);
            exit(false);
        end;
    end;

    [Obsolete('#26273 Pending removal - replaced by DeleteScanCheck(ScanCheckHeader)', '22.1')]
    procedure DeleteScanCheck(DocumentNo: Code[20]): Boolean
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
    begin
        ScanCheckHeader.SetRange("Source No.", DocumentNo);
        ScanCheckHeader.SetCurrentKey("Source No.", "Source Type", "Source Subtype", "Source Batch Name");

        if ScanCheckHeader.FindFirst() then
            if ScanCheckHeader."Document Posted" and ScanCheckHeader."Scan Finished" then begin
                ScanCheckHeader.Delete(true);
                exit(true)
            end;
        exit(false);
    end;

    /// <summary>
    /// Modifies the Qty to Ship and Qty to Receive fields to only post the scanned amount!
    /// </summary>
    /// <param name="ScanCheckHeader"></param>
    local procedure ResetQtyOnLines(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        LineModified: Boolean;
    begin
        case ScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                begin
                    TransferHeader.Reset();
                    TransferHeader.Get(ScanCheckHeader."Source No.");

                    TransferLine.SetRange("Document No.", TransferHeader."No.");
                    TransferLine.SetRange("Derived From Line No.", 0);
                    if TransferLine.FindSet(true) then
                        repeat
                            LineModified := false;

                            if TransferLine."Qty. to Ship" > 0 then begin
                                TransferLine.Validate("Qty. to Ship", 0);
                                TransferLine.Validate("Qty. to Ship (Base)", 0);
                                LineModified := true
                            end;

                            if TransferLine."Qty. to Receive" > 0 then begin
                                TransferLine.Validate("Qty. to Receive", 0);
                                TransferLine.Validate("Qty. to Receive (Base)", 0);
                                LineModified := true
                            end;

                            if LineModified then
                                TransferLine.Modify();
                        until TransferLine.Next() = 0;
                end;
            Database::"Transfer Receipt Header":
                ; // Not Needed Yet!
            Database::"Warehouse Receipt Header":
                begin
                    WarehouseReceiptHeader.Reset();
                    WarehouseReceiptHeader.Get(ScanCheckHeader."Source No.");

                    WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
                    if WarehouseReceiptLine.FindSet(true) then
                        repeat
                            LineModified := false;

                            if WarehouseReceiptLine."Qty. to Receive" > 0 then begin
                                WarehouseReceiptLine.Validate("Qty. to Receive", 0);
                                WarehouseReceiptLine.Validate("Qty. to Receive (Base)", 0);
                                LineModified := true
                            end;

                            if LineModified then
                                WarehouseReceiptLine.Modify();
                        until WarehouseReceiptLine.Next() = 0;
                end;
            Database::"BET FN Label Print Job Header":
                ; // Not Needed Yet!
            Database::"Phys. Invt. Record Header":
                ; // Not Needed Yet!
            Database::"Purchase Header": // For Return Order Only!

                case ScanCheckHeader."Source Subtype" of
                    0: //Blanket Order
                        ; // Not Needed Yet
                    1: //Credit Memo
                        ; // Not Needed Yet
                    2: //Invoice 
                        ; // Not Needed Yet
                    3: //Order 
                        ; // Not Needed Yet
                    4: //Quote 
                        ; // Not Needed Yet
                    5: // Return Order 
                        begin
                            PurchaseHeader.Reset();
                            PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", ScanCheckHeader."Source No.");

                            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type"::"Return Order");
                            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                            if PurchaseLine.FindSet(true) then
                                repeat
                                    LineModified := false;

                                    if PurchaseLine."Return Qty. to Ship" > 0 then begin
                                        PurchaseLine.Validate("Return Qty. to Ship", 0);
                                        PurchaseLine.Validate("Return Qty. to Ship (Base)", 0);
                                        LineModified := true
                                    end;

                                    if PurchaseLine."Qty. to Receive" > 0 then begin
                                        PurchaseLine.Validate("Qty. to Receive", 0);
                                        PurchaseLine.Validate("Qty. to Receive (Base)", 0);
                                        LineModified := true
                                    end;

                                    if LineModified then
                                        PurchaseLine.Modify();

                                until PurchaseLine.Next() = 0;
                        end;
                end;
        end;
    end;

    /// <summary>
    /// Opens an option window where the user can choose whether to scan inbound or outbound. Also it checks if a new scan check has to be created.
    /// </summary>
    /// <param name="ScanDocumentNo"></param>
    /// <param name="OpenPage"></param>
    /// <returns></returns>
    local procedure GetPostingOptionMenuWindow(SourceType: Integer; var ScanDocumentNo: Code[20]; var OpenPage: Boolean): Boolean
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
        Selection: Integer;
        InstructionTxt: Label 'Select an option for which you want to scan:';
        TransferOptionTxt: Label 'Shipment,Receive';
        PurchaseOptionTxt: Label 'Shipment, Invoice, Shipment & Invoice';
        DefaultValue: Integer;
        HideDialog, IsHandled, Result : Boolean;
    begin
        if not OpenPage then
            exit(true);

        DefaultValue := 1;

        case SourceType of
            Database::"Transfer Header":
                begin
                    OnBeforeTransferHeaderOptionSelection(SourceType, BETFNScanCheckProcessType, ScanDocumentNo, DefaultValue, Selection, HideDialog, Result, IsHandled);
                    // Obsolete:
#pragma warning disable AL0432
                    OnBeforeSelectTransferHeaderOption(IsHandled, DefaultValue, HideDialog, Result);
#pragma warning restore AL0432
                    if IsHandled then
                        exit(Result);

                    if not HideDialog then
                        Selection := StrMenu(TransferOptionTxt, DefaultValue, InstructionTxt);

                    case Selection of
                        0: // Cancel
                            begin
                                OpenPage := false;
                                exit(false);
                            end;
                        1: // Shipment
                            begin
                                BETFNScanCheckProcessType := BETFNScanCheckProcessType::"Shipment";

                                // Del Scan Check for receive if user wants to scan shipment.
                                if ScanDocumentNo <> '' then begin
                                    ScanCheckHeader.Get(ScanDocumentNo);
                                    if ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::Receive then
                                        if not ScanCheckHeader.IsEmpty() then begin
                                            ScanCheckHeader.Delete(true);
                                            ScanDocumentNo := '';
                                            exit(true);
                                        end;
                                end
                            end;
                        2: // Receive
                            begin
                                BETFNScanCheckProcessType := BETFNScanCheckProcessType::Receive;

                                // Del Scan Check for shippment if user wants to scan receive.
                                if ScanDocumentNo <> '' then begin
                                    ScanCheckHeader.Get(ScanDocumentNo);
                                    if ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::"Shipment" then
                                        if not ScanCheckHeader.IsEmpty() then begin
                                            ScanCheckHeader.Delete(true);
                                            ScanDocumentNo := '';
                                            exit(true);
                                        end;
                                end
                            end;
                    end;
                end;
            Database::"Purchase Header":
                begin
                    OnBeforePurchaseHeaderOptionSelection(SourceType, BETFNScanCheckProcessType, ScanDocumentNo, DefaultValue, Selection, HideDialog, Result, IsHandled);
#pragma warning disable AL0432
                    OnBeforeSelectPurchaseHeaderOption(IsHandled, DefaultValue, HideDialog, Result);
#pragma warning restore AL0432
                    if IsHandled then
                        exit(Result);

                    if not HideDialog then
                        Selection := StrMenu(PurchaseOptionTxt, DefaultValue, InstructionTxt);

                    case Selection of
                        0: // Cancel
                            begin
                                OpenPage := false;
                                exit(false);
                            end;
                        1: // Shipment
                            begin
                                BETFNScanCheckProcessType := BETFNScanCheckProcessType::"Shipment";

                                // Del Scan Check for invoice or shipment & invoice if user wants to scan shipment.
                                if ScanDocumentNo <> '' then begin
                                    ScanCheckHeader.Get(ScanDocumentNo);
                                    if (ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::Invoice)
                                    or (ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice") then
                                        if not ScanCheckHeader.IsEmpty() then begin
                                            ScanCheckHeader.Delete(true);
                                            ScanDocumentNo := '';
                                            exit(true);
                                        end;
                                end
                            end;
                        2: // Invocie
                            begin
                                BETFNScanCheckProcessType := BETFNScanCheckProcessType::Invoice;

                                // Del Scan Check for shipment or shipment & invoice if user wants to scan invoice.
                                if ScanDocumentNo <> '' then begin
                                    ScanCheckHeader.Get(ScanDocumentNo);
                                    if (ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::"Shipment")
                                    or (ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice") then
                                        if not ScanCheckHeader.IsEmpty() then begin
                                            ScanCheckHeader.Delete(true);
                                            ScanDocumentNo := '';
                                            exit(true);
                                        end;
                                end
                            end;
                        3: // Shipment & Invoice
                            begin
                                BETFNScanCheckProcessType := BETFNScanCheckProcessType::"Shipment & Invoice";

                                // Del Scan Check for shipment or invoice if user wants to scan shippment & invoice.
                                if ScanDocumentNo <> '' then begin
                                    ScanCheckHeader.Get(ScanDocumentNo);
                                    if (ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::"Shipment")
                                    or (ScanCheckHeader."Scan Check Process Type" = ScanCheckHeader."Scan Check Process Type"::Invoice) then
                                        if not ScanCheckHeader.IsEmpty() then begin
                                            ScanCheckHeader.Delete(true);
                                            ScanDocumentNo := '';
                                            exit(true);
                                        end;
                                end
                            end;
                    end;
                end;
            else
                exit(false); // NOT IMPLEMENTED
        end;
        exit(true);
    end;

    /// <summary>
    /// Maps the Option field "Source Subtype" of the Scan Check Header With the Document Type of the Purchase Order.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <returns></returns>
    procedure GetSourceSubTypeFromPurchaseHeader(PurchaseHeader: Record "Purchase Header"): Option
    begin
        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::"Blanket Order":
                exit(0);
            PurchaseHeader."Document Type"::"Credit Memo":
                exit(1);
            PurchaseHeader."Document Type"::Invoice:
                exit(2);
            PurchaseHeader."Document Type"::Order:
                exit(3);
            PurchaseHeader."Document Type"::Quote:
                exit(4);
            PurchaseHeader."Document Type"::"Return Order":
                exit(5);
        end;
    end;

    local procedure GetPurchaseHeaderTypeFromSourceSubType(ScanCheckHeader: Record "BET FN Scan Check Header") PurchaseHeaderType: Enum "Purchase Document Type"
    begin
        case ScanCheckHeader."Source Subtype" of
            0:
                exit(PurchaseHeaderType::"Blanket Order");
            1:
                exit(PurchaseHeaderType::"Credit Memo");
            2:
                exit(PurchaseHeaderType::Invoice);
            3:
                exit(PurchaseHeaderType::Order);
            4:
                exit(PurchaseHeaderType::Quote);
            5:
                exit(PurchaseHeaderType::"Return Order");
        end;
    end;

    #endregion Hilfsfunktionen

    #region Events

    [Obsolete('#28056 Pending removal - replaced by event ShowSizeCaption', '22.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeSelectTransferHeaderOption(var IsHandled: Boolean; DefaultValue: Integer; HideDialog: Boolean; Result: Boolean)
    begin
    end;

    [Obsolete('#28056 Pending removal - replaced by event ShowSizeCaption', '22.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeSelectPurchaseHeaderOption(var IsHandled: Boolean; DefaultValue: Integer; HideDialog: Boolean; Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterControlScan(var ScanCheckLine_LT: Record "BET FN Scan Check Line"; Barcode_P: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTransferHeaderOptionSelection(SourceType: Integer; BETFNScanCheckProcessType: Enum "BET FN Scan Check Process Type"; var ScanDocumentNo: Code[20]; var DefaultValue: Integer; var Selection: Integer; var HideDialog: Boolean; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePurchaseHeaderOptionSelection(SourceType: Integer; BETFNScanCheckProcessType: Enum "BET FN Scan Check Process Type"; var ScanDocumentNo: Code[20]; var DefaultValue: Integer; var Selection: Integer; var HideDialog: Boolean; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    #endregion Events
}