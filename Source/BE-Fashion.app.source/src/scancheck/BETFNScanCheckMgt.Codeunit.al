/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
codeunit 5407673 "BET FN Scan Check Mgt"
{
    #region Erstellen

    procedure CreateScanDocument(Variant_PV: Variant; OpenPage_P: Boolean): Code[20]
    var
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        TransferHeader_LT: Record "Transfer Header";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        RecordRef_LRR: RecordRef;
        ScanDocumentNo: Code[20];
        TableNotValidErr: Label 'Table %1 has to be implemented.', Comment = '%1';
        InputNoTValidErr: Label 'You can only use tables for input.';
    begin
        if not Variant_PV.IsRecord() then
            Error(InputNoTValidErr);

        RecordRef_LRR.GetTable(Variant_PV);

        case RecordRef_LRR.Number of
            Database::"Transfer Header":
                begin
                    RecordRef_LRR.SetTable(TransferHeader_LT);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Transfer Header", 0, TransferHeader_LT."No.", '');
                    if GetTransferOrderPostingOptionMenuWindow(ScanDocumentNo, OpenPage_P) then
                        if ScanDocumentNo = '' then
                            ScanDocumentNo := CreateDocumentFromTransferOrder(TransferHeader_LT);

                end;
            Database::"Transfer Receipt Header":
                begin
                    RecordRef_LRR.SetTable(TransferReceiptHeader_LT);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Transfer Receipt Header", 0, TransferReceiptHeader_LT."No.", '');
                    if ScanDocumentNo = '' then
                        ScanDocumentNo := CreateDocumentFromTransferReceipt(TransferReceiptHeader_LT);
                end;
            Database::"Warehouse Receipt Header":
                begin
                    RecordRef_LRR.SetTable(WarehouseReceiptHeader_LT);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Warehouse Receipt Header", 0, WarehouseReceiptHeader_LT."No.", '');
                    if ScanDocumentNo = '' then
                        ScanDocumentNo := CreateDocumentFromWarehouseReceipt(WarehouseReceiptHeader_LT);
                end;
            Database::"BET FN Label Print Job Header":
                begin
                    RecordRef_LRR.SetTable(LabelPrintJobHeader_LT);
                    ScanDocumentNo := CheckHeaderCreated(Database::"BET FN Label Print Job Header", 0, LabelPrintJobHeader_LT."No.", '');
                    if ScanDocumentNo = '' then
                        ScanDocumentNo := CreateDocumentFromPrintjob(LabelPrintJobHeader_LT);
                end;
            Database::"Phys. Invt. Record Header":
                begin
                    RecordRef_LRR.SetTable(PhysInvtRecordingHeader_LT);
                    ScanDocumentNo := CheckHeaderCreated(Database::"Phys. Invt. Record Header", PhysInvtRecordingHeader_LT."Recording No.", PhysInvtRecordingHeader_LT."Order No.", '');
                    if ScanDocumentNo = '' then
                        ScanDocumentNo := CreateDocumentFromPhysInvRecording(PhysInvtRecordingHeader_LT);
                end;
            else
                Error(TableNotValidErr, RecordRef_LRR.Number);
        end;

        if OpenPage_P then
            OpenScanCheck(ScanDocumentNo);

        exit(ScanDocumentNo);
    end;

    local procedure CreateDocumentFromTransferOrder(TransferHeader_PT: Record "Transfer Header"): Code[20]
    var
        TempItemLedgerEntry_LTT: Record "Item Ledger Entry" temporary;
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        ScanCheckLineColour_LT: Record "BET FN Scan Check Line";
        ScanCheckLineItem_LT: Record "BET FN Scan Check Line";
        ScanCheckLineVariant_LT: Record "BET FN Scan Check Line";
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        TransferLine_LT: Record "Transfer Line";
        ItemTrackingDocManagement_LC: Codeunit "Item Tracking Doc. Management";
        LineNo_L: Integer;
    begin
        ScanCheckSourceTable_LT.Get(Database::"Transfer Header");

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        TransferLine_LT.SetRange("Derived From Line No.", 0);
        if TransferLine_LT.IsEmpty() then
            if not ScanCheckSourceTable_LT."Create also for empty document" then
                exit('');

        CreateDocumentHeader(ScanCheckHeader_LT, Database::"Transfer Header", 0, TransferHeader_PT."No.", '');

        ScanCheckHeader_LT."Document Location Code" := TransferHeader_PT."Transfer-from Code";
        ScanCheckHeader_LT."New Document Location Code" := TransferHeader_PT."Transfer-to Code";
        ScanCheckHeader_LT."Store Location Code" := TransferHeader_PT."Transfer-from Code";
        ScanCheckHeader_LT."Only Qty. Recorded avail." := TransferLine_LT.IsEmpty;
        ScanCheckHeader_LT."Origin Source Type" := TransferHeader_PT."BET FN Source Type";
        ScanCheckHeader_LT."Origin Source Type2" := TransferHeader_PT."BET FN Source Type2";
        if TransferOrderPost = TransferOrderPost::Ship then
            ScanCheckHeader_LT."Transfer Order Post Type" := ScanCheckHeader_LT."Transfer Order Post Type"::Ship
        else
            ScanCheckHeader_LT."Transfer Order Post Type" := ScanCheckHeader_LT."Transfer Order Post Type"::Receive;

        ScanCheckHeader_LT.Modify();

        if TransferLine_LT.FindSet() then
            repeat
                //sum lines 
                case ScanCheckHeader_LT."Transfer Order Post Type" of
                    ScanCheckHeader_LT."Transfer Order Post Type"::Ship: // --> Take Outstanding Quantity
                        begin
                            if ScanCheckSourceTable_LT."Scan Check Sum Item" then
                                CreateItemLine(ScanCheckLineItem_LT, ScanCheckHeader_LT, TransferLine_LT."Item No.", TransferLine_LT."Outstanding Quantity", LineNo_L);
                            if ScanCheckSourceTable_LT."Scan Check Sum Item Colour" then
                                CreateItemColourLine(ScanCheckLineColour_LT, ScanCheckHeader_LT, TransferLine_LT."Item No.", TransferLine_LT."BET FN Colour", TransferLine_LT."Outstanding Quantity", LineNo_L);
                            if ScanCheckSourceTable_LT."Scan Check Sum Item Variant" then
                                CreateItemVariantLine(ScanCheckLineVariant_LT, ScanCheckHeader_LT, TransferLine_LT."Item No.", TransferLine_LT."Variant Code", TransferLine_LT."Outstanding Quantity", LineNo_L);
                            if CreateSKULine(ScanCheckLine_LT, ScanCheckHeader_LT, TransferLine_LT."Item No.", TransferLine_LT."Variant Code", '',
                                          '', TransferLine_LT."Outstanding Quantity", TransferLine_LT."Line No.", LineNo_L) then begin
                                AddFieldsFromTransOrderLine(ScanCheckLine_LT, TransferLine_LT);
                                AddSumLineFields(ScanCheckLine_LT, ScanCheckLineItem_LT."Line No.", ScanCheckLineColour_LT."Line No.", ScanCheckLineVariant_LT."Line No.");
                                ScanCheckLine_LT.Modify();
                            end;
                        end;
                    ScanCheckHeader_LT."Transfer Order Post Type"::Receive: // --> Take Quantity Shipped - Quantity Received
                        begin
                            if ScanCheckSourceTable_LT."Scan Check Sum Item" then
                                CreateItemLine(ScanCheckLineItem_LT, ScanCheckHeader_LT, TransferLine_LT."Item No.", TransferLine_LT."Quantity Shipped" - TransferLine_LT."Quantity Received", LineNo_L);
                            if ScanCheckSourceTable_LT."Scan Check Sum Item Colour" then
                                CreateItemColourLine(ScanCheckLineColour_LT, ScanCheckHeader_LT, TransferLine_LT."Item No.", TransferLine_LT."BET FN Colour", TransferLine_LT."Quantity Shipped" - TransferLine_LT."Quantity Received", LineNo_L);
                            if ScanCheckSourceTable_LT."Scan Check Sum Item Variant" then
                                CreateItemVariantLine(ScanCheckLineVariant_LT, ScanCheckHeader_LT, TransferLine_LT."Item No.", TransferLine_LT."Variant Code", TransferLine_LT."Quantity Shipped" - TransferLine_LT."Quantity Received", LineNo_L);
                            if CreateSKULine(ScanCheckLine_LT, ScanCheckHeader_LT, TransferLine_LT."Item No.", TransferLine_LT."Variant Code", '',
                                          '', TransferLine_LT."Quantity Shipped" - TransferLine_LT."Quantity Received", TransferLine_LT."Line No.", LineNo_L) then begin
                                AddFieldsFromTransOrderLine(ScanCheckLine_LT, TransferLine_LT);
                                AddSumLineFields(ScanCheckLine_LT, ScanCheckLineItem_LT."Line No.", ScanCheckLineColour_LT."Line No.", ScanCheckLineVariant_LT."Line No.");
                                ScanCheckLine_LT.Modify();
                            end;
                        end;
                end;
            until TransferLine_LT.Next() = 0;
        exit(ScanCheckHeader_LT."Document No.");
    end;

    local procedure CreateDocumentFromTransferReceipt(TransferReceiptHeader_PT: Record "Transfer Receipt Header"): Code[20]
    var
        TempItemLedgerEntry_LTT: Record "Item Ledger Entry" temporary;
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        ScanCheckLineColour_LT: Record "BET FN Scan Check Line";
        ScanCheckLineItem_LT: Record "BET FN Scan Check Line";
        ScanCheckLineVariant_LT: Record "BET FN Scan Check Line";
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        ItemTrackingDocManagement_LC: Codeunit "Item Tracking Doc. Management";
        LineNo_L: Integer;
    begin
        ScanCheckSourceTable_LT.Get(Database::"Transfer Receipt Header");

        TransferReceiptLine_LT.Reset();
        TransferReceiptLine_LT.SetRange("Document No.", TransferReceiptHeader_PT."No.");
        if TransferReceiptLine_LT.IsEmpty() then
            if not ScanCheckSourceTable_LT."Create also for empty document" then
                exit('');

        CreateDocumentHeader(ScanCheckHeader_LT, Database::"Transfer Receipt Header", 0, TransferReceiptHeader_PT."No.", '');

        ScanCheckHeader_LT."Document Location Code" := TransferReceiptHeader_PT."Transfer-from Code";
        ScanCheckHeader_LT."New Document Location Code" := TransferReceiptHeader_PT."Transfer-to Code";
        ScanCheckHeader_LT."Store Location Code" := TransferReceiptHeader_PT."Transfer-to Code";
        ScanCheckHeader_LT."Only Qty. Recorded avail." := TransferReceiptLine_LT.IsEmpty;
        ScanCheckHeader_LT.Modify();

        if TransferReceiptLine_LT.FindSet() then
            repeat
                //Summenzeilen
                if ScanCheckSourceTable_LT."Scan Check Sum Item" then
                    CreateItemLine(ScanCheckLineItem_LT, ScanCheckHeader_LT, TransferReceiptLine_LT."Item No.", TransferReceiptLine_LT.Quantity, LineNo_L);
                if ScanCheckSourceTable_LT."Scan Check Sum Item Colour" then
                    CreateItemColourLine(ScanCheckLineColour_LT, ScanCheckHeader_LT, TransferReceiptLine_LT."Item No.", TransferReceiptLine_LT."BET FN Colour", TransferReceiptLine_LT.Quantity, LineNo_L);
                if ScanCheckSourceTable_LT."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(ScanCheckLineVariant_LT, ScanCheckHeader_LT, TransferReceiptLine_LT."Item No.", TransferReceiptLine_LT."Variant Code", TransferReceiptLine_LT.Quantity, LineNo_L);

                //Prüfe Identnummern
                if TransferReceiptLine_LT."BET FN Identification Nos Type" in [TransferReceiptLine_LT."BET FN Identification Nos Type"::"Single Ident", TransferReceiptLine_LT."BET FN Identification Nos Type"::"Group Ident"] then begin
                    RetrieveEntriesFromShptRcpt(TempItemLedgerEntry_LTT, Database::"Transfer Receipt Line", 0, TransferReceiptLine_LT."Document No.", '', 0, TransferReceiptLine_LT."Line No.");
                    if TempItemLedgerEntry_LTT.FindSet() then
                        repeat
                            if CreateSKULine(ScanCheckLine_LT, ScanCheckHeader_LT, TransferReceiptLine_LT."Item No.", TransferReceiptLine_LT."Variant Code", TempItemLedgerEntry_LTT."Serial No.",
                                          TempItemLedgerEntry_LTT."Lot No.", TempItemLedgerEntry_LTT.Quantity, TransferReceiptLine_LT."Line No.", LineNo_L) then begin
                                AddFieldsFromItemLedgerEntry(ScanCheckLine_LT, TempItemLedgerEntry_LTT, 1);
                                AddSumLineFields(ScanCheckLine_LT, ScanCheckLineItem_LT."Line No.", ScanCheckLineColour_LT."Line No.", ScanCheckLineVariant_LT."Line No.");
                                ScanCheckLine_LT.Modify();
                            end;
                        until TempItemLedgerEntry_LTT.Next() = 0;
                end else
                    if CreateSKULine(ScanCheckLine_LT, ScanCheckHeader_LT, TransferReceiptLine_LT."Item No.", TransferReceiptLine_LT."Variant Code", '',
                                  '', TransferReceiptLine_LT.Quantity, TransferReceiptLine_LT."Line No.", LineNo_L) then begin
                        AddFieldsFromTransReceiptLine(ScanCheckLine_LT, TransferReceiptLine_LT);
                        AddSumLineFields(ScanCheckLine_LT, ScanCheckLineItem_LT."Line No.", ScanCheckLineColour_LT."Line No.", ScanCheckLineVariant_LT."Line No.");
                        ScanCheckLine_LT.Modify();
                    end;
            until TransferReceiptLine_LT.Next() = 0;
        exit(ScanCheckHeader_LT."Document No.");
    end;

    local procedure CreateDocumentFromWarehouseReceipt(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"): Code[20]
    var
        Item_LT: Record Item;
        TempItemLedgerEntry_LTT: Record "Item Ledger Entry" temporary;
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        ScanCheckLineColour_LT: Record "BET FN Scan Check Line";
        ScanCheckLineItem_LT: Record "BET FN Scan Check Line";
        ScanCheckLineVariant_LT: Record "BET FN Scan Check Line";
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        ItemTrackingDocManagement_LC: Codeunit "Item Tracking Doc. Management";
        LineNo_L: Integer;
    begin
        ScanCheckSourceTable_LT.Get(Database::"Warehouse Receipt Header");

        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_PT."No.");
        if WarehouseReceiptLine_LT.IsEmpty() then
            if not ScanCheckSourceTable_LT."Create also for empty document" then
                exit('');

        CreateDocumentHeader(ScanCheckHeader_LT, Database::"Warehouse Receipt Header", 0, WarehouseReceiptHeader_PT."No.", '');

        ScanCheckHeader_LT."Document Location Code" := WarehouseReceiptHeader_PT."Location Code";
        ScanCheckHeader_LT."Store Location Code" := WarehouseReceiptHeader_PT."Location Code";
        ScanCheckHeader_LT."Only Qty. Recorded avail." := WarehouseReceiptLine_LT.IsEmpty;
        if WarehouseReceiptHeader_PT."BET FN Source Type" = Database::"Purchase Line" then
            ScanCheckHeader_LT."Vendor Shipment No." := WarehouseReceiptHeader_PT."Vendor Shipment No.";
        ScanCheckHeader_LT."Origin Source Type" := WarehouseReceiptHeader_PT."BET FN Source Type";
        ScanCheckHeader_LT."Origin Source Type2" := WarehouseReceiptHeader_PT."BET FN TO Source Type2";
        ScanCheckHeader_LT.Modify();

        if WarehouseReceiptLine_LT.FindSet() then
            repeat
                //Summenzeilen
                if ScanCheckSourceTable_LT."Scan Check Sum Item" then
                    CreateItemLine(ScanCheckLineItem_LT, ScanCheckHeader_LT, WarehouseReceiptLine_LT."Item No.", WarehouseReceiptLine_LT."Qty. Outstanding", LineNo_L);
                if ScanCheckSourceTable_LT."Scan Check Sum Item Colour" then
                    CreateItemColourLine(ScanCheckLineColour_LT, ScanCheckHeader_LT, WarehouseReceiptLine_LT."Item No.", WarehouseReceiptLine_LT."BET FN Colour", WarehouseReceiptLine_LT."Qty. Outstanding", LineNo_L);
                if ScanCheckSourceTable_LT."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(ScanCheckLineVariant_LT, ScanCheckHeader_LT, WarehouseReceiptLine_LT."Item No.", WarehouseReceiptLine_LT."Variant Code", WarehouseReceiptLine_LT."Qty. Outstanding", LineNo_L);

                //Prüfe Identnummern
                Item_LT.Get(WarehouseReceiptLine_LT."Item No.");
                if Item_LT."BET FN Identification Nos Type" in [Item_LT."BET FN Identification Nos Type"::"Single Ident", Item_LT."BET FN Identification Nos Type"::"Group Ident"] then begin
                    Error('Identnummern für Wareneingang nicht implementiert');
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
                end else
                    if CreateSKULine(ScanCheckLine_LT, ScanCheckHeader_LT, WarehouseReceiptLine_LT."Item No.", WarehouseReceiptLine_LT."Variant Code", '',
                                  '', WarehouseReceiptLine_LT."Qty. Outstanding", WarehouseReceiptLine_LT."Line No.", LineNo_L) then begin
                        AddFieldsFromWhseReceiptLine(ScanCheckLine_LT, WarehouseReceiptLine_LT);
                        AddSumLineFields(ScanCheckLine_LT, ScanCheckLineItem_LT."Line No.", ScanCheckLineColour_LT."Line No.", ScanCheckLineVariant_LT."Line No.");
                        ScanCheckLine_LT.Modify();
                    end;
            until WarehouseReceiptLine_LT.Next() = 0;
        exit(ScanCheckHeader_LT."Document No.");

    end;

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

    local procedure CreateDocumentFromPhysInvRecording(PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header"): Code[20]
    var
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        ScanCheckLineColour_LT: Record "BET FN Scan Check Line";
        ScanCheckLineItem_LT: Record "BET FN Scan Check Line";
        ScanCheckLineVariant_LT: Record "BET FN Scan Check Line";
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        LineNo_L: Integer;
    begin
        ScanCheckSourceTable_LT.Get(Database::"Phys. Invt. Record Header");

        PhysInvtRecordingLine_LT.Reset();
        PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_PT."Order No.");
        PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_PT."Recording No.");
        if PhysInvtRecordingLine_LT.IsEmpty() then
            if not ScanCheckSourceTable_LT."Create also for empty document" then
                exit('');

        CreateDocumentHeader(ScanCheckHeader_LT, Database::"Phys. Invt. Record Header", PhysInvtRecordingHeader_PT."Recording No.", PhysInvtRecordingHeader_PT."Order No.", '');

        ScanCheckHeader_LT."Document Location Code" := PhysInvtRecordingHeader_PT."Location Code";
        ScanCheckHeader_LT."Store Location Code" := PhysInvtRecordingHeader_PT."Location Code";
        ScanCheckHeader_LT."Only Qty. Recorded avail." := PhysInvtRecordingLine_LT.IsEmpty;
        ScanCheckHeader_LT.Modify();

        if PhysInvtRecordingLine_LT.FindSet() then begin
            repeat
                //Summenzeilen
                if ScanCheckSourceTable_LT."Scan Check Sum Item" then
                    CreateItemLine(ScanCheckLineItem_LT, ScanCheckHeader_LT, PhysInvtRecordingLine_LT."Item No.", PhysInvtRecordingLine_LT.Quantity, LineNo_L);
                if ScanCheckSourceTable_LT."Scan Check Sum Item Colour" then
                    Error('FN: Farbe auf der Ebene nicht vorhanden');
                //CreateItemColourLine(ScanCheckLineColour_LT,ScanCheckHeader_LT,PhysInvtRecordingLine_LT."Item No.",PhysInvtRecordingLine_LT.Colour,PhysInvtRecordingLine_LT.Quantity,LineNo_L);
                if ScanCheckSourceTable_LT."Scan Check Sum Item Variant" then
                    CreateItemVariantLine(ScanCheckLineVariant_LT, ScanCheckHeader_LT, PhysInvtRecordingLine_LT."Item No.", PhysInvtRecordingLine_LT."Variant Code", PhysInvtRecordingLine_LT.Quantity, LineNo_L);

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
                if CreateSKULine(ScanCheckLine_LT, ScanCheckHeader_LT, PhysInvtRecordingLine_LT."Item No.", PhysInvtRecordingLine_LT."Variant Code", '',
                              '', PhysInvtRecordingLine_LT.Quantity, PhysInvtRecordingLine_LT."Line No.", LineNo_L) then begin
                    AddSumLineFields(ScanCheckLine_LT, ScanCheckLineItem_LT."Line No.", ScanCheckLineColour_LT."Line No.", ScanCheckLineVariant_LT."Line No.");
                    ScanCheckLine_LT.Modify();
                end;
            //end;
            until PhysInvtRecordingLine_LT.Next() = 0;
        end;
        exit(ScanCheckHeader_LT."Document No.");

    end;

    local procedure CheckHeaderCreated(SourceType_P: Integer; SourceSubtype_P: Option; SourceID_P: Code[20]; SourceBatchName_P: Code[10]): Code[20]
    var
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
    begin
        ScanCheckHeader_LT.Reset();
        ScanCheckHeader_LT.SetCurrentKey("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
        ScanCheckHeader_LT.SetRange("Source Type", SourceType_P);
        ScanCheckHeader_LT.SetRange("Source Subtype", SourceSubtype_P);
        ScanCheckHeader_LT.SetRange("Source No.", SourceID_P);
        ScanCheckHeader_LT.SetRange("Source Batch Name", SourceBatchName_P);
        if ScanCheckHeader_LT.FindFirst() then
            exit(ScanCheckHeader_LT."Document No.")
        else
            exit('');
    end;

    local procedure CreateDocumentHeader(var ScanCheckHeader_PT: Record "BET FN Scan Check Header"; SourceType_P: Integer; SourceSubtype_P: Option; SourceID_P: Code[20]; SourceBatchName_P: Code[10])
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
    begin
        ScanCheckHeader_PT.Init();
        ScanCheckHeader_PT."Document No." := '';
        ScanCheckHeader_PT.Insert(true);
        ScanCheckHeader_PT."Source Type" := SourceType_P;
        ScanCheckHeader_PT."Source Subtype" := SourceSubtype_P;
        ScanCheckHeader_PT."Source No." := SourceID_P;
        ScanCheckHeader_PT."Source Batch Name" := SourceBatchName_P;
        if ScanCheckSourceTable_LT.Get(ScanCheckHeader_PT."Source Type") then begin
            ScanCheckHeader_PT."Add new Lines allowed" := ScanCheckSourceTable_LT."Allow unknown SKU" in [ScanCheckSourceTable_LT."Allow unknown SKU"::Yes, ScanCheckSourceTable_LT."Allow unknown SKU"::OptionalYes];
        end;
        ScanCheckHeader_PT.Modify();
    end;

    local procedure CreateItemLine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; ScanCheckHeader_PT: Record "BET FN Scan Check Header"; ItemNo_P: Code[20]; Qty_P: Decimal; var LineNo_P: Integer): Boolean
    begin
        ScanCheckLine_PT.Reset();
        ScanCheckLine_PT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_PT.SetRange("Item No.", ItemNo_P);
        ScanCheckLine_PT.SetRange("Line Type", ScanCheckLine_PT."Line Type"::Item);
        if ScanCheckLine_PT.Find('-') then begin
            ScanCheckLine_PT.Validate("Qty. Expected", ScanCheckLine_PT."Qty. Expected" + Qty_P);
            ScanCheckLine_PT.Modify();
            exit(false);
        end else begin
            ScanCheckLine_PT.Init();
            ScanCheckLine_PT."Document No." := ScanCheckHeader_PT."Document No.";
            LineNo_P += 10000;
            ScanCheckLine_PT."Line No." := LineNo_P;
            AddSourceFields(ScanCheckLine_PT, ScanCheckHeader_PT."Source Type", ScanCheckHeader_PT."Source Subtype", ScanCheckHeader_PT."Source No.",
                                              ScanCheckHeader_PT."Source Batch Name", 0, 0);
            ScanCheckLine_PT.Validate("Item No.", ItemNo_P);
            ScanCheckLine_PT.Validate("Qty. Expected", Qty_P);
            ScanCheckLine_PT.Validate("Line Type", ScanCheckLine_PT."Line Type"::Item);
            ScanCheckLine_PT.Insert();
            exit(true);
        end;
    end;

    local procedure CreateItemColourLine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; ScanCheckHeader_PT: Record "BET FN Scan Check Header"; ItemNo_P: Code[20]; ColourCode_P: Code[35]; Qty_P: Decimal; var LineNo_P: Integer): Boolean
    begin
        ScanCheckLine_PT.Reset();
        ScanCheckLine_PT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_PT.SetRange("Item No.", ItemNo_P);
        ScanCheckLine_PT.SetRange(Colour, ColourCode_P);
        ScanCheckLine_PT.SetRange("Line Type", ScanCheckLine_PT."Line Type"::Colour);
        if ScanCheckLine_PT.Find('-') then begin
            ScanCheckLine_PT.Validate("Qty. Expected", ScanCheckLine_PT."Qty. Expected" + Qty_P);
            ScanCheckLine_PT.Modify();
            exit(false);
        end else begin
            ScanCheckLine_PT.Init();
            ScanCheckLine_PT."Document No." := ScanCheckHeader_PT."Document No.";
            LineNo_P += 10000;
            ScanCheckLine_PT."Line No." := LineNo_P;
            AddSourceFields(ScanCheckLine_PT, ScanCheckHeader_PT."Source Type", ScanCheckHeader_PT."Source Subtype", ScanCheckHeader_PT."Source No.",
                                              ScanCheckHeader_PT."Source Batch Name", 0, 0);
            ScanCheckLine_PT."Item No." := ItemNo_P;
            ScanCheckLine_PT.Validate(Colour, ColourCode_P);
            ScanCheckLine_PT.Validate("Qty. Expected", Qty_P);
            ScanCheckLine_PT.Validate("Line Type", ScanCheckLine_PT."Line Type"::Colour);
            AddFNFields(ScanCheckLine_PT);
            ScanCheckLine_PT.Insert();
            exit(true);
        end;
    end;

    local procedure CreateItemVariantLine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; ScanCheckHeader_PT: Record "BET FN Scan Check Header"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Qty_P: Decimal; var LineNo_P: Integer): Boolean
    begin
        ScanCheckLine_PT.Reset();
        ScanCheckLine_PT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_PT.SetRange("Item No.", ItemNo_P);
        ScanCheckLine_PT.SetRange("Variant Code", VariantCode_P);
        ScanCheckLine_PT.SetRange("Line Type", ScanCheckLine_PT."Line Type"::Variant);
        if ScanCheckLine_PT.Find('-') then begin
            ScanCheckLine_PT.Validate("Qty. Expected", ScanCheckLine_PT."Qty. Expected" + Qty_P);
            ScanCheckLine_PT.Modify();
            exit(false);
        end else begin
            ScanCheckLine_PT.Init();
            ScanCheckLine_PT."Document No." := ScanCheckHeader_PT."Document No.";
            LineNo_P += 10000;
            ScanCheckLine_PT."Line No." := LineNo_P;
            AddSourceFields(ScanCheckLine_PT, ScanCheckHeader_PT."Source Type", ScanCheckHeader_PT."Source Subtype", ScanCheckHeader_PT."Source No.",
                                              ScanCheckHeader_PT."Source Batch Name", 0, 0);
            ScanCheckLine_PT."Item No." := ItemNo_P;
            ScanCheckLine_PT.Validate("Variant Code", VariantCode_P);
            ScanCheckLine_PT.Validate("Qty. Expected", Qty_P);
            ScanCheckLine_PT.Validate("Line Type", ScanCheckLine_PT."Line Type"::Variant);
            AddFNFields(ScanCheckLine_PT);
            ScanCheckLine_PT.Insert();
            exit(true);
        end;
    end;

    local procedure CreateSKULine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; ScanCheckHeader_PT: Record "BET FN Scan Check Header"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; SerialNo_P: Code[20]; LotNo_P: Code[20]; Qty_P: Decimal; SourceLineNo_P: Integer; var LineNo_P: Integer): Boolean
    begin
        ScanCheckLine_PT.Reset();
        ScanCheckLine_PT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_PT.SetRange("Item No.", ItemNo_P);
        ScanCheckLine_PT.SetRange("Variant Code", VariantCode_P);
        ScanCheckLine_PT.SetRange("Serial No.", SerialNo_P);
        ScanCheckLine_PT.SetRange("Lot No.", LotNo_P);
        ScanCheckLine_PT.SetRange("Line Type", ScanCheckLine_PT."Line Type"::SKU);
        if ScanCheckLine_PT.Find('-') then begin
            ScanCheckLine_PT.Validate("Qty. Expected", ScanCheckLine_PT."Qty. Expected" + Qty_P);
            ScanCheckLine_PT.Modify();
            exit(false);
        end else begin
            ScanCheckLine_PT.Init();
            ScanCheckLine_PT."Document No." := ScanCheckHeader_PT."Document No.";
            LineNo_P += 10000;
            ScanCheckLine_PT."Line No." := LineNo_P;
            AddSourceFields(ScanCheckLine_PT, ScanCheckHeader_PT."Source Type", ScanCheckHeader_PT."Source Subtype", ScanCheckHeader_PT."Source No.",
                                              ScanCheckHeader_PT."Source Batch Name", 0, SourceLineNo_P);
            ScanCheckLine_PT."Item No." := ItemNo_P;
            ScanCheckLine_PT.Validate("Variant Code", VariantCode_P);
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
    begin
        ScanCheckLine."Location Code" := TransferLine."Transfer-from Code";
        ScanCheckLine."New Location Code" := TransferLine."Transfer-to Code";
        ScanCheckLine."EAN-Code" := TransferLine."BET FN EAN Code";

        if TransferOrderPost = TransferOrderPost::Ship then
            ScanCheckLine.Validate("Qty. Expected", TransferLine."Outstanding Quantity")
        else
            ScanCheckLine.Validate("Qty. Expected", TransferLine."Quantity Shipped" - TransferLine."Quantity Received");
    end;

    local procedure AddFieldsFromTransReceiptLine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; TransferReceiptLine_PT: Record "Transfer Receipt Line")
    begin
        ScanCheckLine_PT."Location Code" := TransferReceiptLine_PT."Transfer-from Code";
        ScanCheckLine_PT."New Location Code" := TransferReceiptLine_PT."Transfer-to Code";
        ScanCheckLine_PT."EAN-Code" := TransferReceiptLine_PT."BET FN EAN Code";
        ScanCheckLine_PT.Validate("Qty. Expected", TransferReceiptLine_PT.Quantity);
    end;

    local procedure AddFieldsFromWhseReceiptLine(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    begin
        ScanCheckLine_PT."Location Code" := WarehouseReceiptLine_PT."Location Code";
        ScanCheckLine_PT."EAN-Code" := WarehouseReceiptLine_PT."BET FN EAN Code";
        ScanCheckLine_PT.Validate("Qty. Expected", WarehouseReceiptLine_PT."Qty. Outstanding");
    end;

    local procedure AddFieldsFromItemLedgerEntry(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; ItemLedgerEntry_PT: Record "Item Ledger Entry"; Factor_P: Integer)
    begin
        ScanCheckLine_PT."Location Code" := ItemLedgerEntry_PT."BET FN Equation Location Code";
        ScanCheckLine_PT."New Location Code" := ItemLedgerEntry_PT."Location Code";
        ScanCheckLine_PT."EAN-Code" := ItemLedgerEntry_PT."BET FN EAN Code";
        ScanCheckLine_PT.Validate("Qty. Expected", ItemLedgerEntry_PT.Quantity * Factor_P);
        ScanCheckLine_PT."Serial No." := ItemLedgerEntry_PT."Serial No.";
        ScanCheckLine_PT."Lot No." := ItemLedgerEntry_PT."Lot No.";
        ScanCheckLine_PT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
    end;

    local procedure AddFNFields(var ScanCheckLine_PT: Record "BET FN Scan Check Line")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if ItemVariant_LT.Get(ScanCheckLine_PT."Item No.", ScanCheckLine_PT."Variant Code") then begin
            ScanCheckLine_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
            ScanCheckLine_PT.Size := ItemVariant_LT."BET FN Size";
            ScanCheckLine_PT.Colour := ItemVariant_LT."BET FN Colour";
            ScanCheckLine_PT."Sequence Size" := ItemVariant_LT."BET FN Sequence Size";
            ScanCheckLine_PT.CalcFields("Colour Description");
            ScanCheckLine_PT."Variant Text" := CopyStr(ScanCheckLine_PT.Colour + ' - ' + ScanCheckLine_PT."Colour Description" + ', ' +
                                                    ScanCheckLine_PT."Size Run" + ' ' + ScanCheckLine_PT.Size, 1, 50);
        end else
            if ScanCheckLine_PT."Line Type" = ScanCheckLine_PT."Line Type"::Colour then begin
                ScanCheckLine_PT.CalcFields("Colour Description");
                ScanCheckLine_PT."Variant Text" := CopyStr(ScanCheckLine_PT.Colour + ' - ' + ScanCheckLine_PT."Colour Description", 1, 50);
            end;
    end;

    local procedure AddSumLineFields(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; SumLineItem_P: Integer; SumLineColour_P: Integer; SumLineVariant_P: Integer)
    begin
        ScanCheckLine_PT."Item Line No." := SumLineItem_P;
        ScanCheckLine_PT."Item Colour Line No." := SumLineColour_P;
        ScanCheckLine_PT."Item Variant Line No." := SumLineVariant_P;
    end;

    #endregion Erstellen

    #region Scannen und Komplettbest.

    procedure ControlScan(Barcode_P: Code[20]; Cancel_P: Boolean; Qty_P: Decimal; ScanCheckHeader_PT: Record "BET FN Scan Check Header"): Integer
    var
        IdentCard_LT: Record "BET FN Identification Card";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
        BETFNEAN: Record "BET FN EAN";
        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
        BETFNWhseRcptFrMgt: Codeunit "BET FN Whse. Rcpt. Fr. Mgt.";
        VarCode_L: Code[10];
        ItemNo_L: Code[20];
        Colour: Code[35];
        SizeRun: Code[10];
        Size: Code[10];
        TableID_L: Integer;
        NoLineFoundErr: Label 'No line found for item "%1" (colour: "%2", size: "%3 - %4").', Comment = '%1 %2 %3 %4';
        QtyNotValidErr: Label 'Quantity must be 1 for single ident items.';
        UnkownBarcodeErr: Label 'Unknown Barcode "%1"', Comment = '%1';
    begin
        ScanCheckHeader_PT.TestField("Scan Finished", false);

        if Qty_P = 0 then
            Qty_P := 1;

        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");

        Clear(BarcodeScanMgt_LC);
        TableID_L := BarcodeScanMgt_LC.CheckBarcode(Barcode_P, ItemNo_L, VarCode_L);

        ScanCheckLine_LT.SetRange("Item No.", ItemNo_L);
        ScanCheckLine_LT.SetRange("Variant Code", VarCode_L);
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);

        case TableID_L of
            Database::"BET FN Identification Card":
                begin
                    IdentCard_LT.Get(Barcode_P);

                    if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Single Ident" then begin
                        if Qty_P <> 1 then
                            Error(QtyNotValidErr);
                        ScanCheckLine_LT.SetRange("Serial No.", Barcode_P);
                        ScanCheckLine_LT.SetRange("Lot No.", IdentCard_LT."Main Ident No.");
                    end else begin
                        ScanCheckLine_LT.SetRange("Serial No.", '');
                        ScanCheckLine_LT.SetRange("Lot No.", Barcode_P);
                    end;

                    Colour := IdentCard_LT.Colour;
                    SizeRun := IdentCard_LT."Size Run";
                    Size := IdentCard_LT.Size;
                end;
            Database::"BET FN EAN":
                begin
                    ScanCheckLine_LT.SetRange("Serial No.", '');
                    ScanCheckLine_LT.SetRange("Lot No.", '');

                    BETFNEAN.Get(Barcode_P);
                    Colour := BETFNEAN."Colour Code";
                    SizeRun := BETFNEAN."Size Run";
                    Size := BETFNEAN.Size;
                end;
            Database::"BET FN Whse. Receipt P. Header":
                begin
                    if not TempBETFNScanCheckLine.IsTemporary then
                        Error('');
                    TempBETFNScanCheckLine.Reset();
                    TempBETFNScanCheckLine.DeleteAll();

                    ScanCheckLine_LT.SetRange("Serial No.", '');
                    ScanCheckLine_LT.SetRange("Lot No.", '');

                    BETFNWhseReceiptPLine.Reset();
                    BETFNWhseReceiptPLine.SetRange("Document No.", Barcode_P);
                    if BETFNWhseReceiptPLine.FindSet(false) then
                        repeat
                            BETFNWhseReceiptPHeader.Get(BETFNWhseReceiptPLine."Document No.");
                            ScanCheckLine_LT.SetRange("Item No.", BETFNWhseReceiptPLine."Item No.");
                            ScanCheckLine_LT.SetRange("Variant Code", BETFNWhseReceiptPLine."Variant Code");
                            ScanCheckLine_LT.SetRange("Source Type", Database::"Warehouse Receipt Line");
                            ScanCheckLine_LT.SetRange("Source ID", BETFNWhseReceiptPLine."Whse. Receipt No.");
                            ScanCheckLine_LT.SetRange("Source Ref. No.", BETFNWhseReceiptPLine."Whse. Receipt Line No.");
                            if ScanCheckLine_LT.FindFirst() then begin
                                ScanCheckLine_LT.TestField("Line processed", false);
                                if Cancel_P then
                                    ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" - BETFNWhseReceiptPLine.Quantity)
                                else
                                    if (ScanCheckLine_LT."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity) <= ScanCheckLine_LT."Qty. Expected" then
                                        ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity)
                                    else
                                        if BETFNWhseReceiptPHeader."Allow Overship" then
                                            ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" + BETFNWhseReceiptPLine.Quantity)
                                        else
                                            Error('');
                                ScanCheckLine_LT.Modify();
                            end else begin
                                Clear(Barcode_P);
                                BETFNEAN.Reset();
                                BETFNEAN.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
                                BETFNEAN.SetRange("Item No.", BETFNWhseReceiptPLine."Item No.");
                                BETFNEAN.SetRange("Variant Code", BETFNWhseReceiptPLine."Variant Code");
                                if BETFNEAN.FindFirst() then
                                    Barcode_P := BETFNEAN.Code;

                                ItemNo_L := BETFNWhseReceiptPLine."Item No.";
                                VarCode_L := BETFNWhseReceiptPLine."Variant Code";
                                if ScanCheckHeader_PT."Add new Lines allowed" and not Cancel_P then
                                    AddNewLineFromControlScan(ScanCheckLine_LT, ScanCheckHeader_PT, TableID_L, ItemNo_L, VarCode_L, Barcode_P, BETFNWhseReceiptPLine.Quantity)
                                else
                                    Error(NoLineFoundErr, ItemNo_L, BETFNEAN."Colour Code", BETFNEAN."Size Run", BETFNEAN.Size);
                            end;
                        until BETFNWhseReceiptPLine.Next() = 0;

                    exit(0);
                end;
            else
                Error(UnkownBarcodeErr, Barcode_P);
        end;

        if not ScanCheckLine_LT.FindFirst() then begin
            if ScanCheckHeader_PT."Add new Lines allowed" and not Cancel_P then
                AddNewLineFromControlScan(ScanCheckLine_LT, ScanCheckHeader_PT, TableID_L, ItemNo_L, VarCode_L, Barcode_P, Qty_P)
            else
                Error(NoLineFoundErr, ItemNo_L, Colour, SizeRun, Size);
        end else begin
            ScanCheckLine_LT.TestField("Line processed", false);

            if Cancel_P then begin
                ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" - Qty_P);
            end else begin
                ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Recorded" + Qty_P);
            end;
            ScanCheckLine_LT.Modify();
        end;
        exit(ScanCheckLine_LT."Line No.");
    end;

    local procedure AddNewLineFromControlScan(var ScanCheckLine_PT: Record "BET FN Scan Check Line"; ScanCheckHeader_PT: Record "BET FN Scan Check Header"; TableID_P: Integer; ItemNo_P: Code[20]; ItemVariant_P: Code[10]; Barcode_P: Code[20]; Qty_P: Decimal)
    var
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        ScanCheckLineItem_LT: Record "BET FN Scan Check Line";
        ScanCheckLineColour_LT: Record "BET FN Scan Check Line";
        ScanCheckLineVariant_LT: Record "BET FN Scan Check Line";
        ItemVariant_LT: Record "Item Variant";
        IdentCard_LT: Record "BET FN Identification Card";
        LineNo_L: Integer;
        SerialNo_L: Code[20];
        LotNo_L: Code[20];
        EAN_L: Code[20];
    begin
        ScanCheckLine_PT.Reset();
        ScanCheckLine_PT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        if ScanCheckLine_PT.FindLast() then
            LineNo_L := ScanCheckLine_PT."Line No.";

        //Behandle Summen
        if ScanCheckSourceTable_LT.Get(ScanCheckHeader_PT."Source Type") then begin
            if ScanCheckSourceTable_LT."Scan Check Sum Item" then
                CreateItemLine(ScanCheckLineItem_LT, ScanCheckHeader_PT, ItemNo_P, 0, LineNo_L);
            if ScanCheckSourceTable_LT."Scan Check Sum Item Colour" then begin
                ItemVariant_LT.Get(ItemNo_P, ItemVariant_P);
                CreateItemColourLine(ScanCheckLineColour_LT, ScanCheckHeader_PT, ItemNo_P, ItemVariant_LT."BET FN Colour", 0, LineNo_L);
            end;
            if ScanCheckSourceTable_LT."Scan Check Sum Item Variant" then
                CreateItemVariantLine(ScanCheckLineVariant_LT, ScanCheckHeader_PT, ItemNo_P, ItemVariant_P, 0, LineNo_L);
        end;

        case TableID_P of
            Database::"BET FN Identification Card":
                begin
                    IdentCard_LT.Get(Barcode_P);
                    if IdentCard_LT."Ident Numbers Type" = IdentCard_LT."Ident Numbers Type"::"Single Ident" then begin
                        SerialNo_L := IdentCard_LT."No.";
                        LotNo_L := IdentCard_LT."Main Ident No.";
                    end else begin
                        SerialNo_L := '';
                        LotNo_L := IdentCard_LT."No.";
                    end;
                end;
            Database::"BET FN EAN":
                begin
                    EAN_L := Barcode_P;
                end;
        end;

        CreateSKULine(ScanCheckLine_PT, ScanCheckHeader_PT, ItemNo_P, ItemVariant_P, SerialNo_L, LotNo_L, Qty_P, 0, LineNo_L);

        ScanCheckLine_PT."Manually created" := true;
        AddSourceFields(ScanCheckLine_PT, ScanCheckHeader_PT."Source Type", ScanCheckHeader_PT."Source Subtype", ScanCheckHeader_PT."Source No.",
                                          ScanCheckHeader_PT."Source Batch Name", 0, 0);
        ScanCheckLine_PT."Location Code" := ScanCheckHeader_PT."Document Location Code";
        ScanCheckLine_PT."New Location Code" := ScanCheckHeader_PT."New Document Location Code";

        ScanCheckLine_PT."Serial No." := SerialNo_L;
        ScanCheckLine_PT."Lot No." := LotNo_L;
        ScanCheckLine_PT."EAN-Code" := EAN_L;

        AddFNFields(ScanCheckLine_PT);
        AddSumLineFields(ScanCheckLine_PT, ScanCheckLineItem_LT."Line No.", ScanCheckLineColour_LT."Line No.", ScanCheckLineVariant_LT."Line No.");

        ScanCheckLine_PT."Qty. Expected" := 0;
        ScanCheckLine_PT.Validate("Qty. Recorded", Qty_P);
        ScanCheckLine_PT.Modify();
    end;


    procedure StartCompleteConfirmation(ScanCheckHeader_PT: Record "BET FN Scan Check Header"; WithConfirm_P: Boolean)
    var
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        QtyCompleteQst: Label 'Confirm complete quantity in document?';
    begin
        if WithConfirm_P then begin
            if not Confirm(QtyCompleteQst, false) then
                exit;
        end;

        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        if ScanCheckLine_LT.FindSet(true) then begin
            repeat
                ScanCheckLine_LT.Validate("Qty. Recorded", ScanCheckLine_LT."Qty. Expected");
                ScanCheckLine_LT.Modify();
            until ScanCheckLine_LT.Next() = 0;
        end;
    end;

    #endregion Scannen und Komplettbest.

    #region Abschließen

    procedure FinishScanCheck(var ScanCheckHeader_PT: Record "BET FN Scan Check Header"; ShowDialog_P: Boolean)
    var
        FinishQst: Label 'Do You really want to finish %1 "%2"?', Comment = '%1 %2';
        ScanAlreadyFinishedErr: Label 'Scan is finished already.';
    begin
        //Finish scan and check if approval is nessessary
        if ScanCheckHeader_PT."Scan Finished" then begin
            if ShowDialog_P then
                Error(ScanAlreadyFinishedErr);
            exit;
        end;

        if ShowDialog_P then
            if not Confirm(FinishQst, false, ScanCheckHeader_PT.TableCaption, ScanCheckHeader_PT."Document No.") then
                exit;

        case ScanCheckHeader_PT."Source Type" of
            Database::"Transfer Header":
                CheckApprovalTransferHeader(ScanCheckHeader_PT);
            Database::"Transfer Receipt Header":
                CheckApprovalTransferReceipt(ScanCheckHeader_PT);
            Database::"Warehouse Receipt Header":
                CheckApprovalWarehouseReceipt(ScanCheckHeader_PT);
            //Database::"POS Omnichannel Header": Error('Noch zu programmieren');
            Database::"BET FN Label Print Job Header":
                CheckApprovalPrintjob(ScanCheckHeader_PT);
            Database::"Phys. Invt. Record Header":
                CheckApprovalPhysInvRecording(ScanCheckHeader_PT);
        end;
        ScanCheckHeader_PT.Validate("Scan Finished", true);
        ScanCheckHeader_PT.Modify();

        if not ScanCheckHeader_PT."Approval needed" then
            PostScanCheck(ScanCheckHeader_PT, false);
    end;

    local procedure CheckApprovalTransferHeader(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        UnknownSKUTxt: Label 'Unknown SKU';
    begin
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Manually created", true);
        if not ScanCheckLine_LT.IsEmpty() then
            SetApprovalReason(ScanCheckHeader_PT, UnknownSKUTxt);
    end;


    local procedure CheckApprovalTransferReceipt(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        UnknownSKUTxt: Label 'Unknown SKU';
    begin
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Manually created", true);
        if not ScanCheckLine_LT.IsEmpty() then
            SetApprovalReason(ScanCheckHeader_PT, UnknownSKUTxt);
    end;

    local procedure CheckApprovalWarehouseReceipt(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        UnknownSKUTxt: Label 'Unknown SKU';
        OvershipmentTxt: Label 'Overshipment';
    begin
        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        ScanCheckLine_LT.SetRange("Manually created", true);
        if not ScanCheckLine_LT.IsEmpty() then
            SetApprovalReason(ScanCheckHeader_PT, UnknownSKUTxt);

        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        ScanCheckLine_LT.SetFilter("Qty. Difference", '>%1', 0);
        if not ScanCheckLine_LT.IsEmpty() then
            SetApprovalReason(ScanCheckHeader_PT, OvershipmentTxt);
    end;

    local procedure CheckApprovalPrintjob(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        NoVariantErr: Label 'No variant chosen for item %1 %2.', Comment = '%1 %2';
        NoLineFoundErr: Label 'No line found.';
    begin
        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        if ScanCheckLine_LT.IsEmpty() then
            Error(NoLineFoundErr);

        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        ScanCheckLine_LT.SetRange("Variant Code", '');
        if ScanCheckLine_LT.FindFirst() then begin
            ScanCheckLine_LT.CalcFields("Item Description");
            Error(NoVariantErr, ScanCheckLine_LT."Item No.", ScanCheckLine_LT."Item Description");
        end;
    end;

    local procedure CheckApprovalPhysInvRecording(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        NoLineFoundErr: Label 'No line found.';
    begin
        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        if ScanCheckLine_LT.IsEmpty() then
            Error(NoLineFoundErr);
    end;

    local procedure SetApprovalReason(var ScanCheckHeader_PT: Record "BET FN Scan Check Header"; Reason_P: Text)
    begin
        ScanCheckHeader_PT."Approval needed" := true;
        if ScanCheckHeader_PT."Approval Reason" = '' then
            ScanCheckHeader_PT."Approval Reason" := CopyStr(Reason_P, 1, 100)
        else
            ScanCheckHeader_PT."Approval Reason" := CopyStr(ScanCheckHeader_PT."Approval Reason" + ' ; ' + Reason_P, 1, MaxStrLen(ScanCheckHeader_PT."Approval Reason"));
    end;


    procedure ApproveScanCheck(var ScanCheckHeader_PT: Record "BET FN Scan Check Header"; ShowDialog_P: Boolean)
    var
        ConfResultQst: Label 'Confirm scan result?';
        ScanUnfinishedErr: Label 'Scan must be finished.';
        NoAppNeededErr: Label 'No approval needed.';
    begin
        if not ScanCheckHeader_PT."Scan Finished" then
            if ShowDialog_P then
                Error(ScanUnfinishedErr)
            else
                exit;

        if not ScanCheckHeader_PT."Approval needed" then
            if ShowDialog_P then
                Error(NoAppNeededErr)
            else
                exit;


        if ShowDialog_P then
            if not Confirm(ConfResultQst, false) then
                exit;

        ScanCheckHeader_PT."Document is approved" := true;
        ScanCheckHeader_PT."Approval Date" := CurrentDateTime();
        ScanCheckHeader_PT."Approval User" := CopyStr(UserId(), 1, 50);
        ScanCheckHeader_PT.Modify();
    end;


    procedure PostScanCheck(var ScanCheckHeader_PT: Record "BET FN Scan Check Header"; ShowDialog_P: Boolean)
    var
        DocPostedErr: Label 'Document already posted.';
        DocNotApprErr: Label 'Document not approved.';
        FinishQst: Label 'Do You really want to finish %1 "%2"?', Comment = '%1 %2';
        ScanFinishedErr: Label 'Scan must be finished.';
    begin
        if not ScanCheckHeader_PT."Scan Finished" then
            if ShowDialog_P then
                Error(ScanFinishedErr)
            else
                exit;

        if ScanCheckHeader_PT."Approval needed" and not ScanCheckHeader_PT."Document is approved" then
            if ShowDialog_P then
                Error(DocNotApprErr)
            else
                exit;

        if ScanCheckHeader_PT."Document Posted" then
            if ShowDialog_P then
                Error(DocPostedErr)
            else
                exit;

        if ShowDialog_P then
            if not Confirm(FinishQst, false, ScanCheckHeader_PT.TableCaption, ScanCheckHeader_PT."Document No.") then
                exit;

        case ScanCheckHeader_PT."Source Type" of
            Database::"Transfer Header":
                PostScanDocTransferHeader(ScanCheckHeader_PT);
            Database::"Transfer Receipt Header":
                PostScanDocTransferReceipt(ScanCheckHeader_PT);
            Database::"Warehouse Receipt Header":
                PostScanDocWarehouseReceipt(ScanCheckHeader_PT);
            //Database::"POS Omnichannel Header": Error('Noch zu programmieren');
            Database::"BET FN Label Print Job Header":
                PostScanDocPrintjob(ScanCheckHeader_PT);
            Database::"Phys. Invt. Record Header":
                PostScanDocPhysInvRecording(ScanCheckHeader_PT);
        end;

        ScanCheckHeader_PT.Validate("Document Posted", true);
        ScanCheckHeader_PT.Modify();
    end;

    local procedure PostScanDocTransferHeader(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckLine2: Record "BET FN Scan Check Line";
        ScanCheckLine: Record "BET FN Scan Check Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNTransOrdPostRcptFct: Codeunit "BET FN Trans Ord Post Rcpt Fct";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
        Assignable: Decimal;
        QtyToAssign: Decimal;
        NoLineFoundErr: Label 'No line found for item %1 variant %2. Please change warehouse receipt manually.', Comment = '%1 %2';
        ProcessLineTxt: Label 'Processing lines';
    begin
        // Get and go through all needed scan lines  
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine.SetRange("Line Type", ScanCheckLine."Line Type"::SKU);
        ScanCheckLine.SetFilter("Qty. Recorded", '<>%1', 0);
        ScanCheckLine.SetRange("Line processed", false);
        if ScanCheckLine.FindSet(true) then begin
            Clear(DialogMgt);
            DialogMgt.OpenDialog(ScanCheckLine.Count(), ProcessLineTxt);

            TransferLine.Reset();
            TransferLine.SetRange("Document No.", ScanCheckLine."Source ID");
            repeat
                // Set scaned qty
                QtyToAssign := ScanCheckLine."Qty. Recorded";

                // Get and go through all needed transfer lines  
                Clear(TransferLine);
                TransferLine.Reset();
                TransferLine.SetRange("Document No.", ScanCheckLine."Source ID");
                TransferLine.SetRange("Item No.", ScanCheckLine."Item No.");
                TransferLine.SetRange("Variant Code", ScanCheckLine."Variant Code");
                if TransferLine.FindSet(true) then begin
                    repeat
                        // Fill Qty on Transfer Lines depending on ship vs receive 
                        case ScanCheckHeader_PT."Transfer Order Post Type" of
                            ScanCheckHeader_PT."Transfer Order Post Type"::Ship:
                                begin
                                    // Set max. possible assignable qty 
                                    Assignable := TransferLine."Outstanding Quantity";

                                    if Assignable > 0 then begin
                                        if (Assignable >= QtyToAssign) then begin
                                            TransferLine.Validate("Qty. to Ship", QtyToAssign);
                                            QtyToAssign := 0;
                                        end else begin
                                            TransferLine.Validate("Qty. to Ship", Assignable);
                                            QtyToAssign := QtyToAssign - Assignable;
                                        end;
                                        TransferLine.Modify();
                                    end;
                                end;
                            ScanCheckHeader_PT."Transfer Order Post Type"::Receive:
                                begin
                                    // Set max possible assignable qty 
                                    Assignable := TransferLine."Quantity Shipped" - TransferLine."Quantity Received";

                                    if Assignable > 0 then begin
                                        if (Assignable >= QtyToAssign) then begin
                                            TransferLine.Validate("Qty. to Receive", QtyToAssign);
                                            QtyToAssign := 0;
                                        end else begin
                                            TransferLine.Validate("Qty. to Receive", Assignable);
                                            QtyToAssign := QtyToAssign - Assignable;
                                        end;
                                        TransferLine.Modify();
                                    end;
                                end;
                        end;
                    until (TransferLine.Next() = 0) or (QtyToAssign <= 0);

                    //increase Qty on last line if threre is still a qty to assign
                    if QtyToAssign > 0 then begin
                        if ScanCheckHeader_PT."Transfer Order Post Type" = ScanCheckHeader_PT."Transfer Order Post Type"::Ship then
                            TransferLine.Validate("Qty. to Ship", TransferLine."Qty. to Ship" + QtyToAssign)
                        else
                            TransferLine.Validate("Qty. to Receive", TransferLine."Qty. to Receive" + QtyToAssign);
                        TransferLine.Modify();
                        QtyToAssign := 0;
                    end;
                end;

                ScanCheckLine2.Get(ScanCheckLine."Document No.", ScanCheckLine."Line No.");
                ScanCheckLine2."Line processed" := true;
                ScanCheckLine2.Modify();

                DialogMgt.UpdateDialog(0);

            until ScanCheckLine.Next() = 0;
        end;

        // Post whole Transfer Header with the specfied Qties
        TransferHeader.Get(TransferLine."Document No.");
        if ScanCheckHeader_PT."Transfer Order Post Type" = ScanCheckHeader_PT."Transfer Order Post Type"::Ship then
            BETFNTransOrdPostShptFct.CallTransOrdPostShipmentWithSupressedCommit(TransferHeader)
        else
            BETFNTransOrdPostRcptFct.CallTransOrdPostReceiptWithSupressedCommit(TransferHeader);

        DialogMgt.CloseDialog();
    end;

    local procedure PostScanDocTransferReceipt(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        IdentCard_LT: Record "BET FN Identification Card";
        ItemJournalLine_LT: Record "Item Journal Line";
        ScanCheckLine2_LT: Record "BET FN Scan Check Line";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        ScanCheckSourceTable_LT: Record "BET FN Scan Check Source Table";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        IdentNoMgmt_LC: Codeunit "BET FN Identification No Mgt";
        LineNo_L: Integer;
        ProcessLineTxt: Label 'Processing lines';
    begin
        ScanCheckSourceTable_LT.Get(ScanCheckHeader_PT."Source Type");
        ScanCheckSourceTable_LT.TestField("Correction Journal Template");
        ScanCheckSourceTable_LT.TestField("Correction Journal Batch");

        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.SetRange("Journal Template Name", ScanCheckSourceTable_LT."Correction Journal Template");
        ItemJournalLine_LT.SetRange("Journal Batch Name", ScanCheckSourceTable_LT."Correction Journal Batch");
        if ItemJournalLine_LT.FindLast() then
            LineNo_L := ItemJournalLine_LT."Line No.";

        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        ScanCheckLine_LT.SetRange("Has Difference", true);
        ScanCheckLine_LT.SetRange("Line processed", false);
        if ScanCheckLine_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(ScanCheckLine_LT.Count(), ProcessLineTxt);
            repeat
                LineNo_L += 10000;

                Clear(ItemJournalLine_LT);
                ItemJournalLine_LT.Init();
                ItemJournalLine_LT.Validate("Journal Template Name", ScanCheckSourceTable_LT."Correction Journal Template");
                ItemJournalLine_LT.Validate("Journal Batch Name", ScanCheckSourceTable_LT."Correction Journal Batch");
                ItemJournalLine_LT."Line No." := LineNo_L;
                ItemJournalLine_LT.Insert(true);

                ItemJournalLine_LT.Validate("Entry Type", ItemJournalLine_LT."Entry Type"::Transfer);
                ItemJournalLine_LT.Validate("Posting Date", WorkDate());
                ItemJournalLine_LT.Validate("Item No.", ScanCheckLine_LT."Item No.");
                ItemJournalLine_LT.Validate("Variant Code", ScanCheckLine_LT."Variant Code");
                if ScanCheckLine_LT."Qty. Difference" > 0 then begin
                    ItemJournalLine_LT.Validate("Location Code", ScanCheckLine_LT."Location Code");
                    ItemJournalLine_LT.Validate("New Location Code", ScanCheckLine_LT."New Location Code");
                end else begin
                    ItemJournalLine_LT.Validate("Location Code", ScanCheckLine_LT."New Location Code");
                    ItemJournalLine_LT.Validate("New Location Code", ScanCheckLine_LT."Location Code");
                end;
                ItemJournalLine_LT.Validate(Quantity, Abs(ScanCheckLine_LT."Qty. Difference"));
                ItemJournalLine_LT.Validate("Posting Date", WorkDate());
                ItemJournalLine_LT.Validate("Document No.", ScanCheckHeader_PT."Document No.");
                ItemJournalLine_LT."BET FN Source Document No" := ScanCheckHeader_PT."Source No.";
                //ItemJournalLine_LT.Validate("Gen. Bus. Posting Group",FashionSetup_LT."Gen. Bus. Posting Group Tr. Di");
                ItemJournalLine_LT."BET FN EAN Code" := ScanCheckLine_LT."EAN-Code";
                ItemJournalLine_LT.Modify();

                Clear(IdentCard_LT);
                if ItemJournalLine_LT."BET FN Identification Nos Type" = ItemJournalLine_LT."BET FN Identification Nos Type"::"Single Ident" then
                    IdentCard_LT.Get(ScanCheckLine_LT."Serial No.");

                if ItemJournalLine_LT."BET FN Identification Nos Type" = ItemJournalLine_LT."BET FN Identification Nos Type"::"Group Ident" then
                    IdentCard_LT.Get(ScanCheckLine_LT."Lot No.");

                Clear(IdentNoMgmt_LC);
                IdentNoMgmt_LC.InsertReservationEntry(ItemJournalLine_LT, IdentCard_LT, Abs(ScanCheckLine_LT."Qty. Difference"));

                ScanCheckLine2_LT.Get(ScanCheckLine_LT."Document No.", ScanCheckLine_LT."Line No.");
                ScanCheckLine2_LT."Line processed" := true;
                ScanCheckLine2_LT.Modify();

                DialogMgt_LC.UpdateDialog(0);

            until ScanCheckLine_LT.Next() = 0;
        end;
        DialogMgt_LC.CloseDialog();
    end;

    local procedure PostScanDocWarehouseReceipt(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        ScanCheckLine2_LT: Record "BET FN Scan Check Line";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        Assignable_L: Decimal;
        QtyToAssign_L: Decimal;
        LineNo_L: Integer;
        NoLineFoundErr: Label 'No line found for item %1 variant %2. Please change warehouse receipt manually.', Comment = '%1 %2';
        ProcessLineTxt: Label 'Processing lines';
    begin
        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        ScanCheckLine_LT.SetFilter("Qty. Recorded", '<>%1', 0);
        ScanCheckLine_LT.SetRange("Line processed", false);
        if ScanCheckLine_LT.FindSet(true) then begin

            if (ScanCheckHeader_PT."Vendor Shipment No." <> '') AND WarehouseReceiptHeader_LT.get(ScanCheckHeader_PT."Source No.") AND
               (ScanCheckHeader_PT."Vendor Shipment No." <> WarehouseReceiptHeader_LT."Vendor Shipment No.") and
               (WarehouseReceiptHeader_LT."BET FN Source Type" = Database::"Purchase Line") then begin
                WarehouseReceiptHeader_LT.Validate("Vendor Shipment No.", ScanCheckHeader_PT."Vendor Shipment No.");
                WarehouseReceiptHeader_LT.Modify();
            end;
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(ScanCheckLine_LT.Count(), ProcessLineTxt);

            WarehouseReceiptLine_LT.Reset();
            WarehouseReceiptLine_LT.SetRange("No.", ScanCheckLine_LT."Source ID");
            WarehouseReceiptLine_LT.DeleteQtyToReceive(WarehouseReceiptLine_LT);
            repeat
                LineNo_L += 10000;

                QtyToAssign_L := ScanCheckLine_LT."Qty. Recorded";
                Clear(WarehouseReceiptLine_LT);
                WarehouseReceiptLine_LT.Reset();
                WarehouseReceiptLine_LT.SetRange("No.", ScanCheckLine_LT."Source ID");
                WarehouseReceiptLine_LT.SetRange("Item No.", ScanCheckLine_LT."Item No.");
                WarehouseReceiptLine_LT.SetRange("Variant Code", ScanCheckLine_LT."Variant Code");
                if WarehouseReceiptLine_LT.FindSet(true) then begin
                    repeat
                        //Prüfen, ob ggf. bereits zugewiesene Mengen
                        Assignable_L := WarehouseReceiptLine_LT.Quantity - WarehouseReceiptLine_LT."Qty. to Receive";
                        if Assignable_L > 0 then begin
                            if Assignable_L >= QtyToAssign_L then begin
                                WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT."Qty. to Receive" + QtyToAssign_L);
                                QtyToAssign_L := 0;
                            end else begin
                                WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT.Quantity);
                                QtyToAssign_L := QtyToAssign_L - Assignable_L;
                            end;
                            WarehouseReceiptLine_LT.Modify();
                        end;
                    until (WarehouseReceiptLine_LT.Next() = 0) or (QtyToAssign_L <= 0);
                    //Erhöhe Menge auf der letzen Zeile
                    if QtyToAssign_L > 0 then begin
                        WarehouseReceiptHeader_LT.Get(WarehouseReceiptLine_LT."No.");
                        WarehouseReceiptHeader_LT."BET FN Allowance Overship" := true;
                        WarehouseReceiptHeader_LT.Modify();
                        WarehouseReceiptLine_LT.Validate("Qty. to Receive", WarehouseReceiptLine_LT."Qty. to Receive" + QtyToAssign_L);
                        WarehouseReceiptLine_LT.Modify();
                        QtyToAssign_L := 0;
                    end;
                end;

                //TODO - Neue Zeile einfügen - kann über R5079411 gemacht werden, wenn Preise bekannt sind
                if QtyToAssign_L > 0 then
                    Error(NoLineFoundErr, ScanCheckLine_LT."Item No.", ScanCheckLine_LT."Variant Code");

                ScanCheckLine2_LT.Get(ScanCheckLine_LT."Document No.", ScanCheckLine_LT."Line No.");
                ScanCheckLine2_LT."Line processed" := true;
                ScanCheckLine2_LT.Modify();

                DialogMgt_LC.UpdateDialog(0);

            until ScanCheckLine_LT.Next() = 0;
            WarehouseReceiptLine_LT.Reset();
            WarehouseReceiptLine_LT.SetRange("No.", ScanCheckLine_LT."Source ID");

            BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine_LT);
        end;

        DialogMgt_LC.CloseDialog();
    end;

    local procedure PostScanDocPrintjob(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    // var
    //     Printjob_LT: Record "BET FN Label Print Job Header";
    //     ScanCheckLine_LT: Record "BET FN Scan Check Line";
    //     DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
    //     Text003_L: Label 'No line found for item %1 variant %2. Please change warehouse receipt manually.';
    //     Text002_L: Label 'Verarbeite Zeilen';
    begin
        //wird gerade umgestellt
        // Printjob_LT.Get(ScanCheckHeader_PT."Source ID");
        // ScanCheckLine_LT.Reset();
        // ScanCheckLine_LT.SetRange("Document No.",ScanCheckHeader_PT."Document No.");
        // ScanCheckLine_LT.SetRange("Line Type",ScanCheckLine_LT."Line Type"::SKU);
        // ScanCheckLine_LT.SetFilter("Qty. Recorded",'<>%1',0);
        // ScanCheckLine_LT.SetRange("Line processed",false);
        // if ScanCheckLine_LT.FindSet(true,false) then begin
        //  CLEAR(DialogMgt_LC);
        //  DialogMgt_LC.OpenDialog(ScanCheckLine_LT.COUNT,Text002_L);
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

    local procedure PostScanDocPhysInvRecording(var ScanCheckHeader_PT: Record "BET FN Scan Check Header")
    var
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
        ScanCheckLine2_LT: Record "BET FN Scan Check Line";
        ScanCheckLine_LT: Record "BET FN Scan Check Line";
        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        PhysInvtRecFinish_LC: Codeunit "Phys. Invt. Rec.-Finish";
        Barcode_L: Code[20];
        QtyToAssign_L: Decimal;
        LineNo_L: Integer;
        BarcodeNotFoundErr: Label 'No Barcode found in line %1', Comment = '%1';
        ProcessLineTxt: Label 'Processing lines';
    begin
        PhysInvtRecordingHeader_LT.Get(ScanCheckHeader_PT."Source No.", ScanCheckHeader_PT."Source Subtype");
        ScanCheckLine_LT.Reset();
        ScanCheckLine_LT.SetRange("Document No.", ScanCheckHeader_PT."Document No.");
        ScanCheckLine_LT.SetRange("Line Type", ScanCheckLine_LT."Line Type"::SKU);
        ScanCheckLine_LT.SetFilter("Qty. Recorded", '<>%1', 0);
        ScanCheckLine_LT.SetRange("Line processed", false);
        if ScanCheckLine_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(ScanCheckLine_LT.Count(), ProcessLineTxt);

            repeat
                QtyToAssign_L := ScanCheckLine_LT."Qty. Recorded";

                if ScanCheckLine_LT."Source Ref. No." <> 0 then begin
                    if PhysInvtRecordingLine_LT.Get(ScanCheckLine_LT."Source ID", ScanCheckLine_LT."Source Subtype", ScanCheckLine_LT."Source Ref. No.") then begin
                        PhysInvtRecordingLine_LT.Validate(Quantity, QtyToAssign_L);
                        PhysInvtRecordingLine_LT.Modify();
                        QtyToAssign_L := 0;
                    end;
                end;

                if QtyToAssign_L <> 0 then begin  //Neue Zeile oder Zeile nicht gefunden - Einfügen über Scanfunktion
                    Barcode_L := GetBarcodeFromScanCheckLine(ScanCheckLine_LT);
                    if Barcode_L = '' then
                        Error(BarcodeNotFoundErr, ScanCheckLine_LT."Line No.");
                    //TODO ??BarcodeScanMgt_LC.InsertEANFromBarcodeToINVRecording(Barcode_L,PhysInvtRecordingHeader_LT,false,'',QtyToAssign_L);
                    QtyToAssign_L := 0;
                end;

                ScanCheckLine2_LT.Get(ScanCheckLine_LT."Document No.", ScanCheckLine_LT."Line No.");
                ScanCheckLine2_LT."Line processed" := true;
                ScanCheckLine2_LT.Modify();

                DialogMgt_LC.UpdateDialog(0);

            until ScanCheckLine_LT.Next() = 0;
            //TODO ??PhysInvtRecFinish_LC.Run(PhysInvtRecordingHeader_LT);
        end;

        DialogMgt_LC.CloseDialog();
    end;

    #endregion Abschließen

    #region Beleg öffnen

    local procedure OpenScanCheck(DocumentNo_P: Code[20])
    var
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        ScanCheckBrick_LP: Page "BET FN Scan Check Brick";
    begin
        if ScanCheckHeader_LT.Get(DocumentNo_P) then begin
            ScanCheckBrick_LP.SetHeader(ScanCheckHeader_LT);
            ScanCheckBrick_LP.Run();
        end
    end;


    procedure OpenScanCheckList(SourceTable_P: Integer; SourceSubType_P: Option)
    var
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
    begin
        ScanCheckHeader_LT.FilterGroup(2);
        ScanCheckHeader_LT.SetRange("Source Type", SourceTable_P);
        ScanCheckHeader_LT.SetRange("Source Subtype", SourceSubType_P);
        ScanCheckHeader_LT.FilterGroup(0);

        Page.Run(0, ScanCheckHeader_LT);
    end;

    #endregion Beleg öffnen

    #region Kopiert aus CU 6503

    procedure RetrieveEntriesFromShptRcpt(var TempItemLedgEntry: Record "Item Ledger Entry"; Type: Integer; Subtype: Integer; ID: Code[20]; BatchName: Code[10]; ProdOrderLine: Integer; RefNo: Integer)
    var
        ItemEntryRelation: Record "Item Entry Relation";
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        // retrieves a data set of Item Ledger Entries (Posted Shipments/Receipts) - ohne Setfunktion

        if not TempItemLedgEntry.IsTemporary() then
            exit;

        TempItemLedgEntry.Reset();
        TempItemLedgEntry.DeleteAll();

        ItemEntryRelation.SetCurrentKey("Source ID", "Source Type");
        ItemEntryRelation.SetRange("Source Type", Type);
        ItemEntryRelation.SetRange("Source Subtype", Subtype);
        ItemEntryRelation.SetRange("Source ID", ID);
        ItemEntryRelation.SetRange("Source Batch Name", BatchName);
        ItemEntryRelation.SetRange("Source Prod. Order Line", ProdOrderLine);
        ItemEntryRelation.SetRange("Source Ref. No.", RefNo);
        if ItemEntryRelation.FindSet() then
            repeat
                ItemLedgEntry.Get(ItemEntryRelation."Item Entry No.");
                TempItemLedgEntry := ItemLedgEntry;
                TempItemLedgEntry.Insert();
            until ItemEntryRelation.Next() = 0;
    end;

    #endregion Kopiert aus CU 6503

    #region Hilfsfunktionen

    procedure GetTableCaption(TableNo_P: Integer): Text
    var
        RecRef_LRR: RecordRef;
    begin
        if TableNo_P = 0 then
            exit('');

        RecRef_LRR.Open(TableNo_P);
        exit(RecRef_LRR.Caption());
    end;

    local procedure GetBarcodeFromScanCheckLine(ScanCheckLine_PT: Record "BET FN Scan Check Line"): Code[20]
    begin
        case true of
            ScanCheckLine_PT."Serial No." <> '':
                exit(ScanCheckLine_PT."Serial No.");
            ScanCheckLine_PT."Lot No." <> '':
                exit(ScanCheckLine_PT."Lot No.");
            ScanCheckLine_PT."EAN-Code" <> '':
                exit(ScanCheckLine_PT."EAN-Code");
            else
                exit('');
        end;
    end;

    procedure ExistsScanDocumentPostAbout(DocumentNo_P: Code[20]; ShowError_P: Boolean): Boolean
    var
        ScanCheckHeader_LT: Record "BET FN Scan Check Header";
        DocExistingErr: Label 'There is a scan document. Please use it for the posting.';
    begin
        //wenn Zeile existieren, dann sollte über Scannbeleg gebucht werden
        ScanCheckHeader_LT.Reset();
        ScanCheckHeader_LT.SetCurrentKey("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
        ScanCheckHeader_LT.SetRange("Source No.", DocumentNo_P);
        if ScanCheckHeader_LT.IsEmpty() then
            exit(false);

        if ShowError_P then
            Error(DocExistingErr);

        exit(true);
    end;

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
    /// Opens an option window where the user can choose whether to scan inbound or outbound. Also it checks if a new scan check has to be created.
    /// </summary>
    /// <param name="ScanDocumentNo"></param>
    /// <param name="OpenPage"></param>
    /// <returns></returns>
    local procedure GetTransferOrderPostingOptionMenuWindow(var ScanDocumentNo: Code[20]; OpenPage: Boolean): Boolean
    var
        ScanCheckHeader: Record "BET FN Scan Check Header";
        Selection: Integer;
        OptionTxt: Label 'Shipment,Receive';
    begin
        if OpenPage then
            Selection := StrMenu(OptionTxt, GetDefaultNumber(ScanDocumentNo));
        case Selection of
            0: // Cancel
                exit(false);
            1: // Shipment
                begin
                    TransferOrderPost := TransferOrderPost::Ship;

                    // Del Scan Check for receive if user wants to scan shippment.
                    if ScanDocumentNo <> '' then begin
                        ScanCheckHeader.Get(ScanDocumentNo);
                        if ScanCheckHeader."Transfer Order Post Type" = ScanCheckHeader."Transfer Order Post Type"::Receive then
                            if not ScanCheckHeader.IsEmpty() then begin
                                ScanCheckHeader.Delete(true);
                                ScanDocumentNo := '';
                                exit(true);
                            end;
                    end
                end;
            2: // Receive
                begin
                    TransferOrderPost := TransferOrderPost::Receive;

                    // Del Scan Check for shippment if user wants to scan receive.
                    if ScanDocumentNo <> '' then begin
                        ScanCheckHeader.Get(ScanDocumentNo);
                        if ScanCheckHeader."Transfer Order Post Type" = ScanCheckHeader."Transfer Order Post Type"::Ship then
                            if not ScanCheckHeader.IsEmpty() then begin
                                ScanCheckHeader.Delete(true);
                                ScanDocumentNo := '';
                                exit(true);
                            end;
                    end
                end;
        end;
        exit(true);
    end;

    local procedure GetDefaultNumber(DocumentNo: Code[20]) DefaultNumber: Integer
    var
        TransferLine: Record "Transfer Line";
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", DocumentNo);
        if TransferLine.Find('-') then
            repeat
                if (TransferLine."Quantity Shipped" < TransferLine.Quantity) and (DefaultNumber = 0) then
                    DefaultNumber := 1
                else
                    DefaultNumber := 2;
            until (TransferLine.Next() = 0) or (DefaultNumber > 0);
    end;

    #endregion Hilfsfunktionen

    var
        TempBETFNScanCheckLine: Record "BET FN Scan Check Line" temporary;
        TransferOrderPost: Enum "Transfer Order Post";
}