/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079470 "BET FN OUT INVRPT Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                              tabledata "BET FN EDI Event Journal" = r,
                              tabledata "BET FN EDI Export Entry" = rmi,
                              tabledata "BET FN EDI Export Handler" = rm,
                              tabledata "BET FN EDI Export Line" = r,
                              tabledata "BET FN EDI Partner" = r,
                              tabledata "BET FN EDI Setup" = r,
                              tabledata "BET FN Fashion Setup" = r,
                              tabledata "BET FN OUT INVRPT Header" = rmid,
                              tabledata "BET FN OUT INVRPT Line" = rmid,
                              tabledata "Item" = r,
                              tabledata "Item Ledger Entry" = r,
                              tabledata "Item Reference" = r,
                              tabledata "Item Variant" = r,
                              tabledata "Location" = r,
                              tabledata "Transfer Shipment Header" = r;

    trigger OnRun()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT INVRPT Header", '', 0, false, HideDialog_G);
    end;

    var
        TempOUTINVRPTHeaderTemp_GTT: Record "BET FN OUT INVRPT Header" temporary;
        HideDialog_G: Boolean;

    procedure ExportGlobalTempRecToFile(SummarizedExport_P: Boolean)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTINVRPTHeader2_LT: Record "BET FN OUT INVRPT Header";
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
        TempOUTINVRPTHeaderTemp_LTT: Record "BET FN OUT INVRPT Header" temporary;
        OUTINVRPTLine_LT: Record "BET FN OUT INVRPT Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        RecRef_LTR: RecordRef;
        IsHandled: Boolean;
        WriteStatus: Boolean;
        LastFieldNo_L: Integer;
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ExportingToFileTxt: Label 'Exporting to file';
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
        OnBeforeExportGlobalTempRecToFile(SummarizedExport_P, TempOUTINVRPTHeaderTemp_GTT, HideDialog_G, IsHandled);
        if not IsHandled then begin

            if TempOUTINVRPTHeaderTemp_GTT.IsEmpty() then
                exit;

            EDISetup_LT.Get();
            if EDISetup_LT.Separator = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo(Separator));
            ConstSeparator_L := EDISetup_LT.Separator;
            StartTime := Time();

            TempOUTINVRPTHeaderTemp_GTT.Reset();
            TempOUTINVRPTHeaderTemp_GTT.SetCurrentKey("ID Receiver");

            if TempOUTINVRPTHeaderTemp_GTT.FindSet(true) then
                repeat
                    if SummarizedExport_P then begin
                        if (LastReceiverID <> '') and (LastReceiverID <> TempOUTINVRPTHeaderTemp_GTT."ID Receiver") then begin
                            TempOUTINVRPTHeaderTemp_LTT.Reset();

                            if TempOUTINVRPTHeaderTemp_LTT.FindSet() then begin
                                FileName_L := EDIMgt_LC.GetFileName(TempOUTINVRPTHeaderTemp_LTT."Message Name", TempOUTINVRPTHeaderTemp_LTT."No.");
                                BETFNEDIStorage := EDISetup_LT."Storage Provider";
                                WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTINVRPTHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                                EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT INVRPT".AsInteger(), StartTime);

                                repeat
                                    OUTINVRPTHeader_LT.ReadIsolation := OUTINVRPTHeader_LT.ReadIsolation::UpdLock;
                                    OUTINVRPTHeader_LT.Get(TempOUTINVRPTHeaderTemp_LTT."No.");
                                    if WriteStatus then begin
                                        OUTINVRPTHeader_LT."File created" := true;
                                        OUTINVRPTHeader_LT."File Creation Date" := Today();
                                        OUTINVRPTHeader_LT."File Creation Time" := System.Time();
                                        OUTINVRPTHeader_LT."File Name" := CopyStr(FullFileName, 1, MaxStrLen(OUTINVRPTHeader_LT."File Name"));
                                    end;
                                    OUTINVRPTHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                                    OUTINVRPTHeader_LT.Modify();

                                    if WriteStatus then begin
                                        //Aktualisieren des Status bei zugehörigem Export Handler
                                        OUTINVRPTHeader2_LT.Reset();
                                        OUTINVRPTHeader2_LT.SetFilter("No.", '<>%1', OUTINVRPTHeader_LT."No.");
                                        OUTINVRPTHeader2_LT.SetRange("Export Entry No.", OUTINVRPTHeader_LT."Export Entry No.");
                                        OUTINVRPTHeader2_LT.SetRange("File created", false);

                                        if OUTINVRPTHeader2_LT.IsEmpty() then
                                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTINVRPTHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                                    end;
                                until TempOUTINVRPTHeaderTemp_LTT.Next() = 0;

                                Commit();   // make sure that the created file is not rolled back
                            end;

                            Clear(ExportFileList);
                            TempOUTINVRPTHeaderTemp_LTT.Reset();
                            TempOUTINVRPTHeaderTemp_LTT.DeleteAll();
                        end;

                        if not TempOUTINVRPTHeaderTemp_LTT.Get(TempOUTINVRPTHeaderTemp_GTT."No.") then begin
                            TempOUTINVRPTHeaderTemp_LTT.Init();
                            TempOUTINVRPTHeaderTemp_LTT."No." := TempOUTINVRPTHeaderTemp_GTT."No.";
                            TempOUTINVRPTHeaderTemp_LTT."ID Receiver" := TempOUTINVRPTHeaderTemp_GTT."ID Receiver";
                            TempOUTINVRPTHeaderTemp_LTT."Message Name" := TempOUTINVRPTHeaderTemp_GTT."Message Name";
                            TempOUTINVRPTHeaderTemp_LTT.Insert();
                        end;
                        LastReceiverID := TempOUTINVRPTHeaderTemp_GTT."ID Receiver";
                    end;
                    // Datei Kopfsatz
                    RecRef_LTR.GetTable(TempOUTINVRPTHeaderTemp_GTT);
                    LastFieldNo_L := TempOUTINVRPTHeaderTemp_GTT.FieldNo("ID Sender");
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTINVRPTHeaderTemp_GTT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, EDISetup_LT."Export File Add BOM", false) then
                        ExportFileList.Add(Line_L);


                    // Kopfsatz des Beleges
                    RecRef_LTR.GetTable(TempOUTINVRPTHeaderTemp_GTT);
                    LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(TempOUTINVRPTHeaderTemp_GTT);
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTINVRPTHeaderTemp_GTT.FieldNo("Record Key 2"), LastFieldNo_L, ConstSeparator_L, false, false) then
                        ExportFileList.Add(Line_L);

                    // Positionsdaten
                    OUTINVRPTLine_LT.Reset();
                    OUTINVRPTLine_LT.SetRange("Document No.", TempOUTINVRPTHeaderTemp_GTT."No.");
                    if OUTINVRPTLine_LT.FindSet() then begin
                        LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTINVRPTLine_LT);
                        if not HideDialog_G then
                            DialogMgt_LC.OpenDialog(OUTINVRPTLine_LT.Count(), ExportingToFileTxt);
                        repeat
                            RecRef_LTR.GetTable(OUTINVRPTLine_LT);
                            if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTINVRPTLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, true) then
                                ExportFileList.Add(Line_L);
                            if not HideDialog_G then
                                DialogMgt_LC.UpdateDialog(0);
                        until OUTINVRPTLine_LT.Next() = 0;
                        if not HideDialog_G then
                            DialogMgt_LC.CloseDialog();
                    end;

                    if not SummarizedExport_P then begin
                        FileName_L := EDIMgt_LC.GetFileName(TempOUTINVRPTHeaderTemp_GTT."Message Name", TempOUTINVRPTHeaderTemp_GTT."No.");
                        BETFNEDIStorage := EDISetup_LT."Storage Provider";
                        WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTINVRPTHeaderTemp_GTT."ID Receiver", ErrorResponse, FullFileName);
                        EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT INVRPT".AsInteger(), StartTime);

                        OUTINVRPTHeader_LT.ReadIsolation := OUTINVRPTHeader_LT.ReadIsolation::UpdLock;
                        OUTINVRPTHeader_LT.Get(TempOUTINVRPTHeaderTemp_GTT."No.");
                        if WriteStatus then begin
                            OUTINVRPTHeader_LT."File created" := true;
                            OUTINVRPTHeader_LT."File Creation Date" := Today();
                            OUTINVRPTHeader_LT."File Creation Time" := System.Time();
                            OUTINVRPTHeader_LT."File Name" := FullFileName;
                        end;
                        OUTINVRPTHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                        OUTINVRPTHeader_LT.Modify();

                        if WriteStatus then begin
                            if not OUTINVRPTHeader_LT."OUT INVRPT without Entries" then begin
                                EDIExportEntry_LT.Reset();
                                EDIExportEntry_LT.SetRange("OUT Document No.", TempOUTINVRPTHeaderTemp_GTT."No.");

                                if not EDIExportEntry_LT.IsEmpty() then
                                    EDIExportEntry_LT.ModifyAll("OUT Document Exported", true);
                            end;

                            //Aktualisieren des Status bei zugehörigem Export Handler
                            OUTINVRPTHeader2_LT.Reset();
                            OUTINVRPTHeader2_LT.SetFilter("No.", '<>%1', OUTINVRPTHeader_LT."No.");
                            OUTINVRPTHeader2_LT.SetRange("Export Entry No.", OUTINVRPTHeader_LT."Export Entry No.");
                            OUTINVRPTHeader2_LT.SetRange("File created", false);

                            if OUTINVRPTHeader2_LT.IsEmpty() then
                                EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTINVRPTHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                        end;

                        Commit();   // make sure that the created file is not rolled back

                        Clear(ExportFileList);
                    end;
                until TempOUTINVRPTHeaderTemp_GTT.Next() = 0;

            if SummarizedExport_P then begin
                TempOUTINVRPTHeaderTemp_LTT.Reset();

                if TempOUTINVRPTHeaderTemp_LTT.FindSet() then begin
                    FileName_L := EDIMgt_LC.GetFileName(TempOUTINVRPTHeaderTemp_LTT."Message Name", TempOUTINVRPTHeaderTemp_LTT."No.");
                    BETFNEDIStorage := EDISetup_LT."Storage Provider";
                    WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTINVRPTHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                    EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT INVRPT".AsInteger(), StartTime);

                    repeat
                        OUTINVRPTHeader_LT.ReadIsolation := OUTINVRPTHeader_LT.ReadIsolation::UpdLock;
                        OUTINVRPTHeader_LT.Get(TempOUTINVRPTHeaderTemp_LTT."No.");
                        if WriteStatus then begin
                            OUTINVRPTHeader_LT."File created" := true;
                            OUTINVRPTHeader_LT."File Creation Date" := Today();
                            OUTINVRPTHeader_LT."File Creation Time" := System.Time();
                            OUTINVRPTHeader_LT."File Name" := FullFileName;
                        end;
                        OUTINVRPTHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                        OUTINVRPTHeader_LT.Modify();

                        if WriteStatus then begin
                            //Aktualisieren des Status bei zugehörigem Export Handler
                            OUTINVRPTHeader2_LT.Reset();
                            OUTINVRPTHeader2_LT.SetFilter("No.", '<>%1', OUTINVRPTHeader_LT."No.");
                            OUTINVRPTHeader2_LT.SetRange("Export Entry No.", OUTINVRPTHeader_LT."Export Entry No.");
                            OUTINVRPTHeader2_LT.SetRange("File created", false);

                            if OUTINVRPTHeader2_LT.IsEmpty() then
                                EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTINVRPTHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                        end;
                    until TempOUTINVRPTHeaderTemp_LTT.Next() = 0;

                    Commit();   // make sure that the created file is not rolled back
                end;
                Clear(ExportFileList);
            end;
        end;
    end;

    procedure AddINVRPTToGlobalTempRec(OUTINVRPTHeader_PT: Record "BET FN OUT INVRPT Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
    begin
        if not OUTINVRPTHeader_LT.Get(OUTINVRPTHeader_PT."No.") then
            exit;

        OUTINVRPTHeader_LT.TestField("File created", false);

        EDIExportHandler_LT.Get(OUTINVRPTHeader_LT."Export Entry No.");
        EDIExportHandler_LT.TestField(Status, EDIExportHandler_LT.Status::Export);

        TempOUTINVRPTHeaderTemp_GTT.Init();
        TempOUTINVRPTHeaderTemp_GTT.TransferFields(OUTINVRPTHeader_LT);
        TempOUTINVRPTHeaderTemp_GTT.Insert();
    end;

    procedure CreateOutInvrptEntryTransferFromItemLedgerEntry(ItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        Location_LT: Record Location;
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        NextEntryNo_L: Integer;
    begin
        // Prüfung ob überhaupt ein INVRPT Posten erstellt werden soll..............
        if not CheckIfOutInvrptEntryTransferShouldBeCreateFromItemLedgerEntry(ItemLedgerEntry_PT, ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."Location Code") then
            exit;

        if not Item_LT.Get(ItemLedgerEntry_PT."Item No.") then
            exit;

        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN EDI Export Entry");

        EDIExportEntry_LT.Init();
        EDIExportEntry_LT."Entry No." := NextEntryNo_L;
        EDIExportEntry_LT."EDI Export Entry Type" := EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT";
        EDIExportEntry_LT."OUT INVRPT Type" := EDIExportEntry_LT."OUT INVRPT Type"::Transfer;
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

        EDIPartner_LT.Get(EDIExportEntry_LT."EDI Partner Code");
        EDIExportEntry_LT."OUT INVRPT Document Type" := EDIPartner_LT."OUT INVRPT Tr. Document Type";

        EDIExportEntry_LT."Posting Date" := ItemLedgerEntry_PT."Posting Date";
        EDIExportEntry_LT."Document No." := ItemLedgerEntry_PT."Document No.";
        EDIExportEntry_LT."Location Code" := ItemLedgerEntry_PT."Location Code";
        EDIExportEntry_LT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
        EDIExportEntry_LT.Quantity := ItemLedgerEntry_PT.Quantity;

        EDIExportEntry_LT."Retail Consigment Type" := ItemLedgerEntry_PT."BET FN Retail Consignment Type";

        EDIExportEntry_LT."Phys. Inventory" := ItemLedgerEntry_PT."BET FN Physical Inventory";

        EDIExportEntry_LT."Transfer-from Code" := ItemLedgerEntry_PT."Location Code";
        EDIExportEntry_LT."Transfer-to Code" := ItemLedgerEntry_PT."BET FN Equation Location Code";
        // Prüfen, ob OUT INVRPT auch für Transitläger zu erstellen sind
        // Diese Möglichkeit geht nur, wenn Umlagerungsaufträge verwendet werden
        Location_LT.Get(ItemLedgerEntry_PT."BET FN Equation Location Code");
        if Location_LT."Use As In-Transit" then
            if not EDIPartner_LT."Create OUT INVRPT from Transit" and
               TransferShipmentHeader_LT.Get(ItemLedgerEntry_PT."Document No.")
            then
                EDIExportEntry_LT."Transfer-to Code" := TransferShipmentHeader_LT."Transfer-to Code";

        EDIExportEntry_LT.Insert();

    end;

    procedure CheckIfOutInvrptEntryTransferShouldBeCreateFromItemLedgerEntry(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; ItemNo_P: Code[20]; LocationCode_P: Code[10]): Boolean
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        Location_LT: Record Location;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
    begin
        // Nur Posten vom Typ Umlagerung zulassen
        if not (ItemLedgerEntry_PT."Entry Type" in [ItemLedgerEntry_PT."Entry Type"::Transfer]) then
            exit(false);

        // Nur Umlagerungsabgänge zulassen
        if ItemLedgerEntry_PT.Quantity >= 0 then
            exit(false);

        // Pro Artikelposten darf es nur einen Export Posten vom Typ OUT INVRPT Posten geben...
        EDIExportEntry_LT.Reset();
        EDIExportEntry_LT.SetCurrentKey("Item Ledger Entry No.", "EDI Export Entry Type", "OUT INVRPT Type");
        EDIExportEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_PT."Entry No.");
        EDIExportEntry_LT.SetRange("EDI Export Entry Type", EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT");
        EDIExportEntry_LT.SetRange("OUT INVRPT Type", EDIExportEntry_LT."OUT INVRPT Type"::Transfer);
        if not EDIExportEntry_LT.IsEmpty() then
            exit(false);

        // Nur für Posten die eine Bestandsveränderung verursachen,
        // KEINE reinen BEWERTUNGSPOSTEN
        if not Item_LT.Get(ItemNo_P) then
            exit(false);

        if not EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1)) then
            exit(false);

        if EDIPartner_LT."OUT INVRPT Full Export" then
            exit(false);

        // Prüfen, ob OUT INVRPT Umlagerung auch die Transitlagerbuchungen
        Location_LT.Get(ItemLedgerEntry_PT."Location Code");
        if Location_LT."Use As In-Transit" then begin
            EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1));
            if not EDIPartner_LT."Create OUT INVRPT from Transit" then
                exit(false);
        end;

        exit(EDIPartner_LT."Create OUT INVRPT Transfer");
    end;

    procedure CreateOutInvrptEntryTransferFromValueEntry(ValueEntry_PT: Record "Value Entry")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        NextEntryNo_L: Integer;
    begin
        // Prüfung ob überhaupt ein INVRPT Posten erstellt werden soll..............
        if not CheckIfOutInvrptEntryTransferShouldBeCreate(ValueEntry_PT, ValueEntry_PT."Item No.", ValueEntry_PT."Location Code") then
            exit;
        if not Item_LT.Get(ValueEntry_PT."Item No.") then
            exit;

        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN EDI Export Entry");

        EDIExportEntry_LT.Init();
        EDIExportEntry_LT."Entry No." := NextEntryNo_L;
        EDIExportEntry_LT."EDI Export Entry Type" := EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT";
        EDIExportEntry_LT."OUT INVRPT Type" := EDIExportEntry_LT."OUT INVRPT Type"::Transfer;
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

        EDIPartner_LT.Get(EDIExportEntry_LT."EDI Partner Code");
        EDIExportEntry_LT."OUT INVRPT Document Type" := EDIPartner_LT."OUT INVRPT Tr. Document Type";

        EDIExportEntry_LT."Posting Date" := ValueEntry_PT."Posting Date";
        EDIExportEntry_LT."Document No." := ValueEntry_PT."Document No.";
        EDIExportEntry_LT."Location Code" := ValueEntry_PT."Location Code";
        EDIExportEntry_LT."Item Ledger Entry No." := ValueEntry_PT."Item Ledger Entry No.";
        EDIExportEntry_LT.Quantity := ValueEntry_PT."Item Ledger Entry Quantity";

        EDIExportEntry_LT."VAT Bus. Posting Gr. (Price)" := ValueEntry_PT."BET FN VAT Bus Posting Gr Pr";
        EDIExportEntry_LT."VAT Prod. Posting Group" := ValueEntry_PT."BET FN VAT Prod Posting Group";
        EDIExportEntry_LT."Retail Consigment Type" := ValueEntry_PT."BET FN Retail Consignment Type";

        EDIExportEntry_LT."Phys. Inventory" := ValueEntry_PT."BET FN Physical Inventory";

        EDIExportEntry_LT."Transfer-from Code" := ValueEntry_PT."Location Code";
        EDIExportEntry_LT."Transfer-to Code" := ValueEntry_PT."BET FN Equation Location Code";
        // Prüfen, ob OUT INVRPT auch für Transitläger zu erstellen sind
        // Diese Möglichkeit geht nur, wenn Umlagerungsaufträge verwendet werden
        Location_LT.Get(ValueEntry_PT."BET FN Equation Location Code");
        if Location_LT."Use As In-Transit" then
            if not EDIPartner_LT."Create OUT INVRPT from Transit" and
               TransferShipmentHeader_LT.Get(ValueEntry_PT."Document No.")
            then
                EDIExportEntry_LT."Transfer-to Code" := TransferShipmentHeader_LT."Transfer-to Code";

        EDIExportEntry_LT.Insert();

    end;

    procedure CheckIfOutInvrptEntryTransferShouldBeCreate(var ValueEntry_PT: Record "Value Entry"; ItemNo_P: Code[20]; LocationCode_P: Code[10]): Boolean
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        Location_LT: Record Location;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
    begin
        // Nur Posten vom Typ Umlagerung zulassen
        if not (ValueEntry_PT."Item Ledger Entry Type" in [ValueEntry_PT."Item Ledger Entry Type"::Transfer]) then
            exit(false);

        // Nur Umlagerungsabgänge zulassen
        if ValueEntry_PT."Item Ledger Entry Quantity" >= 0 then
            exit(false);

        // Pro Artikelposten darf es nur einen Export Posten vom Typ OUT INVRPT Posten geben...
        EDIExportEntry_LT.Reset();
        EDIExportEntry_LT.SetCurrentKey("Item Ledger Entry No.", "EDI Export Entry Type", "OUT INVRPT Type");
        EDIExportEntry_LT.SetRange("Item Ledger Entry No.", ValueEntry_PT."Item Ledger Entry No.");
        EDIExportEntry_LT.SetRange("EDI Export Entry Type", EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT");
        EDIExportEntry_LT.SetRange("OUT INVRPT Type", EDIExportEntry_LT."OUT INVRPT Type"::Transfer);
        if not EDIExportEntry_LT.IsEmpty() then
            exit(false);

        // Nur für Posten die eine Bestandsveränderung verursachen,
        // KEINE reinen BEWERTUNGSPOSTEN
        if ValueEntry_PT.Adjustment then
            exit(false);

        if not Item_LT.Get(ItemNo_P) then
            exit(false);

        if not EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1)) then
            exit(false);

        if EDIPartner_LT."OUT INVRPT Full Export" then
            exit(false);

        // Prüfen, ob OUT INVRPT Umlagerung auch die Transitlagerbuchungen
        Location_LT.Get(ValueEntry_PT."Location Code");
        if Location_LT."Use As In-Transit" then begin
            EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1));
            if not EDIPartner_LT."Create OUT INVRPT from Transit" then
                exit(false);
        end;

        exit(EDIPartner_LT."Create OUT INVRPT Transfer");
    end;

    procedure CreateOutInvrptEntryPhysInventoryFromPhysEntry(var PhysInventoryLedgerEntry_PT: Record "Phys. Inventory Ledger Entry")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        NextEntryNo_L: Integer;
    begin
        // Prüfung ob überhaupt ein INVRPT Posten erstellt werden soll..............
        if not CheckIfOutInvrptEntryPhysInventoryShouldBeCreate(PhysInventoryLedgerEntry_PT, PhysInventoryLedgerEntry_PT."Item No.", PhysInventoryLedgerEntry_PT."Location Code") then
            exit;

        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN EDI Export Entry");

        EDIExportEntry_LT.Init();
        EDIExportEntry_LT."Entry No." := NextEntryNo_L;
        EDIExportEntry_LT."EDI Export Entry Type" := EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT";
        EDIExportEntry_LT."OUT INVRPT Type" := EDIExportEntry_LT."OUT INVRPT Type"::Inventory;
        EDIExportEntry_LT."Source Type" := Database::"Phys. Inventory Ledger Entry";
        EDIExportEntry_LT."Item Ledger Entry Type" := PhysInventoryLedgerEntry_PT."Entry Type";
        EDIExportEntry_LT."Item No." := PhysInventoryLedgerEntry_PT."Item No.";
        EDIExportEntry_LT."Vendor Item No. 50" := PhysInventoryLedgerEntry_PT."BET FN Vendor Item No 50";
        EDIExportEntry_LT."Variant Code" := PhysInventoryLedgerEntry_PT."Variant Code";
        EDIExportEntry_LT.GTIN := PhysInventoryLedgerEntry_PT."BET FN GTIN Code";
        EDIExportEntry_LT."Size Run" := PhysInventoryLedgerEntry_PT."BET FN Size Run";
        EDIExportEntry_LT.Size := PhysInventoryLedgerEntry_PT."BET FN Size";
        EDIExportEntry_LT.Colour := PhysInventoryLedgerEntry_PT."BET FN Colour";
        EDIExportEntry_LT.Division := PhysInventoryLedgerEntry_PT."BET FN Division";
        EDIExportEntry_LT."Main Waregroup" := PhysInventoryLedgerEntry_PT."BET FN Main Waregroup";
        EDIExportEntry_LT."Item Category Code" := PhysInventoryLedgerEntry_PT."BET FN Item Category Code";

        if not Item_LT.Get(PhysInventoryLedgerEntry_PT."Item No.") then
            exit;

        EDIExportEntry_LT."Vendor No." := Item_LT."Vendor No.";
        EDIExportEntry_LT.Brand := Item_LT."BET FN Brand";
        EDIExportEntry_LT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1);

        EDIPartner_LT.Get(EDIExportEntry_LT."EDI Partner Code");
        EDIExportEntry_LT."OUT INVRPT Document Type" := EDIPartner_LT."OUT INVRPT Phy. Inv. Doc Type";

        EDIExportEntry_LT."Posting Date" := PhysInventoryLedgerEntry_PT."Posting Date";
        EDIExportEntry_LT."Document No." := PhysInventoryLedgerEntry_PT."Document No.";
        EDIExportEntry_LT."Location Code" := PhysInventoryLedgerEntry_PT."Location Code";

        EDIExportEntry_LT.Quantity := PhysInventoryLedgerEntry_PT."Qty. (Phys. Inventory)";
        EDIExportEntry_LT."Retail Consigment Type" := PhysInventoryLedgerEntry_PT."BET FN Retail Consignment Type";
        EDIExportEntry_LT."Phys. Inventory" := true;
        EDIExportEntry_LT.Insert();

    end;

    procedure CheckIfOutInvrptEntryPhysInventoryShouldBeCreate(var PhysInventoryLedgerEntry_PT: Record "Phys. Inventory Ledger Entry"; ItemNo_P: Code[20]; LocationCode_P: Code[10]): Boolean
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
    begin
        // Pro Artikelposten darf es nur einen Export Posten vom Typ OUT INVRPT Posten geben...
        EDIExportEntry_LT.Reset();
        EDIExportEntry_LT.SetCurrentKey("Phys. Inv. Ledger Entry No.", "EDI Export Entry Type", "OUT INVRPT Type");
        EDIExportEntry_LT.SetRange("Phys. Inv. Ledger Entry No.", PhysInventoryLedgerEntry_PT."Entry No.");
        EDIExportEntry_LT.SetRange("EDI Export Entry Type", EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT");
        EDIExportEntry_LT.SetRange("OUT INVRPT Type", EDIExportEntry_LT."OUT INVRPT Type"::Inventory);
        if not EDIExportEntry_LT.IsEmpty() then
            exit(false);

        // Nur für Posten die eine Bestandsveränderung verursachen,
        // KEINE reinen BEWERTUNGSPOSTEN
        if not Item_LT.Get(ItemNo_P) then
            exit(false);

        if not EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1)) then
            exit(false);

        if EDIPartner_LT."OUT INVRPT Full Export" then
            exit(false);

        exit(EDIPartner_LT."Create OUT INVRPT Inventory");
    end;

    procedure CreateOutInvrptEntryAdjustmentFromItemLedgerEntry(ItemLedgerEntry_PT: Record "Item Ledger Entry")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        NextEntryNo_L: Integer;
    begin
        // Prüfung ob überhaupt ein INVRPT Posten erstellt werden soll..............
        if not CheckIfOutInvrptEntryAdjShouldBeCreateFromItemLedgerEntry(ItemLedgerEntry_PT, ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."Location Code") then
            exit;

        if not Item_LT.Get(ItemLedgerEntry_PT."Item No.") then
            exit;

        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN EDI Export Entry");

        EDIExportEntry_LT.Init();
        EDIExportEntry_LT."Entry No." := NextEntryNo_L;
        EDIExportEntry_LT."EDI Export Entry Type" := EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT";
        EDIExportEntry_LT."OUT INVRPT Type" := EDIExportEntry_LT."OUT INVRPT Type"::Adjustment;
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

        EDIPartner_LT.Get(EDIExportEntry_LT."EDI Partner Code");
        EDIExportEntry_LT."OUT INVRPT Document Type" := EDIPartner_LT."OUT INVRPT Adj. Document Type";

        EDIExportEntry_LT."Posting Date" := ItemLedgerEntry_PT."Posting Date";
        EDIExportEntry_LT."Document No." := ItemLedgerEntry_PT."Document No.";
        EDIExportEntry_LT."Location Code" := ItemLedgerEntry_PT."Location Code";
        EDIExportEntry_LT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";
        EDIExportEntry_LT.Quantity := ItemLedgerEntry_PT.Quantity;

        EDIExportEntry_LT."Retail Consigment Type" := ItemLedgerEntry_PT."BET FN Retail Consignment Type";
        EDIExportEntry_LT."Phys. Inventory" := ItemLedgerEntry_PT."BET FN Physical Inventory";

        EDIExportEntry_LT.Insert();

    end;

    procedure CheckIfOutInvrptEntryAdjShouldBeCreateFromItemLedgerEntry(var ItemLedgerEntry_PT: Record "Item Ledger Entry"; ItemNo_P: Code[20]; LocationCode_P: Code[10]): Boolean
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
    begin

        // Nur Posten vom Typ Zu-/Abgang zulassen
        if not (ItemLedgerEntry_PT."Entry Type" in [ItemLedgerEntry_PT."Entry Type"::"Negative Adjmt.", ItemLedgerEntry_PT."Entry Type"::"Positive Adjmt."]) then
            exit(false);

        //Keine Inventurposten
        if ItemLedgerEntry_PT."BET FN Physical Inventory" then
            exit(false);

        //Nur Posten mit Menge
        if ItemLedgerEntry_PT.Quantity = 0 then
            exit(false);

        // Pro Artikelposten darf es nur einen Export Posten vom Typ OUT INVRPT Posten geben...
        EDIExportEntry_LT.Reset();
        EDIExportEntry_LT.SetCurrentKey("Item Ledger Entry No.", "EDI Export Entry Type", "OUT INVRPT Type");
        EDIExportEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_PT."Entry No.");
        EDIExportEntry_LT.SetRange("EDI Export Entry Type", EDIExportEntry_LT."EDI Export Entry Type"::"OUT INVRPT");
        EDIExportEntry_LT.SetRange("OUT INVRPT Type", EDIExportEntry_LT."OUT INVRPT Type"::Adjustment);
        if not EDIExportEntry_LT.IsEmpty() then
            exit(false);

        // Nur für Posten die eine Bestandsveränderung verursachen,
        // KEINE reinen BEWERTUNGSPOSTEN
        if not Item_LT.Get(ItemNo_P) then
            exit(false);

        if not EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Item_LT."Vendor No.", 1)) then
            exit(false);

        if EDIPartner_LT."OUT INVRPT Full Export" then
            exit(false);

        exit(EDIPartner_LT."Create OUT INVRPT Adjustment");
    end;

    [Obsolete('Use CreateINVRPTFromEDIExportEx instead.', '27.3')]
    procedure CreateINVRPTFromEDIExport(var EDIExportHeader_PT: Record "BET FN EDI Export Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIExportLine_LT: Record "BET FN EDI Export Line";
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
        NextLineNo_L: Integer;
        NextPosNo_L: Integer;
    begin
        EDIExportLine_LT.Reset();
        EDIExportLine_LT.SetRange("Document No.", EDIExportHeader_PT."No.");
        if EDIExportLine_LT.FindSet() then begin
            CreateOutInvrptHeader(OUTINVRPTHeader_LT, EDIExportHeader_PT, EDIExportHandler_PT);
            Clear(NextLineNo_L);
            Clear(NextPosNo_L);
            repeat
                NextLineNo_L := NextLineNo_L + 10000;
                NextPosNo_L := NextPosNo_L + 1;
                CreateOutInvrptLineFromEdiExportLine(OUTINVRPTHeader_LT, EDIExportHeader_PT, EDIExportLine_LT, NextLineNo_L);
            until EDIExportLine_LT.Next() = 0;
        end;
    end;

    procedure CreateINVRPTFromEDIExportEx(var BETFNEDIExportHeader: Record "BET FN EDI Export Header"; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; var TempBETFNEDIExportLine: Record "BET FN EDI Export Line" temporary)
    var
        BETFNEDIExportLine: Record "BET FN EDI Export Line";
        BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header";
        NextLineNo: Integer;
        NextPosNo: Integer;
    begin
        if BETFNEDIExportHeader."OUT INVRPT without Entries" then begin
            TempBETFNEDIExportLine.Reset();
            TempBETFNEDIExportLine.SetRange("Document No.", BETFNEDIExportHeader."No.");

            if TempBETFNEDIExportLine.Find('-') then begin
                this.CreateOutInvrptHeader(BETFNOUTINVRPTHeader, BETFNEDIExportHeader, BETFNEDIExportHandler);

                Clear(NextLineNo);
                Clear(NextPosNo);

                repeat
                    NextLineNo += 10000;
                    NextPosNo += 1;

                    this.CreateOutInvrptLineFromEdiExportLine(BETFNOUTINVRPTHeader, BETFNEDIExportHeader, TempBETFNEDIExportLine, NextLineNo);
                until TempBETFNEDIExportLine.Next() = 0;
            end;
        end else begin
            BETFNEDIExportLine.Reset();
            BETFNEDIExportLine.SetRange("Document No.", BETFNEDIExportHeader."No.");

            if BETFNEDIExportLine.FindSet(false) then begin
                this.CreateOutInvrptHeader(BETFNOUTINVRPTHeader, BETFNEDIExportHeader, BETFNEDIExportHandler);

                Clear(NextLineNo);
                Clear(NextPosNo);

                repeat
                    NextLineNo += 10000;
                    NextPosNo += 1;

                    this.CreateOutInvrptLineFromEdiExportLine(BETFNOUTINVRPTHeader, BETFNEDIExportHeader, BETFNEDIExportLine, NextLineNo);
                until BETFNEDIExportLine.Next() = 0;
            end;
        end;
    end;

    procedure CreateOutInvrptHeader(var OUTINVRPTHeader_PT: Record "BET FN OUT INVRPT Header"; var EDIExportHeader_PT: Record "BET FN EDI Export Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
    begin
        EDISetup_LT.Get();

        OUTINVRPTHeader_PT.Init();
        OUTINVRPTHeader_PT."No." := '';
        OUTINVRPTHeader_PT.Insert(true);
        OUTINVRPTHeader_PT."Creation Date" := WorkDate();
        OUTINVRPTHeader_PT."Creation Time" := Time();

        OUTINVRPTHeader_PT."Record Key" := 'BTEEDI';
        OUTINVRPTHeader_PT."Message Name" := EDISetup_LT."INVRPT Message name";
        OUTINVRPTHeader_PT."Message Version" := 'D';
        OUTINVRPTHeader_PT."Message Release" := '96A';
        OUTINVRPTHeader_PT."ID Receiver" := EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIExportHeader_PT."EDI Partner Code", ErrorText_L);
        if OUTINVRPTHeader_PT."ID Receiver" = '' then
            OUTINVRPTHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIExportHeader_PT."Vendor No.", '', ErrorText_L);
        OUTINVRPTHeader_PT."ID Sender" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        OUTINVRPTHeader_PT."Record Key 2" := 'KOPINR';
        OUTINVRPTHeader_PT."Inventory Report No." := EDIExportHeader_PT."OUT INVRPT Document No.";
        OUTINVRPTHeader_PT."Document Date" := EDIMgt_LC.ConvertInternalDate(WorkDate());

        OUTINVRPTHeader_PT."GLN Supplier" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIExportHeader_PT."Vendor No.", '', ErrorText_L);
        OUTINVRPTHeader_PT."Purchasing Department" := '';

        OUTINVRPTHeader_PT."Report Document Type" := EDIExportHeader_PT."OUT INVRPT Document Type";

        case EDIExportHeader_PT."OUT INVRPT Type" of
            EDIExportHeader_PT."OUT INVRPT Type"::Inventory:
                begin
                    OUTINVRPTHeader_PT."GLN Seller" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Inventory Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."GLN Reporter" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Inventory Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."GLN Location" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Inventory Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."Inventory Report Date" := EDIMgt_LC.ConvertInternalDate(EDIExportHeader_PT."Posting Date From");
                end;
            EDIExportHeader_PT."OUT INVRPT Type"::Transfer:
                begin
                    OUTINVRPTHeader_PT."GLN Seller" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Transfer from Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."GLN Reporter" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Transfer from Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."GLN Sender Location" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Transfer from Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."GLN Receiver Location" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Transfer To Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."Transfer Date" := EDIMgt_LC.ConvertInternalDate(EDIExportHeader_PT."Posting Date From");
                end;
            EDIExportHeader_PT."OUT INVRPT Type"::Adjustment:
                begin
                    OUTINVRPTHeader_PT."GLN Seller" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Inventory Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."GLN Reporter" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Inventory Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."GLN Location" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Inventory Location Code", '', ErrorText_L);
                    OUTINVRPTHeader_PT."Inventory Report Date" := EDIMgt_LC.ConvertInternalDate(EDIExportHeader_PT."Posting Date From");
                end;
        end;

        // Referenzen merken!!
        OUTINVRPTHeader_PT."Source Type" := EDIExportHandler_PT."Source Type";
        OUTINVRPTHeader_PT."Source Subtype" := EDIExportHandler_PT."Source Subtype";
        OUTINVRPTHeader_PT."Source No." := EDIExportHandler_PT."Source No.";
        OUTINVRPTHeader_PT."Export Entry No." := EDIExportHandler_PT."Entry No.";

        if OUTINVRPTHeader_PT."Inventory Report No." = '' then
            OUTINVRPTHeader_PT."Inventory Report No." := OUTINVRPTHeader_PT."No.";

        OUTINVRPTHeader_PT."OUT INVRPT without Entries" := EDIExportHeader_PT."OUT INVRPT without Entries";

        OnBeforeModifyOUTINVRPTHeader(EDIExportHandler_PT, EDIExportHeader_PT, OUTINVRPTHeader_PT);

        OUTINVRPTHeader_PT.Modify();
    end;

    procedure CreateOutInvrptLineFromEdiExportLine(var OUTINVRPTHeader_PT: Record "BET FN OUT INVRPT Header"; var EDIExportHeader_PT: Record "BET FN EDI Export Header"; EDIExportLine_PT: Record "BET FN EDI Export Line"; var NextLineNo_P: Integer)
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        OUTINVRPTLine_LT: Record "BET FN OUT INVRPT Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // Neue Funktion zu Erstellung von OUT SLSRPT

        OUTINVRPTLine_LT.Init();
        OUTINVRPTLine_LT."Document No." := OUTINVRPTHeader_PT."No.";
        OUTINVRPTLine_LT."Line No." := NextLineNo_P;
        NextLineNo_P := NextLineNo_P + 10000;
        OUTINVRPTLine_LT."Record Key" := 'POSINR';
        OUTINVRPTLine_LT.EAN := CopyStr(EDIExportLine_PT.GTIN, 1, MaxStrLen(OUTINVRPTLine_LT.EAN));

        case EDIExportHeader_PT."OUT INVRPT Type" of
            EDIExportHeader_PT."OUT INVRPT Type"::Transfer:
                OUTINVRPTLine_LT."Inventory Movement Quantity" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(EDIExportLine_PT.Quantity), 1, MaxStrLen(OUTINVRPTLine_LT."Inventory Movement Quantity"));
            EDIExportHeader_PT."OUT INVRPT Type"::Inventory:
                OUTINVRPTLine_LT."Current Inventory" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(EDIExportLine_PT.Quantity), 1, MaxStrLen(OUTINVRPTLine_LT."Current Inventory"));
            EDIExportHeader_PT."OUT INVRPT Type"::Adjustment:
                OUTINVRPTLine_LT."Inventory Correction Quantity" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(EDIExportLine_PT.Quantity), 1, MaxStrLen(OUTINVRPTLine_LT."Inventory Correction Quantity"));
        end;

        OUTINVRPTLine_LT."EDI Export Entry No." := EDIExportLine_PT."Source Entry No.";

        if OUTINVRPTLine_LT."EDI Export Entry No." <> 0 then
            if EDIExportEntry_LT.Get(OUTINVRPTLine_LT."EDI Export Entry No.") then begin
                EDIExportEntry_LT."OUT Document Created" := true;
                EDIExportEntry_LT."OUT Document No." := OUTINVRPTHeader_PT."No.";
                EDIExportEntry_LT."Document No." := OUTINVRPTHeader_PT."No.";
                EDIExportEntry_LT."OUT Document Creation Date" := WorkDate();
                EDIExportEntry_LT.Modify();
            end;

        OnBeforeInsertOUTINVRPTLine(EDIExportHeader_PT, EDIExportLine_PT, OUTINVRPTHeader_PT, OUTINVRPTLine_LT);

        OUTINVRPTLine_LT.Insert();
    end;

    [Obsolete('Replaced by CheckEDIInformationEx, use this method instead.', '27.3')]
    procedure CheckEDIInformation(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; EDIExportHeader_PT: Record "BET FN EDI Export Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDISLSRPTExportLine_LT: Record "BET FN EDI Export Line";
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DocumentIsEmptyErr: Label 'Document %1, Line %2, Field %3 is empty.', Comment = '%1 %2 %3';
        NoExportExistingExportLinesErr: Label 'No Export existing export lines.';
        ErrorText_L: Text;
    begin
        // Prüft den Export Entry auf Fehler
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        EDISLSRPTExportLine_LT.Reset();
        EDISLSRPTExportLine_LT.SetCurrentKey("Document No.", GTIN, Quantity);
        EDISLSRPTExportLine_LT.SetRange("Document No.", EDIExportHeader_PT."No.");

        if not EDISLSRPTExportLine_LT.IsEmpty() then begin
            case EDIExportHeader_PT."OUT INVRPT Type" of
                EDIExportHeader_PT."OUT INVRPT Type"::Transfer:
                    begin
                        // GLN Umlagerung von überprüfen !!
                        EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Transfer from Location Code", '', ErrorText_L);
                        if ErrorText_L <> '' then begin
                            EDIExportHandler_PT."Has Error" := true;
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVRPTHeader_LT.FieldCaption("GLN Sender Location"));
                        end;

                        // GLN Umlagerung nach überprüfen !!
                        EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Transfer To Location Code", '', ErrorText_L);
                        if ErrorText_L <> '' then begin
                            EDIExportHandler_PT."Has Error" := true;
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVRPTHeader_LT.FieldCaption("GLN Receiver Location"));
                        end;
                    end;
                EDIExportHeader_PT."OUT INVRPT Type"::Inventory:
                    begin
                        // GLN Lagerort überprüfen !!
                        EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Inventory Location Code", '', ErrorText_L);
                        if ErrorText_L <> '' then begin
                            EDIExportHandler_PT."Has Error" := true;
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVRPTHeader_LT.FieldCaption("GLN Location"));
                        end;
                    end;
                EDIExportHeader_PT."OUT INVRPT Type"::Adjustment:
                    begin
                        // GLN Lagerort überprüfen !!
                        EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, EDIExportHeader_PT."Location Code", '', ErrorText_L);
                        if ErrorText_L <> '' then begin
                            EDIExportHandler_PT."Has Error" := true;
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVRPTHeader_LT.FieldCaption("GLN Location"));
                        end;
                    end;
            end;

            /*statt:
            if EDIExportHeader_PT."OUT INVRPT Type" = EDIExportHeader_PT."OUT INVRPT Type"::Transfer then begin
              // GLN Umlagerung von überprüfen !!
              EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location,EDIExportHeader_PT."Transfer from Location Code",'',Parameter_L,ErrorText_L);
              if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"EDI Export Handler",'',EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code",ErrorText_L,OUTINVRPTHeader_LT.FieldCaption("GLN Sender Location"));
              end;

              // GLN Umlagerung nach überprüfen !!
              EDIMgt_LC.GetGLN(2,EDIExportHeader_PT."Transfer To Location Code",'',Parameter_L,ErrorText_L);
              if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"EDI Export Handler",'',EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code",ErrorText_L,OUTINVRPTHeader_LT.FieldCaption("GLN Receiver Location"));
              end;

            end else if EDIExportHeader_PT."OUT INVRPT Type" = EDIExportHeader_PT."OUT INVRPT Type"::Inventory then begin
              // GLN Lagerort überprüfen !!
              EDIMgt_LC.GetGLN(2,EDIExportHeader_PT."Inventory Location Code",'',Parameter_L,ErrorText_L);
              if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"EDI Export Handler",'',EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code",ErrorText_L,OUTINVRPTHeader_LT.FieldCaption("GLN Location"));
              end;
            end;
            */

            // GLN Empfänger überprüfen !!
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIExportHeader_PT."Vendor No.", '', ErrorText_L);
            if EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIExportHeader_PT."EDI Partner Code", ErrorText_L) = '' then
                EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIExportHeader_PT."Vendor No.", '', ErrorText_L);

            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVRPTHeader_LT.FieldCaption("ID Receiver"));
            end;

            // GLN Absender überprüfen !!
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVRPTHeader_LT.FieldCaption("ID Sender"));
            end;

            EDISLSRPTExportLine_LT.FilterGroup(-1);
            EDISLSRPTExportLine_LT.SetRange(GTIN, '');
            EDISLSRPTExportLine_LT.SetRange(Quantity, 0);
            EDISLSRPTExportLine_LT.FilterGroup(0);

            if EDISLSRPTExportLine_LT.FindSet(false) then
                repeat
                    // EAN Prüfen, ob gefüllt !!
                    if EDISLSRPTExportLine_LT.GTIN = '' then begin
                        EDIExportHandler_PT."Has Error" := true;
                        ErrorText_L := StrSubstNo(DocumentIsEmptyErr, EDISLSRPTExportLine_LT."Document No.", EDISLSRPTExportLine_LT."Line No.", EDISLSRPTExportLine_LT.FieldCaption(GTIN));
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, EDISLSRPTExportLine_LT.FieldCaption(GTIN));
                    end;

                // VK-Menge prüfen !!
                // #29142 Commented out to include lines with recorded quantity = 0 
                // if EDISLSRPTExportLine_LT.Quantity = 0 then begin
                //     EDIExportHandler_PT."Has Error" := true;
                //     ErrorText_L := StrSubstNo(DocumentIsEmptyErr, EDISLSRPTExportLine_LT."Document No.", EDISLSRPTExportLine_LT."Line No.", EDISLSRPTExportLine_LT.FieldCaption(Quantity));
                //     EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                //                                         EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, EDISLSRPTExportLine_LT.FieldCaption(Quantity));
                // end;
                until EDISLSRPTExportLine_LT.Next() = 0;
        end else begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", NoExportExistingExportLinesErr, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");

    end;

    procedure CheckEDIInformationEx(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; BETFNEDIExportHeader: Record "BET FN EDI Export Header"; var TempBETFNEDIExportLine: Record "BET FN EDI Export Line" temporary): Boolean
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNEDIExportLine: Record "BET FN EDI Export Line";
        BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        DocumentIsEmptyErr: Label 'Document %1, Line %2, Field %3 is empty.', Comment = '%1 document no., %2 line no., %3 field caption';
        NoExportExistingExportLinesErr: Label 'No Export existing export lines.';
        ErrorText_L: Text;
    begin
        // Prüft den Export Entry auf Fehler
        TempBETFNEDIExportLine.Reset();
        TempBETFNEDIExportLine.DeleteAll();

        BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
        BETFNEDIErrorCodesSetup.Get();

        Clear(BETFNEDIMgt);
        BETFNEDIMgt.SetSkipError(true);
        BETFNEDIExportHandler."Has Error" := false;

        BETFNEDIExportLine.Reset();
        BETFNEDIExportLine.SetCurrentKey("Document No.", GTIN, Quantity);
        BETFNEDIExportLine.SetRange("Document No.", BETFNEDIExportHeader."No.");

        // with OUT INVRPT without entries, there are no EDI export lines
        if not BETFNEDIExportLine.IsEmpty() or BETFNEDIExportHeader."OUT INVRPT without Entries" then begin
            case BETFNEDIExportHeader."OUT INVRPT Type" of
                BETFNEDIExportHeader."OUT INVRPT Type"::Transfer:
                    begin
                        // GLN Umlagerung von überprüfen !!
                        BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, BETFNEDIExportHeader."Transfer from Location Code", '', ErrorText_L);
                        if ErrorText_L <> '' then begin
                            BETFNEDIExportHandler."Has Error" := true;
                            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.",
                                                                BETFNEDIErrorCodesSetup."Default Error Code", ErrorText_L, BETFNOUTINVRPTHeader.FieldCaption("GLN Sender Location"));
                        end;

                        // GLN Umlagerung nach überprüfen !!
                        BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, BETFNEDIExportHeader."Transfer To Location Code", '', ErrorText_L);
                        if ErrorText_L <> '' then begin
                            BETFNEDIExportHandler."Has Error" := true;
                            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", ErrorText_L, BETFNOUTINVRPTHeader.FieldCaption("GLN Receiver Location"));
                        end;
                    end;

                BETFNEDIExportHeader."OUT INVRPT Type"::Inventory:
                    begin
                        // GLN Lagerort überprüfen !!
                        BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, BETFNEDIExportHeader."Inventory Location Code", '', ErrorText_L);
                        if ErrorText_L <> '' then begin
                            BETFNEDIExportHandler."Has Error" := true;
                            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", ErrorText_L, BETFNOUTINVRPTHeader.FieldCaption("GLN Location"));
                        end;
                    end;

                BETFNEDIExportHeader."OUT INVRPT Type"::Adjustment:
                    begin
                        // GLN Lagerort überprüfen !!
                        BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, BETFNEDIExportHeader."Location Code", '', ErrorText_L);
                        if ErrorText_L <> '' then begin
                            BETFNEDIExportHandler."Has Error" := true;
                            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", ErrorText_L, BETFNOUTINVRPTHeader.FieldCaption("GLN Location"));
                        end;
                    end;
            end;

            // GLN Empfänger überprüfen !!
            BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, BETFNEDIExportHeader."Vendor No.", '', ErrorText_L);

            if BETFNEDIMgt.GetReceiverFromEdiPartnerCode(BETFNEDIExportHeader."EDI Partner Code", ErrorText_L) = '' then
                BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, BETFNEDIExportHeader."Vendor No.", '', ErrorText_L);

            if ErrorText_L <> '' then begin
                BETFNEDIExportHandler."Has Error" := true;
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", ErrorText_L, BETFNOUTINVRPTHeader.FieldCaption("ID Receiver"));
            end;

            // GLN Absender überprüfen !!
            BETFNEDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

            if ErrorText_L <> '' then begin
                BETFNEDIExportHandler."Has Error" := true;
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", ErrorText_L, BETFNOUTINVRPTHeader.FieldCaption("ID Sender"));
            end;

            if BETFNEDIExportHeader."OUT INVRPT without Entries" then
                this.CreateTemporaryEDIExportLinesOUTINVRPT(BETFNEDIExportHandler, BETFNEDIExportHeader, BETFNEDIErrorCodesSetup, TempBETFNEDIExportLine)
            else begin
                BETFNEDIExportLine.SetRange(GTIN, '');  // GTIN Prüfen, ob gefüllt !!

                if BETFNEDIExportLine.FindSet(false) then
                    repeat
                        BETFNEDIExportHandler."Has Error" := true;
                        ErrorText_L := StrSubstNo(DocumentIsEmptyErr, BETFNEDIExportLine."Document No.", BETFNEDIExportLine."Line No.", BETFNEDIExportLine.FieldCaption(GTIN));
                        BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", ErrorText_L, BETFNEDIExportLine.FieldCaption(GTIN));
                    until BETFNEDIExportLine.Next() = 0;
            end;
        end else begin
            BETFNEDIExportHandler."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", NoExportExistingExportLinesErr, '');
        end;

        BETFNEDIExportHandler.Modify();
        exit(not BETFNEDIExportHandler."Has Error");
    end;

    local procedure CreateTemporaryEDIExportLinesOUTINVRPT(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; BETFNEDIExportHeader: Record "BET FN EDI Export Header"; BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; var TempBETFNEDIExportLine: Record "BET FN EDI Export Line" temporary)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOUTINVRPTCalcDirect: Query "BET FN OUT INVRPT Calc. Direct";
        NextLineNo: Integer;
        InventoriesFound: Boolean;
        IsHandled: Boolean;
        ErrorText: Text;
        ProgressDialog: Dialog;
        Progress: Integer;
        GTINMissingForItemVariantErr: Label 'There is no valid GTIN for item no. %1, colour code %2, size run %3 and size %4. The INVRPT cannot be created.', Comment = '%1 item no., %2 colour code, %3 size run, %4 size';
        NoInventoriesFoundForCombinationErr: Label 'There are no inventories for the combination of vendor, location and posting date.';
        ProgressLbl: Label 'Calculating inventories for vendor %1 and location %2', Comment = '%1 vendor no., %2 location code';
        ProgressTxt: Label ' ... #1#####', Comment = '#1 progress';
    begin
        BETFNEDIExportHeader.TestField("OUT INVRPT without Entries");
        BETFNEDIExportHeader.TestField("OUT INVRPT Type", BETFNEDIExportHeader."OUT INVRPT Type"::Inventory);
        BETFNEDIExportHeader.TestField("Vendor No.");
        BETFNEDIExportHeader.TestField("Posting Date To");
        BETFNEDIExportHeader.TestField("Inventory Location Code");

        IsHandled := false;

        this.OnBeforeCreateTemporaryEDIExportLinesOUTINVRPT(BETFNEDIExportHandler, BETFNEDIExportHeader, BETFNEDIErrorCodesSetup, TempBETFNEDIExportLine, IsHandled);

        if IsHandled then
            exit;

        Clear(BETFNOUTINVRPTCalcDirect);
        BETFNOUTINVRPTCalcDirect.SetRange(VendorNo, BETFNEDIExportHeader."Vendor No.");
        BETFNOUTINVRPTCalcDirect.SetFilter(PostingDate, '..%1', BETFNEDIExportHeader."Posting Date To");
        BETFNOUTINVRPTCalcDirect.SetRange(LocationCode, BETFNEDIExportHeader."Inventory Location Code");
        BETFNOUTINVRPTCalcDirect.SetFilter(Quantity, '<>%1', 0);
        BETFNOUTINVRPTCalcDirect.Open();

        NextLineNo := 10000;
        InventoriesFound := false;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if GuiAllowed() then begin
            Progress := 0;
            ProgressDialog.Open(StrSubstNo(ProgressLbl, BETFNEDIExportHeader."Vendor No.", BETFNEDIExportHeader."Inventory Location Code") + ProgressTxt, Progress);
        end;

        while BETFNOUTINVRPTCalcDirect.Read() do begin
            if GuiAllowed() then begin
                Progress += 1;

                ProgressDialog.Update(1, Progress);
            end;

            InventoriesFound := true;
            Clear(TempBETFNEDIExportLine);

            TempBETFNEDIExportLine."Document No." := BETFNEDIExportHeader."No.";
            TempBETFNEDIExportLine."Line No." := NextLineNo;

            NextLineNo += 10000;

            TempBETFNEDIExportLine."Posting Date" := BETFNEDIExportHeader."Posting Date To";
            TempBETFNEDIExportLine."Item No." := BETFNOUTINVRPTCalcDirect.ItemNo;
            TempBETFNEDIExportLine."Variant Code" := BETFNOUTINVRPTCalcDirect.VariantCode;
            TempBETFNEDIExportLine."Vendor Item No. 50" := BETFNOUTINVRPTCalcDirect.Vendor_Item_No_;
            TempBETFNEDIExportLine."Size Run" := BETFNOUTINVRPTCalcDirect.BET_FN_Size_Run;
            TempBETFNEDIExportLine.Size := BETFNOUTINVRPTCalcDirect.BETFNSize;
            TempBETFNEDIExportLine.Colour := BETFNOUTINVRPTCalcDirect.BETFNColour;
            TempBETFNEDIExportLine."EDI Partner Code" := BETFNEDIExportHeader."EDI Partner Code";
            TempBETFNEDIExportLine.GTIN := this.FindGTIN(BETFNOUTINVRPTCalcDirect.ItemNo, BETFNOUTINVRPTCalcDirect.VariantCode, BETFNFashionSetup);
            TempBETFNEDIExportLine.Quantity := BETFNOUTINVRPTCalcDirect.Quantity;
            TempBETFNEDIExportLine."Source Type" := 0;
            TempBETFNEDIExportLine."Source Entry No." := 0;

            if TempBETFNEDIExportLine.GTIN = '' then begin
                BETFNEDIExportHandler."Has Error" := true;
                ErrorText := StrSubstNo(GTINMissingForItemVariantErr, TempBETFNEDIExportLine."Item No.", TempBETFNEDIExportLine.Colour, TempBETFNEDIExportLine."Size Run", TempBETFNEDIExportLine.Size);
                BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", ErrorText, TempBETFNEDIExportLine.FieldCaption(GTIN));
            end else
                TempBETFNEDIExportLine.Insert();
        end;

        if GuiAllowed() then
            ProgressDialog.Close();

        if not InventoriesFound then begin
            BETFNEDIExportHandler."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", NoInventoriesFoundForCombinationErr, '');
        end;
    end;

    procedure FindGTIN(ItemNo: Code[20]; VariantCode: Code[10]; BETFNFashionSetup: Record "BET FN Fashion Setup"): Code[50]
    var
        ItemReference: Record "Item Reference";
        IsHandled: Boolean;
        Result: Code[50];
    begin
        IsHandled := false;
        Result := '';

        this.OnBeforeFindGTIN(ItemNo, VariantCode, BETFNFashionSetup, IsHandled, Result);

        if IsHandled then
            exit(Result);

        Clear(ItemReference);

        ItemReference.Reset();
        ItemReference.SetCurrentKey("Item No.", "Variant Code");
        ItemReference.SetRange("Item No.", ItemNo);
        ItemReference.SetRange("Variant Code", VariantCode);
        ItemReference.BETFNSetGTINReferenceTypeFilter();

        if not BETFNFashionSetup."Test Database" then
            ItemReference.SetFilter("Reference No.", '<>2*');    // do not use internal EANs

        if ItemReference.FindFirst() then;

        exit(ItemReference."Reference No.");
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure CreateEDIExportEntriesForFullExport(BETFNEDIPartner: Record "BET FN EDI Partner"; VendorNo: Code[20])
    var
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        BETFNOUTINVRPTCalcInv: Query "BET FN OUT INVRPT Calc. Inv.";
        IsHandled: Boolean;
        EntryNo: Integer;
        GTIN: Code[50];
    begin
        IsHandled := false;
        this.OnBeforeCreateEDIExportEntriesForFullExportsBETFNEDIPartner(BETFNEDIPartner, VendorNo, IsHandled);

        if IsHandled then
            exit;

        BETFNEDIPartner.TestField(Code);

        if VendorNo = '' then
            exit;

        if not BETFNEDIPartner."Create OUT INVRPT Inventory" or not BETFNEDIPartner."OUT INVRPT Full Export" then
            exit;

        Clear(BETFNOUTINVRPTCalcInv);
        BETFNOUTINVRPTCalcInv.SetRange(VendorNo, VendorNo);
        BETFNOUTINVRPTCalcInv.SetFilter(PostingDate, '..%1', WorkDate());
        BETFNOUTINVRPTCalcInv.SetFilter(ItemLedgerEntryQuantity, '<>%1', 0);
        BETFNOUTINVRPTCalcInv.Open();

        while BETFNOUTINVRPTCalcInv.Read() do begin
            Location.Get(BETFNOUTINVRPTCalcInv.LocationCode);   // must exist

            if this.CheckCreateEDIExportEntryForEDIPartnerAndLocation(BETFNEDIPartner, Location) then begin
                ItemVariant.Get(BETFNOUTINVRPTCalcInv.ItemNo, BETFNOUTINVRPTCalcInv.VariantCode);   // must exist

                BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

                GTIN := this.FindGTIN(BETFNOUTINVRPTCalcInv.ItemNo, BETFNOUTINVRPTCalcInv.VariantCode, BETFNFashionSetup);

                Clear(BETFNEDIExportEntry);
                BETFNEDIExportEntry.Reset();
                BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT");
                BETFNEDIExportEntry.SetRange("OUT INVRPT Type", BETFNEDIExportEntry."OUT INVRPT Type"::Inventory);
                BETFNEDIExportEntry.SetRange("OUT INVRPT Document Type", BETFNEDIPartner."OUT INVRPT Phy. Inv. Doc Type");
                BETFNEDIExportEntry.SetRange("EDI Partner Code", BETFNEDIPartner.Code);
                BETFNEDIExportEntry.SetRange(GTIN, GTIN);
                BETFNEDIExportEntry.SetRange("Posting Date", WorkDate());
                BETFNEDIExportEntry.SetRange("Location Code", BETFNOUTINVRPTCalcInv.LocationCode);

                if BETFNEDIExportEntry.IsEmpty() then begin
                    EntryNo := SequenceNoMgt.GetNextSeqNo(Database::"BET FN EDI Export Entry");
                    BETFNEDIExportEntry."Entry No." := EntryNo;
                    BETFNEDIExportEntry."EDI Export Entry Type" := BETFNEDIExportEntry."EDI Export Entry Type"::"OUT INVRPT";
                    BETFNEDIExportEntry."OUT INVRPT Type" := BETFNEDIExportEntry."OUT INVRPT Type"::Inventory;
                    BETFNEDIExportEntry."OUT INVRPT Document Type" := BETFNEDIPartner."OUT INVRPT Phy. Inv. Doc Type";
                    BETFNEDIExportEntry."Item Category Code" := BETFNOUTINVRPTCalcInv.ItemCategoryCode;
                    BETFNEDIExportEntry.Division := BETFNOUTINVRPTCalcInv.DivisionCode;
                    BETFNEDIExportEntry.GTIN := GTIN;
                    BETFNEDIExportEntry."EDI Partner Code" := BETFNEDIPartner.Code;
                    BETFNEDIExportEntry."Item No." := BETFNOUTINVRPTCalcInv.ItemNo;
                    BETFNEDIExportEntry."Location Code" := BETFNOUTINVRPTCalcInv.LocationCode;
                    BETFNEDIExportEntry."Main Waregroup" := BETFNOUTINVRPTCalcInv.MainWaregroupCode;
                    BETFNEDIExportEntry."Phys. Inventory" := true;
                    BETFNEDIExportEntry."Posting Date" := WorkDate();
                    BETFNEDIExportEntry.Brand := BETFNOUTINVRPTCalcInv.BrandCode;
                    BETFNEDIExportEntry.Colour := ItemVariant."BET FN Colour";
                    BETFNEDIExportEntry.Quantity := BETFNOUTINVRPTCalcInv.ItemLedgerEntryQuantity;
                    BETFNEDIExportEntry."Retail Consigment Type" := BETFNOUTINVRPTCalcInv.RetailConsignmentType;
                    BETFNEDIExportEntry.Size := ItemVariant."BET FN Size";
                    BETFNEDIExportEntry."Size Run" := ItemVariant."BET FN Size Run";
                    BETFNEDIExportEntry."Variant Code" := BETFNOUTINVRPTCalcInv.VariantCode;
                    BETFNEDIExportEntry."Vendor Item No. 50" := BETFNOUTINVRPTCalcInv.VendorItemNo;
                    BETFNEDIExportEntry."Vendor No." := VendorNo;

                    OnBeforeInsertEDIExportEntry(BETFNEDIExportEntry);

                    BETFNEDIExportEntry.Insert();
                end;
            end;
        end;
    end;

    internal procedure CheckCreateEDIExportEntryForEDIPartnerAndLocation(BETFNEDIPartner: Record "BET FN EDI Partner"; Location: Record Location): Boolean
    var
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        Result := false;
        OnBeforeCheckCreateEDIExportEntryForEDIPartnerAndLocation(BETFNEDIPartner, Location, Result, IsHandled);

        if not IsHandled then
            Result := BETFNEDIPartner."Create OUT INVRPT from Transit" or (not BETFNEDIPartner."Create OUT INVRPT from Transit" and not Location."Use As In-Transit");

        exit(Result);
    end;

    [Obsolete('#38242 Pending removal - Replaced; use ResetForNewExport in "BET FN OUT INVRPT EDI Msg." instead (will be removed on version 29.0)', '26.0')]
    procedure ReExportToFile(var BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header")
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        BETFNOUTINVRPTHeader."File created" := false;
        BETFNOUTINVRPTHeader."File Creation Date" := 0D;
        BETFNOUTINVRPTHeader."File Creation Time" := 0T;
        BETFNOUTINVRPTHeader."File Name" := '';
        BETFNOUTINVRPTHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTINVRPTHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportGlobalTempRecToFile(SummarizedExport: Boolean; var TempOUTINVRPTHeader: Record "BET FN OUT INVRPT Header" temporary; HideDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateEDIExportEntriesForFullExportsBETFNEDIPartner(BETFNEDIPartner: Record "BET FN EDI Partner"; VendorNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckCreateEDIExportEntryForEDIPartnerAndLocation(BETFNEDIPartner: Record "BET FN EDI Partner"; Location: Record Location; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertEDIExportEntry(var BETFNEDIExportEntry: Record "BET FN EDI Export Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyOUTINVRPTHeader(BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; BETFNEDIExportHeader: Record "BET FN EDI Export Header"; var BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertOUTINVRPTLine(BETFNEDIExportHeader: Record "BET FN EDI Export Header"; BETFNEDIExportLine: Record "BET FN EDI Export Line"; BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header"; var BETFNOUTINVRPTLine: Record "BET FN OUT INVRPT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateTemporaryEDIExportLinesOUTINVRPT(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; BETFNEDIExportHeader: Record "BET FN EDI Export Header"; BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; var TempBETFNEDIExportLine: Record "BET FN EDI Export Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindGTIN(ItemNo: Code[20]; VariantCode: Code[10]; BETFNFashionSetup: Record "BET FN Fashion Setup"; var IsHandled: Boolean; var Result: Code[50])
    begin
    end;
}