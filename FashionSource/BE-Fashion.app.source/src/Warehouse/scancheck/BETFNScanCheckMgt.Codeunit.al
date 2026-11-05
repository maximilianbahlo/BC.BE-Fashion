/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
codeunit 5407673 "BET FN Scan Check Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Identification Card" = r,
        tabledata "BET FN Pull Back Header" = r,
        tabledata "BET FN Pull Back Scan Request" = rm,
        tabledata "BET FN Restacking Scan Request" = rm,
        tabledata "BET FN Scan Check Header" = rmid,
        tabledata "BET FN Scan Check Line" = rmid,
        tabledata "BET FN Scan Check Source Table" = r,
        tabledata "BET FN Whse. Receipt P. Header" = r,
        tabledata "BET FN Whse. Receipt P. Line" = r,
        tabledata "Item" = r,
        tabledata "Item Entry Relation" = r,
        tabledata "Item Journal Line" = rmi,
        tabledata "Item Ledger Entry" = rid,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r,
        tabledata "Phys. Invt. Record Header" = r,
        tabledata "Phys. Invt. Record Line" = rm,
        tabledata "Posted Whse. Receipt Header" = r,
        tabledata "Purchase Header" = rm,
        tabledata "Purchase Line" = rmi,
        tabledata "Reservation Entry" = rm,
        tabledata "Transfer Header" = rm,
        tabledata "Transfer Line" = rmi,
        tabledata "Transfer Receipt Header" = r,
        tabledata "Transfer Receipt Line" = r,
        tabledata "Transfer Shipment Header" = r,
        tabledata "Warehouse Receipt Header" = rm,
        tabledata "Warehouse Receipt Line" = rm;

    var
        TempBETFNScanCheckLine: Record "BET FN Scan Check Line" temporary;
        BETFNScanCheckProcessType: Enum "BET FN Scan Check Process Type";

    #region Create Scan

    procedure CreateScanDocument(Variant: Variant; OpenPage: Boolean): Code[20]
    var
        LabelPrintJobHeader: Record "BET FN Label Print Job Header";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PurchaseHeader: Record "Purchase Header";
        TransferHeader: Record "Transfer Header";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        RecordRef: RecordRef;
        ScanDocumentNo: Code[20];
        InputNoTValidErr: Label 'You can only use tables for input.';
        TableNotValidErr: Label 'Table %1 has to be implemented.', Comment = '%1';
        IsHandled: Boolean;
    begin
        if not Variant.IsRecord() then
            Error(InputNoTValidErr);

        RecordRef.GetTable(Variant);

        case RecordRef.Number() of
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
            else begin
                OnCreateScanDocumentBySourceTableElse(BETFNScanCheckProcessType, RecordRef, ScanDocumentNo, OpenPage, IsHandled);
                if not IsHandled then
                    Error(TableNotValidErr, RecordRef.Number());
            end;
        end;

        if OpenPage then
            OpenScanCheck(ScanDocumentNo);

        exit(ScanDocumentNo);
    end;

    local procedure CreateDocumentFromTransferOrder(TransferHeader: Record "Transfer Header"): Code[20]
    var
        BETFNPullBackHeader: Record "BET FN Pull Back Header";
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLineColour: Record "BET FN Scan Check Line";
        BETFNScanCheckLineItem: Record "BET FN Scan Check Line";
        BETFNScanCheckLineVariant: Record "BET FN Scan Check Line";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        TransferLine: Record "Transfer Line";
        LineNo: Integer;
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';

    begin
        GetScanCheckSourceTable(BETFNScanCheckSourceTable, Database::"Transfer Header");

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        if TransferLine.IsEmpty() then
            if not BETFNScanCheckSourceTable."Create also for empty document" then
                exit('');

        CreateDocumentHeader(BETFNScanCheckHeader, Database::"Transfer Header", 0, TransferHeader."No.", '');

        BETFNScanCheckHeader."Document Location Code" := TransferHeader."Transfer-from Code";
        BETFNScanCheckHeader."New Document Location Code" := TransferHeader."Transfer-to Code";
        BETFNScanCheckHeader."Store Location Code" := TransferHeader."Transfer-from Code";
        BETFNScanCheckHeader."Only Qty. Recorded avail." := TransferLine.IsEmpty();
        BETFNScanCheckHeader."Origin Source Type" := TransferHeader."BET FN Source Type";
        BETFNScanCheckHeader."Origin Source Type2" := TransferHeader."BET FN Source Type2";
        BETFNScanCheckHeader."Origin Source No." := TransferHeader."BET FN Source No";
        BETFNScanCheckHeader."Origin Source Subtype" := TransferHeader."BET FN Source Subtype";

        case BETFNScanCheckHeader."Origin Source Type" of
            //  [pull-back]
            Database::"BET FN Pull Back Scan Request":
                begin
                    BETFNPullBackHeader.ReadIsolation(BETFNPullBackHeader.ReadIsolation::UpdLock);

                    if BETFNPullBackHeader.Get(BETFNScanCheckHeader."Origin Source No.") then
                        BETFNScanCheckHeader."Add new Lines allowed" := not BETFNPullBackHeader."Scan allow only this Items";
                end;
        end;

        case BETFNScanCheckProcessType of
            BETFNScanCheckProcessType::Shipment:
                BETFNScanCheckHeader."Scan Check Process Type" := BETFNScanCheckHeader."Scan Check Process Type"::Shipment;
            BETFNScanCheckProcessType::Receive:
                BETFNScanCheckHeader."Scan Check Process Type" := BETFNScanCheckHeader."Scan Check Process Type"::Receive;
            else
                Error(NotValidTypeErr, BETFNScanCheckProcessType, TransferHeader."No.");
        end;
        BETFNScanCheckHeader.Modify();

        if TransferLine.FindSet() then
            repeat
                //sum lines 
                case BETFNScanCheckHeader."Scan Check Process Type" of
                    BETFNScanCheckHeader."Scan Check Process Type"::Shipment: // --> Take Outstanding Quantity
                        begin
                            if BETFNScanCheckSourceTable."Scan Check Sum Item" then
                                CreateItemLine(BETFNScanCheckLineItem, BETFNScanCheckHeader, TransferLine."Item No.", TransferLine."Outstanding Quantity", LineNo);
                            if BETFNScanCheckSourceTable."Scan Check Sum Item Colour" then
                                CreateItemColourLine(BETFNScanCheckLineColour, BETFNScanCheckHeader, TransferLine."Item No.", TransferLine."BET FN Colour", TransferLine."Outstanding Quantity", LineNo);
                            if BETFNScanCheckSourceTable."Scan Check Sum Item Variant" then
                                CreateItemVariantLine(BETFNScanCheckLineVariant, BETFNScanCheckHeader, TransferLine."Item No.", TransferLine."Variant Code", TransferLine."Outstanding Quantity", LineNo);
                            if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, TransferLine."Item No.", TransferLine."Variant Code", '',
                                          '', TransferLine."Outstanding Quantity", TransferLine."Line No.", LineNo) then begin
                                AddFieldsFromTransOrderLine(BETFNScanCheckLine, TransferLine);
                                AddSumLineFields(BETFNScanCheckLine, BETFNScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", 0);
                                BETFNScanCheckLine.Modify();
                            end;
                        end;
                    BETFNScanCheckHeader."Scan Check Process Type"::Receive: // --> Take Quantity Shipped - Quantity Received
                        begin
                            if BETFNScanCheckSourceTable."Scan Check Sum Item" then
                                CreateItemLine(BETFNScanCheckLineItem, BETFNScanCheckHeader, TransferLine."Item No.", TransferLine."Quantity Shipped" - TransferLine."Quantity Received", LineNo);
                            if BETFNScanCheckSourceTable."Scan Check Sum Item Colour" then
                                CreateItemColourLine(BETFNScanCheckLineColour, BETFNScanCheckHeader, TransferLine."Item No.", TransferLine."BET FN Colour", TransferLine."Quantity Shipped" - TransferLine."Quantity Received", LineNo);
                            if BETFNScanCheckSourceTable."Scan Check Sum Item Variant" then
                                CreateItemVariantLine(BETFNScanCheckLineVariant, BETFNScanCheckHeader, TransferLine."Item No.", TransferLine."Variant Code", TransferLine."Quantity Shipped" - TransferLine."Quantity Received", LineNo);
                            if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, TransferLine."Item No.", TransferLine."Variant Code", '',
                                          '', TransferLine."Quantity Shipped" - TransferLine."Quantity Received", TransferLine."Line No.", LineNo) then begin
                                AddFieldsFromTransOrderLine(BETFNScanCheckLine, TransferLine);
                                AddSumLineFields(BETFNScanCheckLine, BETFNScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", 0);
                                BETFNScanCheckLine.Modify();
                            end;
                        end;
                end;
            until TransferLine.Next() = 0;
        exit(BETFNScanCheckHeader."Document No.");
    end;

    // TODO refactor!
    local procedure CreateDocumentFromTransferReceipt(TransferReceiptHeader: Record "Transfer Receipt Header"): Code[20]
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLineColour: Record "BET FN Scan Check Line";
        BETFNScanCheckLineVariant: Record "BET FN Scan Check Line";
        BETFNScanCheckLineIdent: Record "BET FN Scan Check Line";
        ScanCheckLineItem: Record "BET FN Scan Check Line";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        TempItemLedgerEntry: Record "Item Ledger Entry" temporary;
        TransferReceiptLine: Record "Transfer Receipt Line";
        LineNo: Integer;
    begin
        GetScanCheckSourceTable(BETFNScanCheckSourceTable, Database::"Transfer Receipt Header");

        TransferReceiptLine.Reset();
        TransferReceiptLine.SetRange("Document No.", TransferReceiptHeader."No.");
        if TransferReceiptLine.IsEmpty() then
            if not BETFNScanCheckSourceTable."Create also for empty document" then
                exit('');

        CreateDocumentHeader(BETFNScanCheckHeader, Database::"Transfer Receipt Header", 0, TransferReceiptHeader."No.", '');

        BETFNScanCheckHeader."Document Location Code" := TransferReceiptHeader."Transfer-from Code";
        BETFNScanCheckHeader."New Document Location Code" := TransferReceiptHeader."Transfer-to Code";
        BETFNScanCheckHeader."Store Location Code" := TransferReceiptHeader."Transfer-to Code";
        BETFNScanCheckHeader."Only Qty. Recorded avail." := TransferReceiptLine.IsEmpty();
        BETFNScanCheckHeader.Modify();

        if TransferReceiptLine.FindSet() then
            repeat
                //Summenzeilen
                if BETFNScanCheckSourceTable."Scan Check Sum Item" then
                    CreateItemLine(ScanCheckLineItem, BETFNScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine.Quantity, LineNo);
                if BETFNScanCheckSourceTable."Scan Check Sum Item Colour" then
                    CreateItemColourLine(BETFNScanCheckLineColour, BETFNScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."BET FN Colour", TransferReceiptLine.Quantity, LineNo);
                if BETFNScanCheckSourceTable."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(BETFNScanCheckLineVariant, BETFNScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."Variant Code", TransferReceiptLine.Quantity, LineNo);

                //Prüfe Identnummern
                if TransferReceiptLine."BET FN Ident Nos Type Enum" in [TransferReceiptLine."BET FN Ident Nos Type Enum"::"Single Ident", TransferReceiptLine."BET FN Ident Nos Type Enum"::"Group Ident"] then begin
                    RetrieveEntriesFromShptRcpt(TempItemLedgerEntry, Database::"Transfer Receipt Line", 0, TransferReceiptLine."Document No.", '', 0, TransferReceiptLine."Line No.");
                    if TempItemLedgerEntry.FindSet() then
                        repeat
                            if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."Variant Code", CopyStr(TempItemLedgerEntry."Serial No.", 1, 20),
                                          CopyStr(TempItemLedgerEntry."Lot No.", 1, 20), TempItemLedgerEntry.Quantity, TransferReceiptLine."Line No.", LineNo) then begin
                                AddFieldsFromItemLedgerEntry(BETFNScanCheckLine, TempItemLedgerEntry, 1);
                                AddSumLineFields(BETFNScanCheckLine, ScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", 0);
                                BETFNScanCheckLine.Modify();
                            end;

                            if CreateIdentLine(BETFNScanCheckLine, BETFNScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."Variant Code", CopyStr(TempItemLedgerEntry."Serial No.", 1, 20),
                                          CopyStr(TempItemLedgerEntry."Lot No.", 1, 20), TempItemLedgerEntry.Quantity, TransferReceiptLine."Line No.", LineNo) then begin
                                AddFieldsFromItemLedgerEntry(BETFNScanCheckLineIdent, TempItemLedgerEntry, 1);
                                AddSumLineFields(BETFNScanCheckLineIdent, ScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", BETFNScanCheckLine."Line No.");
                                BETFNScanCheckLineIdent.Modify();
                            end;
                        until TempItemLedgerEntry.Next() = 0;
                end else
                    if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, TransferReceiptLine."Item No.", TransferReceiptLine."Variant Code", '',
                                  '', TransferReceiptLine.Quantity, TransferReceiptLine."Line No.", LineNo) then begin
                        AddFieldsFromTransReceiptLine(BETFNScanCheckLine, TransferReceiptLine);
                        AddSumLineFields(BETFNScanCheckLine, ScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", 0);
                        BETFNScanCheckLine.Modify();
                    end;
            until TransferReceiptLine.Next() = 0;
        exit(BETFNScanCheckHeader."Document No.");
    end;

    local procedure CreateDocumentFromWarehouseReceipt(WarehouseReceiptHeader: Record "Warehouse Receipt Header"): Code[20]
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLineColour: Record "BET FN Scan Check Line";
        BETFNScanCheckLineItem: Record "BET FN Scan Check Line";
        BETFNScanCheckLineVariant: Record "BET FN Scan Check Line";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        LineNo: Integer;
    begin
        GetScanCheckSourceTable(BETFNScanCheckSourceTable, Database::"Warehouse Receipt Header");

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        if WarehouseReceiptLine.IsEmpty() then
            if not BETFNScanCheckSourceTable."Create also for empty document" then
                exit('');

        CreateDocumentHeader(BETFNScanCheckHeader, Database::"Warehouse Receipt Header", 0, WarehouseReceiptHeader."No.", '');

        BETFNScanCheckHeader."Document Location Code" := WarehouseReceiptHeader."Location Code";
        BETFNScanCheckHeader."Store Location Code" := WarehouseReceiptHeader."Location Code";
        BETFNScanCheckHeader."Only Qty. Recorded avail." := WarehouseReceiptLine.IsEmpty();
        if WarehouseReceiptHeader."BET FN Source Type" = Database::"Purchase Line" then
            BETFNScanCheckHeader."Vendor Shipment No." := WarehouseReceiptHeader."Vendor Shipment No.";
        BETFNScanCheckHeader."Origin Source Type" := WarehouseReceiptHeader."BET FN Source Type";
        BETFNScanCheckHeader."Origin Source Type2" := WarehouseReceiptHeader."BET FN TO Source Type2";
        BETFNScanCheckHeader."Origin Source No." := WarehouseReceiptHeader."BET FN Source No";
        BETFNScanCheckHeader."Origin Source Subtype" := WarehouseReceiptHeader."BET FN Source Subtype";
        BETFNScanCheckHeader.Modify();

        if WarehouseReceiptLine.FindSet() then
            repeat
                // sum lines
                if BETFNScanCheckSourceTable."Scan Check Sum Item" then
                    CreateItemLine(BETFNScanCheckLineItem, BETFNScanCheckHeader, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Qty. Outstanding", LineNo);
                if BETFNScanCheckSourceTable."Scan Check Sum Item Colour" then
                    CreateItemColourLine(BETFNScanCheckLineColour, BETFNScanCheckHeader, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."BET FN Colour", WarehouseReceiptLine."Qty. Outstanding", LineNo);
                if BETFNScanCheckSourceTable."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(BETFNScanCheckLineVariant, BETFNScanCheckHeader, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Variant Code", WarehouseReceiptLine."Qty. Outstanding", LineNo);

                if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Variant Code", '',
                                 '', WarehouseReceiptLine."Qty. Outstanding", WarehouseReceiptLine."Line No.", LineNo) then begin
                    AddFieldsFromWhseReceiptLine(BETFNScanCheckLine, WarehouseReceiptLine);
                    AddSumLineFields(BETFNScanCheckLine, BETFNScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", 0);
                    BETFNScanCheckLine.Modify();
                end;
            until WarehouseReceiptLine.Next() = 0;
        exit(BETFNScanCheckHeader."Document No.");

    end;

    // TODO refactor!
    local procedure CreateDocumentFromPrintjob(BETFNLabelPrintjobHeader: Record "BET FN Label Print Job Header"): Code[20]
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
    begin
        GetScanCheckSourceTable(BETFNScanCheckSourceTable, Database::"BET FN Label Print Job Header");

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
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLineColour: Record "BET FN Scan Check Line";
        BETFNScanCheckLineItem: Record "BET FN Scan Check Line";
        BETFNScanCheckLineVariant: Record "BET FN Scan Check Line";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        Item: Record "Item";
        LineNo: Integer;
        ColourLevelNotAvailableErr: Label 'FN: Colour is not available on this level.';
        IdentNosPhysInvNotImplementedErr: Label 'Identification numbers for physical inventory are not implemented.';
    begin
        GetScanCheckSourceTable(BETFNScanCheckSourceTable, Database::"Phys. Invt. Record Header");

        PhysInvtRecordLine.Reset();
        PhysInvtRecordLine.SetRange("Order No.", PhysInvtRecordHeader."Order No.");
        PhysInvtRecordLine.SetRange("Recording No.", PhysInvtRecordHeader."Recording No.");
        if PhysInvtRecordLine.IsEmpty() then
            if not BETFNScanCheckSourceTable."Create also for empty document" then
                exit('');

        CreateDocumentHeader(BETFNScanCheckHeader, Database::"Phys. Invt. Record Header", PhysInvtRecordHeader."Recording No.", PhysInvtRecordHeader."Order No.", '');

        BETFNScanCheckHeader."Document Location Code" := PhysInvtRecordHeader."Location Code";
        BETFNScanCheckHeader."Store Location Code" := PhysInvtRecordHeader."Location Code";
        BETFNScanCheckHeader."Only Qty. Recorded avail." := PhysInvtRecordLine.IsEmpty();
        BETFNScanCheckHeader.Modify();

        if PhysInvtRecordLine.FindSet() then
            repeat
                //Summenzeilen
                if BETFNScanCheckSourceTable."Scan Check Sum Item" then
                    CreateItemLine(BETFNScanCheckLineItem, BETFNScanCheckHeader, PhysInvtRecordLine."Item No.", PhysInvtRecordLine.Quantity, LineNo);
                if BETFNScanCheckSourceTable."Scan Check Sum Item Colour" then
                    Error(ColourLevelNotAvailableErr);
                //CreateItemColourLine(ScanCheckLineColour_LT,ScanCheckHeader_LT,PhysInvtRecordingLine_LT."Item No.",PhysInvtRecordingLine_LT.Colour,PhysInvtRecordingLine_LT.Quantity,LineNo_L);
                if BETFNScanCheckSourceTable."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(BETFNScanCheckLineVariant, BETFNScanCheckHeader, PhysInvtRecordLine."Item No.", PhysInvtRecordLine."Variant Code", PhysInvtRecordLine.Quantity, LineNo);
                //check ident nr. 
                Item.Get(PhysInvtRecordLine."Item No.");
                if Item."BET FN Ident Nos Type Enum" in [Item."BET FN Ident Nos Type Enum"::"Single Ident", Item."BET FN Ident Nos Type Enum"::"Group Ident"] then
                    Error(IdentNosPhysInvNotImplementedErr);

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
                if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, PhysInvtRecordLine."Item No.", PhysInvtRecordLine."Variant Code", '',
                              '', PhysInvtRecordLine.Quantity, PhysInvtRecordLine."Line No.", LineNo) then begin
                    AddSumLineFields(BETFNScanCheckLine, BETFNScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", 0);
                    BETFNScanCheckLine.Modify();
                end;
            //end;
            until PhysInvtRecordLine.Next() = 0;
        exit(BETFNScanCheckHeader."Document No.");
    end;

    local procedure CreateDocumentFromPurchaseHeader(PurchaseHeader: Record "Purchase Header"): Code[20]
    var
        BETFNBETFNPullBackHeader: Record "BET FN Pull Back Header";
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLineColour: Record "BET FN Scan Check Line";
        BETFNScanCheckLineItem: Record "BET FN Scan Check Line";
        BETFNScanCheckLineVariant: Record "BET FN Scan Check Line";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        BETFNPurchaseLine: Record "Purchase Line";
        LineNo: Integer;
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
    begin
        GetScanCheckSourceTable(BETFNScanCheckSourceTable, Database::"Purchase Header");

        // Find Lines
        BETFNPurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        BETFNPurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if BETFNPurchaseLine.IsEmpty() then
            if not BETFNScanCheckSourceTable."Create also for empty document" then
                exit('');

        // Create Scan Check Header & Modify fields
        CreateDocumentHeader(BETFNScanCheckHeader, Database::"Purchase Header", GetSourceSubTypeFromPurchaseHeader(PurchaseHeader), PurchaseHeader."No.", '');

        BETFNScanCheckHeader."Document Location Code" := PurchaseHeader."Location Code";
        BETFNScanCheckHeader."Store Location Code" := PurchaseHeader."Location Code";
        BETFNScanCheckHeader."Only Qty. Recorded avail." := BETFNPurchaseLine.IsEmpty();

        BETFNScanCheckHeader."Vendor Cr. Memo No." := PurchaseHeader."Vendor Cr. Memo No.";
        BETFNScanCheckHeader."Origin Source Type" := PurchaseHeader."BET FN Source Type";
        BETFNScanCheckHeader."Origin Source No." := PurchaseHeader."BET FN Source No";
        BETFNScanCheckHeader."Origin Source Subtype" := PurchaseHeader."BET FN Source Subtype";

        case BETFNScanCheckHeader."Origin Source Type" of
            //  [pull-back]
            Database::"BET FN Pull Back Scan Request":
                begin
                    BETFNBETFNPullBackHeader.ReadIsolation(BETFNBETFNPullBackHeader.ReadIsolation::UpdLock);

                    if BETFNBETFNPullBackHeader.Get(BETFNScanCheckHeader."Origin Source No.") then
                        BETFNScanCheckHeader."Add new Lines allowed" := not BETFNBETFNPullBackHeader."Scan allow only this Items";
                end;
        end;

        case BETFNScanCheckProcessType of
            BETFNScanCheckProcessType::Shipment:
                BETFNScanCheckHeader."Scan Check Process Type" := BETFNScanCheckHeader."Scan Check Process Type"::Shipment;
            BETFNScanCheckProcessType::Invoice:
                BETFNScanCheckHeader."Scan Check Process Type" := BETFNScanCheckHeader."Scan Check Process Type"::Invoice;
            BETFNScanCheckProcessType::"Shipment & Invoice":
                BETFNScanCheckHeader."Scan Check Process Type" := BETFNScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice";
            else
                Error(NotValidTypeErr, BETFNScanCheckProcessType, PurchaseHeader."No.");
        end;

        BETFNScanCheckHeader.Modify();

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
                    BETFNScanCheckProcessType::Shipment, BETFNScanCheckProcessType::"Shipment & Invoice":
                        begin
                            if BETFNPurchaseLine.FindSet() then
                                repeat
                                    //sum lines 
                                    if BETFNScanCheckSourceTable."Scan Check Sum Item" then
                                        CreateItemLine(BETFNScanCheckLineItem, BETFNScanCheckHeader, BETFNPurchaseLine."No.", BETFNPurchaseLine."Outstanding Quantity", LineNo);
                                    if BETFNScanCheckSourceTable."Scan Check Sum Item Colour" then
                                        CreateItemColourLine(BETFNScanCheckLineColour, BETFNScanCheckHeader, BETFNPurchaseLine."No.", BETFNPurchaseLine."BET FN Colour", BETFNPurchaseLine."Outstanding Quantity", LineNo);
                                    if BETFNScanCheckSourceTable."Scan Check Sum Item Variant" then
                                        CreateItemVariantLine(BETFNScanCheckLineVariant, BETFNScanCheckHeader, BETFNPurchaseLine."No.", BETFNPurchaseLine."Variant Code", BETFNPurchaseLine."Outstanding Quantity", LineNo);
                                    if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, BETFNPurchaseLine."No.", BETFNPurchaseLine."Variant Code", '',
                                                  '', BETFNPurchaseLine."Outstanding Quantity", BETFNPurchaseLine."Line No.", LineNo) then begin
                                        AddFieldsFromPurchaseLine(BETFNScanCheckLine, BETFNPurchaseLine);
                                        AddSumLineFields(BETFNScanCheckLine, BETFNScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", 0);
                                        BETFNScanCheckLine.Modify();
                                    end;
                                until BETFNPurchaseLine.Next() = 0;
                            exit(BETFNScanCheckHeader."Document No.")
                        end;

                    BETFNScanCheckProcessType::Invoice:
                        begin
                            if BETFNPurchaseLine.FindSet() then
                                repeat
                                    //sum lines 
                                    if BETFNScanCheckSourceTable."Scan Check Sum Item" then
                                        CreateItemLine(BETFNScanCheckLineItem, BETFNScanCheckHeader, BETFNPurchaseLine."No.", BETFNPurchaseLine."Return Qty. Shipped" - BETFNPurchaseLine."Quantity Invoiced", LineNo);
                                    if BETFNScanCheckSourceTable."Scan Check Sum Item Colour" then
                                        CreateItemColourLine(BETFNScanCheckLineColour, BETFNScanCheckHeader, BETFNPurchaseLine."No.", BETFNPurchaseLine."BET FN Colour", BETFNPurchaseLine."Return Qty. Shipped" - BETFNPurchaseLine."Quantity Invoiced", LineNo);
                                    if BETFNScanCheckSourceTable."Scan Check Sum Item Variant" then
                                        CreateItemVariantLine(BETFNScanCheckLineVariant, BETFNScanCheckHeader, BETFNPurchaseLine."No.", BETFNPurchaseLine."Variant Code", BETFNPurchaseLine."Return Qty. Shipped" - BETFNPurchaseLine."Quantity Invoiced", LineNo);
                                    if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, BETFNPurchaseLine."No.", BETFNPurchaseLine."Variant Code", '',
                                                  '', BETFNPurchaseLine."Return Qty. Shipped" - BETFNPurchaseLine."Quantity Invoiced", BETFNPurchaseLine."Line No.", LineNo) then begin
                                        AddFieldsFromPurchaseLine(BETFNScanCheckLine, BETFNPurchaseLine);
                                        AddSumLineFields(BETFNScanCheckLine, BETFNScanCheckLineItem."Line No.", BETFNScanCheckLineColour."Line No.", BETFNScanCheckLineVariant."Line No.", 0);
                                        BETFNScanCheckLine.Modify();
                                    end;
                                until BETFNPurchaseLine.Next() = 0;
                            exit(BETFNScanCheckHeader."Document No.")
                        end;
                end;
        end;
    end;

    local procedure CheckHeaderCreated(SourceType: Integer; SourceSubtype: Option; SourceID: Code[20]; SourceBatchName: Code[10]): Code[20]
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
    begin
        BETFNScanCheckHeader.Reset();
        BETFNScanCheckHeader.SetCurrentKey("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
        BETFNScanCheckHeader.SetRange("Source Type", SourceType);
        BETFNScanCheckHeader.SetRange("Source Subtype", SourceSubtype);
        BETFNScanCheckHeader.SetRange("Source No.", SourceID);
        BETFNScanCheckHeader.SetRange("Source Batch Name", SourceBatchName);
        if BETFNScanCheckHeader.FindFirst() then
            exit(BETFNScanCheckHeader."Document No.")
        else
            exit('');
    end;

    internal procedure ErrorIfScanCheckDocumentCreated(Variant: Variant)
    var
        TransferLine: Record "Transfer Line";
        RecordRef: RecordRef;
        InputNoTValidErr: Label 'You can only use tables for input.';
        ScanDocExistErr: Label 'Activity not possible. An assigned Scan Document exists.';
    begin
        if not Variant.IsRecord() then
            Error(InputNoTValidErr);

        RecordRef.GetTable(Variant);

        case RecordRef.Number() of
            Database::"Transfer Line":
                begin
                    RecordRef.SetTable(TransferLine);
                    if CheckHeaderCreated(Database::"Transfer Header", 0, TransferLine."Document No.", '') <> '' then
                        Error(ScanDocExistErr);
                end;
        end;
    end;

    local procedure CreateDocumentHeader(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; SourceType: Integer; SourceSubtype: Option; SourceID: Code[20]; SourceBatchName: Code[10])
    var
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
    begin
        BETFNScanCheckHeader.Init();
        BETFNScanCheckHeader."Document No." := '';
        BETFNScanCheckHeader.Insert(true);
        BETFNScanCheckHeader."Source Type" := SourceType;
        BETFNScanCheckHeader."Source Subtype" := SourceSubtype;
        BETFNScanCheckHeader."Source No." := SourceID;
        BETFNScanCheckHeader."Source Batch Name" := SourceBatchName;
        if ScanCheckSourceTable.Get(BETFNScanCheckHeader."Source Type") then
            BETFNScanCheckHeader."Add new Lines allowed" := ScanCheckSourceTable."Allow unknown SKU" in [ScanCheckSourceTable."Allow unknown SKU"::Yes, ScanCheckSourceTable."Allow unknown SKU"::OptionalYes];

        OnCreateDocumentHeaderBeforeModify(BETFNScanCheckHeader, SourceType, SourceSubtype, SourceID, SourceBatchName);

        BETFNScanCheckHeader.Modify();
    end;

    local procedure CreateItemLine(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; Qty: Decimal; var LineNo: Integer): Boolean
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Item No.", ItemNo);
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Item);
        if BETFNScanCheckLine.Find('-') then begin
            BETFNScanCheckLine.Validate("Qty. Expected", BETFNScanCheckLine."Qty. Expected" + Qty);
            BETFNScanCheckLine.Modify();
            exit(false);
        end else begin
            BETFNScanCheckLine.Init();
            BETFNScanCheckLine."Document No." := BETFNScanCheckHeader."Document No.";
            LineNo += 10000;
            BETFNScanCheckLine."Line No." := LineNo;
            AddSourceFields(BETFNScanCheckLine, BETFNScanCheckHeader."Source Type", BETFNScanCheckHeader."Source Subtype", BETFNScanCheckHeader."Source No.",
                                              BETFNScanCheckHeader."Source Batch Name", 0, 0);
            BETFNScanCheckLine.Validate("Item No.", ItemNo);
            BETFNScanCheckLine.Validate("Qty. Expected", Qty);
            BETFNScanCheckLine.Validate("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Item);
            BETFNScanCheckLine.Insert();
            exit(true);
        end;
    end;

    local procedure CreateItemColourLine(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; ColourCode: Code[35]; Qty: Decimal; var LineNo: Integer): Boolean
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Item No.", ItemNo);
        BETFNScanCheckLine.SetRange(Colour, ColourCode);
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Colour);
        if BETFNScanCheckLine.Find('-') then begin
            BETFNScanCheckLine.Validate("Qty. Expected", BETFNScanCheckLine."Qty. Expected" + Qty);
            BETFNScanCheckLine.Modify();
            exit(false);
        end else begin
            BETFNScanCheckLine.Init();
            BETFNScanCheckLine."Document No." := BETFNScanCheckHeader."Document No.";
            LineNo += 10000;
            BETFNScanCheckLine."Line No." := LineNo;
            AddSourceFields(BETFNScanCheckLine, BETFNScanCheckHeader."Source Type", BETFNScanCheckHeader."Source Subtype", BETFNScanCheckHeader."Source No.",
                                              BETFNScanCheckHeader."Source Batch Name", 0, 0);
            BETFNScanCheckLine."Item No." := ItemNo;
            BETFNScanCheckLine.Validate(Colour, ColourCode);
            BETFNScanCheckLine.Validate("Qty. Expected", Qty);
            BETFNScanCheckLine.Validate("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Colour);
            BETFNScanCheckLine.Insert();
            exit(true);
        end;
    end;

    local procedure CreateItemVariantLine(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; VariantCode: Code[10]; Qty: Decimal; var LineNo: Integer): Boolean
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Item No.", ItemNo);
        BETFNScanCheckLine.SetRange("Variant Code", VariantCode);
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Variant);
        if BETFNScanCheckLine.Find('-') then begin
            BETFNScanCheckLine.Validate("Qty. Expected", BETFNScanCheckLine."Qty. Expected" + Qty);
            BETFNScanCheckLine.Modify();
            exit(false);
        end else begin
            BETFNScanCheckLine.Init();
            BETFNScanCheckLine."Document No." := BETFNScanCheckHeader."Document No.";
            LineNo += 10000;
            BETFNScanCheckLine."Line No." := LineNo;
            AddSourceFields(BETFNScanCheckLine, BETFNScanCheckHeader."Source Type", BETFNScanCheckHeader."Source Subtype", BETFNScanCheckHeader."Source No.",
                                              BETFNScanCheckHeader."Source Batch Name", 0, 0);
            BETFNScanCheckLine."Item No." := ItemNo;
            BETFNScanCheckLine.Validate("Variant Code", VariantCode);
            BETFNScanCheckLine.Validate("Qty. Expected", Qty);
            BETFNScanCheckLine.Validate("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Variant);
            BETFNScanCheckLine.Insert();
            exit(true);
        end;
    end;

    local procedure CreateSKULine(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; VariantCode: Code[10]; SerialNo: Code[20]; LotNo: Code[20]; Qty: Decimal; SourceLineNo: Integer; var LineNo: Integer): Boolean
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Item No.", ItemNo);
        BETFNScanCheckLine.SetRange("Variant Code", VariantCode);
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        if BETFNScanCheckLine.FindFirst() then begin
            if ((SerialNo = '') and (LotNo = '')) then begin
                BETFNScanCheckLine.Validate("Qty. Expected", BETFNScanCheckLine."Qty. Expected" + Qty);
                BETFNScanCheckLine.Modify();
                exit(false);
            end;
        end else begin

            BETFNScanCheckLine.Init();
            BETFNScanCheckLine."Document No." := BETFNScanCheckHeader."Document No.";
            LineNo += 10000;
            BETFNScanCheckLine."Line No." := LineNo;
            AddSourceFields(BETFNScanCheckLine, BETFNScanCheckHeader."Source Type", BETFNScanCheckHeader."Source Subtype", BETFNScanCheckHeader."Source No.",
                                              BETFNScanCheckHeader."Source Batch Name", 0, SourceLineNo);
            BETFNScanCheckLine."Item No." := ItemNo;
            BETFNScanCheckLine.Validate("Variant Code", VariantCode);
            BETFNScanCheckLine.Validate("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
            BETFNScanCheckLine.Insert();
            exit(true);
        end;
    end;

    local procedure CreateIdentLine(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ItemNo: Code[20]; VariantCode: Code[10]; SerialNo: Code[20]; LotNo: Code[50]; Qty: Decimal; SourceLineNo: Integer; var LineNo: Integer): Boolean
    begin
        if ((LotNo <> '') or (SerialNo <> '')) then begin
            BETFNScanCheckLine.Reset();
            BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
            BETFNScanCheckLine.SetRange("Item No.", ItemNo);
            BETFNScanCheckLine.SetRange("Variant Code", VariantCode);
            BETFNScanCheckLine.SetRange("Serial No.", SerialNo);
            BETFNScanCheckLine.SetRange("Lot No.", CopyStr(LotNo, 1, MaxStrLen(BETFNScanCheckLine."Lot No.")));
            BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Ident);
            if BETFNScanCheckLine.FindFirst() then begin
                BETFNScanCheckLine.Validate("Qty. Expected", BETFNScanCheckLine."Qty. Expected" + Qty);
                BETFNScanCheckLine.Modify();
                exit(false);
            end else begin
                BETFNScanCheckLine.Init();
                BETFNScanCheckLine."Document No." := BETFNScanCheckHeader."Document No.";
                LineNo += 10000;
                BETFNScanCheckLine."Line No." := LineNo;
                AddSourceFields(BETFNScanCheckLine, BETFNScanCheckHeader."Source Type", BETFNScanCheckHeader."Source Subtype", BETFNScanCheckHeader."Source No.",
                                                BETFNScanCheckHeader."Source Batch Name", 0, SourceLineNo);
                BETFNScanCheckLine."Item No." := ItemNo;
                BETFNScanCheckLine.Validate("Variant Code", VariantCode);
                BETFNScanCheckLine.Validate("Serial No.", SerialNo);
                BETFNScanCheckLine.Validate("Lot No.", CopyStr(LotNo, 1, MaxStrLen(BETFNScanCheckLine."Lot No.")));
                BETFNScanCheckLine.Validate("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Ident);
                BETFNScanCheckLine.Insert();
                exit(true);
            end;
        end;
    end;

    local procedure AddSourceFields(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer)
    begin
        BETFNScanCheckLine."Source Type" := Type;
        BETFNScanCheckLine."Source Subtype" := Subtype;
        BETFNScanCheckLine."Source ID" := ID;
        BETFNScanCheckLine."Source Batch Name" := BatchName;
        BETFNScanCheckLine."Source Prod. Order Line" := ProdOrderLine;
        BETFNScanCheckLine."Source Ref. No." := RefNo;
    end;

    local procedure AddFieldsFromTransOrderLine(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; TransferLine: Record "Transfer Line")
    var
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
    begin
        BETFNScanCheckLine."Location Code" := TransferLine."Transfer-from Code";
        BETFNScanCheckLine."New Location Code" := TransferLine."Transfer-to Code";
        BETFNScanCheckLine."GTIN Code" := TransferLine."BET FN GTIN Code";

        case BETFNScanCheckProcessType of
            BETFNScanCheckProcessType::Shipment:
                BETFNScanCheckLine.Validate("Qty. Expected", TransferLine."Outstanding Quantity");

            BETFNScanCheckProcessType::Receive:
                BETFNScanCheckLine.Validate("Qty. Expected", TransferLine."Quantity Shipped" - TransferLine."Quantity Received");

            else
                Error(NotValidTypeErr, BETFNScanCheckProcessType, TransferLine."Document No.");
        end;


    end;

    local procedure AddFieldsFromTransReceiptLine(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; TransferReceiptLine: Record "Transfer Receipt Line")
    begin
        BETFNScanCheckLine."Location Code" := TransferReceiptLine."Transfer-from Code";
        BETFNScanCheckLine."New Location Code" := TransferReceiptLine."Transfer-to Code";
        BETFNScanCheckLine."GTIN Code" := TransferReceiptLine."BET FN GTIN Code";
        BETFNScanCheckLine.Validate("Qty. Expected", TransferReceiptLine.Quantity);
    end;

    local procedure AddFieldsFromWhseReceiptLine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
        ScanCheckLine_PT."Location Code" := WarehouseReceiptLine."Location Code";
        ScanCheckLine_PT."GTIN Code" := WarehouseReceiptLine."BET FN GTIN Code";
        ScanCheckLine_PT.Validate("Qty. Expected", WarehouseReceiptLine."Qty. Outstanding");
    end;

    local procedure AddFieldsFromItemLedgerEntry(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; ItemLedgerEntry: Record "Item Ledger Entry"; Factor: Integer)
    begin
        BETFNScanCheckLine."Location Code" := ItemLedgerEntry."BET FN Equation Location Code";
        BETFNScanCheckLine."New Location Code" := ItemLedgerEntry."Location Code";
        BETFNScanCheckLine."GTIN Code" := ItemLedgerEntry."BET FN GTIN Code";
        BETFNScanCheckLine.Validate("Qty. Expected", ItemLedgerEntry.Quantity * Factor);
        BETFNScanCheckLine."Serial No." := CopyStr(ItemLedgerEntry."Serial No.", 1, 20);
        BETFNScanCheckLine."Lot No." := CopyStr(ItemLedgerEntry."Lot No.", 1, 20);
        BETFNScanCheckLine."Item Ledger Entry No." := ItemLedgerEntry."Entry No.";
    end;

    local procedure AddFieldsFromPurchaseLine(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; PurchaseLine: Record "Purchase Line")
    var
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
    begin
        BETFNScanCheckLine."Location Code" := PurchaseLine."Location Code";
        case BETFNScanCheckProcessType of
            BETFNScanCheckProcessType::Shipment, BETFNScanCheckProcessType::"Shipment & Invoice":
                BETFNScanCheckLine.Validate("Qty. Expected", PurchaseLine."Outstanding Quantity");

            BETFNScanCheckProcessType::Invoice:
                BETFNScanCheckLine.Validate("Qty. Expected", PurchaseLine."Return Qty. Shipped" - PurchaseLine."Quantity Invoiced");

            else
                Error(NotValidTypeErr, BETFNScanCheckProcessType, PurchaseLine."Document No.");
        end;

    end;



    local procedure AddSumLineFields(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; SumLineItem: Integer; SumLineColour: Integer; SumLineVariant: Integer; SumLineSKU: Integer)
    begin
        BETFNScanCheckLine."Item Line No." := SumLineItem;
        BETFNScanCheckLine."Item Colour Line No." := SumLineColour;
        BETFNScanCheckLine."Item Variant Line No." := SumLineVariant;
        BETFNScanCheckLine."SKU Line No." := SumLineSKU;
    end;

    #endregion

    #region scanning and complete confirmation

    /// <summary>
    /// Records or cancels a resolved warehouse receipt scan.
    /// </summary>
    /// <param name="ScanCheckHeader">Scan document for the warehouse receipt.</param>
    /// <param name="ScanResult">Resolved item, variant and tracking identity.</param>
    /// <param name="Quantity">Quantity to record or cancel.</param>
    /// <param name="Cancel">Specifies whether to cancel the recorded quantity.</param>
    /// <returns>The affected scan line number.</returns>
    procedure ControlReceiptScan(var ScanCheckHeader: Record "BET FN Scan Check Header"; ScanResult: Record "BET FN MDE Process" temporary; Quantity: Decimal; Cancel: Boolean): Integer
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        SKULine: Record "BET FN Scan Check Line";
        SourceSetup: Record "BET FN Scan Check Source Table";
        NewQuantity: Decimal;
        InvalidContextErr: Label 'Receipt %1 cannot be counted in scan document %2. Select an unfinished scan document for this receipt.', Comment = '%1 = receipt, %2 = scan document';
        MissingItemErr: Label 'Receipt %1 has no countable line for item %2, variant %3. Check the selected receipt and its outstanding lines.', Comment = '%1 = receipt, %2 = item, %3 = variant';
        InvalidQuantityErr: Label 'Receipt %1 has invalid count quantity %2 for item %3, serial %4. Use a positive quantity and exactly one unit per serial scan.', Comment = '%1 = receipt, %2 = quantity, %3 = item, %4 = serial';
        OvershipErr: Label 'Receipt %1 allows only %2 units of item %3, variant %4; the new count would be %5. Check the scan or the receipt allowance.', Comment = '%1 = receipt, %2 = expected, %3 = item, %4 = variant, %5 = recorded';
        SerialErr: Label 'Receipt %1 already contains serial %2 for item %3. Cancel its existing count before recounting it.', Comment = '%1 = receipt, %2 = serial, %3 = item';
        CancelErr: Label 'Receipt %1 has no sufficient count for item %2, serial %3, lot %4 to cancel %5 units. Check the identity and counted quantity.', Comment = '%1 = receipt, %2 = item, %3 = serial, %4 = lot, %5 = quantity';
    begin
        ScanCheckHeader.ReadIsolation(IsolationLevel::UpdLock);
        ScanCheckHeader.Get(ScanCheckHeader."Document No.");
        if (ScanCheckHeader."Source Type" <> Database::"Warehouse Receipt Header") or
           (ScanCheckHeader."Source No." <> ScanResult."Whse. Receipt No.") or ScanCheckHeader."Scan Finished" then
            Error(InvalidContextErr, ScanResult."Whse. Receipt No.", ScanCheckHeader."Document No.");
        SourceSetup.Get(ScanCheckHeader."Source Type");
        if Quantity <= 0 then
            Error(InvalidQuantityErr, ScanCheckHeader."Source No.", Quantity, ScanResult."Item No.", ScanResult."Serial No.");
        if ScanResult."Serial No." <> '' then
            if Quantity <> 1 then
                Error(InvalidQuantityErr, ScanCheckHeader."Source No.", Quantity, ScanResult."Item No.", ScanResult."Serial No.");
        SKULine.ReadIsolation(IsolationLevel::UpdLock);
        SKULine.SetRange("Document No.", ScanCheckHeader."Document No.");
        SKULine.SetRange("Scan Line Type", SKULine."Scan Line Type"::SKU);
        SKULine.SetRange("Item No.", ScanResult."Item No.");
        SKULine.SetRange("Variant Code", ScanResult."Variant Code");
        SKULine.SetRange("Serial No.", '');
        SKULine.SetRange("Lot No.", '');
        SKULine.SetRange("Line processed", false);
        if not SKULine.FindFirst() then begin
            if Cancel or not ScanCheckHeader."Add new Lines allowed" then
                Error(MissingItemErr, ScanCheckHeader."Source No.", ScanResult."Item No.", ScanResult."Variant Code");
            AddNewLineFromControlScan(SKULine, ScanCheckHeader, "BET FN Barcode Scan Source"::"Item Reference", ScanResult."Item No.", ScanResult."Variant Code", '', 0);
        end;
        if not Cancel then
            if not SourceSetup."Allow Overship" then
                if SKULine."Qty. Recorded" + Quantity > SKULine."Qty. Expected" then
                    Error(OvershipErr, ScanCheckHeader."Source No.", SKULine."Qty. Expected", ScanResult."Item No.", ScanResult."Variant Code", SKULine."Qty. Recorded" + Quantity);
        if (ScanResult."Serial No." = '') and (ScanResult."Lot No." = '') then
            ScanCheckLine := SKULine
        else begin
            ScanCheckLine.ReadIsolation(IsolationLevel::UpdLock);
            ScanCheckLine.SetRange("Document No.", SKULine."Document No.");
            ScanCheckLine.SetRange("Scan Line Type", ScanCheckLine."Scan Line Type"::Ident);
            ScanCheckLine.SetRange("SKU Line No.", SKULine."Line No.");
            ScanCheckLine.SetRange("Serial No.", ScanResult."Serial No.");
            ScanCheckLine.SetRange("Lot No.", ScanResult."Lot No.");
            if not ScanCheckLine.FindFirst() then begin
                if Cancel then
                    Error(CancelErr, ScanCheckHeader."Source No.", ScanResult."Item No.", ScanResult."Serial No.", ScanResult."Lot No.", Quantity);
                ScanCheckLine.Init();
                ScanCheckLine."Document No." := SKULine."Document No.";
                ScanCheckLine."Line No." := NextReceiptScanLineNo(ScanCheckHeader."Document No.");
                AddSourceFields(ScanCheckLine, SKULine."Source Type", SKULine."Source Subtype", SKULine."Source ID", SKULine."Source Batch Name", SKULine."Source Prod. Order Line", SKULine."Source Ref. No.");
                ScanCheckLine.Validate("Item No.", ScanResult."Item No.");
                ScanCheckLine.Validate("Variant Code", ScanResult."Variant Code");
                ScanCheckLine.Validate("Scan Line Type", ScanCheckLine."Scan Line Type"::Ident);
                ScanCheckLine."Serial No." := CopyStr(ScanResult."Serial No.", 1, MaxStrLen(ScanCheckLine."Serial No."));
                ScanCheckLine."Lot No." := CopyStr(ScanResult."Lot No.", 1, MaxStrLen(ScanCheckLine."Lot No."));
                ScanCheckLine."Location Code" := SKULine."Location Code";
                ScanCheckLine."SKU Line No." := SKULine."Line No.";
                ScanCheckLine.Insert(true);
            end;
        end;
        if ScanCheckLine."Line processed" then
            Error(InvalidContextErr, ScanResult."Whse. Receipt No.", ScanCheckHeader."Document No.");
        if Cancel then
            NewQuantity := ScanCheckLine."Qty. Recorded" - Quantity
        else
            NewQuantity := ScanCheckLine."Qty. Recorded" + Quantity;
        if NewQuantity < 0 then
            Error(CancelErr, ScanCheckHeader."Source No.", ScanResult."Item No.", ScanResult."Serial No.", ScanResult."Lot No.", Quantity);
        if ScanResult."Serial No." <> '' then
            if NewQuantity > 1 then
                Error(SerialErr, ScanCheckHeader."Source No.", ScanResult."Serial No.", ScanResult."Item No.");
        if ScanResult.GTIN <> '' then
            ScanCheckLine."GTIN Code" := ScanResult.GTIN;
        ScanCheckLine.Validate("Qty. Recorded", NewQuantity);
        ScanCheckLine.Modify(true);
        ChecksOnScanning(ScanCheckHeader, ScanCheckLine, ScanResult."Item No.", ScanResult."Variant Code");
        exit(ScanCheckLine."Line No.");
    end;

    local procedure NextReceiptScanLineNo(DocumentNo: Code[20]): Integer
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        ScanCheckLine: Record "BET FN Scan Check Line";
        LineNo: Integer;
        SequenceNameTok: Label 'BET FN Receipt Scan Line', Locked = true;
    begin
        if not NumberSequence.Exists(SequenceNameTok, true) then begin
            WarehouseSetup.ReadIsolation(IsolationLevel::UpdLock);
            WarehouseSetup.Get();
            if not NumberSequence.Exists(SequenceNameTok, true) then
                NumberSequence.Insert(SequenceNameTok, 1, 1, true);
        end;
        repeat
            LineNo := NumberSequence.Next(SequenceNameTok, true);
        until not ScanCheckLine.Get(DocumentNo, LineNo);
        exit(LineNo);
    end;

    procedure ControlScan(Barcode: Code[20]; Cancel: Boolean; Qty: Decimal; BETFNScanCheckHeader: Record "BET FN Scan Check Header"): Integer
    var
        ItemReference: Record "Item Reference";
        BETFNIdentificationCard: Record "BET FN Identification Card";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLineSKU: Record "BET FN Scan Check Line";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
        ItemVariant: Record "Item Variant";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        BarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
        Size: Code[10];
        SizeRun: Code[10];
        VarCode: Code[10];
        ItemNo: Code[20];
        Colour: Code[35];
        IsSingleIdent: Boolean;
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
        NotAllowedToScanErr: Label 'Not allowed to this:\item: %1\colour: %2\sizerun: %3\size: %4\GTIN: %5\\In Line: %6', Comment = 'item %1, colour %2, sizerun %3, size %4, GTIN %5, LineNo %6';
        QtyNotValidErr: Label 'Quantity must be 1 for single ident items.';
        UnkownBarcodeErr: Label 'Unknown Barcode "%1"', Comment = '%1';
        SingleIdentHaveToBeUniqueErr: Label '%1 already scanned - Singleident Items have to be unique', Comment = 'SerialNo %1';
        OvershipErr: Label 'Overship not allowed for this document. Qty. Recorded: %1, Qty. Expected: %2', Comment = '%1; %2';
    begin
        BETFNScanCheckHeader.TestField("Scan Finished", false);
        ScanCheckSourceTable.Get(BETFNScanCheckHeader."Source Type");

        OnBeforeControlScan(BETFNScanCheckHeader, ScanCheckSourceTable);

        if Qty = 0 then
            Qty := 1;

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");

        Clear(BarcodeScanMgt);
        BETFNBarcodeScanSource := BarcodeScanMgt.CheckBarcodeEx(Barcode, ItemNo, VarCode);

        IsSingleIdent := false;
        BETFNScanCheckLine.SetRange("Item No.", ItemNo);
        BETFNScanCheckLine.SetRange("Variant Code", VarCode);
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU); // default type

        // 1. maps scanned value to right Table and get variant info
        case BETFNBarcodeScanSource of
            BETFNBarcodeScanSource::"Identification Card":
                begin
                    BETFNIdentificationCard.Get(Barcode);
                    BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::Ident);
                    if BETFNIdentificationCard."Ident Numbers Type Enum" = BETFNIdentificationCard."Ident Numbers Type Enum"::"Single Ident" then begin
                        if Qty <> 1 then
                            Error(QtyNotValidErr);
                        BETFNScanCheckLine.SetRange("Serial No.", Barcode);
                        BETFNScanCheckLine.SetRange("Lot No.", BETFNIdentificationCard."Main Ident No.");
                        IsSingleIdent := true;
                    end else begin
                        BETFNScanCheckLine.SetRange("Serial No.", '');
                        BETFNScanCheckLine.SetRange("Lot No.", Barcode);
                    end;

                    Colour := BETFNIdentificationCard.Colour;
                    SizeRun := BETFNIdentificationCard."Size Run";
                    Size := BETFNIdentificationCard.Size;
                end;

            BETFNBarcodeScanSource::GTIN:
                begin
                    BETFNScanCheckLine.SetRange("Serial No.", '');
                    BETFNScanCheckLine.SetRange("Lot No.", '');

                    ItemReference.Reset();
                    ItemReference.BETFNSetGTINReferenceTypeFilter();
                    ItemReference.SetRange("Reference No.", Barcode);
                    ItemReference.FindFirst();

                    Colour := ItemReference."BET FN Colour";
                    SizeRun := ItemReference."BET FN Size Run";
                    Size := ItemReference."BET FN Size";
                end;

            BETFNBarcodeScanSource::"Item Reference",
            BETFNBarcodeScanSource::"Item Identifier":
                begin
                    BETFNScanCheckLine.SetRange("Serial No.", '');
                    BETFNScanCheckLine.SetRange("Lot No.", '');

                    if ItemVariant.Get(ItemNo, VarCode) then begin
                        Colour := ItemVariant."BET FN Colour";
                        SizeRun := ItemVariant."BET FN Size Run";
                        Size := ItemVariant."BET FN Size";
                    end;
                end;

            BETFNBarcodeScanSource::"Warehouse Receipt Package Header":
                begin
                    if not TempBETFNScanCheckLine.IsTemporary() then
                        Error('');
                    TempBETFNScanCheckLine.Reset();
                    TempBETFNScanCheckLine.DeleteAll();

                    BETFNScanCheckLine.SetRange("Serial No.", '');
                    BETFNScanCheckLine.SetRange("Lot No.", '');

                    BETFNWhseReceiptPLine.Reset();
                    BETFNWhseReceiptPLine.SetRange("Document No.", Barcode);
                    if BETFNWhseReceiptPLine.FindSet(false) then
                        repeat
                            BETFNWhseReceiptPHeader.Get(BETFNWhseReceiptPLine."Document No.");
                            BETFNScanCheckLine.SetRange("Item No.", BETFNWhseReceiptPLine."Item No.");
                            BETFNScanCheckLine.SetRange("Variant Code", BETFNWhseReceiptPLine."Variant Code");
                            BETFNScanCheckLine.SetRange("Source Type", Database::"Warehouse Receipt Line");
                            BETFNScanCheckLine.SetRange("Source ID", BETFNWhseReceiptPLine."Whse. Receipt No.");
                            BETFNScanCheckLine.SetRange("Source Ref. No.", BETFNWhseReceiptPLine."Whse. Receipt Line No.");
                            if BETFNScanCheckLine.FindFirst() then begin
                                BETFNScanCheckLine.TestField("Line processed", false);
                                if Cancel then
                                    BETFNScanCheckLine.Validate("Qty. Recorded", BETFNScanCheckLine."Qty. Recorded" - BETFNWhseReceiptPLine.Quantity)
                                else
                                    if (BETFNScanCheckLine."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity) <= BETFNScanCheckLine."Qty. Expected" then
                                        BETFNScanCheckLine.Validate("Qty. Recorded", BETFNScanCheckLine."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity)
                                    else
                                        if BETFNWhseReceiptPHeader."Allow Overship" then
                                            BETFNScanCheckLine.Validate("Qty. Recorded", BETFNScanCheckLine."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity)
                                        else
                                            Error('');

                                BETFNScanCheckLine.Modify();
                            end else begin
                                Clear(Barcode);

                                ItemReference.Reset();
                                ItemReference.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure");
                                ItemReference.SetRange("Item No.", BETFNWhseReceiptPLine."Item No.");
                                ItemReference.SetRange("Variant Code", BETFNWhseReceiptPLine."Variant Code");
                                ItemReference.BETFNSetGTINReferenceTypeFilter();

                                if ItemReference.FindFirst() then
                                    Barcode := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(Barcode));

                                ItemNo := BETFNWhseReceiptPLine."Item No.";
                                VarCode := BETFNWhseReceiptPLine."Variant Code";

                                if BETFNScanCheckHeader."Add new Lines allowed" and not Cancel then
                                    AddNewLineFromControlScan(BETFNScanCheckLine, BETFNScanCheckHeader, BETFNBarcodeScanSource, ItemNo, VarCode, Barcode, BETFNWhseReceiptPLine.Quantity)
                                else
                                    Error(NotAllowedToScanErr, ItemNo, ItemReference."BET FN Colour", ItemReference."BET FN Size Run", ItemReference."BET FN Size", ItemReference."Reference No.", BETFNScanCheckLine."Line No.");
                            end;
                        until BETFNWhseReceiptPLine.Next() = 0;
                    exit(0);
                end;
            else
                Error(UnkownBarcodeErr, Barcode);
        end;

        // 2. New Line for Unknown SKU
        OnBeforeHandleUnknownSKU(BETFNScanCheckHeader, BETFNScanCheckLine, Qty, Cancel, Barcode);

        if not BETFNScanCheckLine.FindFirst() then begin
            if (BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card") and not ScanCheckSourceTable."Allow Overship" and not Cancel then begin
                BETFNScanCheckLineSKU.Reset();
                BETFNScanCheckLineSKU.CopyFilters(BETFNScanCheckLine);
                BETFNScanCheckLineSKU.SetRange("Scan Line Type", BETFNScanCheckLineSKU."Scan Line Type"::SKU);
                BETFNScanCheckLineSKU.SetRange("Serial No.", '');
                BETFNScanCheckLineSKU.SetRange("Lot No.", '');
                if BETFNScanCheckLineSKU.FindFirst() then begin
                    if (BETFNScanCheckLineSKU."Qty. Recorded" + Qty) > BETFNScanCheckLineSKU."Qty. Expected" then
                        Error(OvershipErr, BETFNScanCheckLineSKU."Qty. Recorded" + Qty, BETFNScanCheckLineSKU."Qty. Expected");
                end else
                    Error(OvershipErr, Qty, 0);
            end;

            if (BETFNScanCheckHeader."Add new Lines allowed" or (BETFNBarcodeScanSource = BETFNBarcodeScanSource::"Identification Card")) and not Cancel then
                AddNewLineFromControlScan(BETFNScanCheckLine, BETFNScanCheckHeader, BETFNBarcodeScanSource, ItemNo, VarCode, Barcode, Qty)
            else
                Error(NotAllowedToScanErr, ItemNo, Colour, SizeRun, Size, BETFNScanCheckLine."GTIN Code", BETFNScanCheckLine."Line No.");
            // 3. Update quantity for the line
        end else begin
            BETFNScanCheckLine.TestField("Line processed", false);

            if not ScanCheckSourceTable."Allow Overship" and not Cancel then
                if (BETFNScanCheckLine."Qty. Recorded" + Qty) > BETFNScanCheckLine."Qty. Expected" then
                    Error(OvershipErr, BETFNScanCheckLine."Qty. Recorded" + Qty, BETFNScanCheckLine."Qty. Expected");

            if Cancel then
                BETFNScanCheckLine.Validate("Qty. Recorded", BETFNScanCheckLine."Qty. Recorded" - Qty)
            else
                BETFNScanCheckLine.Validate("Qty. Recorded", BETFNScanCheckLine."Qty. Recorded" + Qty);
            if (IsSingleIdent and (BETFNScanCheckLine."Qty. Recorded" > 1)) then
                Error(SingleIdentHaveToBeUniqueErr, BETFNScanCheckLine."Serial No.");
            if ((BETFNScanCheckLine."Manually created") and (BETFNScanCheckLine."Qty. Recorded" = 0) and (Cancel)) then
                BETFNScanCheckLine.Delete()
            else
                BETFNScanCheckLine.Modify();
        end;

        // 4. Check scanned input 
        ChecksOnScanning(BETFNScanCheckHeader, BETFNScanCheckLine, ItemNo, VarCode);

        OnAfterControlScan(BETFNScanCheckLine, Barcode);
        exit(BETFNScanCheckLine."Line No.");
    end;

    /// <summary>
    /// Checks scanned input on several things. Depending on the source doccument. 
    /// Transfer Header: Check if scanned item has inventory on location.
    /// Purchase Header: Check if scanned item is from vendor.
    /// </summary>
    /// <param name="BETFNScanCheckHeader">Scan check header used as context for the validation.</param>
    /// <param name="BETFNScanCheckLine">Current scan check line being processed.</param>
    /// <param name="ItemNo">Scanned item number.</param>
    /// <param name="VarCode">Scanned variant code.</param>
    local procedure ChecksOnScanning(BETFNScanCheckHeader: Record "BET FN Scan Check Header"; BETFNScanCheckLine: Record "BET FN Scan Check Line"; ItemNo: Code[20]; VarCode: Code[10])
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseHeader: Record "Purchase Header";
        TransferHeader: Record "Transfer Header";
        Notification: Notification;
        Quantity: Decimal;
        ItemHasNoInvErr: Label 'Item %1 (Variant Code %2) has no inventory on location %3', Comment = '%1, %2, %3';
        ItemNotFromVendorMsg: Label 'Item No. %1 is connected with Vendor %2 Vendor Item %3. Current Vendor is %4', Comment = '%1, %2, %3, %4';
        UnhandledCaseErr: Label 'Source Type %1 is not implemented', Comment = '%1';
        IsHandled: Boolean;
    begin
        case BETFNScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                // Check for Inventory
                if TransferHeader.Get(BETFNScanCheckHeader."Source No.") and ItemVariant.Get(ItemNo, VarCode) then begin
                    Quantity := CalcInventory(ItemNo, VarCode, TransferHeader."Transfer-from Code");
                    if Quantity < BETFNScanCheckLine."Qty. Recorded" then
                        Error(ItemHasNoInvErr, ItemNo, VarCode, TransferHeader."Transfer-from Code");
                end;
            Database::"Transfer Receipt Header":
                ;
            Database::"Warehouse Receipt Header":
                ;
            Database::"BET FN Label Print Job Header":
                ;
            Database::"Phys. Invt. Record Header":
                ;
            Database::"Purchase Header":
                // Check for right Vendor 
                if PurchaseHeader.Get(GetPurchaseHeaderTypeFromSourceSubType(BETFNScanCheckHeader), BETFNScanCheckHeader."Source No.") and Item.Get(ItemNo) then
                    if Item."Vendor No." <> PurchaseHeader."Buy-from Vendor No." then begin
                        Notification.Message(StrSubstNo(ItemNotFromVendorMsg, ItemNo, Item."Vendor No.", Item."Vendor Item No.", PurchaseHeader."Buy-from Vendor No."));
                        Notification.Scope(NotificationScope::LocalScope);
                        Notification.Send()
                    end;
            else begin
                OnChecksOnScanningBySourceTypeElse(BETFNScanCheckHeader, BETFNScanCheckLine, ItemNo, VarCode, IsHandled);
                if not IsHandled then
                    Error(UnhandledCaseErr, BETFNScanCheckHeader."Source Type");
            end;
        end;
    end;

    local procedure AddNewLineFromControlScan(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; BETFNScanCheckHeader: Record "BET FN Scan Check Header"; BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source"; ItemNo: Code[20]; ItemVariant: Code[10]; Barcode: Code[20]; Qty: Decimal)
    var
        BETFNIdentificationCard: Record "BET FN Identification Card";
        ScanCheckLineColour: Record "BET FN Scan Check Line";
        ScanCheckLineItem: Record "BET FN Scan Check Line";
        ScanCheckLineVariant: Record "BET FN Scan Check Line";
        ScanCheckLineIdent: Record "BET FN Scan Check Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        ItemVariant_LT: Record "Item Variant";
        LotNo: Code[20];
        SerialNo: Code[20];
        LineNo: Integer;
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        if BETFNScanCheckLine.FindLast() then
            LineNo := BETFNScanCheckLine."Line No.";

        //Behandle Summen
        if ScanCheckSourceTable.Get(BETFNScanCheckHeader."Source Type") then begin
            if ScanCheckSourceTable."Scan Check Sum Item" then
                CreateItemLine(ScanCheckLineItem, BETFNScanCheckHeader, ItemNo, 0, LineNo);
            if ScanCheckSourceTable."Scan Check Sum Item Colour" then begin
                if (BETFNScanCheckHeader."Source Type" <> Database::"Warehouse Receipt Header") or (ItemVariant <> '') then
                    ItemVariant_LT.Get(ItemNo, ItemVariant);
                CreateItemColourLine(ScanCheckLineColour, BETFNScanCheckHeader, ItemNo, ItemVariant_LT."BET FN Colour", 0, LineNo);
            end;
            if ScanCheckSourceTable."Scan Check Sum Item Variant" then
                CreateItemVariantLine(ScanCheckLineVariant, BETFNScanCheckHeader, ItemNo, ItemVariant, 0, LineNo);
        end;
        case BETFNBarcodeScanSource of
            BETFNBarcodeScanSource::"Identification Card":
                begin
                    BETFNIdentificationCard.Get(Barcode);
                    if BETFNIdentificationCard."Ident Numbers Type Enum" = BETFNIdentificationCard."Ident Numbers Type Enum"::"Single Ident" then begin
                        SerialNo := BETFNIdentificationCard."No.";
                        LotNo := BETFNIdentificationCard."Main Ident No.";
                    end else begin
                        SerialNo := '';
                        LotNo := BETFNIdentificationCard."No.";
                    end;
                end;
        end;

        if CreateSKULine(BETFNScanCheckLine, BETFNScanCheckHeader, ItemNo, ItemVariant, SerialNo, LotNo, Qty, 0, LineNo) then begin
            BETFNScanCheckLine."Qty. Expected" := 0;
            BETFNScanCheckLine."Manually created" := true;
            BETFNScanCheckLine."Location Code" := BETFNScanCheckHeader."Document Location Code";
            BETFNScanCheckLine."New Location Code" := BETFNScanCheckHeader."New Document Location Code";
        end;
        AddSumLineFields(BETFNScanCheckLine, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.", 0);
        if ((SerialNo = '') and (LotNo = '')) then // GTIN was scanned
            BETFNScanCheckLine.Validate("Qty. Recorded", Qty);
        BETFNScanCheckLine.Modify();

        if CreateIdentLine(ScanCheckLineIdent, BETFNScanCheckHeader, ItemNo, ItemVariant, SerialNo, LotNo, Qty, 0, LineNo) then begin
            ScanCheckLineIdent."Manually created" := true;
            ScanCheckLineIdent."Location Code" := BETFNScanCheckHeader."Document Location Code";
            ScanCheckLineIdent."New Location Code" := BETFNScanCheckHeader."New Document Location Code";
            AddSumLineFields(ScanCheckLineIdent, ScanCheckLineItem."Line No.", ScanCheckLineColour."Line No.", ScanCheckLineVariant."Line No.", BETFNScanCheckLine."Line No.");
            ScanCheckLineIdent."Qty. Expected" := 0;
        end;
        if ((SerialNo <> '') or (LotNo <> '')) then begin  // LotNo or SerialNo was scanned
            ScanCheckLineIdent.Validate("Qty. Recorded", Qty);
            ScanCheckLineIdent.Modify();
        end;
    end;


    procedure StartCompleteConfirmation(BETFNScanCheckHeader: Record "BET FN Scan Check Header"; WithConfirm: Boolean)
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        ConfirmManagement: Codeunit "Confirm Management";
        QtyCompleteQst: Label 'Confirm complete quantity in document?';
    begin
        if WithConfirm then
            if not ConfirmManagement.GetResponse(QtyCompleteQst, false) then
                exit;

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        if BETFNScanCheckLine.FindSet(true) then
            repeat
                BETFNScanCheckLine.Validate("Qty. Recorded", BETFNScanCheckLine."Qty. Expected");
                BETFNScanCheckLine.Modify();
            until BETFNScanCheckLine.Next() = 0;
    end;

    #endregion Scannen und Komplettbest.

    #region Check, Approve and Finish

    /// <summary>
    /// Wrapper to finish the scan check, post the document with the scanned quantity and delete the scan check afterwards. 
    /// </summary>
    /// <param name="BETFNScanCheckHeader">Scan check header to finish and post.</param>
    /// <param name="ShowDialog">Specifies whether confirmation dialogs should be shown.</param>
    /// <returns>True when finishing and posting the scan check succeeded.</returns>
    procedure FinishScanPostDocDeleteScan(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean): Boolean
    var
        TempBETFNScanCheckHeader: Record "BET FN Scan Check Header" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        FinalizeQst: Label 'Do you really want to post the %1 "%2"?', Comment = '%1, %2';
        IsHandled, Result : Boolean;
    begin
        OnBeforeFinishScanPostDocDeleteScan(BETFNScanCheckHeader, ShowDialog, IsHandled, Result);
        if IsHandled then
            exit(Result);

        if ShowDialog then
            if not ConfirmManagement.GetResponse(StrSubstNo(FinalizeQst, GetTableCaption(BETFNScanCheckHeader."Source Type"), BETFNScanCheckHeader."Source No."), false) then
                exit;

        if not BETFNScanCheckHeader."Scan Finished" then
            FinishScanCheck(BETFNScanCheckHeader, false);

        if not BETFNScanCheckHeader."Approval needed" or BETFNScanCheckHeader."Document is approved" then begin
            PostScanCheck(BETFNScanCheckHeader, false);
            UpdateScanRequestAfterPostScan(BETFNScanCheckHeader);

            TempBETFNScanCheckHeader.Init();
            TempBETFNScanCheckHeader.TransferFields(BETFNScanCheckHeader);
            TempBETFNScanCheckHeader.Insert();
            DeleteScanCheck(BETFNScanCheckHeader);

            PrintPostedSourceDocument(TempBETFNScanCheckHeader);
            exit(true);
        end else
            exit(false);
    end;

    procedure FinishScanCheck(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        FinishQst: Label 'Do You really want to finish %1 "%2"?', Comment = '%1 %2';
        ScanAlreadyFinishedErr: Label 'Scan is finished already.';
        UnhandledCaseErr: Label 'Source Type %1 is not implemented', Comment = '%1';
        IsHandled: Boolean;
    begin
        //Finish scan and check if approval is nessessary
        if BETFNScanCheckHeader."Scan Finished" then begin
            if ShowDialog then
                Error(ScanAlreadyFinishedErr);
            exit;
        end;

        if ShowDialog then
            if not ConfirmManagement.GetResponse(StrSubstNo(FinishQst, BETFNScanCheckHeader.TableCaption(), BETFNScanCheckHeader."Document No."), false) then
                exit;

        case BETFNScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                CheckApprovalTransferHeader(BETFNScanCheckHeader);
            Database::"Transfer Receipt Header":
                CheckApprovalTransferReceipt(BETFNScanCheckHeader);
            Database::"Warehouse Receipt Header":
                CheckApprovalWarehouseReceipt(BETFNScanCheckHeader);
            //Database::"POS Omnichannel Header": Error('Noch zu programmieren');
            Database::"BET FN Label Print Job Header":
                CheckApprovalPrintjob(BETFNScanCheckHeader);
            Database::"Phys. Invt. Record Header":
                CheckApprovalPhysInvRecording(BETFNScanCheckHeader);
            Database::"Purchase Header":
                CheckApprovalPurchaseHeader(BETFNScanCheckHeader);
            else begin
                OnFinishScanCheckBySourceTypeElse(BETFNScanCheckHeader, IsHandled);
                if not IsHandled then
                    Error(UnhandledCaseErr, BETFNScanCheckHeader."Source Type");
            end;
        end;
        BETFNScanCheckHeader.Validate("Scan Finished", true);
        BETFNScanCheckHeader.Modify();
    end;

    procedure ReOpenScanCheck(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        AlreadyPostedErr: Label 'The scan page cannot be reopened because the document to scan for is already posted!';
        NotFinishedErr: Label 'The scan page cannot be reopened because the scan page is not finished!';
        ReopenQst: Label 'Do You really want to reopen %1 "%2"?', Comment = '%1 %2';
    begin
        if ShowDialog then
            if not BETFNScanCheckHeader."Scan Finished" then
                Error(NotFinishedErr);

        if ShowDialog then
            if BETFNScanCheckHeader."Document Posted" then
                Error(AlreadyPostedErr);

        if ShowDialog then
            if not ConfirmManagement.GetResponse(StrSubstNo(ReopenQst, BETFNScanCheckHeader.TableCaption(), BETFNScanCheckHeader."Document No."), false) then
                exit;

        BETFNScanCheckHeader.Validate("Scan Finished", false);
        if BETFNScanCheckHeader."Approval needed" then
            BETFNScanCheckHeader.Validate("Approval needed", false);
        if BETFNScanCheckHeader."Document is approved" then
            BETFNScanCheckHeader.Validate("Document is approved", false);
        if BETFNScanCheckHeader."Approval Reason" <> '' then
            BETFNScanCheckHeader.Validate("Approval Reason", '');
        BETFNScanCheckHeader.Modify();
    end;

    local procedure CheckApprovalTransferHeader(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        UnknownSKUTxt: Label 'Unknown SKU';
        OvershipmentTxt: Label 'Overshipment';
    begin
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Manually created", true);
        BETFNScanCheckLine.SetFilter("Qty. Recorded", '>%1', 0);
        if not BETFNScanCheckLine.IsEmpty() then
            SetApprovalReason(BETFNScanCheckHeader, UnknownSKUTxt);

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Manually created", false);
        BETFNScanCheckLine.SetFilter("Qty. Difference", '>%1', 0);
        if not BETFNScanCheckLine.IsEmpty() then
            SetApprovalReason(BETFNScanCheckHeader, OvershipmentTxt);
    end;

    local procedure CheckApprovalTransferReceipt(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        OvershipmentTxt: Label 'Overshipment';
        UnknownSKUTxt: Label 'Unknown SKU';
    begin
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Manually created", true);
        BETFNScanCheckLine.SetFilter("Qty. Recorded", '>%1', 0);
        if not BETFNScanCheckLine.IsEmpty() then
            SetApprovalReason(BETFNScanCheckHeader, UnknownSKUTxt);

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Manually created", false);
        BETFNScanCheckLine.SetFilter("Qty. Difference", '>%1', 0);
        if not BETFNScanCheckLine.IsEmpty() then
            SetApprovalReason(BETFNScanCheckHeader, OvershipmentTxt);
    end;

    local procedure CheckApprovalWarehouseReceipt(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        OvershipmentTxt: Label 'Overshipment';
        UnknownSKUTxt: Label 'Unknown SKU';
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Manually created", true);
        BETFNScanCheckLine.SetFilter("Qty. Recorded", '>%1', 0);
        if not BETFNScanCheckLine.IsEmpty() then
            SetApprovalReason(BETFNScanCheckHeader, UnknownSKUTxt);

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Manually created", false);
        BETFNScanCheckLine.SetFilter("Qty. Difference", '>%1', 0);
        if not BETFNScanCheckLine.IsEmpty() then
            SetApprovalReason(BETFNScanCheckHeader, OvershipmentTxt);
    end;

    local procedure CheckApprovalPrintjob(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        NoLineFoundErr: Label 'No line found.';
        NoVariantErr: Label 'No variant chosen for item %1 %2.', Comment = '%1 %2';
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        if BETFNScanCheckLine.IsEmpty() then
            Error(NoLineFoundErr);

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Variant Code", '');
        if BETFNScanCheckLine.FindFirst() then begin
            BETFNScanCheckLine.CalcFields("Item Description");
            Error(NoVariantErr, BETFNScanCheckLine."Item No.", BETFNScanCheckLine."Item Description");
        end;
    end;

    local procedure CheckApprovalPhysInvRecording(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        NoLineFoundErr: Label 'No line found.';
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        if BETFNScanCheckLine.IsEmpty() then
            Error(NoLineFoundErr);
    end;

    local procedure CheckApprovalPurchaseHeader(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        NoLineFoundErr: Label 'No line found.';
        OvershipmentTxt: Label 'Overshipment';
        UnknownSKUTxt: Label 'Unknown SKU';
    begin
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Manually created", true);
        BETFNScanCheckLine.SetFilter("Qty. Recorded", '>%1', 0);
        if not BETFNScanCheckLine.IsEmpty() then
            SetApprovalReason(BETFNScanCheckHeader, UnknownSKUTxt);

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Manually created", false);
        BETFNScanCheckLine.SetFilter("Qty. Difference", '>%1', 0);
        if not BETFNScanCheckLine.IsEmpty() then
            SetApprovalReason(BETFNScanCheckHeader, OvershipmentTxt);

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        if BETFNScanCheckLine.IsEmpty() then
            Error(NoLineFoundErr);
    end;

    local procedure SetApprovalReason(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; Reason: Text)
    var
        Notification: Notification;
        NeedApprovalNotificationLbl: Label 'Document is not posted yet. The current scan %1 needs to be approved. Reason: %2', Comment = '%1 ScanDocNo, %2 Approval Reason';
    begin
        BETFNScanCheckHeader."Approval needed" := true;
        if BETFNScanCheckHeader."Approval Reason" = '' then
            BETFNScanCheckHeader."Approval Reason" := CopyStr(Reason, 1, 100)
        else
            BETFNScanCheckHeader."Approval Reason" := CopyStr(BETFNScanCheckHeader."Approval Reason" + ' ; ' + Reason, 1, MaxStrLen(BETFNScanCheckHeader."Approval Reason"));

        Notification.Message(StrSubstNo(NeedApprovalNotificationLbl, BETFNScanCheckHeader."Document No.", BETFNScanCheckHeader."Approval Reason"));
        Notification.Scope(NotificationScope::LocalScope);
        Notification.Send();
    end;

    procedure ApproveScanCheck(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ConfResultQst: Label 'You will approve %1 \Confirm scan inputs?', Comment = '%1';
        NoAppNeededErr: Label 'No approval needed.';
        ScanUnfinishedErr: Label 'Scan must be finished.';
    begin
        if not BETFNScanCheckHeader."Scan Finished" then
            if ShowDialog then
                Error(ScanUnfinishedErr)
            else
                exit;

        if not BETFNScanCheckHeader."Approval needed" then
            if ShowDialog then
                Error(NoAppNeededErr)
            else
                exit;

        if ShowDialog then
            if not ConfirmManagement.GetResponse(StrSubstNo(ConfResultQst, BETFNScanCheckHeader."Approval Reason".Replace(';', 'and')), false) then
                exit;

        BETFNScanCheckHeader."Document is approved" := true;
        BETFNScanCheckHeader."Approval Date" := CurrentDateTime();
        BETFNScanCheckHeader."Approval User" := CopyStr(UserId(), 1, 50);
        BETFNScanCheckHeader.Modify();
    end;

    #endregion Check, Approve and Finish

    #region Posting
    procedure PostScanCheck(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        DocNotApprErr: Label 'Document not approved.';
        DocPostedErr: Label 'Document already posted.';
        FinishQst: Label 'Do You really want to post document %1 "%2" with %3 "%4"?', Comment = '%1 %2 %3 %4';
        ScanFinishedErr: Label 'Scan must be finished.';
        UnhandledCaseErr: Label 'Source Type %1 is not implemented', Comment = '%1';
        IsHandled: Boolean;
    begin
        OnBeforePostScanCheck(BETFNScanCheckHeader, ShowDialog, IsHandled);
        if IsHandled then
            exit;

        if not BETFNScanCheckHeader."Scan Finished" then
            if ShowDialog then
                Error(ScanFinishedErr)
            else
                exit;

        if BETFNScanCheckHeader."Approval needed" and not BETFNScanCheckHeader."Document is approved" then
            if ShowDialog then
                Error(DocNotApprErr)
            else
                exit;

        if BETFNScanCheckHeader."Document Posted" then
            if ShowDialog then
                Error(DocPostedErr)
            else
                exit;

        if ShowDialog then
            if not ConfirmManagement.GetResponse(StrSubstNo(FinishQst, BETFNScanCheckHeader."Source Type", BETFNScanCheckHeader."Source No.", BETFNScanCheckHeader.TableCaption(), BETFNScanCheckHeader."Document No."), false) then
                exit;

        case BETFNScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                PostScanDocTransferHeader(BETFNScanCheckHeader);
            Database::"Transfer Receipt Header":
                PostScanDocTransferReceipt(BETFNScanCheckHeader);
            Database::"Warehouse Receipt Header":
                PostScanDocWarehouseReceipt(BETFNScanCheckHeader);
            Database::"Phys. Invt. Record Header":
                PostScanDocPhysInvRecording(BETFNScanCheckHeader);
            Database::"Purchase Header":
                case BETFNScanCheckHeader."Source Subtype" of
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
                        PostScanDocPurchaseHeaderReturnOrder(BETFNScanCheckHeader);
                end;
            else begin
                OnPostScanCheckBySourceTypeElse(BETFNScanCheckHeader, IsHandled);
                if not IsHandled then
                    Error(UnhandledCaseErr, BETFNScanCheckHeader."Source Type");
            end;
        end;
        BETFNScanCheckHeader.Validate("Document Posted", true);
        BETFNScanCheckHeader.Modify();
    end;

    local procedure PostScanDocTransferHeader(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckLine2: Record "BET FN Scan Check Line";
        ScanCheckLineIdent: Record "BET FN Scan Check Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        BETFNIdentificationCard: Record "BET FN Identification Card";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNTransOrdPostRcptFct: Codeunit "BET FN Trans Ord Post Rcpt Fct";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
        BETFNIdentificationNoMgt: Codeunit "BET FN Identification No Mgt";
        ReleaseTransferDocument: Codeunit "Release Transfer Document";
        BETFNTransfOrdWithoutTrans: Codeunit "BET FN TransfOrd Without Trans";
        AssignableOnLine, QtyToAssign : Decimal;
        NewLineNo: Integer;
        NotScannedErr: Label 'Please Scan Items first!';
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
        ProcessLineTxt: Label 'Processing lines';
        OverreceiptErr: Label 'The quantity you scanned is greater than the quantity you can ship/receive.';

    begin
        ResetQtyOnLines(BETFNScanCheckHeader);

        // Get and go through all needed scan lines  
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        BETFNScanCheckLine.SetRange("Line processed", false);

        if not BETFNScanCheckLine.FindSet(true) then
            Error(NotScannedErr);

        Clear(DialogMgt);
        DialogMgt.OpenDialog(BETFNScanCheckLine.Count(), ProcessLineTxt);

        TransferHeader.ReadIsolation(TransferHeader.ReadIsolation::UpdLock);
        TransferHeader.Get(BETFNScanCheckLine."Source ID");

        if TransferHeader.Status <> TransferHeader.Status::Open then
            ReleaseTransferDocument.Reopen(TransferHeader);

        repeat
            // Set scanned qty
            QtyToAssign := BETFNScanCheckLine."Qty. Recorded";

            // Get needed transfer line
            TransferLine.Reset();
            TransferLine.ReadIsolation(TransferLine.ReadIsolation::UpdLock);
            TransferLine.SetRange("Derived From Line No.", 0);
            TransferLine.SetRange("Document No.", BETFNScanCheckLine."Source ID");
            TransferLine.SetRange("Item No.", BETFNScanCheckLine."Item No.");
            TransferLine.SetRange("Variant Code", BETFNScanCheckLine."Variant Code");

            if not TransferLine.FindFirst() then
                if BETFNScanCheckHeader."Add new Lines allowed" and (BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Shipment) then begin
                    Clear(TransferLine);
                    NewLineNo := AddNewSourceDocLineFromPostScanCheck(BETFNScanCheckHeader, BETFNScanCheckLine, QtyToAssign);
                    TransferLine.Get(BETFNScanCheckLine."Source ID", NewLineNo);
                end;

            if TransferLine.FindSet(true) then
                repeat
                    // Fill Qty on Transfer Lines depending on ship vs receive 
                    case BETFNScanCheckHeader."Scan Check Process Type" of
                        BETFNScanCheckHeader."Scan Check Process Type"::Shipment:
                            begin
                                // Set max. possible assignable qty 
                                AssignableOnLine := TransferLine.Quantity - TransferLine."Quantity Shipped";

                                if (AssignableOnLine >= QtyToAssign) and (AssignableOnLine > 0) then begin
                                    TransferLine.Validate("Qty. to Ship", QtyToAssign);
                                    QtyToAssign := 0;
                                end else begin
                                    TransferLine.Validate("Qty. to Ship", AssignableOnLine);
                                    QtyToAssign := QtyToAssign - AssignableOnLine;
                                end;

                                TransferLine.Modify();
                            end;
                        BETFNScanCheckHeader."Scan Check Process Type"::Receive:
                            begin
                                AssignableOnLine := TransferLine."Quantity Shipped" - TransferLine."Quantity Received";

                                if (AssignableOnLine >= QtyToAssign) and (AssignableOnLine > 0) then begin
                                    TransferLine.Validate("Qty. to Receive", QtyToAssign);
                                    QtyToAssign := 0;
                                end else begin
                                    TransferLine.Validate("Qty. to Receive", AssignableOnLine);
                                    QtyToAssign := QtyToAssign - AssignableOnLine;
                                end;

                                TransferLine.Modify();
                            end;
                    end;
                until (TransferLine.Next() = 0) or (QtyToAssign = 0);

            if QtyToAssign > 0 then
                if BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Receive then
                    Error(OverreceiptErr)
                else begin
                    TransferLine.Validate("Quantity", TransferLine.Quantity + QtyToAssign);
                    TransferLine.Validate("Qty. to Ship", TransferLine."Qty. to Ship");
                    TransferLine.Modify();
                    QtyToAssign := 0;
                end;


            ScanCheckLine2.Get(BETFNScanCheckLine."Document No.", BETFNScanCheckLine."Line No.");
            ScanCheckLine2."Line processed" := true;
            ScanCheckLine2.Modify();

            // collect ident lines
            ScanCheckLineIdent.Reset();
            ScanCheckLineIdent.SetRange("Document No.", ScanCheckLine2."Document No.");
            ScanCheckLineIdent.SetRange("Scan Line Type", ScanCheckLineIdent."Scan Line Type"::Ident);
            ScanCheckLineIdent.SetFilter("Qty. Recorded", '<>%1', 0);
            ScanCheckLineIdent.SetRange("Line processed", false);
            ScanCheckLineIdent.SetRange("SKU Line No.", ScanCheckLine2."Line No.");
            if ScanCheckLineIdent.FindSet(true) then
                repeat
                    if (ScanCheckLineIdent."Serial No." <> '') then
                        BETFNIdentificationCard.Get(ScanCheckLineIdent."Serial No.")
                    else
                        BETFNIdentificationCard.Get(ScanCheckLineIdent."Lot No.");

                    BETFNIdentificationNoMgt.InsertReservationEntry(TransferLine, BETFNIdentificationCard, ScanCheckLineIdent."Qty. Recorded");
                until ScanCheckLineIdent.Next() = 0;
            DialogMgt.UpdateDialog(0);
        until BETFNScanCheckLine.Next() = 0;

        // Post Transfer Header with the specfied Qties
        TransferHeader.Get(TransferLine."Document No.");
        OnBeforePostTransferHeader(BETFNScanCheckHeader, TransferHeader);
        case BETFNScanCheckHeader."Scan Check Process Type" of
            BETFNScanCheckHeader."Scan Check Process Type"::"Shipment":
                if (this.CheckFashionStandardPostDirectTransfer() and (TransferLine."In-Transit Code" = '')) then
                    BETFNTransfOrdWithoutTrans.Run(TransferHeader)
                else
                    BETFNTransOrdPostShptFct.CallTransOrdPostShipmentWithSupressedCommit(TransferHeader);
            BETFNScanCheckHeader."Scan Check Process Type"::Receive:
                BETFNTransOrdPostRcptFct.CallTransOrdPostReceiptWithSupressedCommit(TransferHeader);
            else
                Error(NotValidTypeErr, BETFNScanCheckHeader."Scan Check Process Type", TransferHeader."No.");
        end;
        DialogMgt.CloseDialog();
    end;

    // TODO refactor!
    local procedure PostScanDocTransferReceipt(var
                                                   BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNIdentificationCard: Record "BET FN Identification Card";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckLine2: Record "BET FN Scan Check Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        ItemJournalLine: Record "Item Journal Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNIdentificationNoMgt: Codeunit "BET FN Identification No Mgt";
        LineNo: Integer;
        NotScannedErr: Label 'Please Scan Items first!';
        ProcessLineTxt: Label 'Processing lines';
    begin
        GetScanCheckSourceTable(ScanCheckSourceTable, BETFNScanCheckHeader."Source Type");
        ScanCheckSourceTable.TestField("Correction Journal Template");
        ScanCheckSourceTable.TestField("Correction Journal Batch");

        ItemJournalLine.Reset();
        ItemJournalLine.SetRange("Journal Template Name", ScanCheckSourceTable."Correction Journal Template");
        ItemJournalLine.SetRange("Journal Batch Name", ScanCheckSourceTable."Correction Journal Batch");
        if ItemJournalLine.FindLast() then
            LineNo := ItemJournalLine."Line No.";

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetRange("Has Difference", true);
        BETFNScanCheckLine.SetRange("Line processed", false);

        if not BETFNScanCheckLine.FindSet(true) then
            Error(NotScannedErr)

        else begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(BETFNScanCheckLine.Count(), ProcessLineTxt);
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
                ItemJournalLine.Validate("Item No.", BETFNScanCheckLine."Item No.");
                ItemJournalLine.Validate("Variant Code", BETFNScanCheckLine."Variant Code");
                if BETFNScanCheckLine."Qty. Difference" > 0 then begin
                    ItemJournalLine.Validate("Location Code", BETFNScanCheckLine."Location Code");
                    ItemJournalLine.Validate("New Location Code", BETFNScanCheckLine."New Location Code");
                end else begin
                    ItemJournalLine.Validate("Location Code", BETFNScanCheckLine."New Location Code");
                    ItemJournalLine.Validate("New Location Code", BETFNScanCheckLine."Location Code");
                end;
                ItemJournalLine.Validate(Quantity, Abs(BETFNScanCheckLine."Qty. Difference"));
                ItemJournalLine.Validate("Posting Date", WorkDate());
                ItemJournalLine.Validate("Document No.", BETFNScanCheckHeader."Document No.");
                ItemJournalLine."BET FN Source Document No" := BETFNScanCheckHeader."Source No.";
                //ItemJournalLine_LT.Validate("Gen. Bus. Posting Group",FashionSetup_LT."Gen. Bus. Posting Group Tr. Di");
                ItemJournalLine."BET FN GTIN Code" := BETFNScanCheckLine."GTIN Code";
                ItemJournalLine.Modify();

                Clear(BETFNIdentificationCard);
                if ItemJournalLine."BET FN Ident Nos Type Enum" = ItemJournalLine."BET FN Ident Nos Type Enum"::"Single Ident" then
                    BETFNIdentificationCard.Get(BETFNScanCheckLine."Serial No.");

                if ItemJournalLine."BET FN Ident Nos Type Enum" = ItemJournalLine."BET FN Ident Nos Type Enum"::"Group Ident" then
                    BETFNIdentificationCard.Get(BETFNScanCheckLine."Lot No.");

                Clear(BETFNIdentificationNoMgt);
                BETFNIdentificationNoMgt.InsertReservationEntry(ItemJournalLine, BETFNIdentificationCard, Abs(BETFNScanCheckLine."Qty. Difference"));

                ScanCheckLine2.Get(BETFNScanCheckLine."Document No.", BETFNScanCheckLine."Line No.");
                ScanCheckLine2."Line processed" := true;
                ScanCheckLine2.Modify();

                DialogMgt.UpdateDialog(0);

            until BETFNScanCheckLine.Next() = 0;
        end;

        DialogMgt.CloseDialog();
    end;

    local procedure PostScanDocWarehouseReceipt(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLine2: Record "BET FN Scan Check Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        Assignable, AssignableOnLine, QtyToAssign : Decimal;
        NewLineNo: Integer;
        NotScannedErr: Label 'Please Scan Items first!';
        ProcessLineTxt: Label 'Processing lines';
        OverreceiptSourceDocErr: Label 'Overreceipt is allowed only for Purchase related Warehouse Receipts.';
    begin
        ResetQtyOnLines(BETFNScanCheckHeader);

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        BETFNScanCheckLine.SetRange("Line processed", false);

        if not BETFNScanCheckLine.FindSet(true) then
            Error(NotScannedErr);

        if (BETFNScanCheckHeader."Vendor Shipment No." <> '') and WarehouseReceiptHeader.Get(BETFNScanCheckHeader."Source No.") and
           (BETFNScanCheckHeader."Vendor Shipment No." <> WarehouseReceiptHeader."Vendor Shipment No.") and
           (WarehouseReceiptHeader."BET FN Source Type" = Database::"Purchase Line") then begin
            WarehouseReceiptHeader.Validate("Vendor Shipment No.", BETFNScanCheckHeader."Vendor Shipment No.");
            WarehouseReceiptHeader.Modify();
        end;
        Clear(DialogMgt);
        DialogMgt.OpenDialog(BETFNScanCheckLine.Count(), ProcessLineTxt);

        repeat
            QtyToAssign := BETFNScanCheckLine."Qty. Recorded";

            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("No.", BETFNScanCheckLine."Source ID");
            WarehouseReceiptLine.SetRange("Item No.", BETFNScanCheckLine."Item No.");
            WarehouseReceiptLine.SetRange("Variant Code", BETFNScanCheckLine."Variant Code");

            OnAfterFilterWarehouseReceiptLineOnPostScanDocWarehouseReceipt(BETFNScanCheckHeader, WarehouseReceiptLine);
            WarehouseReceiptLine.DeleteQtyToReceive(WarehouseReceiptLine);

            // Try add new line for unknown SKU
            if (WarehouseReceiptLine.IsEmpty()) and (BETFNScanCheckHeader."Add new Lines allowed") then begin
                Clear(WarehouseReceiptLine);
                NewLineNo := AddNewSourceDocLineFromPostScanCheck(BETFNScanCheckHeader, BETFNScanCheckLine, QtyToAssign);
                WarehouseReceiptLine.Get(BETFNScanCheckLine."Source ID", NewLineNo);
            end else
                // For each SKU (with different source Nos.) in WarehouseReceiptLine
                if not WarehouseReceiptLine.IsEmpty() then begin
                    WarehouseReceiptLine.CalcSums(Quantity, "Qty. Received");

                    //Prüfen, ob ggf. bereits zugewiesene Mengen
                    Assignable := WarehouseReceiptLine.Quantity - WarehouseReceiptLine."Qty. Received";
                    // Same SKU different Source
                    if WarehouseReceiptLine.FindSet(true) then
                        repeat
                            AssignableOnLine := WarehouseReceiptLine.Quantity - WarehouseReceiptLine."Qty. Received";

                            if QtyToAssign <= AssignableOnLine then begin
                                WarehouseReceiptLine.Validate("Qty. to Receive", QtyToAssign);
                                QtyToAssign := 0;
                            end else begin
                                WarehouseReceiptLine.Validate("Qty. to Receive", AssignableOnLine);
                                QtyToAssign := QtyToAssign - AssignableOnLine;
                            end;

                            OnBeforeModifyWarehouseReceiptLine(WarehouseReceiptHeader, WarehouseReceiptLine, BETFNScanCheckHeader, BETFNScanCheckLine, Assignable, QtyToAssign);
                            WarehouseReceiptLine.Modify();
                        until (WarehouseReceiptLine.Next() = 0) or (QtyToAssign = 0);

                    if QtyToAssign > 0 then begin // set Overreceipt qty on last line
                        WarehouseReceiptHeader.Get(BETFNScanCheckHeader."Source No.");
                        if WarehouseReceiptHeader."BET FN Source Type" in [Database::"Purchase Line", Database::"BET FN Advice Line"] then begin
                            WarehouseReceiptHeader."BET FN Allowance Overship" := true;
                            WarehouseReceiptHeader.Modify();

                            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine."Qty. to Receive" + QtyToAssign);
                            WarehouseReceiptLine.Modify();
                        end
                        else
                            Error(OverreceiptSourceDocErr);
                    end;

                    QtyToAssign := 0;
                end else
                    Error('');

            ApplyReceiptTracking(BETFNScanCheckHeader, BETFNScanCheckLine);

            BETFNScanCheckLine2.ReadIsolation(IsolationLevel::UpdLock);
            BETFNScanCheckLine2.Get(BETFNScanCheckLine."Document No.", BETFNScanCheckLine."Line No.");
            BETFNScanCheckLine2."Line processed" := true;
            BETFNScanCheckLine2.Modify();

            DialogMgt.UpdateDialog(0);

        until BETFNScanCheckLine.Next() = 0;

        OnAfterModifyQtyOnBeforePostWarehouseReceipt(BETFNScanCheckHeader, WarehouseReceiptHeader);

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", BETFNScanCheckLine."Source ID");
        WarehouseReceiptLine.SetFilter("Qty. to Receive", '<>%1', 0);
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);

        DialogMgt.CloseDialog();
    end;

    local procedure ApplyReceiptTracking(ScanCheckHeader: Record "BET FN Scan Check Header"; SKULine: Record "BET FN Scan Check Line")
    var
        IdentLine: Record "BET FN Scan Check Line";
        IdentLineToModify: Record "BET FN Scan Check Line";
        Item: Record Item;
        ItemTrackingCode: Record "Item Tracking Code";
        ReservationEntry: Record "Reservation Entry";
        ReservationEntryToModify: Record "Reservation Entry";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        TempIdentLine: Record "BET FN Scan Check Line" temporary;
        TempIdentLineToModify: Record "BET FN Scan Check Line" temporary;
        QuantityOnLine: Decimal;
        QuantityToAssign: Decimal;
        QuantityToHandleBase: Decimal;
        QuantityRemainingBase: Decimal;
        TrackingQuantityErr: Label 'Receipt %1 has %2 counted units but %3 tracked units for item %4, variant %5. Complete or correct its identity counts before posting.', Comment = '%1 = receipt, %2 = counted, %3 = tracked, %4 = item, %5 = variant';
        SourceQuantityErr: Label 'Receipt %1 cannot assign all tracking for item %2, variant %3 to its receiving source lines. Check their quantities and units of measure.', Comment = '%1 = receipt, %2 = item, %3 = variant';
        SourceTrackingErr: Label 'Receipt %1, item %2 uses source type %3, document %4. Tracking cannot yet be passed to this source-specific posting process. Keep the receipt unposted until that tracking integration is completed.', Comment = '%1 = receipt, %2 = item, %3 = source type, %4 = source document';
        SerialQuantityErr: Label 'Receipt %1, line %2 cannot receive serial %3 with base quantity %4. Receive exactly one base unit per serial number.', Comment = '%1 = receipt, %2 = line, %3 = serial, %4 = base quantity';
    begin
        Item.Get(SKULine."Item No.");
        if Item."Item Tracking Code" = '' then
            exit;
        ItemTrackingCode.Get(Item."Item Tracking Code");
        if not (ItemTrackingCode."SN Specific Tracking" or ItemTrackingCode."Lot Specific Tracking" or
                ItemTrackingCode."SN Warehouse Tracking" or ItemTrackingCode."Lot Warehouse Tracking") then
            exit;
        IdentLine.SetRange("Document No.", SKULine."Document No.");
        IdentLine.SetRange("SKU Line No.", SKULine."Line No.");
        IdentLine.SetRange("Scan Line Type", IdentLine."Scan Line Type"::Ident);
        IdentLine.SetRange("Line processed", false);
        IdentLine.SetFilter("Qty. Recorded", '>0');
        IdentLine.CalcSums("Qty. Recorded");
        if IdentLine."Qty. Recorded" <> SKULine."Qty. Recorded" then
            Error(TrackingQuantityErr, ScanCheckHeader."Source No.", SKULine."Qty. Recorded", IdentLine."Qty. Recorded", SKULine."Item No.", SKULine."Variant Code");
        if IdentLine.FindSet() then
            repeat
                TempIdentLine := IdentLine;
                TempIdentLine.Insert();
            until IdentLine.Next() = 0;
        TempIdentLineToModify.Copy(TempIdentLine, true);
        WarehouseReceiptLine.SetRange("No.", ScanCheckHeader."Source No.");
        WarehouseReceiptLine.SetRange("Item No.", SKULine."Item No.");
        WarehouseReceiptLine.SetRange("Variant Code", SKULine."Variant Code");
        WarehouseReceiptLine.SetFilter("Qty. to Receive", '>0');
        if WarehouseReceiptLine.FindSet() then
            repeat
                // TODO: Extend the separately scoped advice/floating-stock receipt process to consume these counted identities in its transfer journals and posted receipt tracking; standard source reservations alone cannot cover that posting path.
                if not (WarehouseReceiptLine."Source Type" in [Database::"Purchase Line", Database::"Sales Line", Database::"Transfer Line"]) then
                    Error(SourceTrackingErr, WarehouseReceiptLine."No.", WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Source Type", WarehouseReceiptLine."Source No.");
                QuantityOnLine := WarehouseReceiptLine."Qty. to Receive";
                ReservationEntry.Reset();
                ReservationEntry.ReadIsolation(IsolationLevel::UpdLock);
                ReservationEntry.SetRange("Source Type", WarehouseReceiptLine."Source Type");
                ReservationEntry.SetRange("Source Subtype", WarehouseReceiptLine."Source Subtype");
                ReservationEntry.SetRange("Source ID", WarehouseReceiptLine."Source No.");
                ReservationEntry.SetRange("Source Batch Name", '');
                ReservationEntry.SetRange("Source Prod. Order Line", 0);
                ReservationEntry.SetRange("Source Ref. No.", WarehouseReceiptLine."Source Line No.");
                ReservationEntry.SetRange(Positive, true);
                if ReservationEntry.FindSet() then
                    repeat
                        ReservationEntryToModify := ReservationEntry;
                        ReservationEntryToModify."Qty. to Handle (Base)" := 0;
                        ReservationEntryToModify."Qty. to Invoice (Base)" := 0;
                        ReservationEntryToModify.Modify(true);
                    until ReservationEntry.Next() = 0;
                TempIdentLine.Reset();
                TempIdentLine.SetFilter("Qty. Recorded", '>0');
                if TempIdentLine.FindSet() then
                    repeat
                        QuantityToAssign := TempIdentLine."Qty. Recorded";
                        if QuantityToAssign > QuantityOnLine then
                            QuantityToAssign := QuantityOnLine;
                        QuantityRemainingBase := Round(QuantityToAssign * WarehouseReceiptLine."Qty. per Unit of Measure", 0.00001);
                        if TempIdentLine."Serial No." <> '' then
                            if QuantityRemainingBase <> 1 then
                                Error(SerialQuantityErr, WarehouseReceiptLine."No.", WarehouseReceiptLine."Line No.", TempIdentLine."Serial No.", QuantityRemainingBase);
                        ReservationEntry.SetRange("Item No.", TempIdentLine."Item No.");
                        ReservationEntry.SetRange("Variant Code", TempIdentLine."Variant Code");
                        ReservationEntry.SetRange("Serial No.", TempIdentLine."Serial No.");
                        ReservationEntry.SetRange("Lot No.", TempIdentLine."Lot No.");
                        if ReservationEntry.FindSet() then
                            repeat
                                QuantityToHandleBase := ReservationEntry."Quantity (Base)";
                                if QuantityToHandleBase > QuantityRemainingBase then
                                    QuantityToHandleBase := QuantityRemainingBase;
                                ReservationEntryToModify := ReservationEntry;
                                ReservationEntryToModify."Qty. to Handle (Base)" := QuantityToHandleBase;
                                ReservationEntryToModify."Qty. to Invoice (Base)" := QuantityToHandleBase;
                                ReservationEntryToModify.Modify(true);
                                QuantityRemainingBase -= QuantityToHandleBase;
                            until (ReservationEntry.Next() = 0) or (QuantityRemainingBase = 0);
                        if QuantityRemainingBase > 0 then
                            CreateReceiptTrackingEntry(WarehouseReceiptLine, TempIdentLine, QuantityRemainingBase);
                        QuantityOnLine -= QuantityToAssign;
                        TempIdentLineToModify := TempIdentLine;
                        TempIdentLineToModify."Qty. Recorded" -= QuantityToAssign;
                        TempIdentLineToModify.Modify();
                    until (TempIdentLine.Next() = 0) or (QuantityOnLine = 0);
                if QuantityOnLine <> 0 then
                    Error(SourceQuantityErr, ScanCheckHeader."Source No.", SKULine."Item No.", SKULine."Variant Code");
            until WarehouseReceiptLine.Next() = 0;
        TempIdentLine.Reset();
        TempIdentLine.SetFilter("Qty. Recorded", '<>0');
        if not TempIdentLine.IsEmpty() then
            Error(SourceQuantityErr, ScanCheckHeader."Source No.", SKULine."Item No.", SKULine."Variant Code");
        if IdentLine.FindSet() then
            repeat
                IdentLineToModify.ReadIsolation(IsolationLevel::UpdLock);
                IdentLineToModify.Get(IdentLine."Document No.", IdentLine."Line No.");
                IdentLineToModify."Line processed" := true;
                IdentLineToModify.Modify();
            until IdentLine.Next() = 0;
    end;

    local procedure CreateReceiptTrackingEntry(WarehouseReceiptLine: Record "Warehouse Receipt Line"; IdentLine: Record "BET FN Scan Check Line"; QuantityBase: Decimal)
    var
        TempReservationEntry: Record "Reservation Entry" temporary;
        CreateReservEntry: Codeunit "Create Reserv. Entry";
    begin
        TempReservationEntry."Serial No." := IdentLine."Serial No.";
        TempReservationEntry."Lot No." := IdentLine."Lot No.";
        CreateReservEntry.CreateReservEntryFor(WarehouseReceiptLine."Source Type", WarehouseReceiptLine."Source Subtype", WarehouseReceiptLine."Source No.", '', 0,
            WarehouseReceiptLine."Source Line No.", WarehouseReceiptLine."Qty. per Unit of Measure",
            QuantityBase / WarehouseReceiptLine."Qty. per Unit of Measure", QuantityBase, TempReservationEntry);
        CreateReservEntry.SetQtyToHandleAndInvoice(QuantityBase, QuantityBase);
        CreateReservEntry.CreateEntry(WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Variant Code", WarehouseReceiptLine."Location Code",
            WarehouseReceiptLine.Description, WarehouseReceiptLine."Due Date", 0D, 0, TempReservationEntry."Reservation Status"::Surplus);
    end;

    // TODO refactor!
    local procedure PostScanDocPhysInvRecording(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLine2: Record "BET FN Scan Check Line";
        PhysInvtRecordingHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordingLine: Record "Phys. Invt. Record Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        Barcode: Code[20];
        QtyToAssign: Decimal;
        BarcodeNotFoundErr: Label 'No Barcode found in line %1', Comment = '%1';
        NotScannedErr: Label 'Please Scan Items first!';
        ProcessLineTxt: Label 'Processing lines';
    begin
        PhysInvtRecordingHeader.Get(BETFNScanCheckHeader."Source No.", BETFNScanCheckHeader."Source Subtype");
        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        BETFNScanCheckLine.SetRange("Line processed", false);

        if not BETFNScanCheckLine.FindSet(true) then
            Error(NotScannedErr)

        else begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(BETFNScanCheckLine.Count(), ProcessLineTxt);

            repeat
                QtyToAssign := BETFNScanCheckLine."Qty. Recorded";

                if BETFNScanCheckLine."Source Ref. No." <> 0 then
                    if PhysInvtRecordingLine.Get(BETFNScanCheckLine."Source ID", BETFNScanCheckLine."Source Subtype", BETFNScanCheckLine."Source Ref. No.") then begin
                        PhysInvtRecordingLine.Validate(Quantity, QtyToAssign);
                        PhysInvtRecordingLine.Modify();
                        QtyToAssign := 0;
                    end;

                if QtyToAssign <> 0 then begin
                    Barcode := GetBarcodeFromScanCheckLine(BETFNScanCheckLine);
                    if Barcode = '' then
                        Error(BarcodeNotFoundErr, BETFNScanCheckLine."Line No.");
                    QtyToAssign := 0;
                end;

                BETFNScanCheckLine2.Get(BETFNScanCheckLine."Document No.", BETFNScanCheckLine."Line No.");
                BETFNScanCheckLine2."Line processed" := true;
                BETFNScanCheckLine2.Modify();

                DialogMgt.UpdateDialog(0);

            until BETFNScanCheckLine.Next() = 0;
        end;

        DialogMgt.CloseDialog();
    end;

    local procedure PostScanDocPurchaseHeaderReturnOrder(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        BETFNScanCheckLine2: Record "BET FN Scan Check Line";
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        Assignable, QtyToAssign : Decimal;
        NewLineNo: Integer;
        NotScannedErr: Label 'Please Scan Items first!';
        NotValidTypeErr: Label 'The Type %1 is not valid for the Document %2', Comment = '%1; %2';
        ProcessLineTxt: Label 'Processing lines';
    begin
        ResetQtyOnLines(BETFNScanCheckHeader);

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", BETFNScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        BETFNScanCheckLine.SetRange("Line processed", false);

        if not BETFNScanCheckLine.FindSet(true) then
            Error(NotScannedErr);

        Clear(BETFNDialogMgt);
        BETFNDialogMgt.OpenDialog(BETFNScanCheckLine.Count(), ProcessLineTxt);

        PurchaseHeader.ReadIsolation(PurchaseHeader.ReadIsolation::UpdLock);
        PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", BETFNScanCheckLine."Source ID");
        if PurchaseHeader.Status <> PurchaseHeader.Status::Open then begin
            PurchaseHeader.Validate(Status, PurchaseHeader.Status::Open);
            PurchaseHeader.Modify()
        end;

        repeat
            QtyToAssign := BETFNScanCheckLine."Qty. Recorded";

            PurchaseLine.Reset();
            PurchaseLine.ReadIsolation(PurchaseLine.ReadIsolation::UpdLock);
            PurchaseLine.SetRange("Document No.", BETFNScanCheckLine."Source ID");
            PurchaseLine.SetRange("Document Type", GetPurchaseHeaderTypeFromSourceSubType(BETFNScanCheckHeader));
            PurchaseLine.SetRange("No.", BETFNScanCheckLine."Item No.");
            PurchaseLine.SetRange("Variant Code", BETFNScanCheckLine."Variant Code");

            // Create a new line on the source document if the user is allowed to scan an unknown SKU
            if not PurchaseLine.FindFirst() then
                if BETFNScanCheckHeader."Add new Lines allowed" and (BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Shipment) then begin
                    PurchaseLine.Reset();
                    NewLineNo := AddNewSourceDocLineFromPostScanCheck(BETFNScanCheckHeader, BETFNScanCheckLine, QtyToAssign);
                    PurchaseLine.Get(GetPurchaseHeaderTypeFromSourceSubType(BETFNScanCheckHeader), BETFNScanCheckLine."Source ID", NewLineNo);
                end;

            // Set the scanned Qty on the Return Order Lines
            case BETFNScanCheckHeader."Scan Check Process Type" of
                BETFNScanCheckHeader."Scan Check Process Type"::Shipment, BETFNScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice":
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
                            GetScanCheckSourceTable(BETFNScanCheckSourceTable, Database::"Purchase Header");
                            if BETFNScanCheckSourceTable."Allow Overship" then begin
                                PurchaseLine.Validate("Over-Receipt Quantity", PurchaseLine."Over-Receipt Quantity" + QtyToAssign);
                                PurchaseLine.Validate(Quantity, PurchaseLine.Quantity + QtyToAssign);
                                QtyToAssign := 0;
                            end;
                        end;
                        PurchaseLine.Modify();
                    end;
                BETFNScanCheckHeader."Scan Check Process Type"::Invoice:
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

            BETFNScanCheckLine2.Get(BETFNScanCheckLine."Document No.", BETFNScanCheckLine."Line No.");
            BETFNScanCheckLine2."Line processed" := true;
            BETFNScanCheckLine2.Modify();

            BETFNDialogMgt.UpdateDialog(0);
        until BETFNScanCheckLine.Next() = 0;

        // Post the Return Order
        case BETFNScanCheckHeader."Scan Check Process Type" of
            BETFNScanCheckHeader."Scan Check Process Type"::Shipment:
                begin
                    PurchaseHeader.Ship := true;
                    PurchaseHeader.Invoice := false;
                    PurchaseHeader.Modify();

                    BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
                end;
            BETFNScanCheckHeader."Scan Check Process Type"::Invoice:
                begin
                    PurchaseHeader.Ship := false;
                    PurchaseHeader.Invoice := true;
                    PurchaseHeader.Validate("Vendor Cr. Memo No.", BETFNScanCheckHeader."Vendor Cr. Memo No.");
                    PurchaseHeader.Modify();

                    BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
                end;
            BETFNScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice":
                begin
                    PurchaseHeader.Ship := true;
                    PurchaseHeader.Invoice := true;
                    PurchaseHeader.Validate("Vendor Cr. Memo No.", BETFNScanCheckHeader."Vendor Cr. Memo No.");
                    PurchaseHeader.Modify();

                    BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
                end;
            else
                Error(NotValidTypeErr, BETFNScanCheckHeader."Scan Check Process Type", PurchaseLine."Document No.");
        end;
        BETFNDialogMgt.CloseDialog();
    end;

    local procedure PrintPostedSourceDocument(TempBETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        PurchaseHeader: Record "Purchase Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        TransferOrderPostPrint: Codeunit "TransferOrder-Post + Print";
        PurchPostPrint: Codeunit "Purch.-Post + Print";
        WarehouseDocumentPrint: Codeunit "Warehouse Document-Print";
        UnhandledErr: Label 'Source Type %1 not implemented', Comment = '%1';
        IsHandled: Boolean;
    begin
        if BETFNScanCheckSourceTable.Get(TempBETFNScanCheckHeader."Source Type")
            and not BETFNScanCheckSourceTable."Auto. Print after Posting" then
            exit;

        Commit(); // Commit Before Printing!

        case TempBETFNScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                case TempBETFNScanCheckHeader."Scan Check Process Type" of
                    TempBETFNScanCheckHeader."Scan Check Process Type"::"Shipment":
                        begin
                            TransferShipmentHeader.SetRange("Transfer Order No.", TempBETFNScanCheckHeader."Source No.");
                            TransferShipmentHeader.FindLast();
                            TransferOrderPostPrint.PrintShipment(TransferShipmentHeader."No.");
                        end;
                    TempBETFNScanCheckHeader."Scan Check Process Type"::Receive:
                        begin
                            TransferReceiptHeader.SetRange("Transfer Order No.", TempBETFNScanCheckHeader."Source No.");
                            TransferReceiptHeader.FindLast();
                            TransferOrderPostPrint.PrintReceipt(TransferReceiptHeader."No.");
                        end;
                end;
            Database::"Transfer Receipt Header":
                ;
            Database::"Warehouse Receipt Header":
                begin
                    PostedWhseReceiptHeader.SetRange("Whse. Receipt No.", TempBETFNScanCheckHeader."Source No.");
                    PostedWhseReceiptHeader.SetRange("Location Code", TempBETFNScanCheckHeader."Store Location Code");
                    PostedWhseReceiptHeader.FindLast();
                    WarehouseDocumentPrint.PrintPostedRcptHeader(PostedWhseReceiptHeader);
                end;
            //Database::"POS Omnichannel Header": Error('Noch zu programmieren');
            Database::"BET FN Label Print Job Header":
                ;
            Database::"Phys. Invt. Record Header":
                ;
            Database::"Purchase Header":
                case TempBETFNScanCheckHeader."Source Subtype" of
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
                        begin
                            PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", TempBETFNScanCheckHeader."Source No.");
                            case TempBETFNScanCheckHeader."Scan Check Process Type" of
                                TempBETFNScanCheckHeader."Scan Check Process Type"::Shipment:
                                    PurchPostPrint.PrintShip(PurchaseHeader);
                                TempBETFNScanCheckHeader."Scan Check Process Type"::Invoice:
                                    PurchPostPrint.PrintCrMemo(PurchaseHeader);
                                TempBETFNScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice":
                                    begin
                                        PurchPostPrint.PrintShip(PurchaseHeader);
                                        PurchPostPrint.PrintCrMemo(PurchaseHeader);
                                    end;
                            end;
                        end;
                end;
            else begin
                OnPrintPostedSourceDocumentBySourceTypeElse(TempBETFNScanCheckHeader, IsHandled);
                if not IsHandled then
                    Error(UnhandledErr, TempBETFNScanCheckHeader."Source Type");
            end;
        end;
    end;
    #endregion Posting

    #region Create new source document lines 

    local procedure AddNewSourceDocLineFromPostScanCheck(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var BETFNScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal): Integer
    begin
        case BETFNScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                exit(AddNewLineForTransferHeader(BETFNScanCheckLine, QtyToAssign));
            Database::"Transfer Receipt Header":
                ;// AddNewLineForTransferReceipt(BETFNScanCheckHeader);
            Database::"Warehouse Receipt Header":
                exit(AddNewLineForWarehouseReceipt(BETFNScanCheckLine, QtyToAssign));
            //Database::"POS Omnichannel Header": Error('Noch zu programmieren');
            Database::"BET FN Label Print Job Header":
                ;// AddNewLineForPrintjob(BETFNScanCheckHeader);
            Database::"Phys. Invt. Record Header":
                ;// AddNewLineForPhysInvRecording(BETFNScanCheckHeader);
            Database::"Purchase Header":
                exit(AddNewLineForPurchaseHeader(BETFNScanCheckHeader, BETFNScanCheckLine, QtyToAssign));
        end;
    end;

    local procedure AddNewLineForTransferHeader(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal): Integer
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        NextLineNo: Integer;
    begin
        Clear(TransferLine);
        TransferLine.Reset();
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetRange("Document No.", BETFNScanCheckLine."Source ID");
        TransferLine.SetRange("Item No.", BETFNScanCheckLine."Item No.");
        TransferLine.SetRange("Variant Code", BETFNScanCheckLine."Variant Code");
        if not TransferLine.IsEmpty() then
            exit;

        TransferHeader.Reset();
        TransferHeader.SetRange("No.", BETFNScanCheckLine."Source ID");
        if not TransferHeader.FindFirst() then
            exit;

        if (TransferHeader.Status <> TransferHeader.Status::Open) then begin
            TransferHeader.Validate(Status, TransferHeader.Status::Open);
            TransferHeader.Modify();
        end;

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", BETFNScanCheckLine."Source ID");
        TransferLine.ReadIsolation(TransferLine.ReadIsolation::UpdLock);

        if TransferLine.FindLast() then
            NextLineNo := TransferLine."Line No." + 10000
        else
            NextLineNo := 10000;

        TransferLine.Init();
        TransferLine.Validate("Document No.", BETFNScanCheckLine."Source ID");
        TransferLine.Validate("Line No.", NextLineNo);
        TransferLine.Validate("Item No.", BETFNScanCheckLine."Item No.");
        TransferLine.Validate("Variant Code", BETFNScanCheckLine."Variant Code");
        TransferLine.Validate(Quantity, QtyToAssign);
        TransferLine.Validate("BET FN Source No", BETFNScanCheckLine."Document No.");
        TransferLine.Validate("BET FN Source Type", Database::"BET FN Scan Check Header");
        TransferLine.Validate("BET FN Source Line No", 0);
        TransferLine.Validate("BET FN Source Subtype", 0);
        TransferLine.Insert();
        exit(TransferLine."Line No.");
    end;

    local procedure AddNewLineForWarehouseReceipt(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal): Integer
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchasesWarehouseMgt: Codeunit "Purchases Warehouse Mgt.";
        NextLineNo: Integer;
        IsHandled: Boolean;
    begin
        OnBeforeAddNewLineForWarehouseReceipt(BETFNScanCheckLine, QtyToAssign, NextLineNo, IsHandled);
        if IsHandled then
            exit(NextLineNo);

        // Check if Warehouse Receipt line already exists        
        Clear(WarehouseReceiptLine);
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", BETFNScanCheckLine."Source ID");
        WarehouseReceiptLine.SetRange("Item No.", BETFNScanCheckLine."Item No.");
        WarehouseReceiptLine.SetRange("Variant Code", BETFNScanCheckLine."Variant Code");
        if not WarehouseReceiptLine.IsEmpty() then
            exit;

        // Find source of Warehouse Receipt
        WarehouseReceiptHeader.ReadIsolation(WarehouseReceiptHeader.ReadIsolation::UpdLock);
        WarehouseReceiptHeader.Get(BETFNScanCheckLine."Source ID");

        case WarehouseReceiptHeader."BET FN Source Type" of
            Database::"Purchase Line":
                begin
                    PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, WarehouseReceiptHeader."BET FN Source No");

                    // Insert line in Purchase Order
                    ScanCheckLine2PurchaseLine(PurchaseHeader, BETFNScanCheckLine);

                    // Insert line in Warehouse Receipt
                    PurchaseLine.Reset();
                    PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
                    PurchaseLine.SetRange("Document No.", WarehouseReceiptHeader."BET FN Source No");
                    PurchaseLine.FindLast();

                    PurchasesWarehouseMgt.PurchLine2ReceiptLine(WarehouseReceiptHeader, PurchaseLine);
                end;
        end;


        // Find last Warehouse Receipt line 
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.ReadIsolation(WarehouseReceiptLine.ReadIsolation::UpdLock);
        WarehouseReceiptLine.SetRange("No.", BETFNScanCheckLine."Source ID");
        WarehouseReceiptLine.FindLast();

        // Update line
        WarehouseReceiptHeader."BET FN Allowance Overship" := true;
        WarehouseReceiptHeader.Modify();
        WarehouseReceiptLine.Validate("BET FN Colour");
        WarehouseReceiptLine.Validate("Qty. to Receive", QtyToAssign);
        WarehouseReceiptLine.Modify();

        exit(WarehouseReceiptLine."Line No.");
    end;

    local procedure ScanCheckLine2PurchaseLine(var PurchaseHeader: Record "Purchase Header"; BETFNScanCheckLine: Record "BET FN Scan Check Line")
    var
        PurchaseLine: Record "Purchase Line";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        NextLineNo: Integer;
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindLast() then
            NextLineNo := PurchaseLine."Line No." + 10000
        else
            NextLineNo := 10000;

        if PurchaseHeader.Status = PurchaseHeader.Status::Released then
            ReleasePurchaseDocument.Reopen(PurchaseHeader);

        PurchaseLine.Init();
        PurchaseLine."Document Type" := PurchaseHeader."Document Type";
        PurchaseLine."Document No." := PurchaseHeader."No.";
        PurchaseLine."Line No." := NextLineNo;
        PurchaseLine.Insert(true);

        PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
        PurchaseLine.Validate("No.", BETFNScanCheckLine."Item No.");
        PurchaseLine.Validate("Location Code", BETFNScanCheckLine."Location Code");
        PurchaseLine.Validate("BET FN Size Run", BETFNScanCheckLine."Size Run");
        PurchaseLine.Validate("BET FN Size", BETFNScanCheckLine.Size);
        PurchaseLine.Validate("BET FN Colour", BETFNScanCheckLine.Colour);

        PurchaseLine.Modify();

        ReleasePurchaseDocument.Run(PurchaseHeader);
    end;

    local procedure AddNewLineForPurchaseHeader(BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var BETFNScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal): Integer
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ReturnReasonCode: Code[10];
        NextLineNo: Integer;
    begin
        Clear(PurchaseLine);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", BETFNScanCheckLine."Source ID");
        PurchaseLine.SetRange("Document Type", GetPurchaseHeaderTypeFromSourceSubType(BETFNScanCheckHeader));
        PurchaseLine.SetRange("No.", BETFNScanCheckLine."Item No.");
        PurchaseLine.SetRange("Variant Code", BETFNScanCheckLine."Variant Code");
        if not PurchaseLine.IsEmpty() then
            exit;

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("No.", BETFNScanCheckLine."Source ID");
        PurchaseHeader.SetRange("Document Type", GetPurchaseHeaderTypeFromSourceSubType(BETFNScanCheckHeader));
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
                    PurchaseLine.ReadIsolation(PurchaseLine.ReadIsolation::UpdLock);
                    PurchaseLine.SetRange("Document No.", BETFNScanCheckLine."Source ID");
                    PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::"Return Order");

                    if PurchaseLine.FindLast() then begin
                        NextLineNo := PurchaseLine."Line No." + 10000;
                        ReturnReasonCode := PurchaseLine."Return Reason Code";
                    end else
                        NextLineNo := 10000;

                    PurchaseLine.Init();
                    PurchaseLine.Validate("Document No.", BETFNScanCheckLine."Source ID");
                    PurchaseLine.Validate("Document Type", PurchaseLine."Document Type"::"Return Order");
                    PurchaseLine.Validate(Type, PurchaseLine.Type::Item);
                    PurchaseLine.Validate("Line No.", NextLineNo);
                    PurchaseLine.Validate("No.", BETFNScanCheckLine."Item No.");
                    PurchaseLine.Validate("Variant Code", BETFNScanCheckLine."Variant Code");
                    PurchaseLine.Validate("Return Reason Code", ReturnReasonCode);
                    PurchaseLine.Validate(Quantity, QtyToAssign);
                    PurchaseLine.Validate("BET FN Source No", BETFNScanCheckLine."Document No.");
                    PurchaseLine.Validate("BET FN Source Type", Database::"BET FN Scan Check Header");
                    PurchaseLine.Validate("BET FN Source Line No", 0);
                    PurchaseLine.Validate("BET FN Source Subtype", 0);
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
    internal procedure GetScanCheckSourceTable(var BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table"; DatabaseId: Integer): Boolean
    var
        PageManagement: Codeunit "Page Management";
        ErrorInfo: ErrorInfo;
        ActionLbl: Label 'Open Scan Check Setup';
        SourceTableNotFoundErr: Label 'The source table %1 is not found in the system.', Comment = '%1=DatabaseId';
        TitleLbl: Label 'Source Table not found';
    begin
        if BETFNScanCheckSourceTable.Get(DatabaseId) then
            exit(true);

        ErrorInfo.Title(TitleLbl);
        ErrorInfo.Message(Text.StrSubstNo(SourceTableNotFoundErr, DatabaseId));
        ErrorInfo.DetailedMessage(ErrorInfo.Callstack());
        ErrorInfo.PageNo(PageManagement.GetPageID(BETFNScanCheckSourceTable));
        ErrorInfo.AddNavigationAction(ActionLbl);
        Error(ErrorInfo);
    end;

    procedure OpenScanCheck(DocumentNo: Code[20])
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckBrick: Page "BET FN Scan Check Brick";
    begin
        if BETFNScanCheckHeader.Get(DocumentNo) then begin
            ScanCheckBrick.SetHeader(BETFNScanCheckHeader);
            ScanCheckBrick.Run();
        end
    end;

    procedure OpenScanCheckByError(ErrorInfo: ErrorInfo)
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
    begin
        BETFNScanCheckHeader.GetBySystemId(ErrorInfo.SystemId());
        OpenScanCheck(BETFNScanCheckHeader."Document No.");
    end;

    procedure OpenScanCheckList(SourceTable: Integer; SourceSubType: Option)
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        PageManagement: Codeunit "Page Management";
    begin
        BETFNScanCheckHeader.FilterGroup(2);
        BETFNScanCheckHeader.SetRange("Source Type", SourceTable);
        BETFNScanCheckHeader.SetRange("Source Subtype", SourceSubType);
        BETFNScanCheckHeader.FilterGroup(0);

        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(BETFNScanCheckHeader), BETFNScanCheckHeader);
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

    local procedure GetBarcodeFromScanCheckLine(BETFNScanCheckLine: Record "BET FN Scan Check Line"): Code[20]
    begin
        case true of
            BETFNScanCheckLine."Serial No." <> '':
                exit(BETFNScanCheckLine."Serial No.");
            BETFNScanCheckLine."Lot No." <> '':
                exit(BETFNScanCheckLine."Lot No.");
            BETFNScanCheckLine."GTIN Code" <> '':
                exit(CopyStr(BETFNScanCheckLine."GTIN Code", 1, 20));
            else
                exit('');
        end;
    end;

    procedure ExistsScanDocumentPostAbout(DocumentNo: Code[20]; ShowError: Boolean): Boolean
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        ErrorInfo: ErrorInfo;
        ScanDocExistsErr: Label 'There is a scan document.';
        ReasonForErrLbl: Label 'You are not allowed to post the document in this way because there is a scan document for the document no. %1.\You can post the document over the scan document or delete the scan document and post it as you intended', Comment = '%1 DocumentNo';
    begin
        // if scan check lines exists dont post document without the scan check doc
        BETFNScanCheckHeader.Reset();
        BETFNScanCheckHeader.SetCurrentKey("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
        BETFNScanCheckHeader.SetRange("Source No.", DocumentNo);
        if BETFNScanCheckHeader.IsEmpty() then
            exit(false);

        if ShowError then begin
            ErrorInfo.Title(ScanDocExistsErr);
            ErrorInfo.Message(StrSubstNo(ReasonForErrLbl, DocumentNo));
            BETFNScanCheckHeader.FindFirst();
            ErrorInfo.SystemId(BETFNScanCheckHeader.SystemId);
            ErrorInfo.AddAction('Open Scan', Codeunit::"BET FN Scan Check Mgt", 'OpenScanCheckByError');
            ErrorInfo.AddAction('Delete Scan', Codeunit::"BET FN Scan Check Mgt", 'DeleteScanCheckByError');
            Error(ErrorInfo)
        end
        else
            exit(true);
    end;

    local procedure UpdateScanRequestAfterPostScan(BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        BETFNPullBackScanRequest: Record "BET FN Pull Back Scan Request";
        BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request";
    begin
        case BETFNScanCheckHeader."Origin Source Type" of
            // [pull-back]
            Database::"BET FN Pull Back Scan Request":
                begin
                    BETFNPullBackScanRequest.ReadIsolation(BETFNPullBackScanRequest.ReadIsolation::UpdLock);
                    BETFNPullBackScanRequest.Get(BETFNScanCheckHeader."Origin Source No.", BETFNScanCheckHeader."Document Location Code");
                    BETFNPullBackScanRequest.Validate("Shipped Quantity", BETFNPullBackScanRequest."Shipped Quantity" + BETFNScanCheckHeader."Qty. Recorded");
                    BETFNPullBackScanRequest.Modify();
                end;
            // [restacking]
            Database::"BET FN Restacking Scan Request":
                begin
                    BETFNRestackingScanRequest.Reset();
                    BETFNRestackingScanRequest.SetRange("Sub Document No.", BETFNScanCheckHeader."Origin Source No.");
                    BETFNRestackingScanRequest.SetRange("From Location Code", BETFNScanCheckHeader."Document Location Code");
                    BETFNRestackingScanRequest.SetRange("To Location Code", BETFNScanCheckHeader."New Document Location Code");
                    BETFNRestackingScanRequest.ReadIsolation(BETFNRestackingScanRequest.ReadIsolation::UpdLock);
                    BETFNRestackingScanRequest.FindFirst();

                    BETFNRestackingScanRequest.Validate("Shipped Quantity", BETFNRestackingScanRequest."Shipped Quantity" + BETFNScanCheckHeader."Qty. Recorded");
                    BETFNRestackingScanRequest.Modify();
                end;
        end;
    end;

    procedure DeleteScanCheck(BETFNScanCheckHeader: Record "BET FN Scan Check Header"): Boolean
    begin
        if BETFNScanCheckHeader."Document Posted" and BETFNScanCheckHeader."Scan Finished" then begin
            BETFNScanCheckHeader.Delete(true);
            exit(true)
        end;
        exit(false);
    end;

    procedure DeleteScanCheckByError(ErrorInfo: ErrorInfo)
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
    begin
        BETFNScanCheckHeader.GetBySystemId(ErrorInfo.SystemId());
        BETFNScanCheckHeader.Delete(true);
    end;

    procedure DeleteScanCheck(SourceType: Integer; SourceSubType: Option; SourceNo: Code[20]; ShowDialog: Boolean): Boolean
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        ConfirmManagement: Codeunit "Confirm Management";
        DeleteScanDocumentQst: Label 'Do you really want to delete the Scan Check Document %1 for the document no. "%2"', Comment = '%1, %2';
        NoScanDocFoundMsg: Label 'Could not find any Scan Check Document for your current document';
    begin
        BETFNScanCheckHeader.Reset();
        BETFNScanCheckHeader.SetRange("Source Type", SourceType);
        BETFNScanCheckHeader.SetRange("Source Subtype", SourceSubType);
        BETFNScanCheckHeader.SetRange("Source No.", SourceNo);
        if BETFNScanCheckHeader.FindFirst() then
            if ConfirmManagement.GetResponse(StrSubstNo(DeleteScanDocumentQst, BETFNScanCheckHeader."Document No.", SourceNo), false) then
                exit(BETFNScanCheckHeader.Delete(true))
            else
                exit(false)
        else begin
            Message(NoScanDocFoundMsg);
            exit(false);
        end;
    end;

    /// <summary>
    /// Modifies the Qty to Ship and Qty to Receive fields to only post the scanned amount!
    /// </summary>
    /// <param name="BETFNScanCheckHeader"></param>
    local procedure ResetQtyOnLines(var BETFNScanCheckHeader: Record "BET FN Scan Check Header")
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        LineModified: Boolean;
    begin
        case BETFNScanCheckHeader."Source Type" of
            Database::"Transfer Header":
                begin
                    TransferHeader.Reset();
                    TransferHeader.Get(BETFNScanCheckHeader."Source No.");

                    TransferLine.SetRange("Document No.", TransferHeader."No.");
                    TransferLine.SetRange("Derived From Line No.", 0);
                    if TransferLine.FindSet(true) then
                        repeat
                            LineModified := false;

                            if TransferLine."Qty. to Ship" > 0 then begin
                                TransferLine.Validate("Qty. to Ship", 0);
                                LineModified := true
                            end;

                            if TransferLine."Qty. to Receive" > 0 then begin
                                TransferLine.Validate("Qty. to Receive", 0);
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
                    WarehouseReceiptHeader.Get(BETFNScanCheckHeader."Source No.");

                    WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
                    if WarehouseReceiptLine.FindSet(true) then
                        repeat
                            LineModified := false;

                            if WarehouseReceiptLine."Qty. to Receive" > 0 then begin
                                WarehouseReceiptLine.Validate("Qty. to Receive", 0);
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

                case BETFNScanCheckHeader."Source Subtype" of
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
                            PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", BETFNScanCheckHeader."Source No.");

                            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type"::"Return Order");
                            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                            if PurchaseLine.FindSet(true) then
                                repeat
                                    LineModified := false;

                                    if PurchaseLine."Return Qty. to Ship" > 0 then begin
                                        PurchaseLine.Validate("Return Qty. to Ship", 0);
                                        LineModified := true
                                    end;

                                    if PurchaseLine."Qty. to Receive" > 0 then begin
                                        PurchaseLine.Validate("Qty. to Receive", 0);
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
    /// <param name="SourceType">Source type for which the posting option should be selected.</param>
    /// <param name="ScanDocumentNo">Document number that may be created or opened.</param>
    /// <param name="OpenPage">Specifies whether the resulting scan page should be opened.</param>
    /// <returns>True when the posting option window completed successfully.</returns>
    local procedure GetPostingOptionMenuWindow(SourceType: Integer; var ScanDocumentNo: Code[20]; var OpenPage: Boolean): Boolean
    var
        BETFNScanCheckHeader: Record "BET FN Scan Check Header";
        HideDialog, IsHandled, Result : Boolean;
        DefaultValue: Integer;
        Selection: Integer;
        InstructionTxt: Label 'Select an option for which you want to scan:';
        PurchaseOptionTxt: Label 'Shipment, Invoice, Shipment & Invoice';
        TransferOptionTxt: Label 'Shipment,Receive';
    begin
        if not OpenPage then
            exit(true);

        DefaultValue := 1;

        case SourceType of
            Database::"Transfer Header":
                begin
                    OnBeforeTransferHeaderOptionSelection(SourceType, BETFNScanCheckProcessType, ScanDocumentNo, DefaultValue, Selection, HideDialog, Result, IsHandled);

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
                                BETFNScanCheckProcessType := BETFNScanCheckProcessType::Shipment;

                                // Del Scan Check for receive if user wants to scan shipment.
                                if ScanDocumentNo <> '' then begin
                                    BETFNScanCheckHeader.Get(ScanDocumentNo);
                                    if BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Receive then
                                        if not BETFNScanCheckHeader.IsEmpty() then begin
                                            BETFNScanCheckHeader.Delete(true);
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
                                    BETFNScanCheckHeader.Get(ScanDocumentNo);
                                    if BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Shipment then
                                        if not BETFNScanCheckHeader.IsEmpty() then begin
                                            BETFNScanCheckHeader.Delete(true);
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
                                BETFNScanCheckProcessType := BETFNScanCheckProcessType::Shipment;

                                // Del Scan Check for invoice or shipment & invoice if user wants to scan shipment.
                                if ScanDocumentNo <> '' then begin
                                    BETFNScanCheckHeader.Get(ScanDocumentNo);
                                    if (BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Invoice)
                                    or (BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice") then
                                        if not BETFNScanCheckHeader.IsEmpty() then begin
                                            BETFNScanCheckHeader.Delete(true);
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
                                    BETFNScanCheckHeader.Get(ScanDocumentNo);
                                    if (BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Shipment)
                                    or (BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::"Shipment & Invoice") then
                                        if not BETFNScanCheckHeader.IsEmpty() then begin
                                            BETFNScanCheckHeader.Delete(true);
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
                                    BETFNScanCheckHeader.Get(ScanDocumentNo);
                                    if (BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Shipment)
                                    or (BETFNScanCheckHeader."Scan Check Process Type" = BETFNScanCheckHeader."Scan Check Process Type"::Invoice) then
                                        if not BETFNScanCheckHeader.IsEmpty() then begin
                                            BETFNScanCheckHeader.Delete(true);
                                            ScanDocumentNo := '';
                                            exit(true);
                                        end;
                                end
                            end;
                    end;
                end;
            else
                exit(false); // Not implemented yet!
        end;
        exit(true);
    end;

    /// <summary>
    /// Maps the Option field "Source Subtype" of the Scan Check Header With the Document Type of the Purchase Order.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header record to map from.</param>
    /// <returns>The corresponding source subtype option value.</returns>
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

    local procedure GetPurchaseHeaderTypeFromSourceSubType(BETFNScanCheckHeader: Record "BET FN Scan Check Header") PurchaseHeaderType: Enum "Purchase Document Type"
    begin
        case BETFNScanCheckHeader."Source Subtype" of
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

    local procedure CalcInventory(ItemNo: Code[20]; ItemVariantCode: Code[10]; LocationCode: Code[10]) Quantity: Decimal
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetCurrentKey("Item No.", "Variant Code");
        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetRange("Variant Code", ItemVariantCode);
        ItemLedgerEntry.SetRange("Location Code", LocationCode);

        if not ItemLedgerEntry.IsEmpty() then begin
            ItemLedgerEntry.CalcSums(Quantity);
            Quantity := ItemLedgerEntry.Quantity;
        end;
    end;

    local procedure CheckFashionStandardPostDirectTransfer(): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Post direct Transfer with FN" then
            exit(true)
        else
            exit(false);
    end;

    #endregion Hilfsfunktionen

    #region Events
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleUnknownSKU(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var BETFNScanCheckLine: Record "BET FN Scan Check Line"; var Qty: Decimal; var Cancel: Boolean; Barcode: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyWarehouseReceiptLine(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var BETFNScanCheckLine: Record "BET FN Scan Check Line"; var Assignable: Decimal; var QtyToAssign: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAddNewLineForWarehouseReceipt(var BETFNScanCheckLine: Record "BET FN Scan Check Line"; QtyToAssign: Decimal; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostScanCheck(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var ShowDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFinishScanPostDocDeleteScan(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; ShowDialog: Boolean; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyQtyOnBeforePostWarehouseReceipt(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterWarehouseReceiptLineOnPostScanDocWarehouseReceipt(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateScanDocumentBySourceTableElse(var BETFNScanCheckProcessType: Enum "BET FN Scan Check Process Type"; var RecordRef: RecordRef; var ScanDocumentNo: Code[20]; var OpenPage: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnChecksOnScanningBySourceTypeElse(BETFNScanCheckHeader: Record "BET FN Scan Check Header"; BETFNScanCheckLine: Record "BET FN Scan Check Line"; ItemNo: Code[20]; VarCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFinishScanCheckBySourceTypeElse(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostScanCheckBySourceTypeElse(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPrintPostedSourceDocumentBySourceTypeElse(var TempBETFNScanCheckHeader: Record "BET FN Scan Check Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateDocumentHeaderBeforeModify(var BETFNScanCheckHeader: Record "BET FN Scan Check Header"; SourceType: Integer; SourceSubtype: Option; SourceID: Code[20]; SourceBatchName: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeControlScan(BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var ScanCheckSourceTable: Record "BET FN Scan Check Source Table")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostTransferHeader(BETFNScanCheckHeader: Record "BET FN Scan Check Header"; var TransferHeader: Record "Transfer Header")
    begin
    end;

    #endregion Events
}