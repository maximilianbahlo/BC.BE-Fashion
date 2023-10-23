/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079466 "BET FN IN ORDRSP Mgt"
{
    // BEDAV BL 20.07.2016 : EDIPartner.GET in Checkfunktionen in if umgelagert -> Fehler nur in Fehlerprotokoll nicht als Fehlermeldung bei Prüfung
    // BEDAV YB 30.11.2016 : Benutzung von Dialog Mgt. statt Dialog ("if GUIALLOWED then" gelöscht)  (Ticket 758)
    // beterna BL 10.05.2017 : Fkt. UpdateEAN,SetIgnoreLine (#820)
    // beterna BL 30.07.2018 : Ignore Line aus abbprüfen
    // beterna CLI22.10.2018 - #943 Fkt. CompressInORDRSPLine


    trigger OnRun()
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        BETFNEDISetup: Record "BET FN EDI Setup";
        RecordVariant: Variant;
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
    begin
        //BatchProcessInORDRSP(INORDRSPHeader_LT, true);
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("ORDRSP Message name");
        RecordVariant := INORDRSPHeader_LT;
        BETFNINEDIMessageMgt.Process(BETFNEDISetup."ORDRSP Message name", RecordVariant, true, true, HideDialog_G);
    end;

    var
        EDIPartner_GT: Record "BET FN EDI Partner";
        HideDialog_G: Boolean;

    [Obsolete('#27999 Pending removal - Replaced by procedure ImportFromFile2', '23.0')]
    procedure ImportFromFile(FileName_P: Text[250])
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        INORDRSPHeaderBuffer_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLineSearch_LT: Record "BET FN IN ORDRSP Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempINORDRSPHeaderTemp_LTT: Record "BET FN IN ORDRSP Header" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        Line_L: Text[1024];
        RecordKey_L: Text[6];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        PreviousRecordKey_L: Text[6];
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        ImportFromFileTxt: Label 'Import from file';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTERSP';
        ConstKeyLine_L := 'ORDRSP';

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileTxt);
            end;
            // ... Fashion BEDAV YB 30.11.16

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L = ConstKeyLine_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN ORDRSP".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDRSP Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INORDRSPHeaderBuffer_LT.Init();
                            INORDRSPHeaderBuffer_LT."Import Date" := Today();
                            INORDRSPHeaderBuffer_LT."Import Time" := Time();
                            INORDRSPHeaderBuffer_LT."File Name" := FileName_P;
                            INORDRSPHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INORDRSPHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INORDRSPHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                        end;
                    ConstKeyLine_L:
                        begin
                            INORDRSPLine_LT.Init();
                            INORDRSPLine_LT."Record Key" := RecordKey_L;
                            INORDRSPLine_LT."Order Response No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Message Function Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Order Response Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Vendor Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Mobi Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Customer Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Shipment Date from" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Shipment Date to" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Consignee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Invoicing Party" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Currency Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Sales Campaign Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Price Catalog Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Flag Main-/Sub Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Activity Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT.Size := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Unit of Measure" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Quantity Difference" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Qty. Difference Reason Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Changing Reason Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Net Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Suggested Retail Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Cancelling Reason Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Branch" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Miscellaneous Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Price Base" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            TempINORDRSPHeaderTemp_LTT.Reset();
                            TempINORDRSPHeaderTemp_LTT.SetCurrentKey("GLN Vendor (internal)", "Order Response No. (internal)", "Vendor Order No. (internal)");
                            TempINORDRSPHeaderTemp_LTT.SetRange("GLN Vendor (internal)", INORDRSPLine_LT."GLN Vendor");
                            TempINORDRSPHeaderTemp_LTT.SetRange("Vendor Order No. (internal)", INORDRSPLine_LT."Vendor Order No.");
                            TempINORDRSPHeaderTemp_LTT.SetRange("Customer Order No. (internal)", INORDRSPLine_LT."Customer Order No.");
                            if not TempINORDRSPHeaderTemp_LTT.FindFirst() then begin
                                INORDRSPHeader_LT.Init();
                                INORDRSPHeader_LT.TransferFields(INORDRSPHeaderBuffer_LT);
                                TempINORDRSPHeaderTemp_LTT."No." := '';
                                INORDRSPHeader_LT."GLN Vendor (internal)" := INORDRSPLine_LT."GLN Vendor";
                                INORDRSPHeader_LT."Order Response No. (internal)" := INORDRSPLine_LT."Order Response No.";
                                INORDRSPHeader_LT."Vendor Order No. (internal)" := INORDRSPLine_LT."Vendor Order No.";
                                INORDRSPHeader_LT."Customer Order No. (internal)" := INORDRSPLine_LT."Customer Order No.";
                                INORDRSPHeader_LT.Insert(true);

                                TempINORDRSPHeaderTemp_LTT.Init();
                                TempINORDRSPHeaderTemp_LTT.TransferFields(INORDRSPHeader_LT);
                                TempINORDRSPHeaderTemp_LTT.Insert();

                                NextLineNo_L := 10000;
                            end else begin
                                INORDRSPHeader_LT.Get(TempINORDRSPHeaderTemp_LTT."No.");
                                INORDRSPLineSearch_LT.Reset();
                                INORDRSPLineSearch_LT.SetRange("Document No.", INORDRSPHeader_LT."No.");
                                INORDRSPLineSearch_LT.LockTable();
                                if INORDRSPLineSearch_LT.FindLast() then
                                    NextLineNo_L := INORDRSPLineSearch_LT."Line No." + 10000
                                else
                                    NextLineNo_L := 10000;
                            end;

                            INORDRSPLine_LT."Document No." := INORDRSPHeader_LT."No.";
                            INORDRSPLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INORDRSPLine_LT."Origin EAN" := INORDRSPLine_LT.EAN;

                            INORDRSPLine_LT.Insert();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN ORDRSP".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDRSP Header", EDIEventJournal_LT."Event No.");
                    end;
                end;

                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN ORDRSP".AsInteger());

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN ORDRSP".AsInteger());

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempINORDRSPHeaderTemp_LTT.Reset(); // process all read messages here, not just the last one
        BatchProcessInORDRSP(TempINORDRSPHeaderTemp_LTT, true);
    end;

    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        INORDRSPHeaderBuffer_LT: Record "BET FN IN ORDRSP Header";
        INORDRSPLineSearch_LT: Record "BET FN IN ORDRSP Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempINORDRSPHeaderTemp_LTT: Record "BET FN IN ORDRSP Header" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        Line_L: Text[1024];
        RecordKey_L: Text[6];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        PreviousRecordKey_L: Text[6];
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        ImportFromFileTxt: Label 'Import from file';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTERSP';
        ConstKeyLine_L := 'ORDRSP';

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileTxt);
            end;
            // ... Fashion BEDAV YB 30.11.16

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L = ConstKeyLine_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN ORDRSP".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDRSP Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INORDRSPHeaderBuffer_LT.Init();
                            INORDRSPHeaderBuffer_LT."Import Date" := Today();
                            INORDRSPHeaderBuffer_LT."Import Time" := Time();
                            INORDRSPHeaderBuffer_LT."File Name" := FileName_P;
                            INORDRSPHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INORDRSPHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INORDRSPHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                        end;
                    ConstKeyLine_L:
                        begin
                            INORDRSPLine_LT.Init();
                            INORDRSPLine_LT."Record Key" := RecordKey_L;
                            INORDRSPLine_LT."Order Response No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Message Function Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Order Response Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Vendor Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Mobi Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Customer Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Shipment Date from" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Shipment Date to" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Consignee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Invoicing Party" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Currency Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Sales Campaign Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Price Catalog Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Flag Main-/Sub Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Activity Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT.Size := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Unit of Measure" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Quantity Difference" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Qty. Difference Reason Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Changing Reason Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Net Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Suggested Retail Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Cancelling Reason Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."GLN Branch" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Miscellaneous Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDRSPLine_LT."Price Base" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            TempINORDRSPHeaderTemp_LTT.Reset();
                            TempINORDRSPHeaderTemp_LTT.SetCurrentKey("GLN Vendor (internal)", "Order Response No. (internal)", "Vendor Order No. (internal)");
                            TempINORDRSPHeaderTemp_LTT.SetRange("GLN Vendor (internal)", INORDRSPLine_LT."GLN Vendor");
                            TempINORDRSPHeaderTemp_LTT.SetRange("Vendor Order No. (internal)", INORDRSPLine_LT."Vendor Order No.");
                            TempINORDRSPHeaderTemp_LTT.SetRange("Customer Order No. (internal)", INORDRSPLine_LT."Customer Order No.");
                            if not TempINORDRSPHeaderTemp_LTT.FindFirst() then begin
                                INORDRSPHeader_LT.Init();
                                INORDRSPHeader_LT.TransferFields(INORDRSPHeaderBuffer_LT);
                                TempINORDRSPHeaderTemp_LTT."No." := '';
                                INORDRSPHeader_LT."GLN Vendor (internal)" := INORDRSPLine_LT."GLN Vendor";
                                INORDRSPHeader_LT."Order Response No. (internal)" := INORDRSPLine_LT."Order Response No.";
                                INORDRSPHeader_LT."Vendor Order No. (internal)" := INORDRSPLine_LT."Vendor Order No.";
                                INORDRSPHeader_LT."Customer Order No. (internal)" := INORDRSPLine_LT."Customer Order No.";
                                INORDRSPHeader_LT.Insert(true);

                                TempINORDRSPHeaderTemp_LTT.Init();
                                TempINORDRSPHeaderTemp_LTT.TransferFields(INORDRSPHeader_LT);
                                TempINORDRSPHeaderTemp_LTT.Insert();

                                NextLineNo_L := 10000;
                            end else begin
                                INORDRSPHeader_LT.Get(TempINORDRSPHeaderTemp_LTT."No.");
                                INORDRSPLineSearch_LT.Reset();
                                INORDRSPLineSearch_LT.SetRange("Document No.", INORDRSPHeader_LT."No.");
                                INORDRSPLineSearch_LT.LockTable();
                                if INORDRSPLineSearch_LT.FindLast() then
                                    NextLineNo_L := INORDRSPLineSearch_LT."Line No." + 10000
                                else
                                    NextLineNo_L := 10000;
                            end;

                            INORDRSPLine_LT."Document No." := INORDRSPHeader_LT."No.";
                            INORDRSPLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INORDRSPLine_LT."Origin EAN" := INORDRSPLine_LT.EAN;

                            INORDRSPLine_LT.Insert();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN ORDRSP".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDRSP Header", EDIEventJournal_LT."Event No.");
                    end;
                end;

                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN ORDRSP".AsInteger());

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN ORDRSP".AsInteger());

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempINORDRSPHeaderTemp_LTT.Reset(); // process all read messages here, not just the last one
        BatchProcessInORDRSP(TempINORDRSPHeaderTemp_LTT, true);
    end;

    procedure BatchCheckINORDRSP(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header")
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckDocumentsTxt: Label 'Check Documents: ';
    begin
        if INORDRSPHeader_PT.FindSet(true) then begin

            Clear(DialogMgt_LC);
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INORDRSPHeader_PT.Count(), CheckDocumentsTxt);
            HideDialog_L := HideDialog_G;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);

                INORDRSPHeader_LT.Get(INORDRSPHeader_PT."No.");
                SetHideDialog(true);
                CheckINORDRSP(INORDRSPHeader_PT);
                SetHideDialog(HideDialog_L);

            until INORDRSPHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end;
    end;

    procedure CheckINORDRSP(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"): Boolean
    var
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
        GLSetup_LT: Record "General Ledger Setup";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorText_L: Text;
        DateBuffer_L: Date;
        InternalParticipantNo_L: Code[20];
        Paramater_L: Code[10];
        CodeBuffer_L: Code[10];
        CurrencyDate_L: Date;
        HasAtLeastOneError_L: Boolean;
        CheckLinesTxt: Label 'Check Lines: ';
        NoLinesFoundErr: Label 'No lines found';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
    begin
        INORDRSPHeader_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0);
        EDIErrorCodesSetup_LT.Get();

        INORDRSPLine_LT.Reset();
        INORDRSPLine_LT.SetRange("Document No.", INORDRSPHeader_PT."No.");
        INORDRSPLine_LT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if INORDRSPLine_LT.FindSet(true) then begin

            // Prüfen, ob ORDRSP im akt. Mandant verarbeitet werden darf
            if not EDIMgt_LC.CheckProcess(ErrorText_L, Database::"BET FN IN ORDRSP Header") then begin
                INORDRSPHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

            // Prüfung ob Datum Bestellbestätigung korrekt befüllt ist
            DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INORDRSPLine_LT."Order Response Date");
            if StrLen(INORDRSPLine_LT."Order Response Date") = 8 then
                INORDRSPHeader_PT."Order Response Date (internal)" := DateBuffer_L
            else begin
                INORDRSPHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."IN ORDRSP Date not valid", '', INORDRSPLine_LT.FieldCaption("Order Response Date"));
            end;

            // interne Teilnehmernummer
            Paramater_L := '';
            EDIMgt_LC.GetInternalParticipantNo4(INORDRSPLine_LT."GLN Vendor", 0, Paramater_L, InternalParticipantNo_L, ErrorText_L);
            if ErrorText_L <> '' then begin
                INORDRSPHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, INORDRSPLine_LT.FieldCaption("GLN Vendor"));
            end;

            INORDRSPHeader_PT."Buy-from Vendor No." := InternalParticipantNo_L;

            // Prüfen, ob Kreditor auf <> Gesperrt ist + auf "Fibu geprüft"
            EDIMgt_LC.CheckVendorBlockedChecked(INORDRSPHeader_PT."Buy-from Vendor No.", ErrorText_L);
            if ErrorText_L <> '' then begin
                INORDRSPHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, INORDRSPLine_LT.FieldCaption("GLN Vendor"));
            end;

            // Holen des EDI Partner Codes
            INORDRSPHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(INORDRSPHeader_PT."Buy-from Vendor No.", 1);

            if not EDIPartner_LT.Get(INORDRSPHeader_PT."EDI Partner Code") then begin
                INORDRSPHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."No EDI Partner", '', INORDRSPLine_LT.FieldCaption("EDI Partner Code"));
            end;

            // Prüfen, ob ORDRSP mit EdiPartnerCode verarbeitet werden darf
            if INORDRSPHeader_PT."EDI Partner Code" <> '' then
                if EDIPartnerMgt_LC.CheckEdiPartnerBlocked(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."EDI Partner Code") then begin
                    INORDRSPHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."No Process EDI Partner", '', '');
                end;

            //Kennzeichen am EDI Partner, ob EK-Bestellungen automat. erstellt werden dürfen...
            INORDRSPHeader_PT."Create Purch. Order" := EDIPartner_LT."IN ORDRSP Create Purch. Order" or INORDRSPHeader_PT."Create Purch. Order";

            // Holen interne Teilnehmernummer Pay-TO
            if INORDRSPLine_LT."GLN Invoicing Party" <> '' then begin
                Paramater_L := '';
                EDIMgt_LC.GetInternalParticipantNo4(INORDRSPLine_LT."GLN Vendor", 1, Paramater_L, InternalParticipantNo_L, ErrorText_L);
                if ErrorText_L <> '' then begin
                    INORDRSPHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDRSPLine_LT.FieldCaption("GLN Vendor"));
                end;

                INORDRSPHeader_PT."Pay-to Vendor No." := InternalParticipantNo_L;
            end;

            // Prüfung Währungscode
            CodeBuffer_L := EDIMgt_LC.GetCurrency(INORDRSPLine_LT."Currency Code");
            if CodeBuffer_L <> '' then begin
                GLSetup_LT.Get();
                if CodeBuffer_L <> GLSetup_LT."LCY Code" then
                    INORDRSPHeader_PT."Currency Code (internal)" := CodeBuffer_L
                else
                    INORDRSPHeader_PT."Currency Code (internal)" := '';
            end else begin
                INORDRSPHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."IN ORDRSP Currency Not Valid", '', INORDRSPLine_LT.FieldCaption("Currency Code"));
            end;

            // Holt bei Einstellung, ob Beleg in Mandantenwährung erstellt werden soll für die Fremdwährung den entsprechenden Währungsfaktor...
            CurrencyDate_L := INORDRSPHeader_PT."Order Response Date (internal)";
            if CurrencyDate_L = 0D then
                CurrencyDate_L := WorkDate();

            INORDRSPHeader_PT."Currency Factor (internal)" := EDIMgt_LC.GetCurrencyFactor(INORDRSPHeader_PT."EDI Partner Code", INORDRSPHeader_PT."Currency Code (internal)", CurrencyDate_L);

            // Prüfung der Zeilen
            if not HideDialog_G then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(INORDRSPLine_LT.Count(), CheckLinesTxt);
            end;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);

                if not CheckINORDRSPLine(INORDRSPHeader_PT, INORDRSPLine_LT) and not HasAtLeastOneError_L then begin
                    INORDRSPHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ErrorInLineErr, INORDRSPLine_LT."Line No."), '');
                    HasAtLeastOneError_L := true;
                end;
            until INORDRSPLine_LT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end else begin
            INORDRSPHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", NoLinesFoundErr, '');
        end;

        INORDRSPHeader_PT.Modify();
        exit(not INORDRSPHeader_PT."Has Error");
    end;

    procedure CheckINORDRSPLine(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"; var INORDRSPLine_PT: Record "BET FN IN ORDRSP Line"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Item_LT: Record Item;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        DateBuffer_L: Date;
        ErrorText_L: Text;
        InternalParticipantNo_L: Code[20];
        Paramater_L: Code[10];
        CurrencyDate_L: Date;
        DecimalBuffer_L: Decimal;
        NotValidErr: Label '%1 not valid.', Comment = '%1';
    begin
        // beterna BL 30.07.2018 ...
        if INORDRSPLine_PT."Ignore Line" then
            exit(true);
        // ... beterna BL 30.07.2018

        INORDRSPLine_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.");
        EDIErrorCodesSetup_LT.Get();

        INORDRSPLine_PT."EDI Partner Code" := INORDRSPHeader_PT."EDI Partner Code";

        //Pflichtfeldprüfung...
        CheckFields(INORDRSPLine_PT);

        //Berechnung der Prüfziffer der EAN und Vergleich ....
        if not FashionCheckMgt_LC.CheckEANCode(INORDRSPLine_PT.EAN, false) then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."EAN not Valid", '', INORDRSPLine_PT.FieldCaption(EAN));
        end;

        INORDRSPLine_PT."EAN (internal)" := INORDRSPLine_PT.EAN;

        //Überprüfen, ob EAN im System bereits enthalten + ob Modelstatus geprüft....
        if not EAN_LT.Get(INORDRSPLine_PT."EAN (internal)") then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."EAN Not Existing", '', INORDRSPLine_PT.FieldCaption(EAN));
        end else
            // begin
            // Projektspezifisch zu entscheiden, ob dies notwendig ist !!
            // ggf. auskommentieren !!
            Item_LT.Get(EAN_LT."Item No.");
        // if Item_LT."Model Status" <> Item_LT."Model Status"::Preparation then begin
        // !! INORDRSPLine_PT."Has Error" := true;
        // !! EDIMgt_LC.CreateAssignedErrorCode(Database::"IN ORDRSP Line",INORDRSPLine_PT."Document No.",INORDRSPLine_PT."Line No.",
        // !!                                    EDIErrorCodesSetup_LT."Model Status",'',Item_LT.FieldCaption("Model Status"));
        // end;
        // end;

        INORDRSPLine_PT."Item No. (internal)" := EAN_LT."Item No.";
        INORDRSPLine_PT."Variant Code (internal)" := EAN_LT."Variant Code";

        //Holen der Lagerortinformationen....
        Paramater_L := '';
        EDIMgt_LC.GetInternalParticipantNo4(INORDRSPLine_PT."GLN Branch", 2, Paramater_L, InternalParticipantNo_L, ErrorText_L);
        if ErrorText_L <> '' then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, INORDRSPLine_PT.FieldCaption("GLN Branch"));
        end;

        INORDRSPLine_PT."Location Code" := InternalParticipantNo_L;

        //"Lieferdatum von" berechnen....
        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INORDRSPLine_PT."Shipment Date from");
        if DateBuffer_L = 0D then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."IN ORDRSP Ship. Date not Valid", StrSubstNo(NotValidErr, INORDRSPLine_PT.FieldCaption("Shipment Date from")), INORDRSPLine_PT.FieldCaption("Shipment Date from"));
        end;

        INORDRSPLine_PT."Shipment Date from (internal)" := DateBuffer_L;

        //"Lieferdatum bis" berechnen....
        if INORDRSPLine_PT."Shipment Date to" <> '' then begin
            DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INORDRSPLine_PT."Shipment Date to");
            if DateBuffer_L = 0D then begin
                INORDRSPLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN ORDRSP Ship. Date not Valid", StrSubstNo(NotValidErr, INORDRSPLine_PT.FieldCaption("Shipment Date to")), INORDRSPLine_PT.FieldCaption("Shipment Date to"));
            end;

            INORDRSPLine_PT."Shipment Date to (internal)" := DateBuffer_L;
        end;


        //Berechnung der Bestellmenge....
        if not Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(INORDRSPLine_PT."Order Quantity")) and (DecimalBuffer_L > 0) then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Order Quantity not Valid", '', INORDRSPLine_PT.FieldCaption("Order Quantity"));
        end;

        INORDRSPLine_PT."Order Quantity (internal)" := DecimalBuffer_L;

        //Prüfung EDI Partner Code
        if not EDIPartner_LT.Get(INORDRSPLine_PT."EDI Partner Code") then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."No EDI Partner", '', INORDRSPLine_PT.FieldCaption("EDI Partner Code"));
            INORDRSPLine_PT.Modify();
            exit(not INORDRSPLine_PT."Has Error");
        end;

        //Berechnung des EK-Preises....
        if EDIPartner_LT."Use Net Price from ORDRSP" then begin
            if not Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INORDRSPLine_PT."Net Price")) and
               (DecimalBuffer_L >= 0)
            then begin
                INORDRSPLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(NotValidErr, INORDRSPLine_PT.FieldCaption("Net Price")), INORDRSPLine_PT.FieldCaption("Net Price"));
            end;

            INORDRSPLine_PT."Net Price (internal)" := DecimalBuffer_L;

            CurrencyDate_L := INORDRSPHeader_PT."Order Response Date (internal)";
            if CurrencyDate_L = 0D then
                CurrencyDate_L := WorkDate();

            INORDRSPLine_PT."Net Price (LCY) (internal)" := EDIMgt_LC.CalcCurrencyFactorPrice(INORDRSPHeader_PT."EDI Partner Code", INORDRSPHeader_PT."Currency Code (internal)",
                                                                                                CurrencyDate_L, INORDRSPHeader_PT."Currency Factor (internal)", INORDRSPLine_PT."Net Price (internal)");

        end else
            INORDRSPLine_PT."Net Price (internal)" := 0;

        //Berechnung des VK-Preises ....
        if EDIPartner_LT."Use Gr. Sal. Price from ORDRSP" then begin
            DecimalBuffer_L := 0;

            if not Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INORDRSPLine_PT."Suggested Retail Price")) and
               (DecimalBuffer_L >= 0)
            then begin
                INORDRSPLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(NotValidErr, INORDRSPLine_PT.FieldCaption("Suggested Retail Price")), INORDRSPLine_PT.FieldCaption("Suggested Retail Price"));
            end;

            INORDRSPLine_PT."Gr. Sales Price (internal)" := DecimalBuffer_L;

        end;


        INORDRSPLine_PT."Customer Order No. (int.)" := INORDRSPLine_PT."Customer Order No.";

        //Wenn Info EK-Bestellnr. vom Lieferanten zu verwenden ist,
        //dann muss die EK-Bestellnr. im System existieren, sonst ist dies ein Fehler...
        //Workaround, dass EDI-Nachricht verarbeitet werden kann:
        //(1.) Nachricht löschen und vom Lieferanten korrekt schicken lassen...
        //(2.) Das Feld "Kundenauftragsnr." in den Zeilen leeren und Nachricht erneut verarbeiten lassen..

        INORDRSPLine_PT.Modify();
        exit(not INORDRSPLine_PT."Has Error");
    end;

    procedure CheckFields(var INORDRSPLine_PT: Record "BET FN IN ORDRSP Line")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1';
    begin
        //Pflichtfeldprüfung, ob Werte gefüllt sind
        EDIErrorCodesSetup_LT.Get();

        //Prüfen ob Kred.-Auftragsnr. gefüllt ist...
        if INORDRSPLine_PT."Vendor Order No." = '' then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INORDRSPLine_PT.FieldCaption("Vendor Order No.")), INORDRSPLine_PT.FieldCaption("Vendor Order No."));
        end;

        //Prüfen ob EAN gefüllt...
        if INORDRSPLine_PT.EAN = '' then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INORDRSPLine_PT.FieldCaption(EAN)), INORDRSPLine_PT.FieldCaption(EAN));
        end;

        //Prüfen ob Bestellmenge gefüllt ist...
        if INORDRSPLine_PT."Order Quantity" = '' then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INORDRSPLine_PT.FieldCaption("Order Quantity")), INORDRSPLine_PT.FieldCaption("Order Quantity"));
        end;

        //Prüfen ob GLN Branch gefüllt....
        if INORDRSPLine_PT."GLN Branch" = '' then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INORDRSPLine_PT.FieldCaption("GLN Branch")), INORDRSPLine_PT.FieldCaption("GLN Branch"));
        end;

        //Prüfen ob "Lieferdatum von" gefüllt ist...
        if INORDRSPLine_PT."Shipment Date from" = '' then begin
            INORDRSPLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INORDRSPLine_PT.FieldCaption("Shipment Date from")), INORDRSPLine_PT.FieldCaption("Shipment Date from"));
        end;

        //Prüfung ob Nettopreis gefüllt ist....
        if EDIPartner_LT.Get(INORDRSPLine_PT."EDI Partner Code") and EDIPartner_LT."Use Net Price from ORDRSP" then
            if INORDRSPLine_PT."Net Price" = '' then begin
                INORDRSPLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Line", INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INORDRSPLine_PT.FieldCaption("Net Price")), INORDRSPLine_PT.FieldCaption("Net Price"));
            end;
    end;

    procedure BatchProcessInORDRSP(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"; FileImport_P: Boolean): Boolean
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        ProcessINORDRSPTxt: Label 'Process IN ORDRSP Documents: ';
    begin
        //Neue Funktion zur Stapelvserarbeitung IN ORDRSP

        if INORDRSPHeader_PT.FindSet(true) then begin
            if not HideDialog_G then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(INORDRSPHeader_PT.Count(), ProcessINORDRSPTxt);
            end;

            HideDialog_L := HideDialog_G;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);

                SetHideDialog(true);
                StartProcessInORDRSP(INORDRSPHeader_PT, FileImport_P);
                SetHideDialog(HideDialog_L);

            until INORDRSPHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end;
    end;

    procedure StartProcessInORDRSP(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"; FileImport_P: Boolean)
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Verarbeitung enthält ein COMMIT !!!!
        if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0, FileImport_P, HideDialog_G) then begin
            INORDRSPHeader_LT.Get(INORDRSPHeader_PT."No.");
            INORDRSPHeader_LT."Has Error" := true;

            EDIErrorCodesSetup_LT.Get();
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_LT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", GetLastErrorText(), '');

            INORDRSPHeader_LT.Modify();
        end;
    end;

    procedure ProcessInORDRSP(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"; FileImport_P: Boolean): Boolean
    var
        TempINORDRSPLine_LTT: Record "BET FN IN ORDRSP Line" temporary;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorInCheckingProcessMsg: Label 'IN ORDRSP Document %1 could not be processed, because there are error in checking process.', Comment = '%1';
        NoProcessOnFileImportMsg: Label 'No Process on File Import.';
    begin
        //Neue Funktion zur Verarbeitung einer IN ORDRSP
        if not CheckINORDRSP(INORDRSPHeader_PT) then begin
            if GuiAllowed() and
               not HideDialog_G
            then
                Message(StrSubstNo(ErrorInCheckingProcessMsg, INORDRSPHeader_PT."No."));

            exit(false);
        end;

        EDIPartner_GT.Get(INORDRSPHeader_PT."EDI Partner Code");

        //Prüfen, ob bei File-Import ORDRSP automatisch verarbeitet werden darf
        if FileImport_P and
           not EDIPartnerMgt_LC.CheckEdiPartnerAdhocImport(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."EDI Partner Code")
        then begin
            if GuiAllowed() and
               not HideDialog_G
            then
                Message(NoProcessOnFileImportMsg);

            exit(false);
        end;

        //ggf. IN ORDRSP Line komprimieren
        TempINORDRSPLine_LTT.Reset();
        TempINORDRSPLine_LTT.DeleteAll();
        CompressInORDRSPLine(INORDRSPHeader_PT, TempINORDRSPLine_LTT);

        //IN ORDRSP verarbeiten
        exit(CreatePurchOrderFromINORDRSP(INORDRSPHeader_PT, TempINORDRSPLine_LTT));
    end;

    procedure CompressInORDRSPLine(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"; var INORDRSPLine_PT: Record "BET FN IN ORDRSP Line")
    var
        INORDRSPLine_LT: Record "BET FN IN ORDRSP Line";
    begin
        //Komprimiert die IN ORDRSP Zeilen

        INORDRSPLine_LT.Reset();
        INORDRSPLine_LT.SetRange("Document No.", INORDRSPHeader_PT."No.");
        INORDRSPLine_LT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if INORDRSPLine_LT.FindSet() then
            repeat

                INORDRSPLine_PT.Reset();
                INORDRSPLine_PT.SetRange("Item No. (internal)", INORDRSPLine_LT."Item No. (internal)");
                INORDRSPLine_PT.SetRange("Variant Code (internal)", INORDRSPLine_LT."Variant Code (internal)");
                INORDRSPLine_PT.SetRange("Location Code", INORDRSPLine_LT."Location Code");
                INORDRSPLine_PT.SetRange("Vendor Order No.", INORDRSPLine_LT."Vendor Order No.");
                INORDRSPLine_PT.SetRange("Customer Order No.", INORDRSPLine_LT."Customer Order No.");
                // beterna CLI 22.10.2018...
                //if not INORDRSPLine_PT.FindSet() then begin
                if not INORDRSPLine_PT.FindFirst() then begin
                    // ...beterna CLI 22.10.2018
                    INORDRSPLine_PT.Reset();
                    INORDRSPLine_PT.Init();
                    INORDRSPLine_PT.TransferFields(INORDRSPLine_LT);
                    INORDRSPLine_PT.Insert();
                end else begin
                    INORDRSPLine_PT."Order Quantity (internal)" := INORDRSPLine_PT."Order Quantity (internal)" + INORDRSPLine_LT."Order Quantity (internal)";

                    if INORDRSPLine_PT."Shipment Date to (internal)" < INORDRSPLine_LT."Shipment Date to (internal)" then
                        INORDRSPLine_PT."Shipment Date to (internal)" := INORDRSPLine_LT."Shipment Date to (internal)";

                    if INORDRSPLine_PT."Shipment Date from (internal)" > INORDRSPLine_LT."Shipment Date from (internal)" then
                        INORDRSPLine_PT."Shipment Date from (internal)" := INORDRSPLine_LT."Shipment Date from (internal)";

                    INORDRSPLine_PT.Modify();
                end;

            until INORDRSPLine_LT.Next() = 0;
    end;

    procedure CreatePurchOrderFromINORDRSP(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"; var INORDRSPLine_PT: Record "BET FN IN ORDRSP Line"): Boolean
    var
        PurchaseHeader_LT: Record "Purchase Header";
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
        PurchaseLine_LT: Record "Purchase Line";
        INORDRSPLine2_LT: Record "BET FN IN ORDRSP Line";
        ReleasePurchaseDocument_LT: Codeunit "Release Purchase Document";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextLineNo_L: Integer;
        PurchaseLineFind_L: Boolean;
        CreatingDocumentTxt: Label 'Creating Document';
    begin
        //neue Funktion zur Verarbeitung der ORDRSP
        INORDRSPHeader_PT.TestField("Document created", false);

        TempPurchaseHeader_LTT.Reset();
        TempPurchaseHeader_LTT.DeleteAll();

        INORDRSPLine_PT.Reset();
        INORDRSPLine_PT.SetRange("Document No.", INORDRSPHeader_PT."No.");
        INORDRSPLine_PT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if INORDRSPLine_PT.FindSet(true) then begin

            //Verarbeitung Für EK-Kopf finden + löschen
            if not CreatePurchOrder(INORDRSPHeader_PT, INORDRSPLine_PT, TempPurchaseHeader_LTT) then
                exit(false);

            DialogMgt_LC.OpenDialog(INORDRSPLine_PT.Count(), CreatingDocumentTxt);

            repeat

                DialogMgt_LC.UpdateDialog(50);

                PurchaseLineFind_L := false;

                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", TempPurchaseHeader_LTT."Document Type");
                PurchaseLine_LT.SetRange("Document No.", TempPurchaseHeader_LTT."No.");
                PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                PurchaseLine_LT.SetRange("No.", INORDRSPLine_PT."Item No. (internal)");
                PurchaseLine_LT.SetRange("Variant Code", INORDRSPLine_PT."Variant Code (internal)");
                PurchaseLine_LT.SetRange("Location Code", INORDRSPLine_PT."Location Code");
                if INORDRSPLine_PT."Net Price (internal)" <> 0 then
                    PurchaseLine_LT.SetRange("Direct Unit Cost", INORDRSPLine_PT."Net Price (internal)");
                if not PurchaseLine_LT.FindSet(true) then begin
                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetRange("Document Type", TempPurchaseHeader_LTT."Document Type");
                    PurchaseLine_LT.SetRange("Document No.", TempPurchaseHeader_LTT."No.");
                    if PurchaseLine_LT.FindLast() then
                        NextLineNo_L := PurchaseLine_LT."Line No." + 10000
                    else
                        NextLineNo_L := 10000;

                    PurchaseLine_LT.Init();
                    PurchaseLine_LT."Document Type" := TempPurchaseHeader_LTT."Document Type";
                    PurchaseLine_LT."Document No." := TempPurchaseHeader_LTT."No.";
                    PurchaseLine_LT."Line No." := NextLineNo_L;
                    PurchaseLine_LT.Insert();

                    PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::Item);
                    PurchaseLine_LT.Validate("No.", INORDRSPLine_PT."Item No. (internal)");
                    PurchaseLine_LT.Validate("Location Code", INORDRSPLine_PT."Location Code");
                    PurchaseLine_LT.Validate("Variant Code", INORDRSPLine_PT."Variant Code (internal)");
                    PurchaseLine_LT."BET FN EAN Code" := INORDRSPLine_PT."EAN (internal)";

                    PurchaseLine_LT.Validate(Quantity, INORDRSPLine_PT."Order Quantity (internal)");
                    if INORDRSPLine_PT."Net Price (internal)" <> 0 then
                        if not EDIPartner_GT."Create Documents LCY" then
                            PurchaseLine_LT.Validate("Direct Unit Cost", INORDRSPLine_PT."Net Price (internal)")
                        else
                            PurchaseLine_LT.Validate("Direct Unit Cost", INORDRSPLine_PT."Net Price (LCY) (internal)");

                    PurchaseLine_LT."BET FN Source Type" := Database::"BET FN IN ORDRSP Line";
                    PurchaseLine_LT."BET FN Source Subtype" := 0;
                    PurchaseLine_LT."BET FN Source No" := INORDRSPLine_PT."Document No.";
                    PurchaseLine_LT."BET FN Source Line No" := INORDRSPLine_PT."Line No.";

                    PurchaseLine_LT."BET FN Vendor Order No" := INORDRSPHeader_PT."Vendor Order No. (internal)";

                    PurchaseLine_LT."Expected Receipt Date" := INORDRSPLine_PT."Shipment Date from (internal)";
                    if PurchaseLine_LT."Expected Receipt Date" < INORDRSPLine_PT."Shipment Date to (internal)" then
                        PurchaseLine_LT."Expected Receipt Date" := INORDRSPLine_PT."Shipment Date to (internal)";

                    PurchaseLine_LT.Modify();

                end else begin

                    PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity + INORDRSPLine_PT."Order Quantity (internal)");
                    if (INORDRSPLine_PT."Net Price (internal)" <> 0) and
                       (INORDRSPLine_PT."Net Price (internal)" <> PurchaseLine_LT."Direct Unit Cost")
                    then
                        if not EDIPartner_GT."Create Documents LCY" then
                            PurchaseLine_LT.Validate("Direct Unit Cost", INORDRSPLine_PT."Net Price (internal)")
                        else
                            PurchaseLine_LT.Validate("Direct Unit Cost", INORDRSPLine_PT."Net Price (LCY) (internal)");

                    PurchaseLine_LT.Modify();

                end;

                //speichern der Information auf der Zeile
                INORDRSPLine2_LT.Get(INORDRSPLine_PT."Document No.", INORDRSPLine_PT."Line No.");
                INORDRSPLine2_LT."Purchase Order No." := PurchaseLine_LT."Document No.";
                INORDRSPLine2_LT."Purchase Order Line No." := PurchaseLine_LT."Line No.";
                INORDRSPLine2_LT.Modify();

            until INORDRSPLine_PT.Next() = 0;

            DialogMgt_LC.CloseDialog();

        end;

        //Speichern der EK-Bestellnr auf IN ORDRSP Kopf
        INORDRSPHeader_PT."Document created" := true;
        INORDRSPHeader_PT."Document Type" := INORDRSPHeader_PT."Document Type"::Order;
        INORDRSPHeader_PT."Document No." := TempPurchaseHeader_LTT."No.";
        INORDRSPHeader_PT."Document Creation Date" := WorkDate();
        INORDRSPHeader_PT.Modify();

        PurchaseHeader_LT.Get(TempPurchaseHeader_LTT."Document Type", TempPurchaseHeader_LTT."No.");
        PurchaseHeader_LT.SetRecFilter();

        //EK-Bestellung freigeben!!!
        PurchaseHeader_LT."BET FN Send As EDI" := false;
        PurchaseHeader_LT.Modify();
        ReleasePurchaseDocument_LT.PerformManualRelease(PurchaseHeader_LT);

        exit(true);
    end;

    procedure CreatePurchOrder(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"; var INORDRSPLine_PT: Record "BET FN IN ORDRSP Line"; var PurchaseHeader_PTT: Record "Purchase Header"): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        TempPurchaseHeader_LTT: Record "Purchase Header" temporary;
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        ICPartner_LT: Record "IC Partner";
        ICSetup: Record "IC Setup";
        InboxTransaction_LT: Record "IC Inbox Transaction";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ArchiveManagement_LT: Codeunit ArchiveManagement;
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
        IntCustomerOrderNo_L: Code[35];
        OrderType_L: Code[10];
        CreateNew_L: Boolean;
        Delete_L: Boolean;
        i: Integer;
        MaxI_L: Integer;
        NoAutomatedPurchaseOrderCreationTxt: Label 'No automat. Creation of Purchase Orders. Please confirm process.';
    begin
        CreateNew_L := false;
        Delete_L := false;
        OrderType_L := '';

        EDIPartner_GT.Get(INORDRSPHeader_PT."EDI Partner Code");

        if FindPurchHeader(INORDRSPHeader_PT, INORDRSPLine_PT) then begin

            //Grundüberlegung:
            //Aktuell zu verarbeitender IN ORDRSP ist die aktuellste, deshalb bestehenden EK-Kopf löschen
            //unabhängig davon, welche Zeilen in dieser enthalten sind
            //ggf. kann es zu einen Fehler bei Löschen des Kopfes kommen (gelieferte aber nicht fakt. Zeilen)
            //Lösungsansatz:
            //1. Variante: EK-Bestellung man. Restmengen fakt. + EK-Bestellung manuell löschen
            //2. Variante: IN ORDRSP archivieren und nicht verarbeiten, da später eine
            //IN DESADV kommen muss in der notfalls nochmal EK-Bestellzeilen angelegt werden könnten

            PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, INORDRSPLine_PT."Purchase Order No.");

            IntCustomerOrderNo_L := PurchaseHeader_LT."No.";
            OrderType_L := PurchaseHeader_LT."BET FN Order Type Variable";

            ArchiveManagement_LT.ArchPurchDocumentNoConfirm(PurchaseHeader_LT);

            TempPurchaseHeader_LTT.TransferFields(PurchaseHeader_LT);

            PurchaseHeader_LT.Delete(true);
            Commit();

            ICSetup.Get();

            //Falls im Reihengeschäft eine ORDRSP eine Bestellung aktualisiert, soll hier gewartet werden, bis die Transaktion im Reihengeschäftsmandanten durchgelaufen ist...
            Clear(ICPostingMgt_LC);

            if TempPurchaseHeader_LTT."Buy-from IC Partner Code" <> '' then begin
                MaxI_L := 500;
                for i := 1 to MaxI_L do begin

                    InboxTransaction_LT.Reset();
                    InboxTransaction_LT.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");

                    ICPostingMgt_LC.GetICPartner(TempPurchaseHeader_LTT."Buy-from IC Partner Code", ICPartner_LT);
                    InboxTransaction_LT.ChangeCompany(ICPartner_LT."Inbox Details");

                    InboxTransaction_LT.SetRange("IC Partner Code", ICSetup."IC Partner Code");

                    case TempPurchaseHeader_LTT."Document Type" of
                        TempPurchaseHeader_LTT."Document Type"::Order:
                            InboxTransaction_LT.SetRange("Document Type", InboxTransaction_LT."Document Type"::Order);
                    end;

                    InboxTransaction_LT.SetRange("Document No.", TempPurchaseHeader_LTT."No.");
                    InboxTransaction_LT.LockTable();
                    if not InboxTransaction_LT.IsEmpty() then begin
                        Commit();
                        Sleep(50)
                    end else begin
                        Commit();
                        i := MaxI_L;
                    end;

                end;
            end;


        end else

            //Prüfen, ob automatisch aus ORDRSP eine EK-Bestellung erstellt werden darf ...

            if not EDIPartner_GT."IN ORDRSP Create Purch. Order" and
               not INORDRSPHeader_PT."Create Purch. Order"
            then begin
                EDIErrorCodesSetup_LT.Get();
                INORDRSPHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDRSP Header", INORDRSPHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."Default Error Code", NoAutomatedPurchaseOrderCreationTxt, INORDRSPHeader_PT.FieldCaption("Create Purch. Order"));
                INORDRSPHeader_PT.Modify();
                exit(false);
            end;

        FashionSetup_LT.Get();

        PurchaseHeader_LT.Init();
        PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::Order;
        PurchaseHeader_LT."No." := IntCustomerOrderNo_L;
        PurchaseHeader_LT.Insert(true);

        PurchaseHeader_LT.Validate("Buy-from Vendor No.", INORDRSPHeader_PT."Buy-from Vendor No.");

        //Prüfen, ob Beleg in Mandantenwährung angelegt werden soll ...
        if not EDIPartner_GT."Create Documents LCY" then
            PurchaseHeader_LT.Validate("Currency Code", INORDRSPHeader_PT."Currency Code (internal)")
        else
            if INORDRSPHeader_PT."Currency Code (internal)" <> '' then
                PurchaseHeader_LT."BET FN EDI Currency Factor" := INORDRSPHeader_PT."Currency Factor (internal)";

        PurchaseHeader_LT."BET FN EDI Number Order Vfyn" := INORDRSPHeader_PT."Order Response No. (internal)";
        PurchaseHeader_LT."BET FN EDI Order No Vendor" := INORDRSPHeader_PT."Vendor Order No. (internal)";
        PurchaseHeader_LT.Validate("Order Date", INORDRSPHeader_PT."Order Response Date (internal)");

        PurchaseHeader_LT."Vendor Order No." := INORDRSPHeader_PT."Vendor Order No. (internal)";
        PurchaseHeader_LT.Validate("Expected Receipt Date", INORDRSPLine_PT."Shipment Date from (internal)");
        if (PurchaseHeader_LT."Expected Receipt Date" > INORDRSPLine_PT."Shipment Date to (internal)") and
           (INORDRSPLine_PT."Shipment Date to (internal)" <> 0D)
        then
            PurchaseHeader_LT.Validate("Expected Receipt Date", INORDRSPLine_PT."Shipment Date to (internal)");

        PurchaseHeader_LT.Validate("Location Code", INORDRSPLine_PT."Location Code");

        if OrderType_L <> '' then
            PurchaseHeader_LT.Validate("BET FN Order Type Variable", OrderType_L)
        else
            PurchaseHeader_LT.Validate("BET FN Order Type Variable", FashionSetup_LT."Purch. Preorder Order Type");

        PurchaseHeader_LT."BET FN Source Type" := Database::"BET FN IN ORDRSP Header";
        PurchaseHeader_LT."BET FN Source Subtype" := 0;
        PurchaseHeader_LT."BET FN Source No" := INORDRSPHeader_PT."No.";

        PurchaseHeader_LT.Validate("Location Code", INORDRSPLine_PT."Location Code");

        //Keine Konditionen gewähren, EK-Bestellung so anlegen, wie von Lieferant gesendet...
        PurchaseHeader_LT.Validate("BET FN Supplier Condition", '');

        PurchaseHeader_LT.Modify();

        if not PurchaseHeader_PTT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.") then begin
            PurchaseHeader_PTT.Init();
            PurchaseHeader_PTT.TransferFields(PurchaseHeader_LT);
            PurchaseHeader_PTT.Insert();
        end;

        exit(true);
    end;

    procedure FindPurchHeader(var INORDRSPHeader_PT: Record "BET FN IN ORDRSP Header"; var INORDRSPLine_PT: Record "BET FN IN ORDRSP Line"): Boolean
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IntCustomerOrderNo_L: Code[35];
    begin
        //Prüfe, ob Kundenauftragsnummer als Filter zu verwenden ist...
        IntCustomerOrderNo_L := INORDRSPHeader_PT."Customer Order No. (internal)";

        //0. Suchen mit (Vendor Order No.) + (Customer Order No.)
        if EDIMgt_LC.FindPurchaseOrderByQuery(INORDRSPLine_PT."Purchase Order No.",                   //EK-Bestellnr.
                                                INORDRSPLine_PT."Purchase Order Line No.",            //EK-Bestellzeilennr.
                                                1,                                                    //EK-Belegartfilter
                                                IntCustomerOrderNo_L,                                 //Belegnummernfilter (aus IN DESADV-Zeile)
                                                INORDRSPHeader_PT."Vendor Order No. (internal)",                   //Kreditorenauftragsnummernfilter
                                                INORDRSPHeader_PT."Buy-from Vendor No.",              //Kreditorennummernfilter
                                                '',                                                   //Artikelnummernfilter
                                                '',                                                   //Variantencodefilter
                                                '',                                                   //Lagerortfilter
                                                false,                                                //Hat Restbestellungsmenge
                                                '')                                                   //OrderDateFilter
        then
            exit(true);

        //1. Suchen mit Vendor Order No.
        if EDIMgt_LC.FindPurchaseOrderByQuery(INORDRSPLine_PT."Purchase Order No.",                 //EK-Bestellnr.
                                                INORDRSPLine_PT."Purchase Order Line No.",            //EK-Bestellzeilennr.
                                                1,                                                    //EK-Belegartfilter
                                                '',                                                   //Belegnummernfilter (aus IN DESADV-Zeile)
                                                INORDRSPHeader_PT."Vendor Order No. (internal)",                   //Kreditorenauftragsnummernfilter
                                                INORDRSPHeader_PT."Buy-from Vendor No.",              //Kreditorennummernfilter
                                                '',                                                   //Artikelnummernfilter
                                                '',                                                   //Variantencodefilter
                                                '',                                                   //Lagerortfilter
                                                false,                                                //Hat Restbestellungsmenge
                                                '')                                                   //OrderDateFilter
        then
            exit(true);

        //2. Suchen mit Customer Order No.
        //wenn IntCustomerOrderNo_L leer, dann exit(false)
        //sonst würde die erste EK-Bestellung des Lieferanten gefunden werden
        //und in der weiteren Verarbeitung gelöscht
        if IntCustomerOrderNo_L = '' then
            exit(false);

        if EDIMgt_LC.FindPurchaseOrderByQuery(INORDRSPLine_PT."Purchase Order No.",                 //EK-Bestellnr.
                                                INORDRSPLine_PT."Purchase Order Line No.",            //EK-Bestellzeilennr.
                                                1,                                                    //EK-Belegartfilter
                                                IntCustomerOrderNo_L,                                 //Belegnummernfilter (aus IN DESADV-Zeile)
                                                '',                                                   //Kreditorenauftragsnummernfilter
                                                INORDRSPHeader_PT."Buy-from Vendor No.",              //Kreditorennummernfilter
                                                '',                                                   //Artikelnummernfilter
                                                '',                                                   //Variantencodefilter
                                                '',                                                   //Lagerortfilter
                                                false,                                                //Hat Restbestellungsmenge
                                                '')                                                   //OrderDateFilter
        then
            exit(true);

        exit(false);
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure SetIgnoreLine(var INORDRSPLine_PT: Record "BET FN IN ORDRSP Line"; SetIgnore_P: Boolean)
    var
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
    begin
        //beterna BL 10.05.2017
        if INORDRSPLine_PT.FindSet(true) then begin
            if INORDRSPHeader_LT."No." <> INORDRSPLine_PT."Document No." then begin
                INORDRSPHeader_LT.Get(INORDRSPLine_PT."Document No.");
                INORDRSPHeader_LT.TestField("Document created", false);
            end;

            repeat
                INORDRSPLine_PT."Ignore Line" := SetIgnore_P;
                INORDRSPLine_PT.Modify();
            until INORDRSPLine_PT.Next() = 0;
        end;
    end;

    procedure UpdateEAN(var INORDRSPLine_PT: Record "BET FN IN ORDRSP Line")
    var
        EAN_LT: Record "BET FN EAN";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
    begin
        //beterna BL 10.05.2017

        INORDRSPHeader_LT.Get(INORDRSPLine_PT."Document No.");
        INORDRSPHeader_LT.TestField("Document created", false);
        INORDRSPLine_PT.TestField("Ignore Line", false);

        if Page.RunModal(0, EAN_LT) = Action::LookupOK then begin
            INORDRSPLine_PT.EAN := EAN_LT.Code;
            INORDRSPLine_PT.Modify();
        end;
    end;
}