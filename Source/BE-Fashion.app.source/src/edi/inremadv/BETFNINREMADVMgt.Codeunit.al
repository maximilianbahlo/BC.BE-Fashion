/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5138652 "BET FN IN REMADV Mgt"
{

    trigger OnRun()
    begin
    end;

    [Obsolete('#27999 Pending removal - Replaced by procedure ImportFromFile2', '23.0')]
    procedure ImportFromFile(FileName_P: Text[250])
    var
        INREMADVHeader_LT: Record "BET FN IN REMADV Header";
        INREMADVHeaderBuffer_LT: Record "BET FN IN REMADV Header";
        INREMADVLine_LT: Record "BET FN IN REMADV Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempINREMADVHeader_LTT: Record "BET FN IN REMADV Header" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyHeader_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeySum_L: Text[6];
        Window_L: Dialog;
        Line_L: Text[1024];
        LineIndex_L: Integer;
        RecordKey_L: Text[6];
        NextLineNo_L: Integer;
        PreviousRecordKey_L: Text[6];
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        ImportFromFileTxt: Label 'Import from file';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEREM';
        ConstKeyHeader_L := 'REMKOP';
        ConstKeyLine_L := 'REMPOS';
        ConstKeySum_L := 'REMSUM';

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            if GuiAllowed() then
                Window_L.Open(ImportFromFileTxt + '@1@@@@@@@@@@@@@@@@@@@@');

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyHeader_L)) or
                       ((PreviousRecordKey_L = ConstKeyHeader_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L in [ConstKeyLine_L, ConstKeySum_L, ConstKeyHeader_L])) or
                       ((PreviousRecordKey_L = ConstKeySum_L) and (RecordKey_L = ConstKeyHeader_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), 15);
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN REMADV Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;

                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INREMADVHeaderBuffer_LT.Init();
                            INREMADVHeaderBuffer_LT."Import Date" := Today();
                            INREMADVHeaderBuffer_LT."Import Time" := Time();
                            INREMADVHeaderBuffer_LT."File Name" := FileName_P;
                            INREMADVHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INREMADVHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INREMADVHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                        end;
                    ConstKeyHeader_L:
                        begin
                            INREMADVHeader_LT.Init();
                            INREMADVHeader_LT.TransferFields(INREMADVHeaderBuffer_LT);
                            INREMADVHeader_LT.Insert(true);

                            TempINREMADVHeader_LTT.Init();
                            TempINREMADVHeader_LTT.TransferFields(INREMADVHeader_LT);
                            TempINREMADVHeader_LTT.Insert();

                            NextLineNo_L := 10000;

                            INREMADVHeader_LT."Record Key 2" := RecordKey_L;
                            INREMADVHeader_LT."Payment Advice No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Payment Advice Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Payment Period" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."ILN Payee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."ILN Payer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Vendor No. Association" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Currency Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT.Modify();
                        end;
                    ConstKeyLine_L:
                        begin
                            INREMADVLine_LT.Init();
                            INREMADVLine_LT."Document No." := INREMADVHeader_LT."No.";
                            INREMADVLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INREMADVLine_LT."Record Key" := RecordKey_L;
                            INREMADVLine_LT."REMADV Document Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."REMADV Document No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Amount Due/Amount payable" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Position Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT.Discount := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT.Commission := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."REMADV Document Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."REMADV Valuta Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Payment Reference" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."ILN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."ILN Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Customer No. Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Customer No. Association" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT.Insert();
                        end;
                    ConstKeySum_L:
                        begin
                            INREMADVHeader_LT."Record Key 3" := RecordKey_L;
                            INREMADVHeader_LT."Amount Remitted" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Total Discount Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Total Commission Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT.Modify();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), 15);
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN REMADV Header", EDIEventJournal_LT."Event No.");
                    end;
                end;

                if GuiAllowed() then
                    Window_L.Update(1, Round(ImportFileList.Count() / ImportFileList.Count() * 10000, 1));
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', 15);
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, 15);

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempINREMADVHeader_LTT.Reset();
        if TempINREMADVHeader_LTT.Find('-') then
            repeat
                INREMADVHeader_LT.Get(TempINREMADVHeader_LTT."No.");
                CheckINREMADV(INREMADVHeader_LT);
            until TempINREMADVHeader_LTT.Next() = 0;
    end;

    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        INREMADVHeader_LT: Record "BET FN IN REMADV Header";
        INREMADVHeaderBuffer_LT: Record "BET FN IN REMADV Header";
        INREMADVLine_LT: Record "BET FN IN REMADV Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempINREMADVHeader_LTT: Record "BET FN IN REMADV Header" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyHeader_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeySum_L: Text[6];
        Window_L: Dialog;
        Line_L: Text[1024];
        LineIndex_L: Integer;
        RecordKey_L: Text[6];
        NextLineNo_L: Integer;
        PreviousRecordKey_L: Text[6];
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        ImportFromFileTxt: Label 'Import from file';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEREM';
        ConstKeyHeader_L := 'REMKOP';
        ConstKeyLine_L := 'REMPOS';
        ConstKeySum_L := 'REMSUM';

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            if GuiAllowed() then
                Window_L.Open(ImportFromFileTxt + '@1@@@@@@@@@@@@@@@@@@@@');

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyHeader_L)) or
                       ((PreviousRecordKey_L = ConstKeyHeader_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L in [ConstKeyLine_L, ConstKeySum_L, ConstKeyHeader_L])) or
                       ((PreviousRecordKey_L = ConstKeySum_L) and (RecordKey_L = ConstKeyHeader_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), 15);
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN REMADV Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;

                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INREMADVHeaderBuffer_LT.Init();
                            INREMADVHeaderBuffer_LT."Import Date" := Today();
                            INREMADVHeaderBuffer_LT."Import Time" := Time();
                            INREMADVHeaderBuffer_LT."File Name" := FileName_P;
                            INREMADVHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INREMADVHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INREMADVHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                        end;
                    ConstKeyHeader_L:
                        begin
                            INREMADVHeader_LT.Init();
                            INREMADVHeader_LT.TransferFields(INREMADVHeaderBuffer_LT);
                            INREMADVHeader_LT.Insert(true);

                            TempINREMADVHeader_LTT.Init();
                            TempINREMADVHeader_LTT.TransferFields(INREMADVHeader_LT);
                            TempINREMADVHeader_LTT.Insert();

                            NextLineNo_L := 10000;

                            INREMADVHeader_LT."Record Key 2" := RecordKey_L;
                            INREMADVHeader_LT."Payment Advice No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Payment Advice Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Payment Period" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."ILN Payee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."ILN Payer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Vendor No. Association" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Currency Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT.Modify();
                        end;
                    ConstKeyLine_L:
                        begin
                            INREMADVLine_LT.Init();
                            INREMADVLine_LT."Document No." := INREMADVHeader_LT."No.";
                            INREMADVLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INREMADVLine_LT."Record Key" := RecordKey_L;
                            INREMADVLine_LT."REMADV Document Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."REMADV Document No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Amount Due/Amount payable" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Position Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT.Discount := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT.Commission := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."REMADV Document Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."REMADV Valuta Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Payment Reference" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."ILN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."ILN Invoice Recipient" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Customer No. Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT."Customer No. Association" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVLine_LT.Insert();
                        end;
                    ConstKeySum_L:
                        begin
                            INREMADVHeader_LT."Record Key 3" := RecordKey_L;
                            INREMADVHeader_LT."Amount Remitted" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Total Discount Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT."Total Commission Amount" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INREMADVHeader_LT.Modify();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), 15);
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN REMADV Header", EDIEventJournal_LT."Event No.");
                    end;
                end;

                if GuiAllowed() then
                    Window_L.Update(1, Round(ImportFileList.Count() / ImportFileList.Count() * 10000, 1));
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', 15);
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, 15);

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempINREMADVHeader_LTT.Reset();
        if TempINREMADVHeader_LTT.Find('-') then
            repeat
                INREMADVHeader_LT.Get(TempINREMADVHeader_LTT."No.");
                CheckINREMADV(INREMADVHeader_LT);
            until TempINREMADVHeader_LTT.Next() = 0;
    end;

    procedure CheckINREMADV(var INREMADVHeader_PT: Record "BET FN IN REMADV Header"): Boolean
    var
        EDIParticipant_LT: Record "BET FN Job Queue Entry Cockpit";
        INREMADVLine_LT: Record "BET FN IN REMADV Line";
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        GLSetup_LT: Record "General Ledger Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DateBuffer_L: Date;
        CodeBuffer_L: Code[10];
        HasAtLeastOneError_L: Boolean;
        DecimalBuffer_L: Decimal;
        ExistingTxt: Label ' existing';
        NotExistingTxt: Label ' not existing';
        ThereAreSeveralDocumentsWithNoErr: Label 'There are several documents with No. ';
        NoLinesFoundErr: Label 'No lines found';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
    begin
        // Prüfung Kopfdaten
        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INREMADVHeader_PT."Payment Advice Date");
        if StrLen(INREMADVHeader_PT."Payment Advice Date") = 8 then
            INREMADVHeader_PT."Payment Advice Date (internal)" := DateBuffer_L
        else begin
            INREMADVHeader_PT."Has Error" := true;
            INREMADVHeader_PT."Error Text" := INREMADVHeader_PT.FieldCaption("Payment Advice Date");
            INREMADVHeader_PT.Modify();
            exit(false);
        end;

        if not (EDIParticipant_LT.Get(INREMADVHeader_PT."ILN Payee")) then begin
            INREMADVHeader_PT."Has Error" := true;
            INREMADVHeader_PT."Error Text" := INREMADVHeader_PT.FieldCaption("ILN Payee");
            INREMADVHeader_PT.Modify();
            exit(false);
        end;

        if not (EDIParticipant_LT.Get(INREMADVHeader_PT."ILN Payer")) then begin
            INREMADVHeader_PT."Has Error" := true;
            INREMADVHeader_PT."Error Text" := INREMADVHeader_PT.FieldCaption("ILN Payer");
            INREMADVHeader_PT.Modify();
            exit(false);
        end;

        CodeBuffer_L := EDIMgt_LC.GetCurrency(INREMADVHeader_PT."Currency Code");
        if CodeBuffer_L <> '' then begin
            GLSetup_LT.Get();
            if CodeBuffer_L <> GLSetup_LT."LCY Code" then
                INREMADVHeader_PT."Currency Code (internal)" := CodeBuffer_L
            else
                INREMADVHeader_PT."Currency Code (internal)" := '';
        end else begin
            INREMADVHeader_PT."Has Error" := true;
            INREMADVHeader_PT."Error Text" := INREMADVHeader_PT.FieldCaption("Currency Code");
            INREMADVHeader_PT.Modify();
            exit(false);
        end;

        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INREMADVHeader_PT."Amount Remitted")) and (DecimalBuffer_L >= 0) then
            INREMADVHeader_PT."Amount Remitted (internal)" := DecimalBuffer_L
        else begin
            INREMADVHeader_PT."Has Error" := true;
            INREMADVHeader_PT."Error Text" := INREMADVHeader_PT.FieldCaption("Amount Remitted");
            INREMADVHeader_PT.Modify();
            exit(false);
        end;

        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INREMADVHeader_PT."Total Discount Amount")) and (DecimalBuffer_L >= 0) then
            INREMADVHeader_PT."Total Disc. Amount (internal)" := DecimalBuffer_L
        else begin
            INREMADVHeader_PT."Has Error" := true;
            INREMADVHeader_PT."Error Text" := INREMADVHeader_PT.FieldCaption("Total Discount Amount");
            INREMADVHeader_PT.Modify();
            exit(false);
        end;

        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INREMADVHeader_PT."Total Commission Amount")) and (DecimalBuffer_L >= 0) then
            INREMADVHeader_PT."Total Com. Amount (internal)" := DecimalBuffer_L
        else begin
            INREMADVHeader_PT."Has Error" := true;
            INREMADVHeader_PT."Error Text" := INREMADVHeader_PT.FieldCaption("Total Commission Amount");
            INREMADVHeader_PT.Modify();
            exit(false);
        end;

        // Prüfung Zeilen
        INREMADVLine_LT.Reset();
        INREMADVLine_LT.SetRange("Document No.", INREMADVHeader_PT."No.");
        if INREMADVLine_LT.Find('-') then begin
            repeat
                if INREMADVLine_LT."REMADV Valuta Date" <> '' then begin
                    DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INREMADVLine_LT."REMADV Valuta Date");
                    if StrLen(INREMADVLine_LT."REMADV Valuta Date") = 8 then
                        INREMADVLine_LT."REMADV Valuta Date (internal)" := DateBuffer_L
                    else begin
                        INREMADVLine_LT."Has Error" := true;
                        INREMADVLine_LT."Error Text" := INREMADVLine_LT.FieldCaption("REMADV Valuta Date");
                        INREMADVLine_LT.Modify();
                        exit(false);
                    end;
                end;

                if not EDIParticipant_LT.Get(INREMADVLine_LT."ILN Invoice Recipient") then begin
                    INREMADVLine_LT."Has Error" := true;
                    INREMADVLine_LT."Error Text" := INREMADVLine_LT.FieldCaption("ILN Invoice Recipient");
                    INREMADVLine_LT.Modify();
                    exit(false);
                end;

                SalesHeader_LT.Reset();
                SalesHeader_LT.SetCurrentKey("Document Type", "Sell-to Customer No.", "No.");
                case INREMADVLine_LT."REMADV Document Type" of
                    '380':
                        begin
                            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Invoice);
                            SalesHeader_LT.SetFilter("No.", '%1', '*/' + INREMADVLine_LT."REMADV Document No.");
                            SalesInvoiceHeader_LT.Reset();
                            SalesInvoiceHeader_LT.SetCurrentKey("Sell-to Customer No.", "No.");
                            SalesInvoiceHeader_LT.SetRange("Sell-to Customer No.", INREMADVLine_LT."Sell-to Customer No.");
                            SalesInvoiceHeader_LT.SetFilter("No.", '%1', '*/' + INREMADVLine_LT."REMADV Document No.");
                        end;
                    '381':
                        begin
                            SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::"Credit Memo");
                            SalesHeader_LT.SetFilter("No.", '%1', '*/' + INREMADVLine_LT."REMADV Document No.");
                            SalesCrMemoHeader_LT.Reset();
                            SalesCrMemoHeader_LT.SetCurrentKey("Sell-to Customer No.", "No.");
                            SalesCrMemoHeader_LT.SetRange("Sell-to Customer No.", INREMADVLine_LT."Sell-to Customer No.");
                            SalesCrMemoHeader_LT.SetFilter("No.", '%1', '*/' + INREMADVLine_LT."REMADV Document No.");
                        end;
                end;
                SalesHeader_LT.SetRange("Sell-to Customer No.", INREMADVLine_LT."Sell-to Customer No.");

                if SalesHeader_LT.FindFirst() then begin
                    INREMADVLine_LT."Has Error" := true;
                    INREMADVLine_LT."Error Text" := SalesHeader_LT.TableCaption() + ExistingTxt;
                    INREMADVLine_LT.Modify();
                    exit(false);
                end;

                if INREMADVLine_LT."REMADV Document Type" = '380' then begin
                    if not SalesInvoiceHeader_LT.FindFirst() then begin
                        INREMADVLine_LT."Has Error" := true;
                        INREMADVLine_LT."Error Text" := SalesInvoiceHeader_LT.TableCaption() + NotExistingTxt;
                        INREMADVLine_LT.Modify();
                        exit(false);
                    end;
                    if SalesInvoiceHeader_LT.Count() > 1 then begin
                        INREMADVLine_LT."Has Error" := true;
                        INREMADVLine_LT."Error Text" := ThereAreSeveralDocumentsWithNoErr + INREMADVLine_LT."REMADV Document No.";
                        INREMADVLine_LT.Modify();
                        exit(false);
                    end;
                end;

                if INREMADVLine_LT."REMADV Document Type" = '381' then begin
                    if SalesCrMemoHeader_LT.FindFirst() then begin
                        INREMADVLine_LT."Has Error" := true;
                        INREMADVLine_LT."Error Text" := SalesCrMemoHeader_LT.TableCaption() + NotExistingTxt;
                        INREMADVLine_LT.Modify();
                        exit(false);
                    end;
                    if SalesCrMemoHeader_LT.Count() > 1 then begin
                        INREMADVLine_LT."Has Error" := true;
                        INREMADVLine_LT."Error Text" := ThereAreSeveralDocumentsWithNoErr + INREMADVLine_LT."REMADV Document No.";
                        INREMADVLine_LT.Modify();
                        exit(false);
                    end;
                end;

                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INREMADVLine_LT."Amount Due/Amount payable")) and
                   (DecimalBuffer_L >= 0)
                then
                    INREMADVLine_LT."Amount Due/Am. pay. (internal)" := DecimalBuffer_L
                else begin
                    INREMADVHeader_PT."Has Error" := true;
                    INREMADVHeader_PT."Error Text" := INREMADVLine_LT.FieldCaption("Amount Due/Amount payable");
                    INREMADVHeader_PT.Modify();
                    exit(false);
                end;

                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INREMADVLine_LT."Position Amount")) and
                   (DecimalBuffer_L >= 0)
                then
                    INREMADVLine_LT."Position Amount (internal)" := DecimalBuffer_L
                else begin
                    INREMADVHeader_PT."Has Error" := true;
                    INREMADVHeader_PT."Error Text" := INREMADVLine_LT.FieldCaption("Position Amount");
                    INREMADVHeader_PT.Modify();
                    exit(false);
                end;

                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INREMADVLine_LT.Discount)) and
                   (DecimalBuffer_L >= 0)
                then
                    INREMADVLine_LT."Discount (internal)" := DecimalBuffer_L
                else begin
                    INREMADVHeader_PT."Has Error" := true;
                    INREMADVHeader_PT."Error Text" := INREMADVLine_LT.FieldCaption(Discount);
                    INREMADVHeader_PT.Modify();
                    exit(false);
                end;

                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INREMADVLine_LT.Commission)) and
                   (DecimalBuffer_L >= 0)
                then
                    INREMADVLine_LT."Commission (internal)" := DecimalBuffer_L
                else begin
                    INREMADVHeader_PT."Has Error" := true;
                    INREMADVHeader_PT."Error Text" := INREMADVLine_LT.FieldCaption(Commission);
                    INREMADVHeader_PT.Modify();
                    exit(false);
                end;

                if not CheckINREMADVLine(INREMADVLine_LT) and not HasAtLeastOneError_L then begin
                    INREMADVHeader_PT."Has Error" := true;
                    INREMADVHeader_PT."Error Text" := StrSubstNo(ErrorInLineErr, INREMADVLine_LT."Line No.");
                    INREMADVHeader_PT.Modify();
                    HasAtLeastOneError_L := true;
                end;
            until INREMADVLine_LT.Next() = 0;

            if HasAtLeastOneError_L then
                exit(false);
        end else begin
            INREMADVHeader_PT."Has Error" := true;
            INREMADVHeader_PT."Error Text" := NoLinesFoundErr;
            INREMADVHeader_PT.Modify();
            exit(false);
        end;

        INREMADVHeader_PT."Has Error" := false;
        INREMADVHeader_PT."Error Text" := '';
        INREMADVHeader_PT.Modify();
        exit(true);
    end;

    procedure CheckINREMADVLine(var INREMADVLine_PT: Record "BET FN IN REMADV Line"): Boolean
    begin
        INREMADVLine_PT."Has Error" := false;
        INREMADVLine_PT."Error Text" := '';
        INREMADVLine_PT.Modify();
        exit(true);
    end;
}