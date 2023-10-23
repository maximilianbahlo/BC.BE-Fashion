/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079458 "BET FN IN ORDERS Mgt"
{
    // CZ 14.03.16 RemoveBom
    //                   FinishEventJournalEntry um Parameter erweitert
    //                   UTF-8 Files ergänzt
    //                   ArchiveFile
    //                   Commit nach Dateitransaktion
    // BEDAV BL 07.04.2016 CheckFunktionen angepasst (Fehlerausgabe über EDI Error Codes Assigned, div. Feldprüfungen angepasst)
    //                   BatchProcess/BatchCheck
    // BEDAV BL 11.04.2016 CheckAvailability, prüfen pro Zeile, ob die Bestellmenge vorhanden ist
    // BEDAV CZ 21.04.16 Stapelverarbeitung für NAS --> s.d. alle noch nicht verarbeiteten IN ORDERS-Belege einmal am Tag verarbeitet werden würden
    // BEDAV BL 29.04.2016 Fehlertexte bearbeitet
    // BEDAV BL 13.07.2016 : SetHideValidationDialog in CreateSalesHeader ergänzt
    // BEDAV BL 22.07.2016 : Testfield auf Stornogrund bei Auftragserstellung
    // BEDAV BL 04.08.2016 : Verfügbarkeitsprüfung nur, wenn kein Fehler aufgetreten ist in den vorhergehenden Prüfungen
    // BEDAV YB 30.11.2016 : Benutzung von Dialog Mgt. statt Dialog ("if GUIALLOWED then" gelöscht)  (Ticket 758)
    // BEDAV BL 02.01.2017 : Import über TempFileName statt FileName (#792)
    //                       Korrekte Tabellen-ID in Fehlertabelle nutzen (#796)
    // BEDAV BL 31.01.2017 : Prüfung der Warenempfänger-Felder,wenn GLN Warenempfänger leer (#831)
    // beterna BL 10.03.2017 : Prüfung Umlagerungslagerort korrigieren (#910)


    trigger OnRun()
    var
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
    begin
        BatchProcessInORDERS(INORDERSHeader_LT, true);   // BEDAV CZ 21.04.16
    end;

    var
        HideDialog_G: Boolean;

    [Obsolete('#27999 Pending removal - Replaced by procedure ImportFromFile2', '23.0')]
    procedure ImportFromFile(FileName_P: Text[250])
    var
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSHeaderBuffer_LT: Record "BET FN IN ORDERS Header";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempINORDERSHeader_LTT: Record "BET FN IN ORDERS Header" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        RecordKey_L: Text[6];
        PreviousRecordKey_L: Text[6];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyHeader_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeySum_L: Text[6];
        Line_L: Text[1024];
        NextLineNo_L: Integer;
        LineIndex_L: Integer;
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileLbl: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1 = line number';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1 = line number';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEEDI';
        ConstKeyHeader_L := 'KOPORD';
        ConstKeyLine_L := 'POSORD';
        ConstKeySum_L := 'ENDORD';

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileLbl);
            end;
            // ... Fashion BEDAV YB 30.11.16

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                // BEDAV CZ 14.03.16...
                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);
                // ...BEDAV CZ 14.03.16

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyHeader_L)) or
                       ((PreviousRecordKey_L = ConstKeyHeader_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L in [ConstKeyLine_L, ConstKeySum_L, ConstKeyHeader_L])) or
                       ((PreviousRecordKey_L = ConstKeySum_L) and (RecordKey_L = ConstKeyHeader_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN ORDERS".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDERS Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INORDERSHeaderBuffer_LT.Init();
                            INORDERSHeaderBuffer_LT."Import Date" := Today();
                            INORDERSHeaderBuffer_LT."Import Time" := Time();
                            INORDERSHeaderBuffer_LT."File Name" := FileName_P;
                            INORDERSHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INORDERSHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INORDERSHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeaderBuffer_LT."Message Version" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeaderBuffer_LT."Message Release" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                        end;
                    ConstKeyHeader_L:
                        begin
                            INORDERSHeader_LT.Init();
                            INORDERSHeader_LT.TransferFields(INORDERSHeaderBuffer_LT);
                            INORDERSHeader_LT."No." := '';
                            INORDERSHeader_LT.Insert(true);

                            TempINORDERSHeader_LTT.Init();
                            TempINORDERSHeader_LTT.TransferFields(INORDERSHeader_LT);
                            TempINORDERSHeader_LTT.Insert();

                            NextLineNo_L := 10000;

                            INORDERSHeader_LT."Record Key 2" := RecordKey_L;
                            INORDERSHeader_LT."Order Type Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Blanket Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Message Function Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."First Delivery Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Last Delivery Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Invoicing Party" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Consignee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Sales Campaign Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Price Catalog Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Currency Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Distributive Channel" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Purchasing Dept. Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Contact Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Vendor Account No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Valuta Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Type Of Shipping" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Carrier Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Consignee Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Consignee Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Consignee City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Consignee Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Remain Correction Indicator" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT.Modify();
                        end;
                    ConstKeyLine_L:
                        begin
                            INORDERSLine_LT.Init();
                            INORDERSLine_LT."Document No." := INORDERSHeader_LT."No.";
                            INORDERSLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INORDERSLine_LT."Record Key" := RecordKey_L;
                            INORDERSLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Flag Main-/Sub Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT.Size := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Unit of Measure" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Net Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Suggested Retail Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Form-/Model Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Form-/Model Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Number of Packages" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Packing Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Stock No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."GLN Branch" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Origin EAN" := INORDERSLine_LT.EAN; //BEDAV BL 06.05.2016
                            INORDERSLine_LT.Insert();
                        end;
                    ConstKeySum_L:
                        begin
                            INORDERSHeader_LT."Record Key 3" := RecordKey_L;
                            INORDERSHeader_LT."Number of Lines" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Total Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT.Modify();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN ORDERS".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDERS Header", EDIEventJournal_LT."Event No.");
                    end;
                end;
                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN ORDERS".AsInteger());

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN ORDERS".AsInteger());

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempINORDERSHeader_LTT.Reset(); // process all read messages here, not just the last one
        BatchProcessInORDERS(TempINORDERSHeader_LTT, true); // BEDAV BL 07.04.2016
    end;

    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSHeaderBuffer_LT: Record "BET FN IN ORDERS Header";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempINORDERSHeader_LTT: Record "BET FN IN ORDERS Header" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        RecordKey_L: Text[6];
        PreviousRecordKey_L: Text[6];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyHeader_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeySum_L: Text[6];
        Line_L: Text[1024];
        NextLineNo_L: Integer;
        LineIndex_L: Integer;
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileLbl: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1 = line number';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1 = line number';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEEDI';
        ConstKeyHeader_L := 'KOPORD';
        ConstKeyLine_L := 'POSORD';
        ConstKeySum_L := 'ENDORD';

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileLbl);
            end;
            // ... Fashion BEDAV YB 30.11.16

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                // BEDAV CZ 14.03.16...
                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);
                // ...BEDAV CZ 14.03.16

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyHeader_L)) or
                       ((PreviousRecordKey_L = ConstKeyHeader_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L in [ConstKeyLine_L, ConstKeySum_L, ConstKeyHeader_L])) or
                       ((PreviousRecordKey_L = ConstKeySum_L) and (RecordKey_L = ConstKeyHeader_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN ORDERS".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDERS Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INORDERSHeaderBuffer_LT.Init();
                            INORDERSHeaderBuffer_LT."Import Date" := Today();
                            INORDERSHeaderBuffer_LT."Import Time" := Time();
                            INORDERSHeaderBuffer_LT."File Name" := FileName_P;
                            INORDERSHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INORDERSHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INORDERSHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeaderBuffer_LT."Message Version" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeaderBuffer_LT."Message Release" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                        end;
                    ConstKeyHeader_L:
                        begin
                            INORDERSHeader_LT.Init();
                            INORDERSHeader_LT.TransferFields(INORDERSHeaderBuffer_LT);
                            INORDERSHeader_LT."No." := '';
                            INORDERSHeader_LT.Insert(true);

                            TempINORDERSHeader_LTT.Init();
                            TempINORDERSHeader_LTT.TransferFields(INORDERSHeader_LT);
                            TempINORDERSHeader_LTT.Insert();

                            NextLineNo_L := 10000;

                            INORDERSHeader_LT."Record Key 2" := RecordKey_L;
                            INORDERSHeader_LT."Order Type Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Blanket Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Message Function Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."First Delivery Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Last Delivery Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Invoicing Party" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Consignee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Sales Campaign Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Price Catalog Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Currency Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."GLN Distributive Channel" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Purchasing Dept. Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Contact Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Vendor Account No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Valuta Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Type Of Shipping" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Carrier Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Consignee Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Consignee Address" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Consignee City" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Consignee Post Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Remain Correction Indicator" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT.Modify();
                        end;
                    ConstKeyLine_L:
                        begin
                            INORDERSLine_LT.Init();
                            INORDERSLine_LT."Document No." := INORDERSHeader_LT."No.";
                            INORDERSLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INORDERSLine_LT."Record Key" := RecordKey_L;
                            INORDERSLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Flag Main-/Sub Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT.Size := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Unit of Measure" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Net Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Suggested Retail Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Form-/Model Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Form-/Model Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Number of Packages" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Packing Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Stock No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."GLN Branch" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSLine_LT."Origin EAN" := INORDERSLine_LT.EAN; //BEDAV BL 06.05.2016
                            INORDERSLine_LT.Insert();
                        end;
                    ConstKeySum_L:
                        begin
                            INORDERSHeader_LT."Record Key 3" := RecordKey_L;
                            INORDERSHeader_LT."Number of Lines" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT."Total Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INORDERSHeader_LT.Modify();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN ORDERS".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDERS Header", EDIEventJournal_LT."Event No.");
                    end;
                end;
                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN ORDERS".AsInteger());

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN ORDERS".AsInteger());

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempINORDERSHeader_LTT.Reset(); // process all read messages here, not just the last one
        BatchProcessInORDERS(TempINORDERSHeader_LTT, true); // BEDAV BL 07.04.2016
    end;

    procedure BatchCheckINORDERS(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header")
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckDocumentsTxt: Label 'Check Documents: ';
    begin
        if INORDERSHeader_PT.FindSet(true) then begin

            Clear(DialogMgt_LC);
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INORDERSHeader_PT.Count(), CheckDocumentsTxt);
            HideDialog_L := HideDialog_G;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);

                INORDERSHeader_PT.Get(INORDERSHeader_PT."No.");
                SetHideDialog(true);
                CheckINORDERS(INORDERSHeader_PT);
                SetHideDialog(HideDialog_L);

            until INORDERSHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end;
    end;

    procedure CheckINORDERS(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ErrorText_L: Text;
        CheckLinesTxt: Label 'Check Lines: ';
        CheckingAvailabilityFailedErr: Label 'Checking Availabilities failed';
        NoLinesFoundErr: Label 'No lines found';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        INORDERSHeader_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0);
        EDIErrorCodesSetup_LT.Get();

        //Prüfen ob IN ORDERS verarbeitet werden darf
        if not EDIMgt_LC.CheckProcess(ErrorText_L, Database::"BET FN IN ORDERS Header") then begin
            INORDERSHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        //Kopfdaten prüfen
        CheckINORDERSHeader(INORDERSHeader_PT);

        INORDERSLine_LT.Reset();
        INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_PT."No.");
        INORDERSLine_LT.SetRange("Ignore Line", false);

        if INORDERSLine_LT.FindSet(true) then begin
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INORDERSLine_LT.Count(), CheckLinesTxt);

            //Zeilen prüfen
            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);

                if not CheckINORDERSLine(INORDERSLine_LT, INORDERSHeader_PT) then begin
                    INORDERSHeader_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(ErrorInLineErr, INORDERSLine_LT."Line No.");
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, '');
                end;
            until INORDERSLine_LT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end else begin
            //Keine Zeilen vorhanden
            INORDERSHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", NoLinesFoundErr, '');
        end;

        //Verfügbarkeit
        if not CheckAvailability(INORDERSHeader_PT) then begin
            INORDERSHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", CheckingAvailabilityFailedErr, '');
        end;

        INORDERSHeader_PT.Modify();
        exit(not INORDERSHeader_PT."Has Error");
    end;

    local procedure CheckINORDERSHeader(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"): Boolean
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        GLSetup_LT: Record "General Ledger Setup";
        Customer_LT: Record Customer;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        Parameter_L: Code[10];
        CodeBuffer_L: Code[10];
        EDIPartnerCode_L: Code[10];
        EDIPartnerOrderType_L: Code[10];
        DateBuffer_L: Date;
        NoEdiPartnerFoundErr: Label 'No EDI Partner for %1 %2 found.', Comment = '%1, %2';
        NoOrderTypeConversionFoundErr: Label 'No Order Type Conversion for %1 %2 (%3 %4) found.', Comment = '%1, %2, %3, %4';
        EDIPartnerBlockedErr: Label 'EDI Partner %1 is blocked for processing IN ORDERS.', Comment = '%1';
        EmptyOrNotFoundErr: Label '%1 in %2 %3 is empty or cannot be found.', Comment = '%1, %2, %3';
        NotValidErr: Label '%1 %2 is not valid', Comment = '%1 %2';
    begin
        EDISetup_LT.Get();

        EDIErrorCodesSetup_LT.Get();

        //### KOPF (Übertragung) ###
        //Empfänger ID
        if INORDERSHeader_PT."ID Receiver" <> EDIMgt_LC.GetGLN(5, '', '', Parameter_L, ErrorText_L) then begin
            INORDERSHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."IN ORDERS ID Receiver NotValid", ErrorText_L, INORDERSHeader_PT.FieldCaption("ID Receiver"));
        end;

        //### KOPF ORDER ###
        //Bestelldatum - Format prüfen
        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INORDERSHeader_PT."Order Date");
        if StrLen(INORDERSHeader_PT."Order Date") = 8 then
            INORDERSHeader_PT."Order Date (internal)" := DateBuffer_L
        else begin
            INORDERSHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INORDERSHeader_PT.FieldCaption("Order Date"), INORDERSHeader_PT."Order Date");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."IN ORDERS Date Not Valid", ErrorText_L, INORDERSHeader_PT.FieldCaption("Order Date"));
        end;

        //Lieferdatum von - Format prüfen
        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INORDERSHeader_PT."First Delivery Date");
        if StrLen(INORDERSHeader_PT."First Delivery Date") = 8 then
            INORDERSHeader_PT."First Delivery Date (internal)" := DateBuffer_L
        else begin
            INORDERSHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INORDERSHeader_PT.FieldCaption("First Delivery Date"), INORDERSHeader_PT."First Delivery Date");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."IN ORDERS Date Not Valid", ErrorText_L, INORDERSHeader_PT.FieldCaption("First Delivery Date"));
        end;

        //GLN Käufer - - muss gefunden werden, darüber wird EDI Partner ermittelt
        GetEDIParticipantCustomerGLN(INORDERSHeader_PT, EDIErrorCodesSetup_LT, Customer_LT, Parameter_L);

        //GLN Rechnungsempfänger
        GetEDIParticipantInvoiceGLN(INORDERSHeader_PT, EDIErrorCodesSetup_LT, Customer_LT, Parameter_L);

        //GLN Warenempfänger
        GetPArticipantConsigneeGLN(INORDERSHeader_PT, EDIErrorCodesSetup_LT, Parameter_L, CodeBuffer_L);
        //...BEDAV BL 31.01.2017

        //Auftragsart - über EDIPartner --> EDI Partner IN ORDER Order Types
        //1. EDI Partner finden, Fehler wenn keiner gefunden, Test ob EDI Partner geblockt ist
        EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(INORDERSHeader_PT."Sell-to Customer No.", 0);
        if EDIPartnerCode_L <> '' then begin
            if not EDIPartnerMgt_LC.CheckEdiPartnerBlocked(Database::"BET FN IN ORDERS Header", EDIPartnerCode_L) then
                INORDERSHeader_PT."EDI Partner Code" := EDIPartnerCode_L
            else begin
                INORDERSHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(EDIPartnerBlockedErr, EDIPartnerCode_L);
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."No Process EDI Partner", ErrorText_L, INORDERSHeader_PT.FieldCaption("EDI Partner Code"));
            end;
        end else begin
            INORDERSHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoEdiPartnerFoundErr, INORDERSHeader_PT.FieldCaption("Sell-to Customer No."), INORDERSHeader_PT."Sell-to Customer No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDERSHeader_PT.FieldCaption("EDI Partner Code"));
        end;

        //2. Order Type suchen, Fehler wenn keiner gefunden
        EDIPartnerOrderType_L := EDIPartnerMgt_LC.GetEDIPartnerOrderTypeFromINOrderType(EDIPartnerCode_L,
                                                                                        INORDERSHeader_PT."Order Type Code",
                                                                                        INORDERSHeader_PT."Order Date (internal)",
                                                                                        INORDERSHeader_PT."First Delivery Date (internal)",
                                                                                        INORDERSHeader_PT."Transfer Customer",
                                                                                        INORDERSHeader_PT."No Sales Order Relase");
        if EDIPartnerOrderType_L <> '' then
            INORDERSHeader_PT."Order Type (variable)" := EDIPartnerOrderType_L
        else begin
            INORDERSHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoOrderTypeConversionFoundErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L, INORDERSHeader_PT.FieldCaption("Sell-to Customer No."), INORDERSHeader_PT."Sell-to Customer No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDERSHeader_PT.FieldCaption("Order Type Code"));
        end;

        //Währung, codiert
        CodeBuffer_L := EDIMgt_LC.GetCurrency(INORDERSHeader_PT."Currency Code");
        if CodeBuffer_L <> '' then begin
            GLSetup_LT.Get();
            if CodeBuffer_L <> GLSetup_LT."LCY Code" then
                INORDERSHeader_PT."Currency Code (internal)" := CodeBuffer_L
            else
                INORDERSHeader_PT."Currency Code (internal)" := '';
        end else begin
            INORDERSHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INORDERSHeader_PT.FieldCaption("Currency Code"), INORDERSHeader_PT."Currency Code");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDERSHeader_PT.FieldCaption("Currency Code"));
        end;

        //Wenn Umlagerungsdebitor dann muss auf Customer der Lagerort hinterlegt sein
        // beterna BL 10.05.2017 ...
        //statt: if INORDERSHeader_PT."Transfer Customer" and (not Customer_LT.Get(INORDERSHeader_PT."Sell-to Customer No.")) or (Customer_LT."Transfer Cust. Location Code" = '') then begin
        if INORDERSHeader_PT."Transfer Customer" then
            if not Customer_LT.Get(INORDERSHeader_PT."Sell-to Customer No.") or (Customer_LT."BET FN Transfer Cust Loc Code" = '') then begin
                // ... beterna BL 10.05.2017
                INORDERSHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(EmptyOrNotFoundErr, Customer_LT.FieldCaption("BET FN Transfer Cust Loc Code"), Customer_LT.TableCaption(), Customer_LT."No.");
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDERSHeader_PT.FieldCaption("Currency Code"));
            end; //beterna BL 10.05.2017

        INORDERSHeader_PT.Modify();
        exit(not INORDERSHeader_PT."Has Error");
    end;

    local procedure CheckINORDERSLine(var INORDERSLine_PT: Record "BET FN IN Orders Line"; INORDERSHeader_PT: Record "BET FN IN ORDERS Header"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        DecimalBuffer_L: Decimal;
        NotValidErr: Label '%1 %2 not valid.', Comment = '%1 %2';
    begin
        if INORDERSLine_PT."Ignore Line" then
            exit(true);

        INORDERSLine_PT."Has Error" := false;

        EDIErrorCodesSetup_LT.Get();
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN Orders Line", INORDERSLine_PT."Document No.", INORDERSLine_PT."Line No.");

        //EAN prüfen
        if EAN_LT.Get(INORDERSLine_PT.EAN) then begin
            INORDERSLine_PT."Item No. (internal)" := EAN_LT."Item No.";
            INORDERSLine_PT."Variant Code (internal)" := EAN_LT."Variant Code";
        end else begin
            INORDERSLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INORDERSLine_PT.FieldCaption(EAN), INORDERSLine_PT.EAN);
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN Orders Line", INORDERSLine_PT."Document No.", INORDERSLine_PT."Line No.", EDIErrorCodesSetup_LT."EAN not Valid", ErrorText_L, INORDERSLine_PT.FieldCaption(EAN));
        end;

        //Bestellmenge prüfen
        if Evaluate(DecimalBuffer_L, INORDERSLine_PT."Order Quantity") and (DecimalBuffer_L >= 0) then
            INORDERSLine_PT."Order Quantity (internal)" := DecimalBuffer_L
        else begin
            INORDERSLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INORDERSLine_PT.FieldCaption("Order Quantity"), INORDERSLine_PT."Order Quantity");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN Orders Line", INORDERSLine_PT."Document No.", INORDERSLine_PT."Line No.", EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, INORDERSLine_PT.FieldCaption("Order Quantity"));
        end;

        //Nettopreis prüfen
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INORDERSLine_PT."Net Price")) and (DecimalBuffer_L >= 0) then begin
            if EDIPartner_LT.Get(INORDERSHeader_PT."EDI Partner Code") and EDIPartner_LT."Use IN ORDERS Prices" then
                INORDERSLine_PT."Net Price (internal)" := DecimalBuffer_L
            else
                INORDERSLine_PT."Net Price (internal)" := 0;
        end else begin
            INORDERSLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INORDERSLine_PT.FieldCaption("Net Price"), INORDERSLine_PT."Net Price");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN Orders Line", INORDERSLine_PT."Document No.", INORDERSLine_PT."Line No.", EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, INORDERSLine_PT.FieldCaption("Net Price"));
        end;

        //Warenausgangsdatum übertragen
        INORDERSLine_PT."Delivery Date (internal)" := INORDERSHeader_PT."First Delivery Date (internal)";

        INORDERSLine_PT.Modify();
        exit(not INORDERSLine_PT."Has Error");
    end;

    local procedure CheckAvailability(INORDERSHeader_PT: Record "BET FN IN ORDERS Header"): Boolean
    var
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        DialogMgt_LT: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        HasAtLeastOneError_L: Boolean;
        ErrorText_L: Text;
        AvailabilityCannotBeCheckedIsEmptyErr: Label 'Availability cannot be checked. %1 is empty or could not be found.', Comment = '%1';
        AvailabilityCannotBeCheckedErr: Label 'Availability couldn''t be checked in at least one line.';
        CheckingAvailabilityTxt: Label 'Checking Availability';
    begin
        EDIErrorCodesSetup_LT.Get();
        ErrorText_L := '';
        HasAtLeastOneError_L := false;

        if not EDIPartner_LT.Get(INORDERSHeader_PT."EDI Partner Code") then begin
            HasAtLeastOneError_L := true;
            ErrorText_L := StrSubstNo(AvailabilityCannotBeCheckedIsEmptyErr, INORDERSHeader_PT.FieldCaption("EDI Partner Code"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDERSHeader_PT.FieldCaption("EDI Partner Code"));
        end;

        INORDERSLine_LT.Reset();
        INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_PT."No.");
        INORDERSLine_LT.ModifyAll("Available Quantity", 0);
        INORDERSLine_LT.ModifyAll("Not Available Quantity", 0);
        if INORDERSLine_LT.FindSet(true) then begin

            DialogMgt_LT.OpenDialog(INORDERSLine_LT.Count(), CheckingAvailabilityTxt);

            repeat
                if not EDIPartner_LT."Check Availability IN ORDERS" then
                    INORDERSLine_LT."Available Quantity" := INORDERSLine_LT."Order Quantity (internal)"
                else
                    if not CheckAvailabilityPerLine(INORDERSHeader_PT, INORDERSLine_LT) then begin
                        HasAtLeastOneError_L := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Error in Lines", AvailabilityCannotBeCheckedErr, '');
                    end;
                INORDERSLine_LT.Modify();

                DialogMgt_LT.UpdateDialog(0);

            until INORDERSLine_LT.Next() = 0;

            DialogMgt_LT.CloseDialog();
        end;

        exit(not HasAtLeastOneError_L);
    end;

    local procedure CheckAvailabilityPerLine(INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; var INORDERSLine_PT: Record "BET FN IN Orders Line"): Boolean
    var
        OrderType_LT: Record "BET FN Order Type";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemVariant_LT: Record "Item Variant";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        CheckAvailability_L: Boolean;
        HasAtLeastOneError_L: Boolean;
        AvailableQty_L: Decimal;
        ErrorText_L: Text;
        AvailabilityCannotBeCheckedIsEmptyErr: Label 'Availability cannot be checked. %1 is empty or could not be found.', Comment = '%1';
    begin
        // BEDAV BL 06.05.2016 ...
        if INORDERSLine_PT."Ignore Line" then
            exit(true);
        // ... BEDAV BL 06.05.2016

        //BEDAV BL 11.04.2016
        ErrorText_L := '';
        EDIErrorCodesSetup_LT.Get();

        if OrderType_LT.Get(OrderType_LT.Type::Sale, INORDERSHeader_PT."Order Type (variable)") then
            CheckAvailability_L := OrderType_LT."Check Availability"
        else begin
            HasAtLeastOneError_L := true;
            ErrorText_L := StrSubstNo(AvailabilityCannotBeCheckedIsEmptyErr, INORDERSHeader_PT."Order Type (variable)");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN Orders Line", INORDERSHeader_PT."No.", INORDERSLine_PT."Line No.", EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, INORDERSHeader_PT.FieldCaption("Order Type (variable)"));
        end;

        if not CheckAvailability_L then
            INORDERSLine_PT."Available Quantity" := INORDERSLine_PT."Order Quantity (internal)"
        else begin
            if not ItemVariant_LT.Get(INORDERSLine_PT."Item No. (internal)", INORDERSLine_PT."Variant Code (internal)") then begin
                HasAtLeastOneError_L := true;
                ErrorText_L := StrSubstNo(AvailabilityCannotBeCheckedIsEmptyErr, INORDERSLine_PT.FieldCaption("Variant Code (internal)"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN Orders Line", INORDERSHeader_PT."No.", INORDERSLine_PT."Line No.", EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, INORDERSLine_PT.FieldCaption("Variant Code (internal)"));
            end;
            if (not FashionSetup_LT.Get()) and (FashionSetup_LT."Central Warehouse Whole Sale" = '') then begin
                HasAtLeastOneError_L := true;
                ErrorText_L := StrSubstNo(AvailabilityCannotBeCheckedIsEmptyErr, FashionSetup_LT.FieldCaption("Central Warehouse Whole Sale"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN Orders Line", INORDERSHeader_PT."No.", INORDERSLine_PT."Line No.", EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, INORDERSHeader_PT.FieldCaption("Order Type (variable)"));
            end;

            if not HasAtLeastOneError_L then begin //BEDAV BL 04.08.2016
                                                   //Mengen füllen, wenn berechnet
                AvailableQty_L := AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_LT, INORDERSLine_PT."Delivery Date (internal)", FashionSetup_LT."Central Warehouse Whole Sale");
                if AvailableQty_L >= INORDERSLine_PT."Order Quantity (internal)" then
                    INORDERSLine_PT."Available Quantity" := INORDERSLine_PT."Order Quantity (internal)"
                else
                    if AvailableQty_L > 0 then begin
                        INORDERSLine_PT."Available Quantity" := AvailableQty_L;
                        INORDERSLine_PT."Not Available Quantity" := INORDERSLine_PT."Order Quantity (internal)" - INORDERSLine_PT."Available Quantity";
                    end else
                        INORDERSLine_PT."Not Available Quantity" := INORDERSLine_PT."Order Quantity (internal)";
            end; //BEDAV BL 04.08.2016
        end;

        INORDERSLine_PT."Has Error" := INORDERSLine_PT."Has Error" or HasAtLeastOneError_L;

        exit(not HasAtLeastOneError_L);
    end;

    procedure BatchProcessInORDERS(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; FileImport_P: Boolean): Boolean
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        ProcessINORDERSTxt: Label 'Process IN ORDERS Documents: ';
    begin
        //Stapelverarbeitung IN ORDERS

        if INORDERSHeader_PT.FindSet(true) then begin
            if not HideDialog_G then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(INORDERSHeader_PT.Count(), ProcessINORDERSTxt);
            end;

            HideDialog_L := HideDialog_G;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);

                SetHideDialog(true);
                StartProcessInORDERS(INORDERSHeader_PT, FileImport_P);
                SetHideDialog(HideDialog_L);

            until INORDERSHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end;
    end;

    procedure StartProcessInORDERS(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; FileImport_P: Boolean)
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Verarbeitung enthält ein COMMIT !!!!
        if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, FileImport_P, HideDialog_G) then begin
            INORDERSHeader_LT.Get(INORDERSHeader_PT."No.");
            INORDERSHeader_LT."Has Error" := true;

            EDIErrorCodesSetup_LT.Get();
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_LT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", GetLastErrorText(), '');

            INORDERSHeader_LT.Modify();
        end;
    end;

    procedure ProcessInORDERS(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; FileImport_P: Boolean): Boolean
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        NoProcessOnFileImportErr: Label 'No Process on File Import %1.', Comment = '%1';
        INORDERSAlreadyProcessedErr: Label 'IN ORDERS %1 has already been processed.', Comment = '%1';
    begin
        //Verarbeitung einer IN ORDERS
        if not CheckINORDERS(INORDERSHeader_PT) then begin
            if GuiAllowed() and not HideDialog_G then
                Message(StrSubstNo(NoProcessOnFileImportErr, INORDERSHeader_PT."No."));

            exit(false);
        end;

        EDIPartner_LT.Get(INORDERSHeader_PT."EDI Partner Code");

        //Prüfen auf automatische Verarbeitung
        if FileImport_P and
           not EDIPartnerMgt_LC.CheckEdiPartnerAdhocImport(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."EDI Partner Code")
        then begin
            if GuiAllowed() and
               not HideDialog_G
            then
                Message(NoProcessOnFileImportErr);

            exit(false);
        end;

        //Prüfen ob IN ORDER, dass IN ORDERS noch nicht verarbeitet wurde
        if INORDERSHeader_PT."Document created" then
            if GuiAllowed() and not HideDialog_G then
                Message(INORDERSAlreadyProcessedErr, INORDERSHeader_PT."No.")
            else
                Error(INORDERSAlreadyProcessedErr, INORDERSHeader_PT."No.");

        exit(CreateSalesOrderFromINORDERS(INORDERSHeader_PT));
    end;

    local procedure CreateSalesOrderFromINORDERS(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ReleaseSalesDocumentFN_LC: Codeunit "BET FN Release Sales Doc FN";
        CreatingDocumentTxt: Label 'Creating Document';
    begin
        CreateSalesHeaderFromINORDERS(SalesHeader_LT, INORDERSHeader_PT);

        INORDERSLine_LT.Reset();
        INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_PT."No.");
        if INORDERSLine_LT.FindSet(true) then begin
            DialogMgt_LC.OpenDialog(INORDERSLine_LT.Count(), CreatingDocumentTxt);
            repeat
                CreateSalesLineFromINORDERS(SalesHeader_LT, INORDERSLine_LT, INORDERSHeader_PT);
                DialogMgt_LC.UpdateDialog(0);
            until INORDERSLine_LT.Next() = 0;
        end;

        INORDERSHeader_PT."Document created" := true;
        INORDERSHeader_PT."Document Creation Date" := WorkDate();
        INORDERSHeader_PT."Document Creation Time" := Time();
        INORDERSHeader_PT."Document Type" := SalesHeader_LT."Document Type";
        INORDERSHeader_PT."Document No." := SalesHeader_LT."No.";
        INORDERSHeader_PT.Modify();

        INORDERSLine_LT.Reset();
        INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_PT."No.");
        INORDERSLine_LT.ModifyAll("Document created", true);

        DialogMgt_LC.CloseDialog();

        Commit();

        if not INORDERSHeader_PT."No Sales Order Relase" then begin
            Clear(ReleaseSalesDocumentFN_LC);
            if not ReleaseSalesDocumentFN_LC.Run(SalesHeader_LT) then begin
                INORDERSHeader_PT."Has Error" := true;
                INORDERSHeader_PT."Error Text" := CopyStr(GetLastErrorText(), 1, MaxStrLen(INORDERSHeader_PT."Error Text"));
                INORDERSHeader_PT.Modify();
            end;
        end;

        exit(true);
    end;

    local procedure CreateSalesHeaderFromINORDERS(var SalesHeader_PT: Record "Sales Header"; var INORDERSHeader_PT: Record "BET FN IN ORDERS Header")
    var
        Customer_LT: Record Customer;
    begin
        SalesHeader_PT.Init();
        SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::Order;
        SalesHeader_PT."No." := '';
        SalesHeader_PT.Insert(true);

        SalesHeader_PT.SetHideValidationDialog(true); //BEDAV BL 13.07.2016

        SalesHeader_PT.Validate("Sell-to Customer No.", INORDERSHeader_PT."Sell-to Customer No.");
        if not (INORDERSHeader_PT."Bill-to Customer No." in ['', INORDERSHeader_PT."Sell-to Customer No."]) then
            SalesHeader_PT.Validate("Bill-to Customer No.", INORDERSHeader_PT."Bill-to Customer No.");

        SalesHeader_PT.Validate("Order Date", INORDERSHeader_PT."Order Date (internal)");
        SalesHeader_PT.Validate("Shipment Date", INORDERSHeader_PT."First Delivery Date (internal)");
        SalesHeader_PT.Validate("Currency Code", INORDERSHeader_PT."Currency Code (internal)");
        SalesHeader_PT.Validate("External Document No.", INORDERSHeader_PT."Order No.");

        if INORDERSHeader_PT."Ship-to Code" <> '' then
            SalesHeader_PT.Validate("Ship-to Code", INORDERSHeader_PT."Ship-to Code")
        else begin
            //BEDAV SCH BL 31.01.2017... wg. Standardlieferanschrift am Debitor
            if SalesHeader_PT."Ship-to Code" <> '' then
                SalesHeader_PT.Validate("Ship-to Code", '');
            //...BEDAV SCH BL 31.01.2017
            SalesHeader_PT."Ship-to Name" := CopyStr(INORDERSHeader_PT."Consignee Name", 1, MaxStrLen(SalesHeader_PT."Ship-to Name"));
            SalesHeader_PT."Ship-to Address" := CopyStr(INORDERSHeader_PT."Consignee Address", 1, MaxStrLen(SalesHeader_PT."Ship-to Address"));
            SalesHeader_PT."Ship-to City" := CopyStr(INORDERSHeader_PT."Consignee City", 1, MaxStrLen(SalesHeader_PT."Ship-to City"));
            SalesHeader_PT."Ship-to Post Code" := CopyStr(INORDERSHeader_PT."Consignee Post Code", 1, MaxStrLen(SalesHeader_PT."Ship-to Post Code"));
        end;

        if SalesHeader_PT."BET FN Transfer Customer" <> INORDERSHeader_PT."Transfer Customer" then begin
            SalesHeader_PT."BET FN Transfer Customer" := INORDERSHeader_PT."Transfer Customer";
            if SalesHeader_PT."BET FN Transfer Customer" then begin
                Customer_LT.Get(INORDERSHeader_PT."Sell-to Customer No.");
                SalesHeader_PT."BET FN Transfer Cust Loc Code" := Customer_LT."BET FN Transfer Cust Loc Code";
            end else
                SalesHeader_PT."BET FN Transfer Cust Loc Code" := '';
        end;

        SalesHeader_PT."BET FN Order Type Variable" := INORDERSHeader_PT."Order Type (variable)";

        SalesHeader_PT."BET FN Source Type" := Database::"BET FN IN ORDERS Header";
        SalesHeader_PT."BET FN Source Subtype" := 0;
        SalesHeader_PT."BET FN Source No" := INORDERSHeader_PT."No.";

        SalesHeader_PT.Modify();
    end;

    local procedure CreateSalesLineFromINORDERS(SalesHeader_PT: Record "Sales Header"; INORDERSLine_PT: Record "BET FN IN Orders Line"; INORDERSHeader_PT: Record "BET FN IN ORDERS Header")
    var
        SalesLine_LT: Record "Sales Line";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        NextLineNo_L: Integer;
    begin
        if INORDERSLine_PT."Ignore Line" then
            exit;

        //Zeilennummer ermitteln
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.LockTable();
        if SalesLine_LT.FindLast() then
            NextLineNo_L := SalesLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        SalesLine_LT.Init();
        SalesLine_LT."Document Type" := SalesHeader_PT."Document Type";
        SalesLine_LT."Document No." := SalesHeader_PT."No.";
        SalesLine_LT."Line No." := NextLineNo_L;
        SalesLine_LT.SetHideValidationDialog(true); //BEDAV BL 13.07.2016

        SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.Validate("BET FN EAN Code", INORDERSLine_PT.EAN);

        SalesLine_LT.Validate(Quantity, INORDERSLine_PT."Available Quantity" + INORDERSLine_PT."Not Available Quantity");
        SalesLine_LT.Validate("Shipment Date", INORDERSLine_PT."Delivery Date (internal)");

        if INORDERSLine_PT."Not Available Quantity" <> 0 then begin
            SalesLine_LT.Validate("BET FN Canceled Quantity", INORDERSLine_PT."Not Available Quantity");
            EDISetup_LT.Get();
            EDISetup_LT.TestField("Cancel Reason Not Avail. Qty."); //BEDAV BL 22.07.2016
            SalesLine_LT."BET FN Cancel Reason Code" := EDISetup_LT."Cancel Reason Not Avail. Qty.";
        end;

        EDIPartner_LT.Get(INORDERSHeader_PT."EDI Partner Code");
        if EDIPartner_LT."Use IN ORDERS Prices" then
            SalesLine_LT.Validate("Unit Price", INORDERSLine_PT."Net Price (internal)");

        SalesLine_LT.Insert(true);
    end;

    /// <summary>
    /// Get Sell-to Customer from GLN Buyer
    /// </summary>
    /// <param name="INORDERSHeader_PT"></param>
    /// <param name="EDIErrorCodesSetup_LT"></param>
    /// <param name="Customer"></param>
    /// <param name="Parameter"></param>
    local procedure GetEDIParticipantCustomerGLN(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; var EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; var Customer: Record Customer; var Parameter: Code[10])
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
        ErrorText_L: Text;
    begin
        IsHandled := false;
        OnBeforeGetEDIParticipantCustomerGLN(INORDERSHeader_PT, Customer, Parameter, IsHandled);
        if IsHandled then
            exit;

        if not EDIMgt_LC.GetInternalParticipantNo4(INORDERSHeader_PT."GLN Customer", 1, Parameter, INORDERSHeader_PT."Sell-to Customer No.", ErrorText_L) then begin
            INORDERSHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup."IN ORDERS GLN Not Valid", ErrorText_L, INORDERSHeader_PT.FieldCaption("GLN Customer"));
        end else begin
            Customer.Get(INORDERSHeader_PT."Sell-to Customer No.");
            if not EDIMgt_LC.CheckCustomerForOrderImport(Customer, false, Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0) then //BEDAV BL 02.01.2017 statt: "IN ORDERS Line", "Document No."
                INORDERSHeader_PT."Has Error" := true;
        end;
    end;

    /// <summary>
    /// Get Bill-to Customer INORDER from GLN Invoice Recipient
    /// </summary>
    /// <param name="INORDERSHeader_PT"></param>
    /// <param name="EDIErrorCodesSetup"></param>
    /// <param name="Customer"></param>
    /// <param name="Parameter"></param>
    local procedure GetEDIParticipantInvoiceGLN(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; var EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; var Customer: Record Customer; var Parameter: Code[10])
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        OnBeforeGetEDIParticipantInvoiceGLN(INORDERSHeader_PT, Customer, Parameter, IsHandled);
        if IsHandled then
            exit;
        if INORDERSHeader_PT."GLN Invoice Recipient" <> '' then
            if not EDIMgt_LC.GetInternalParticipantNo4(INORDERSHeader_PT."GLN Invoice Recipient", 1, Parameter, INORDERSHeader_PT."Bill-to Customer No.", ErrorText_L) then begin
                INORDERSHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup."IN ORDERS GLN Not Valid", ErrorText_L, INORDERSHeader_PT.FieldCaption("GLN Invoice Recipient"));
            end else begin
                Customer.Get(INORDERSHeader_PT."Bill-to Customer No.");
                if not EDIMgt_LC.CheckCustomerForOrderImport(Customer, true, Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0) then //BEDAV BL 02.01.2017 statt: "IN ORDERS Line", "Document No."
                    INORDERSHeader_PT."Has Error" := true;
            end;
    end;

    /// <summary>
    /// Get Ship-to Code from GLN Consignee
    /// </summary>
    /// <param name="INORDERSHeader"></param>
    /// <param name="EDIErrorCodesSetup"></param>
    /// <param name="Parameter"></param>
    /// <param name="CodeBuffer_L"></param>
    local procedure GetPArticipantConsigneeGLN(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; var Parameter: Code[10]; var CodeBuffer_L: Code[10])
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        CannotBeEmptyErr: Label '%1 cannot be empty, if %2 is empty.', Comment = '%1 %2';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        OnBeforeGetPArticipantConsigneeGLN(INORDERSHeader, Parameter, IsHandled);
        If IsHandled then
            exit;
        if INORDERSHeader."GLN Consignee" <> '' then begin
            if EDIMgt_LC.GetInternalParticipantNo3(INORDERSHeader."GLN Consignee", 3, Parameter, INORDERSHeader."Sell-to Customer No.", CodeBuffer_L, ErrorText_L) then
                INORDERSHeader."Ship-to Code" := CodeBuffer_L
            else begin
                INORDERSHeader."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader."No.", 0, EDIErrorCodesSetup."IN ORDERS GLN Not Valid", ErrorText_L, INORDERSHeader.FieldCaption("GLN Consignee"));
            end;
        end else begin
            //BEDAV BL 31.01.2017...
            if INORDERSHeader."Consignee Name" = '' then begin
                INORDERSHeader."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, INORDERSHeader.FieldCaption("Consignee Name"), INORDERSHeader.FieldCaption("GLN Consignee"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader."No.", 0, EDIErrorCodesSetup."Default Error Code", ErrorText_L, INORDERSHeader.FieldCaption("Consignee Name"));
            end;
            if INORDERSHeader."Consignee Address" = '' then begin
                INORDERSHeader."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, INORDERSHeader.FieldCaption("Consignee Address"), INORDERSHeader.FieldCaption("GLN Consignee"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader."No.", 0, EDIErrorCodesSetup."Default Error Code", ErrorText_L, INORDERSHeader.FieldCaption("Consignee Address"));
            end;
            if INORDERSHeader."Consignee City" = '' then begin
                INORDERSHeader."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, INORDERSHeader.FieldCaption("Consignee City"), INORDERSHeader.FieldCaption("GLN Consignee"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader."No.", 0, EDIErrorCodesSetup."Default Error Code", ErrorText_L, INORDERSHeader.FieldCaption("Consignee City"));
            end;
            if INORDERSHeader."Consignee Post Code" = '' then begin
                INORDERSHeader."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, INORDERSHeader.FieldCaption("Consignee Post Code"), INORDERSHeader.FieldCaption("GLN Consignee"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader."No.", 0, EDIErrorCodesSetup."Default Error Code", ErrorText_L, INORDERSHeader.FieldCaption("Consignee Post Code"));
            end;
        end;
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure SetIgnoreLine(var InOrdersLine_PT: Record "BET FN IN Orders Line"; SetIgnore_P: Boolean)
    begin
        //BEDAV BL 06.05.2016 (HB AxS 01.04.14)
        if InOrdersLine_PT.FindSet(true) then
            repeat
                InOrdersLine_PT.TestField("Document created", false);
                InOrdersLine_PT."Ignore Line" := SetIgnore_P;
                InOrdersLine_PT.Modify();
            until InOrdersLine_PT.Next() = 0;
    end;

    procedure UpdateEAN(InOrdersLine_PT: Record "BET FN IN Orders Line")
    var
        EAN_LT: Record "BET FN EAN";
    begin
        //BEDAV BL 06.05.2016 (HB AxS 01.04.14)
        InOrdersLine_PT.TestField("Document created", false);
        InOrdersLine_PT.TestField("Ignore Line", false);

        if Page.RunModal(0, EAN_LT) = Action::LookupOK then begin
            InOrdersLine_PT.EAN := EAN_LT.Code;
            InOrdersLine_PT.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEDIParticipantCustomerGLN(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var Customer: Record Customer; var Parameter: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEDIParticipantInvoiceGLN(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var Customer: Record Customer; var Parameter: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPArticipantConsigneeGLN(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var Parameter: Code[10]; var IsHandled: Boolean)
    begin
    end;
}