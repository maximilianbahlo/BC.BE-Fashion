/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079469 "BET FN OUT SLSRPT Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Event Journal" = r,
                      tabledata "BET FN EDI Export Entry" = rmi,
                      tabledata "BET FN EDI Export Handler" = rm,
                      tabledata "BET FN EDI Export Line" = r,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT SLSRPT Header" = rmid,
                      tabledata "BET FN OUT SLSRPT Line" = rmi,
                      tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Return Receipt Header" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Sales Shipment Header" = r,
                      tabledata "Value Entry" = r,
                      tabledata "Vendor" = r;

    trigger OnRun()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT SLSRPT Header", '', 0, false, HideDialog_G);
    end;

    var
        TempOUTSLSRPTHeader_GTT: Record "BET FN OUT SLSRPT Header" temporary;
        HideDialog_G: Boolean;

    procedure ExportGlobalTempRecToFile(SummarizedExport_P: Boolean)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTSLSRPTHeader2_LT: Record "BET FN OUT SLSRPT Header";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        TempOUTSLSRPTHeaderTemp_LTT: Record "BET FN OUT SLSRPT Header" temporary;
        OUTSLSRPTLine_LT: Record "BET FN OUT SLSRPT Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        RecRef_LTR: RecordRef;
        IsHandled: Boolean;
        WriteStatus: Boolean;
        LastFieldNo_L: Integer;
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ExportingToFileLbl: Label 'Exporting to file';
        ExportFileList: List of [Text];
        ConstSeparator_L: Code[10];
        FileName_L: Text[2048];
        FullFileName: Text[2048];
        LastReceiverID: Text;
        Line_L: Text;
        ErrorResponse: Text[250];
        StartTime: Time;
    begin
        IsHandled := false;
        OnBeforeExportGlobalTempRecToFile(SummarizedExport_P, TempOUTSLSRPTHeader_GTT, HideDialog_G, IsHandled);
        if not IsHandled then begin

            if TempOUTSLSRPTHeader_GTT.IsEmpty() then
                exit;

            EDISetup_LT.Get();
            if EDISetup_LT.Separator = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo(Separator));
            ConstSeparator_L := EDISetup_LT.Separator;
            StartTime := Time();

            TempOUTSLSRPTHeader_GTT.Reset();
            TempOUTSLSRPTHeader_GTT.SetCurrentKey("ID Receiver");
            if TempOUTSLSRPTHeader_GTT.FindSet(true) then
                repeat
                    if SummarizedExport_P then begin
                        if (LastReceiverID <> '') and (LastReceiverID <> TempOUTSLSRPTHeader_GTT."ID Receiver") then begin
                            TempOUTSLSRPTHeaderTemp_LTT.Reset();

                            if TempOUTSLSRPTHeaderTemp_LTT.FindSet() then begin
                                FileName_L := EDIMgt_LC.GetFileName(TempOUTSLSRPTHeaderTemp_LTT."Message Name", TempOUTSLSRPTHeaderTemp_LTT."No.");
                                BETFNEDIStorage := EDISetup_LT."Storage Provider";
                                WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTSLSRPTHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                                EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT SLSRPT".AsInteger(), StartTime);

                                repeat
                                    OUTSLSRPTHeader_LT.ReadIsolation := OUTSLSRPTHeader_LT.ReadIsolation::UpdLock;
                                    OUTSLSRPTHeader_LT.Get(TempOUTSLSRPTHeaderTemp_LTT."No.");
                                    if WriteStatus then begin
                                        OUTSLSRPTHeader_LT."File created" := true;
                                        OUTSLSRPTHeader_LT."File Creation Date" := Today();
                                        OUTSLSRPTHeader_LT."File Creation Time" := System.Time();
                                        OUTSLSRPTHeader_LT."File Name" := FullFileName;
                                    end;
                                    OUTSLSRPTHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                                    OUTSLSRPTHeader_LT.Modify();

                                    //Aktualisieren des Status bei zugehörigem Export Handler
                                    if WriteStatus then begin
                                        OUTSLSRPTHeader2_LT.Reset();
                                        OUTSLSRPTHeader2_LT.SetFilter("No.", '<>%1', OUTSLSRPTHeader_LT."No.");
                                        OUTSLSRPTHeader2_LT.SetRange("Export Entry No.", OUTSLSRPTHeader_LT."Export Entry No.");
                                        OUTSLSRPTHeader2_LT.SetRange("File created", false);

                                        if OUTSLSRPTHeader2_LT.IsEmpty() then
                                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTSLSRPTHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                                    end;
                                until TempOUTSLSRPTHeaderTemp_LTT.Next() = 0;
                            end;

                            Clear(ExportFileList);
                            TempOUTSLSRPTHeaderTemp_LTT.Reset();
                            TempOUTSLSRPTHeaderTemp_LTT.DeleteAll();
                        end;

                        if not TempOUTSLSRPTHeaderTemp_LTT.Get(TempOUTSLSRPTHeader_GTT."No.") then begin
                            TempOUTSLSRPTHeaderTemp_LTT.Init();
                            TempOUTSLSRPTHeaderTemp_LTT."No." := TempOUTSLSRPTHeader_GTT."No.";
                            TempOUTSLSRPTHeaderTemp_LTT."ID Receiver" := TempOUTSLSRPTHeader_GTT."ID Receiver";
                            TempOUTSLSRPTHeaderTemp_LTT."Message Name" := TempOUTSLSRPTHeader_GTT."Message Name";
                            TempOUTSLSRPTHeaderTemp_LTT.Insert();
                        end;
                        LastReceiverID := TempOUTSLSRPTHeader_GTT."ID Receiver";
                    end;
                    // Datei Kopfsatz
                    RecRef_LTR.GetTable(TempOUTSLSRPTHeader_GTT);
                    LastFieldNo_L := TempOUTSLSRPTHeader_GTT.FieldNo("ID Sender");
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTSLSRPTHeader_GTT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, EDISetup_LT."Export File Add BOM", false) then
                        ExportFileList.Add(Line_L);


                    // Kopfsatz des Beleges
                    RecRef_LTR.GetTable(TempOUTSLSRPTHeader_GTT);
                    LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(TempOUTSLSRPTHeader_GTT);
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTSLSRPTHeader_GTT.FieldNo("Record Key 2"), LastFieldNo_L, ConstSeparator_L, false, false) then
                        ExportFileList.Add(Line_L);

                    // Positionsdaten
                    OUTSLSRPTLine_LT.Reset();
                    OUTSLSRPTLine_LT.SetRange("Document No.", TempOUTSLSRPTHeader_GTT."No.");
                    if OUTSLSRPTLine_LT.FindSet() then begin
                        LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTSLSRPTLine_LT);
                        if not HideDialog_G then
                            DialogMgt_LC.OpenDialog(OUTSLSRPTLine_LT.Count(), ExportingToFileLbl);
                        repeat
                            RecRef_LTR.GetTable(OUTSLSRPTLine_LT);
                            if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTSLSRPTLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, true) then
                                ExportFileList.Add(Line_L);
                            if not HideDialog_G then
                                DialogMgt_LC.UpdateDialog(0);
                        until OUTSLSRPTLine_LT.Next() = 0;
                        if not HideDialog_G then
                            DialogMgt_LC.CloseDialog();
                    end;

                    if not SummarizedExport_P then begin
                        FileName_L := EDIMgt_LC.GetFileName(TempOUTSLSRPTHeader_GTT."Message Name", TempOUTSLSRPTHeader_GTT."No.");
                        BETFNEDIStorage := EDISetup_LT."Storage Provider";
                        WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTSLSRPTHeader_GTT."ID Receiver", ErrorResponse, FullFileName);
                        EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT SLSRPT".AsInteger(), StartTime);

                        OUTSLSRPTHeader_LT.ReadIsolation := OUTSLSRPTHeader_LT.ReadIsolation::UpdLock;
                        OUTSLSRPTHeader_LT.Get(TempOUTSLSRPTHeader_GTT."No.");
                        if WriteStatus then begin
                            OUTSLSRPTHeader_LT."File created" := true;
                            OUTSLSRPTHeader_LT."File Creation Date" := Today();
                            OUTSLSRPTHeader_LT."File Creation Time" := System.Time();
                            OUTSLSRPTHeader_LT."File Name" := FullFileName;
                        end;
                        OUTSLSRPTHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                        OUTSLSRPTHeader_LT.Modify();

                        if WriteStatus then begin
                            EDIExportEntry_LT.Reset();
                            EDIExportEntry_LT.SetRange("OUT Document No.", TempOUTSLSRPTHeader_GTT."No.");

                            if not EDIExportEntry_LT.IsEmpty() then
                                EDIExportEntry_LT.ModifyAll("OUT Document Exported", true);

                            //Aktualisieren des Status bei zugehörigem Export Handler
                            OUTSLSRPTHeader2_LT.Reset();
                            OUTSLSRPTHeader2_LT.SetFilter("No.", '<>%1', OUTSLSRPTHeader_LT."No.");
                            OUTSLSRPTHeader2_LT.SetRange("Export Entry No.", OUTSLSRPTHeader_LT."Export Entry No.");
                            OUTSLSRPTHeader2_LT.SetRange("File created", false);

                            if OUTSLSRPTHeader2_LT.IsEmpty() then
                                EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTSLSRPTHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                        end;
                        Clear(ExportFileList);
                    end;
                until TempOUTSLSRPTHeader_GTT.Next() = 0;

            if SummarizedExport_P then begin
                TempOUTSLSRPTHeaderTemp_LTT.Reset();

                if TempOUTSLSRPTHeaderTemp_LTT.FindSet() then begin
                    FileName_L := EDIMgt_LC.GetFileName(TempOUTSLSRPTHeaderTemp_LTT."Message Name", TempOUTSLSRPTHeaderTemp_LTT."No.");
                    BETFNEDIStorage := EDISetup_LT."Storage Provider";
                    WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTSLSRPTHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                    EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT SLSRPT".AsInteger(), StartTime);

                    repeat
                        OUTSLSRPTHeader_LT.ReadIsolation := OUTSLSRPTHeader_LT.ReadIsolation::UpdLock;
                        OUTSLSRPTHeader_LT.Get(TempOUTSLSRPTHeaderTemp_LTT."No.");
                        if WriteStatus then begin
                            OUTSLSRPTHeader_LT."File created" := true;
                            OUTSLSRPTHeader_LT."File Creation Date" := Today();
                            OUTSLSRPTHeader_LT."File Creation Time" := System.Time();
                            OUTSLSRPTHeader_LT."File Name" := FullFileName;
                        end;
                        OUTSLSRPTHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                        OUTSLSRPTHeader_LT.Modify();

                        if WriteStatus then begin
                            //Aktualisieren des Status bei zugehörigem Export Handler
                            OUTSLSRPTHeader2_LT.Reset();
                            OUTSLSRPTHeader2_LT.SetFilter("No.", '<>%1', OUTSLSRPTHeader_LT."No.");
                            OUTSLSRPTHeader2_LT.SetRange("Export Entry No.", OUTSLSRPTHeader_LT."Export Entry No.");
                            OUTSLSRPTHeader2_LT.SetRange("File created", false);

                            if OUTSLSRPTHeader2_LT.IsEmpty() then
                                EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTSLSRPTHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                        end;
                    until TempOUTSLSRPTHeaderTemp_LTT.Next() = 0;
                end;

                Clear(ExportFileList);
            end;
        end;
    end;

    procedure AddSLSRPTToGlobalTempRec(OUTSLSRPTHeader_PT: Record "BET FN OUT SLSRPT Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
    begin
        if not OUTSLSRPTHeader_LT.Get(OUTSLSRPTHeader_PT."No.") then
            exit;

        OUTSLSRPTHeader_LT.TestField("File created", false);

        EDIExportHandler_LT.Get(OUTSLSRPTHeader_LT."Export Entry No.");
        EDIExportHandler_LT.TestField(Status, EDIExportHandler_LT.Status::Export);

        TempOUTSLSRPTHeader_GTT.Init();
        TempOUTSLSRPTHeader_GTT.TransferFields(OUTSLSRPTHeader_LT);
        TempOUTSLSRPTHeader_GTT.Insert();
    end;

    procedure InitializeOutSlsrptEntry(VendorNoFilter_P: Text)
    var
        ValueEntry: Record "Value Entry";
        Vendor: Record Vendor;
        BETFNOUTSLSRPTMgt: Codeunit "BET FN OUT SLSRPT Mgt";
        BETFNValueEntryPerVend: Query "BET FN ValueEntryPerVend";
        VendorFilter: FilterPageBuilder;
        VendorTxt: Label 'Vendor';
    begin
        Clear(VendorFilter);
        VendorFilter.AddTable(VendorTxt, Database::Vendor);
        VendorFilter.AddField(VendorTxt, Vendor."No.", VendorNoFilter_P);
        VendorFilter.AddField(VendorTxt, Vendor."BET FN EDI Partner Code");
        if VendorFilter.RunModal() then begin
            Vendor.Reset();
            Vendor.SetView(VendorFilter.GetView(VendorTxt));
            if Vendor.FindSet() then
                repeat
                    BETFNValueEntryPerVend.SetRange(ItemLedgerEntryType, ValueEntry."Item Ledger Entry Type"::Sale);
                    BETFNValueEntryPerVend.SetRange(PostingDate, 0D, WorkDate());
                    BETFNValueEntryPerVend.SetFilter(Vendor_No_, VendorNoFilter_P);
                    BETFNValueEntryPerVend.Open();
                    while BETFNValueEntryPerVend.Read() do begin
                        Clear(BETFNOUTSLSRPTMgt);
                        ValueEntry.Get(BETFNValueEntryPerVend.EntryNo);
                        BETFNOUTSLSRPTMgt.CreateOutSlsrptEntryFromValueEntry(ValueEntry);
                    end;

                until Vendor.Next() = 0;
        end;
    end;

    procedure CreateOutSlsrptEntryFromItemLedgerEntry(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; var ItemJournalLine_PT: Record "Item Journal Line")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        Item_LT: Record Item;
        SalesShipmentHeader: Record "Sales Shipment Header";
        ReturnReceiptHeader: Record "Return Receipt Header";
        SalesLine: Record "Sales Line";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        GrossSalesPriceLCY: Decimal;
        NextEntryNo_L: Integer;
    begin
        // Prüfung ob überhaupt ein SLSRPT Posten erstellt werden soll..............
        if not CheckIfOutSlsrptEntryShouldBeCreateFromItemLedgerEntry(ItemLedgerEntry_PT, ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."Location Code") then
            exit;


        if not Item_LT.Get(ItemLedgerEntry_PT."Item No.") then
            exit;
        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN EDI Export Entry");

        EDIExportEntry_LT.Init();
        EDIExportEntry_LT."Entry No." := NextEntryNo_L;
        EDIExportEntry_LT."EDI Export Entry Type" := EDIExportEntry_LT."EDI Export Entry Type"::"OUT SLSRPT";
        EDIExportEntry_LT."Source Type" := Database::"Item Ledger Entry";
        EDIExportEntry_LT."Item Ledger Entry Type" := ItemLedgerEntry_PT."Entry Type";
        EDIExportEntry_LT."Item No." := ItemLedgerEntry_PT."Item No.";
        EDIExportEntry_LT."Vendor Item No. 50" := Item_LT."Vendor Item No.";
        EDIExportEntry_LT."Variant Code" := ItemLedgerEntry_PT."Variant Code";
        EDIExportEntry_LT.GTIN := ItemLedgerEntry_PT."BET FN GTIN Code";
        EDIExportEntry_LT."Size Run" := ItemLedgerEntry_PT."BET FN Size Run";
        EDIExportEntry_LT.Size := ItemLedgerEntry_PT."BET FN Size";
        EDIExportEntry_LT.Colour := ItemLedgerEntry_PT."BET FN Colour";
        EDIExportEntry_LT.Division := Item_LT."BET FN Division";
        EDIExportEntry_LT."Main Waregroup" := Item_LT."BET FN Main Waregroup";
        EDIExportEntry_LT."Item Category Code" := ItemLedgerEntry_PT."Item Category Code";
        EDIExportEntry_LT."Vendor No." := Item_LT."Vendor No.";
        EDIExportEntry_LT.Brand := Item_LT."BET FN Brand";
        EDIExportEntry_LT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1);
        EDIExportEntry_LT."Posting Date" := ItemLedgerEntry_PT."Posting Date";
        EDIExportEntry_LT."Document No." := ItemLedgerEntry_PT."Document No.";
        EDIExportEntry_LT."Location Code" := ItemLedgerEntry_PT."Location Code";
        EDIExportEntry_LT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
        EDIExportEntry_LT."Realized Gross Sales Price" := ItemJournalLine_PT."BET FN Real Gs Sales Pr LCY";
        EDIExportEntry_LT."Realized Gross Sales Amount" := ItemLedgerEntry_PT."BET FN Realized Gs Sales Amt";
        GrossSalesPriceLCY := ItemLedgerEntry_PT."BET FN Gross Sales Price LCY";

        if (EDIExportEntry_LT."Realized Gross Sales Price" = 0) and (ItemLedgerEntry_PT."Document Type" in [ItemLedgerEntry_PT."Document Type"::"Sales Shipment", ItemLedgerEntry_PT."Document Type"::"Sales Return Receipt"]) then
            case ItemLedgerEntry_PT."Document Type" of
                "Item Ledger Document Type"::"Sales Shipment":
                    begin
                        // the sales shipment line does not yet exist here since it is inserted after item posting in C80
                        SalesShipmentHeader.SetLoadFields("Order No.");

                        if SalesShipmentHeader.Get(ItemLedgerEntry_PT."Document No.") then
                            if SalesShipmentHeader."Order No." <> '' then begin
                                SalesLine.SetLoadFields("BET FN Real Gs Sales Pr LCY", "BET FN Gross Sales Price LCY");

                                if SalesLine.Get(SalesLine."Document Type"::Order, SalesShipmentHeader."Order No.", ItemLedgerEntry_PT."Document Line No.") then begin
                                    EDIExportEntry_LT."Realized Gross Sales Price" := SalesLine."BET FN Real Gs Sales Pr LCY";
                                    GrossSalesPriceLCY := SalesLine."BET FN Gross Sales Price LCY";
                                end;
                            end;
                    end;

                "Item Ledger Document Type"::"Sales Return Receipt":
                    begin
                        // the return receipt line does not yet exist here since it is inserted after item posting in C80
                        ReturnReceiptHeader.SetLoadFields("Return Order No.");

                        if ReturnReceiptHeader.Get(ItemLedgerEntry_PT."Document No.") then
                            if ReturnReceiptHeader."Return Order No." <> '' then begin
                                SalesLine.SetLoadFields("BET FN Real Gs Sales Pr LCY", "BET FN Gross Sales Price LCY");

                                if SalesLine.Get(SalesLine."Document Type"::"Return Order", ReturnReceiptHeader."Return Order No.", ItemLedgerEntry_PT."Document Line No.") then begin
                                    EDIExportEntry_LT."Realized Gross Sales Price" := SalesLine."BET FN Real Gs Sales Pr LCY";
                                    GrossSalesPriceLCY := SalesLine."BET FN Gross Sales Price LCY";
                                end;
                            end;
                    end;
            end;

        EDIExportEntry_LT.Quantity := ItemLedgerEntry_PT.Quantity;
        EDIExportEntry_LT."VAT Bus. Posting Gr. (Price)" := ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr";
        EDIExportEntry_LT."VAT Prod. Posting Group" := ItemJournalLine_PT."BET FN VAT Prod Posting Group";
        EDIExportEntry_LT."Retail Consigment Type" := ItemLedgerEntry_PT."BET FN Retail Consignment Type";

        EDIExportEntry_LT."Phys. Inventory" := ItemLedgerEntry_PT."BET FN Physical Inventory";
        // Prüfen, ob EK-Diff-Bestellung zu erstellen + EK-Preis zu berechnen
        ConsignmentMgt_LC.CalcPropertiesOutSlsrptEntryEx(EDIExportEntry_LT, GrossSalesPriceLCY);

        if not IsEDIPartnerOUTSLSRPTActivated(EDIExportEntry_LT."EDI Partner Code") then begin
            // if the EDI partner has no OUT SLSRPT communication, simulate it for later invoicing
            EDIExportEntry_LT."EDI Export Document Created" := true;
            EDIExportEntry_LT."OUT Document Created" := true;
            EDIExportEntry_LT."OUT Document Exported" := true;
            EDIExportEntry_LT."OUT Document Creation Date" := WorkDate();
        end;

        OnBeforeInsertEDIExportEntryFromItemLedgerEntryForSLSRPT(ItemLedgerEntry_PT, EDIExportEntry_LT);

        EDIExportEntry_LT.Insert();
    end;

    procedure CheckIfOutSlsrptEntryShouldBeCreateFromItemLedgerEntry(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; ItemNo_P: Code[20]; LocationCode_P: Code[10]): Boolean
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        CheckVendorConsignmentVendorResult_L: Boolean;
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        Result := false;

        OnBeforeCheckIfOutSlsrptEntryShouldBeCreateFromItemLedgerEntry(ItemLedgerEntry_PT, ItemNo_P, LocationCode_P, Result, IsHandled);

        if IsHandled then
            exit(Result);

        // Pro Artikelposten darf es nur einen Export Posten vom Typ OUT SLSRPT Posten geben...
        EDIExportEntry_LT.Reset();
        EDIExportEntry_LT.SetCurrentKey("Item Ledger Entry No.");
        EDIExportEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_PT."Entry No.");
        EDIExportEntry_LT.SetRange("EDI Export Entry Type", EDIExportEntry_LT."EDI Export Entry Type"::"OUT SLSRPT");
        if not EDIExportEntry_LT.IsEmpty() then
            exit(false);

        // Nur Verkäufe sowie pos./neg. Abgang (aus Inventur)
        if not (ItemLedgerEntry_PT."Entry Type" in [ItemLedgerEntry_PT."Entry Type"::Sale, ItemLedgerEntry_PT."Entry Type"::"Negative Adjmt.", ItemLedgerEntry_PT."Entry Type"::"Positive Adjmt."]) then
            exit(false);

        // Nur für Posten die eine Bestandsveränderung verursachen,
        // KEINE reinen BEWERTUNGSPOSTEN
        if ItemLedgerEntry_PT.Quantity = 0 then
            exit(false);

        if not Item_LT.Get(ItemNo_P) then
            exit(false);

        CheckVendorConsignmentVendorResult_L := ConsignmentMgt_LC.CheckVendorConsignmentVendor(Item_LT."Vendor No.", false);

        // Zu- und Abgang muss aus Inventur stammen für Konsignationskreditoren
        if (ItemLedgerEntry_PT."Entry Type" in [ItemLedgerEntry_PT."Entry Type"::"Negative Adjmt.", ItemLedgerEntry_PT."Entry Type"::"Positive Adjmt."]) and
           not (ItemLedgerEntry_PT."BET FN Physical Inventory" and CheckVendorConsignmentVendorResult_L)
        then
            exit(false);

        if not EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1)) then
            exit(false);

        // Kreditor muss Konsignationskreditor sein
        if CheckVendorConsignmentVendorResult_L then
            exit(true);

        exit(EDIPartner_LT."Create OUT SLSRPT");
    end;

    procedure CreateOutSlsrptEntryFromValueEntry(ValueEntry_PT: Record "Value Entry")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        Item_LT: Record Item;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        NextEntryNo_L: Integer;
    begin
        // Prüfung ob überhaupt ein SLSRPT Posten erstellt werden soll..............
        if not CheckIfOutSlsrptEntryShouldBeCreate(ValueEntry_PT, ValueEntry_PT."Item No.", ValueEntry_PT."Location Code") then
            exit;

        if not Item_LT.Get(ValueEntry_PT."Item No.") then
            exit;

        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN EDI Export Entry");

        EDIExportEntry_LT.Init();
        EDIExportEntry_LT."Entry No." := NextEntryNo_L;
        EDIExportEntry_LT."EDI Export Entry Type" := EDIExportEntry_LT."EDI Export Entry Type"::"OUT SLSRPT";
        EDIExportEntry_LT."Source Type" := Database::"Value Entry";
        EDIExportEntry_LT."Value Entry No." := ValueEntry_PT."Entry No.";
        EDIExportEntry_LT."Item Ledger Entry Type" := ValueEntry_PT."Item Ledger Entry Type";
        EDIExportEntry_LT."Item No." := ValueEntry_PT."Item No.";
        EDIExportEntry_LT."Vendor Item No. 50" := Item_LT."Vendor Item No.";
        EDIExportEntry_LT."Variant Code" := ValueEntry_PT."Variant Code";
        ItemLedgerEntry_LT.Get(ValueEntry_PT."Item Ledger Entry No.");
        EDIExportEntry_LT.GTIN := ItemLedgerEntry_LT."BET FN GTIN Code";
        EDIExportEntry_LT."Size Run" := ValueEntry_PT."BET FN Size Run";
        EDIExportEntry_LT.Size := ValueEntry_PT."BET FN Size";
        EDIExportEntry_LT.Colour := ValueEntry_PT."BET FN Colour";
        EDIExportEntry_LT.Division := Item_LT."BET FN Division";
        EDIExportEntry_LT."Main Waregroup" := Item_LT."BET FN Main Waregroup";
        EDIExportEntry_LT."Item Category Code" := ValueEntry_PT."BET FN Item Category Code";
        EDIExportEntry_LT."Vendor No." := Item_LT."Vendor No.";
        EDIExportEntry_LT.Brand := Item_LT."BET FN Brand";
        EDIExportEntry_LT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1);

        EDIExportEntry_LT."Posting Date" := ValueEntry_PT."Posting Date";
        EDIExportEntry_LT."Document No." := ValueEntry_PT."Document No.";
        EDIExportEntry_LT."Location Code" := ValueEntry_PT."Location Code";
        EDIExportEntry_LT."Item Ledger Entry No." := ValueEntry_PT."Item Ledger Entry No.";
        EDIExportEntry_LT."Realized Gross Sales Amount" := ValueEntry_PT."BET FN Realized Gs Sales Amt";
        EDIExportEntry_LT."Realized Gross Sales Price" := ValueEntry_PT."BET FN Real Gs Sales Pr LCY";
        EDIExportEntry_LT.Quantity := ValueEntry_PT."Item Ledger Entry Quantity";

        EDIExportEntry_LT."VAT Bus. Posting Gr. (Price)" := ValueEntry_PT."BET FN VAT Bus Posting Gr Pr";
        EDIExportEntry_LT."VAT Prod. Posting Group" := ValueEntry_PT."BET FN VAT Prod Posting Group";
        EDIExportEntry_LT."Retail Consigment Type" := ValueEntry_PT."BET FN Retail Consignment Type";

        EDIExportEntry_LT."Phys. Inventory" := ValueEntry_PT."BET FN Physical Inventory";

        if not IsEDIPartnerOUTSLSRPTActivated(EDIExportEntry_LT."EDI Partner Code") then begin
            // if the EDI partner has no OUT SLSRPT communication, simulate it for later invoicing
            EDIExportEntry_LT."EDI Export Document Created" := true;
            EDIExportEntry_LT."OUT Document Created" := true;
            EDIExportEntry_LT."OUT Document Exported" := true;
            EDIExportEntry_LT."OUT Document Creation Date" := WorkDate();
        end;

        EDIExportEntry_LT.Insert();
        // Prüfen, ob EK-Diff-Bestellung zu erstellen + EK-Preis zu berechnen
        ConsignmentMgt_LC.CalcPropertiesOutSlsrptEntryEx(EDIExportEntry_LT, ValueEntry_PT."BET FN Gross Sales Price LCY");

        EDIExportEntry_LT.Modify();

    end;

    procedure CheckIfOutSlsrptEntryShouldBeCreate(var ValueEntry_PT: Record "Value Entry"; ItemNo_P: Code[20]; LocationCode_P: Code[10]): Boolean
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
    begin
        // Pro Artikelposten darf es nur einen Export Posten vom Typ OUT SLSRPT Posten geben...
        EDIExportEntry_LT.Reset();
        EDIExportEntry_LT.SetCurrentKey("Item Ledger Entry No.");
        EDIExportEntry_LT.SetRange("Item Ledger Entry No.", ValueEntry_PT."Item Ledger Entry No.");
        EDIExportEntry_LT.SetRange("EDI Export Entry Type", EDIExportEntry_LT."EDI Export Entry Type"::"OUT SLSRPT");
        if not EDIExportEntry_LT.IsEmpty() then
            exit(false);

        // Nur für Posten die eine Bestandsveränderung verursachen,
        // KEINE reinen BEWERTUNGSPOSTEN
        if ValueEntry_PT.Adjustment then
            exit(false);

        if ValueEntry_PT."Item Ledger Entry Quantity" = 0 then
            exit(false);

        if not Item_LT.Get(ItemNo_P) then
            exit(false);

        if not (ValueEntry_PT."Item Ledger Entry Type" in [ValueEntry_PT."Item Ledger Entry Type"::Sale, ValueEntry_PT."Item Ledger Entry Type"::"Negative Adjmt."]) then
            exit(false);

        if (ValueEntry_PT."Item Ledger Entry Type" = ValueEntry_PT."Item Ledger Entry Type"::"Negative Adjmt.") and
           not (ValueEntry_PT."BET FN Physical Inventory" and ConsignmentMgt_LC.CheckVendorConsignmentVendor(Item_LT."Vendor No.", false))
        then
            exit(false);

        if ConsignmentMgt_LC.CheckVendorConsignmentVendor(Item_LT."Vendor No.", false) then
            exit(true);


        if not EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1)) then
            exit(false);

        exit(EDIPartner_LT."Create OUT SLSRPT");
    end;

    procedure CreateSLSRPTFromEDISlsrptExport(var EDIExportHeader_PT: Record "BET FN EDI Export Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIExportLine_LT: Record "BET FN EDI Export Line";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        NextLineNo_L: Integer;
        NextPosNo_L: Integer;
    begin
        // Neue Funktion zu Erstellung von OUT SLSRPT

        EDIExportLine_LT.Reset();
        EDIExportLine_LT.SetRange("Document No.", EDIExportHeader_PT."No.");
        if EDIExportLine_LT.FindSet() then begin
            CreateOutSlsrptHeader(OUTSLSRPTHeader_LT, EDIExportHeader_PT, EDIExportHandler_PT);
            Clear(NextLineNo_L);
            Clear(NextPosNo_L);
            repeat
                NextLineNo_L := NextLineNo_L + 10000;
                NextPosNo_L := NextPosNo_L + 1;
                CreateSLSRPTLineFromEdiSlsrptExportLine2(OUTSLSRPTHeader_LT, EDIExportLine_LT, NextLineNo_L, NextPosNo_L, EDIExportHeader_PT);
            until EDIExportLine_LT.Next() = 0;
        end;
    end;

    procedure CreateOutSlsrptHeader(var OUTSLSRPTHeader_PT: Record "BET FN OUT SLSRPT Header"; var EDIExportHeader_PT: Record "BET FN EDI Export Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorText_L: Text;
        ConstKeyHeader_L: Text[6];
        ConstKeyInformation_L: Text[6];
        ConstMessageName_L: Text[6];
    begin
        // Neue Funktion zu Erstellung von OUT SLSRPT

        EDISetup_LT.Get();
        // statt: EDISetup_LT.TestField(EDISetup_LT."ORDERS Message name");
        EDISetup_LT.TestField(EDISetup_LT."SLSRPT Message name");

        OUTSLSRPTHeader_PT.Init();
        OUTSLSRPTHeader_PT."No." := '';
        OUTSLSRPTHeader_PT.Insert(true);

        OUTSLSRPTHeader_PT."Vendor No." := EDIExportHeader_PT."Vendor No.";
        OUTSLSRPTHeader_PT.Brand := EDIExportHeader_PT.Brand;
        OUTSLSRPTHeader_PT."Location Code" := EDIExportHeader_PT."Location Code";

        ConstMessageName_L := EDISetup_LT."SLSRPT Message name";
        ConstKeyInformation_L := 'BTEEDI';
        ConstKeyHeader_L := 'KOPSLS';

        // EDI Partner Code auf Basis des Lagerortes holen...
        OUTSLSRPTHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(EDIExportHeader_PT."Location Code", 2);

        OUTSLSRPTHeader_PT."Creation Date" := WorkDate();
        OUTSLSRPTHeader_PT."Creation Time" := Time();

        //Informationen für Kopfsatz...
        OUTSLSRPTHeader_PT."Record Key" := ConstKeyInformation_L;
        OUTSLSRPTHeader_PT."Message Name" := ConstMessageName_L;
        OUTSLSRPTHeader_PT."Message Version" := 'D';
        OUTSLSRPTHeader_PT."Message Release" := '96A';
        OUTSLSRPTHeader_PT."Record Key 2" := ConstKeyHeader_L;

        OUTSLSRPTHeader_PT."ID Receiver" := EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIExportHeader_PT."EDI Partner Code", ErrorText_L);
        if OUTSLSRPTHeader_PT."ID Receiver" = '' then
            OUTSLSRPTHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIExportHeader_PT."Vendor No.", '', ErrorText_L);


        // ID des Senders.... (an Hand des EDI Partner Codes ermitteln...)
        OUTSLSRPTHeader_PT."ID Sender" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        OUTSLSRPTHeader_PT."GLN Sender/Seller" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Location Code", '', ErrorText_L);
        OUTSLSRPTHeader_PT."GLN Receiver/Supplier" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIExportHeader_PT."Vendor No.", '', ErrorText_L);

        OUTSLSRPTHeader_PT."Salesreport No." := OUTSLSRPTHeader_PT."No.";

        OUTSLSRPTHeader_PT."Document Date" := EDIMgt_LC.ConvertInternalDate(EDIExportHeader_PT."Posting Date To");
        OUTSLSRPTHeader_PT."Sales Period Beginning" := EDIMgt_LC.ConvertInternalDate(EDIExportHeader_PT."Posting Date From");
        OUTSLSRPTHeader_PT."Sales Period End" := EDIMgt_LC.ConvertInternalDate(EDIExportHeader_PT."Posting Date To");

        OUTSLSRPTHeader_PT."Currency Code" := EDIMgt_LC.GetEDICurrency('');

        // Referenzen merken!!
        OUTSLSRPTHeader_PT."Source Type" := EDIExportHandler_PT."Source Type";
        OUTSLSRPTHeader_PT."Source Subtype" := EDIExportHandler_PT."Source Subtype";
        OUTSLSRPTHeader_PT."Source No." := EDIExportHandler_PT."Source No.";
        OUTSLSRPTHeader_PT."Export Entry No." := EDIExportHeader_PT."EDI Export Handler Entry No.";

        OnBeforeModifyOUTSLSRPTHeader(EDIExportHandler_PT, EDIExportHeader_PT, OUTSLSRPTHeader_PT);

        OUTSLSRPTHeader_PT.Modify();
    end;

    [Obsolete('#32318 Pending removal - Parameter NextLineNo and NextPosNo var property removed -> replaced by procedure CreateSLSRPTLineFromEdiSlsrptExportLine2(..)', '24.2')]
    procedure CreateSLSRPTLineFromEdiSlsrptExportLine(var OUTSLSRPTHeader_PT: Record "BET FN OUT SLSRPT Header"; EDIExportLine_PT: Record "BET FN EDI Export Line"; var NextLineNo_P: Integer; var NextPosNo_P: Integer; var EDIExportHeader_PT: Record "BET FN EDI Export Header")
    begin
        CreateSLSRPTLineFromEdiSlsrptExportLine2(OUTSLSRPTHeader_PT, EDIExportLine_PT, NextLineNo_P, NextPosNo_P, EDIExportHeader_PT);
    end;

    procedure CreateSLSRPTLineFromEdiSlsrptExportLine2(var OUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header"; EDIExportLine: Record "BET FN EDI Export Line"; NextLineNo: Integer; NextPosNo: Integer; var EDIExportHeader: Record "BET FN EDI Export Header")
    var
        EDIExportEntry: Record "BET FN EDI Export Entry";
        OUTSLSRPTLine: Record "BET FN OUT SLSRPT Line";
        Item: Record Item;
        EDIMgt: Codeunit "BET FN EDI Mgt";
        ErrorText: Text;
        ConstKeyLine: Text[6];
    begin
        // Neue Funktion zu Erstellung von OUT SLSRPT

        ConstKeyLine := 'ORTSLS';

        OUTSLSRPTLine.Init();
        OUTSLSRPTLine."Document No." := OUTSLSRPTHeader."No.";
        OUTSLSRPTLine."Line No." := NextLineNo;
        OUTSLSRPTLine.Insert();

        OUTSLSRPTLine."GLN Point of Sale" := EDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportLine."Location Code", '', ErrorText);
        OUTSLSRPTLine."Sales Period Beginning" := EDIMgt.ConvertInternalDate(EDIExportLine."Posting Date");
        OUTSLSRPTLine."Sales Period End" := EDIMgt.ConvertInternalDate(EDIExportLine."Posting Date");

        OUTSLSRPTLine."Record Key" := ConstKeyLine;
        OUTSLSRPTLine."Position No." := Format(NextPosNo);
        OUTSLSRPTLine.EAN := CopyStr(EDIExportLine.GTIN, 1, MaxStrLen(OUTSLSRPTLine.EAN));

        OUTSLSRPTLine."Sales Quantity" := CopyStr(EDIMgt.ConvertInternalQuantity(-EDIExportLine.Quantity), 1, MaxStrLen(OUTSLSRPTLine."Sales Quantity"));
        OUTSLSRPTLine."Realized Sales Price" := CopyStr(EDIMgt.ConvertInternalPrice(EDIExportLine."Realized Gross Sales Price"), 1, MaxStrLen(OUTSLSRPTLine."Realized Sales Price"));

        if Item.Get(EDIExportLine."Item No.") then;
        OUTSLSRPTLine."Unit of Measure" := EDIMgt.GetEDIUnitOfMeasure(Item."Base Unit of Measure");

        OUTSLSRPTLine."EDI Export Entry No." := EDIExportLine."Source Entry No.";

        if EDIExportEntry.Get(OUTSLSRPTLine."EDI Export Entry No.") then begin
            EDIExportEntry."OUT Document Created" := true;
            EDIExportEntry."OUT Document No." := OUTSLSRPTHeader."No.";
            EDIExportEntry."OUT Document Creation Date" := WorkDate();
            EDIExportEntry.Modify();
        end;

        OnBeforeModifyOUTSLSRPTLine(EDIExportLine, OUTSLSRPTLine);

        OUTSLSRPTLine.Modify();
    end;

    procedure CheckEDIInformation(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; EDIExportHeader_PT: Record "BET FN EDI Export Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIExportLine_LT: Record "BET FN EDI Export Line";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DocumentIsEmptyErr: Label 'Document %1, Line %2, Field %3 is empty.', Comment = '%1 %2 %3';
        NoExistingExportLinesErr: Label 'No Export existing export lines.';
        ErrorText_L: Text;
    begin
        // Prüft den Export Entry auf Fehler
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        EDIExportLine_LT.Reset();
        EDIExportLine_LT.SetCurrentKey("Document No.", GTIN, Quantity);
        EDIExportLine_LT.SetRange("Document No.", EDIExportHeader_PT."No.");

        if not EDIExportLine_LT.IsEmpty() then begin

            // GLN Empfänger überprüfen !!
            if EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIExportHeader_PT."EDI Partner Code", ErrorText_L) = '' then
                EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIExportHeader_PT."Vendor No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTSLSRPTHeader_LT.FieldCaption("ID Receiver"));
            end;

            // GLN Kreditor überprüfen !!
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIExportHeader_PT."Vendor No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTSLSRPTHeader_LT.FieldCaption("GLN Receiver/Supplier"));
            end;

            // GLN Lagerort überprüfen !!
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Location Code", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTSLSRPTHeader_LT.FieldCaption("GLN Sender/Seller"));
            end;

            // GLN Absender überprüfen !!
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTSLSRPTHeader_LT.FieldCaption("ID Sender"));
            end;

            EDIExportLine_LT.FilterGroup(-1);
            EDIExportLine_LT.SetRange(GTIN, '');
            EDIExportLine_LT.SetRange(Quantity, 0);
            EDIExportLine_LT.FilterGroup(0);

            if EDIExportLine_LT.FindSet(false) then
                repeat
                    // EAN Prüfen, ob gefüllt !!
                    if EDIExportLine_LT.GTIN = '' then begin
                        EDIExportHandler_PT."Has Error" := true;
                        ErrorText_L := StrSubstNo(DocumentIsEmptyErr, EDIExportLine_LT."Document No.", EDIExportLine_LT."Line No.", EDIExportLine_LT.FieldCaption(GTIN));
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, EDIExportLine_LT.FieldCaption(GTIN));
                    end;

                    // EAN darf nicht mit 2* beginnen
                    /*
                    if CopyStr(EDIExportLine_LT.EAN,1,1) = '2' then begin
                    EDIExportHandler_PT."Has Error" := true;
                    ErrorText_L := Text004_L;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"EDI Export Handler",'',EDIExportHandler_PT."Entry No.",
                                                        EDIErrorCodesSetup_LT."Default Error Code",ErrorText_L,EDIExportLine_LT.FieldCaption(GTIN));
                    end;
                    */

                    // VK-Menge prüfen !!
                    if EDIExportLine_LT.Quantity = 0 then begin
                        EDIExportHandler_PT."Has Error" := true;
                        ErrorText_L := StrSubstNo(DocumentIsEmptyErr, EDIExportLine_LT."Document No.", EDIExportLine_LT."Line No.", EDIExportLine_LT.FieldCaption(Quantity));
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, EDIExportLine_LT.FieldCaption(Quantity));
                    end;

                // erz. VK prüfen !!
                /*
                if EDIExportLine_LT."Realized Gross Sales Price" = 0 then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(Text003_L,EDIExportLine_LT."Document No.",EDIExportLine_LT."Line No.",EDIExportLine_LT.FieldCaption("Realized Gross Sales Price"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"EDI Export Handler",'',EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code",ErrorText_L,EDIExportLine_LT.FieldCaption("Realized Gross Sales Price"));
                end;
                */

                until EDIExportLine_LT.Next() = 0;
        end else begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", NoExistingExportLinesErr, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");

    end;

    [Obsolete('#38245 Pending removal - Replaced; use ResetForNewExport in "BET FN OUT EDI Message" instead (will be removed on version 29.0)', '26.1')]
    procedure ReExportToFile(var BETFNOUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header")
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        BETFNOUTSLSRPTHeader."File created" := false;
        BETFNOUTSLSRPTHeader."File Creation Date" := 0D;
        BETFNOUTSLSRPTHeader."File Creation Time" := 0T;
        BETFNOUTSLSRPTHeader."File Name" := '';
        BETFNOUTSLSRPTHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTSLSRPTHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();
    end;

    local procedure IsEDIPartnerOUTSLSRPTActivated(EDIPartnerCode: Code[10]): Boolean
    var
        EDIPartner: Record "BET FN EDI Partner";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        Result := false;

        OnBeforeIsEDIPartnerOUTSLSRPTActivated(EDIPartnerCode, IsHandled, Result);

        if IsHandled then
            exit(Result);

        if EDIPartner.Get(EDIPartnerCode) then
            exit(EDIPartner."Create OUT SLSRPT");

        exit(false);
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportGlobalTempRecToFile(SummarizedExport: Boolean; var TempOUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header" temporary; HideDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfOutSlsrptEntryShouldBeCreateFromItemLedgerEntry(ItemLedgerEntry: Record "Item Ledger Entry"; ItemNo: Code[20]; LocationCode: Code[10]; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyOUTSLSRPTLine(BETFNEDIExportLine: Record "BET FN EDI Export Line"; var BETFNOUTSLSRPTLine: Record "BET FN OUT SLSRPT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertEDIExportEntryFromItemLedgerEntryForSLSRPT(ItemLedgerEntry: Record "Item Ledger Entry"; var BETFNEDIExportEntry: Record "BET FN EDI Export Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyOUTSLSRPTHeader(BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; BETFNEDIExportHeader: Record "BET FN EDI Export Header"; var BETFNOUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIsEDIPartnerOUTSLSRPTActivated(EDIPartnerCode: Code[10]; var IsHandled: Boolean; var Result: Boolean)
    begin
    end;
}