/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079464 "BET FN IN PRICAT Mgt"
{
    // BEDAV YB 30.11.2016 : Benutzung von Dialog Mgt. statt Dialog ("if GUIALLOWED then" gelöscht)  (Ticket 758)
    // beterna BL 10.05.2017 : Fkt. UpdateEAN, IgnoreLine
    // beterna CLI 09.12.2018 Code im Zuge Upgrade BC 130 CU1 auskommentiert


    trigger OnRun()
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        BETFNEDISetup: Record "BET FN EDI Setup";
        RecordVariant: Variant;
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
    begin
        //ProcessBatchInPricat(INPRICATHeader_LT, false, true);
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("PRICAT Message Name");

        RecordVariant := INPRICATHeader_LT;
        BETFNINEDIMessageMgt.Process(BETFNEDISetup."PRICAT Message Name", RecordVariant, false, true, HideDialog_G);
        INPRICATHeader_LT := RecordVariant;
    end;

    var
        HideDialog_G: Boolean;

    [Obsolete('#27999 Pending removal - Replaced by procedure ImportFromFile2', '23.0')]
    procedure ImportFromFile(FileName_P: Text[250])
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        Line_L: Text[1024];
        RecordKey_L: Text[6];
        PreviousRecordKey_L: Text[6];
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        HeaderCreated_L: Boolean;
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        ImportFromFileTxt: Label 'Import from file';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEPRI';
        ConstKeyLine_L := 'PRICAT';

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
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN PRICAT".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN PRICAT Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        if EDISetup_LT."Check BTE Key Sequence" or not HeaderCreated_L then begin
                            INPRICATHeader_LT.Init();
                            INPRICATHeader_LT."Import Date" := Today();
                            INPRICATHeader_LT."Import Time" := Time();
                            INPRICATHeader_LT."File Name" := FileName_P;
                            INPRICATHeader_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INPRICATHeader_LT."Record Key" := RecordKey_L;
                            INPRICATHeader_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATHeader_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATHeader_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATHeader_LT.Insert(true);

                            INPRICATLine_LT.Reset();
                            INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_LT."No.");
                            INPRICATLine_LT.LockTable();
                            if INPRICATLine_LT.FindLast() then
                                NextLineNo_L := INPRICATLine_LT."Line No." + 10000
                            else
                                NextLineNo_L := 10000;
                            HeaderCreated_L := true;
                        end;
                    ConstKeyLine_L:
                        begin
                            INPRICATLine_LT.Init();
                            INPRICATLine_LT."Document No." := INPRICATHeader_LT."No.";
                            INPRICATLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INPRICATLine_LT."Record Key" := RecordKey_L;
                            INPRICATLine_LT."Catalog Document No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Message Function Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Document Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Additional Partner ID Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Additional Partner ID Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Type Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Action Request Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Availability Advice Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Size 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Size 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Form-/Model Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Tariff No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Serial No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Vendor Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Origin Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Starting Date Availability" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Finish Date Availability" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Catalog Price Purchase" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Currency Code (Purch.)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Suggested Retail Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Currency Code (Sales)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Label Price (LCY)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Currency Code (Label)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Minimum Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Maximum Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Measuring Unit of Order Qty." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."No. of Consumer Units" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Packing Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."EAN of Substitutes" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Form-/Model Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code DTB" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Purchasing Dept. Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."PLU Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."First Possible Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Last Possible Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Earliest Delivery Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Latest Delivery Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Sales Campaign Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Sales Campaign Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."First Validity Date (Cmp. Pr.)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Last Validity Date (Cmp. Pr.)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Season := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Collection Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Brand/Division" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Gender := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Special Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Area Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.NOS := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Consignment := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Private Brand" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Present := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Length := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Width := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Height := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Measuring Unit of Dimensions" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Gross Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Net Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Measuring Unit of Weights" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Handling Instruction Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Handling Instruction Descr." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Image No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Material := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Function" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Care Instruction Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Design := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code BTE" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."GLN Manufacturer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Manufacturer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Manufacturer Colour" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Manufacturer Size" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Manufacturer Purch. Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Base Price Group" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Base Price Group, Descr." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Rounding rule" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Area := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Responsibility := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.VAT := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Fedas := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Picture No. 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Picture No. 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Picture No. 4" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."BTE Season Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            INPRICATLine_LT."Event No." := INPRICATHeader_LT."Event No.";
                            INPRICATLine_LT.Insert();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN PRICAT".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN PRICAT Header", EDIEventJournal_LT."Event No.");
                    end;
                end;

                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN PRICAT".AsInteger());

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else begin
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN PRICAT".AsInteger());
            Commit();
            exit;
        end;

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        ProcessInPricat(INPRICATHeader_LT, true, true);
    end;

    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        Line_L: Text[1024];
        RecordKey_L: Text[6];
        PreviousRecordKey_L: Text[6];
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        HeaderCreated_L: Boolean;
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        ImportFromFileTxt: Label 'Import from file';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEPRI';
        ConstKeyLine_L := 'PRICAT';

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
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN PRICAT".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN PRICAT Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        if EDISetup_LT."Check BTE Key Sequence" or not HeaderCreated_L then begin
                            INPRICATHeader_LT.Init();
                            INPRICATHeader_LT."Import Date" := Today();
                            INPRICATHeader_LT."Import Time" := Time();
                            INPRICATHeader_LT."File Name" := FileName_P;
                            INPRICATHeader_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INPRICATHeader_LT."Record Key" := RecordKey_L;
                            INPRICATHeader_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATHeader_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATHeader_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATHeader_LT.Insert(true);

                            INPRICATLine_LT.Reset();
                            INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_LT."No.");
                            INPRICATLine_LT.LockTable();
                            if INPRICATLine_LT.FindLast() then
                                NextLineNo_L := INPRICATLine_LT."Line No." + 10000
                            else
                                NextLineNo_L := 10000;
                            HeaderCreated_L := true;
                        end;
                    ConstKeyLine_L:
                        begin
                            INPRICATLine_LT.Init();
                            INPRICATLine_LT."Document No." := INPRICATHeader_LT."No.";
                            INPRICATLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INPRICATLine_LT."Record Key" := RecordKey_L;
                            INPRICATLine_LT."Catalog Document No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Message Function Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Document Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Additional Partner ID Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Additional Partner ID Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Type Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Action Request Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Availability Advice Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Size 1" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Size 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Form-/Model Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Tariff No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Serial No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Vendor Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Origin Country Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Starting Date Availability" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Finish Date Availability" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Catalog Price Purchase" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Currency Code (Purch.)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Suggested Retail Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Currency Code (Sales)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Label Price (LCY)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Currency Code (Label)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Minimum Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Maximum Order Quantity" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Measuring Unit of Order Qty." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."No. of Consumer Units" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Packing Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."EAN of Substitutes" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Form-/Model Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code DTB" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Purchasing Dept. Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."PLU Text" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."First Possible Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Last Possible Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Earliest Delivery Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Latest Delivery Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Sales Campaign Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Sales Campaign Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."First Validity Date (Cmp. Pr.)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Last Validity Date (Cmp. Pr.)" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Season := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Collection Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Brand/Division" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Gender := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Special Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Area Item" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.NOS := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Consignment := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Private Brand" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Present := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Length := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Width := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Height := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Measuring Unit of Dimensions" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Gross Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Net Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Measuring Unit of Weights" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Handling Instruction Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Handling Instruction Descr." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Image No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Material := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Function" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Care Instruction Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Design := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Product Group Code BTE" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."GLN Manufacturer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Manufacturer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Manufacturer Colour" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Manufacturer Size" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Manufacturer Purch. Price" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Base Price Group" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Base Price Group, Descr." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Rounding rule" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Area := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Responsibility := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.VAT := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT.Fedas := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Picture No. 2" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Picture No. 3" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."Picture No. 4" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INPRICATLine_LT."BTE Season Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            INPRICATLine_LT."Event No." := INPRICATHeader_LT."Event No.";
                            INPRICATLine_LT.Insert();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN PRICAT".AsInteger());
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN PRICAT Header", EDIEventJournal_LT."Event No.");
                    end;
                end;

                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN PRICAT".AsInteger());

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else begin
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN PRICAT".AsInteger());
            Commit();
            exit;
        end;

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        ProcessInPricat(INPRICATHeader_LT, true, true);
    end;

    procedure BatchCheckInPricat(var INPRICATHeader_PT: Record "BET FN IN PRICAT Header")
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckTxt: Label 'Check: ';
    begin
        //Stapelverarbeitung für mehrere PRICAT-Köpfe

        if INPRICATHeader_PT.FindSet(true) then begin
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INPRICATHeader_PT.Count(), CheckTxt);

            HideDialog_L := HideDialog_G;
            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);
                SetHideDialog(true);

                INPRICATHeader_LT.Get(INPRICATHeader_PT."No.");
                CheckINPRICAT(INPRICATHeader_LT);

                SetHideDialog(HideDialog_L);
            until INPRICATHeader_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CheckINPRICAT(var INPRICATHeader_PT: Record "BET FN IN PRICAT Header"): Boolean
    var
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        HasAtLeastOneError_L: Boolean;
        CheckingDataTxt: Label 'Checking Data';
        NoLinesFoundErr: Label 'No lines found';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
    begin
        //Neue Prüffunktion
        INPRICATHeader_PT."Has Error" := false;
        INPRICATHeader_PT."Error Text" := '';

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN PRICAT Header", INPRICATHeader_PT."No.", 0);
        EDIErrorCodesSetup_LT.Get();

        INPRICATLine_LT.Reset();
        INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_PT."No.");
        INPRICATLine_LT.SetRange("No Process", false);
        if INPRICATLine_LT.FindSet(true) then begin

            if not HideDialog_G then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(INPRICATLine_LT.Count(), CheckingDataTxt);
            end;


            // Prüfen, ob Kreditor auf <> Gesperrt ist + auf "Fibu geprüft"
            GetVendorFromGlnVendor(INPRICATLine_LT);

            if INPRICATLine_LT."Vendor No." <> '' then begin
                EDIMgt_LC.CheckVendorBlockedChecked(INPRICATLine_LT."Vendor No.", ErrorText_L);
                if ErrorText_L <> '' then begin
                    INPRICATHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Header", INPRICATHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                    INPRICATHeader_PT.Modify();
                    exit(not INPRICATHeader_PT."Has Error");
                end;
            end;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);

                if not CheckINPRICATLine(INPRICATHeader_PT, INPRICATLine_LT) and not HasAtLeastOneError_L then begin
                    INPRICATHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Header", INPRICATHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ErrorInLineErr, INPRICATLine_LT."Line No."), '');
                    HasAtLeastOneError_L := true;
                end;

            until INPRICATLine_LT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end else begin
            INPRICATHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Header", INPRICATHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", NoLinesFoundErr, '');
        end;


        INPRICATHeader_PT.Modify();
        exit(not INPRICATHeader_PT."Has Error");
    end;

    procedure CheckINPRICATLine(var INPRICATHeader_PT: Record "BET FN IN PRICAT Header"; var INPRICATLine_PT: Record "BET FN IN PRICAT Line"): Boolean
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EAN_LT: Record "BET FN EAN";
        Item_LT: Record Item;
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        DecimalBuffer_L: Decimal;
        DateBuffer_L: Date;
        ErrorText_L: Text;
        MasterDataCreationNotAllowedErr: Label 'Master data creation is not allowed.';
    begin
        // Prüffunktion Zeile
        INPRICATLine_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.");
        EDIErrorCodesSetup_LT.Get();
        EDISetup_LT.Get();

        // 1.) Prüfen, ob PRICAT in aktuellen Mandant zu verarbeiten ist...
        //wenn Verarbeitung verboten, dann dürfen auch keine Konvertierungsdatensätze angelegt werden...
        if not EDIMgt_LC.CheckProcess(ErrorText_L, Database::"BET FN IN PRICAT Line") then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');

            INPRICATLine_PT.Modify();
            exit(not INPRICATLine_PT."Has Error");
        end;

        // 2.) Prüfen, ob Lieferant bestimmt werden kann....
        //Holen der Lieferantennr. aus "GLN Lieferant"...
        //Falls kein Lieferant bestimmmt werden konnte, dann darf die Verarbeitung nicht fortgesetzt werden (wenn keine int. Teilnehmernr.)...
        //Es könnte evtl. Konvertierungsdatensätze geschrieben werden, in denen der Kreditor leer ist...
        Clear(ErrorText_L);
        ErrorText_L := GetVendorFromGlnVendor(INPRICATLine_PT);

        if ErrorText_L <> '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, INPRICATLine_PT.FieldCaption("GLN Vendor"));

            INPRICATLine_PT.Modify();
            exit(not INPRICATLine_PT."Has Error");
        end;

        // 3.) Sollte bei der Pflichtfeldprüfung Fehler auftreten, keine weitere Verarbeitung...
        //Holen des EDI Partner Codes + Pflichtfeldprüfung...
        INPRICATLine_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(INPRICATLine_PT."Vendor No.", 1);

        if CheckFields(INPRICATLine_PT) then begin
            INPRICATLine_PT.Modify();
            exit(not INPRICATLine_PT."Has Error");
        end;

        // evtl. erstellen der Konvertierungen
        CreateConversions(INPRICATLine_PT);

        //EAN überprüfen
        if not FashionCheckMgt_LC.CheckEANCode(INPRICATLine_PT.EAN, false) then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."EAN not Valid", '', INPRICATLine_PT.FieldCaption(EAN));
        end;

        INPRICATLine_PT."EAN (internal)" := INPRICATLine_PT.EAN;

        //Prüfen, ob PRICAT mit EdiPartnerCode verarbeitet werden darf
        if INPRICATLine_PT."EDI Partner Code" <> '' then
            if EDIPartnerMgt_LC.CheckEdiPartnerBlocked(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."EDI Partner Code") then begin
                INPRICATLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."No Process EDI Partner", '', '');
            end;

        INPRICATLine_PT."Vendor Item No. (internal)" := INPRICATLine_PT."Vendor Item No.";
        // INPRICATLine_PT."Vend. Text Item No. (internal)" := INPRICATLine_PT."Vendor Item No.";
        INPRICATLine_PT."New Vendor Item No." := false;
        INPRICATLine_PT."EAN existing" := false;

        //Prüfen, ob EAN einer anderen Kred.-Artikelnr. zugeordnet ist
        if EAN_LT.Get(INPRICATLine_PT."EAN (internal)") then begin
            INPRICATLine_PT."EAN existing" := true;
            Item_LT.Get(EAN_LT."Item No.");
            if Item_LT."Vendor Item No." <> INPRICATLine_PT."Vendor Item No. (internal)" then begin
                INPRICATLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN PRICAT EAN Diff. V. Item No", '', INPRICATLine_PT.FieldCaption("Vendor Item No."));

                INPRICATLine_PT."New Vendor Item No." := INPRICATLine_PT."Vendor Item No. (internal)" <> Item_LT."Vendor Item No.";
            end;

            //int. Artikelnr./Variante merken...
            INPRICATLine_PT."Item No. (internal)" := EAN_LT."Item No.";
            INPRICATLine_PT."Variant Code (internal)" := EAN_LT."Variant Code";

        end else begin
            INPRICATLine_PT."EAN existing" := false;
            INPRICATLine_PT."New Vendor Item No." := false;

            //Prüfen ob Stammdatenanlage erlaubt ist...
            if not EDISetup_LT."Create Master Data" then begin
                INPRICATLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", MasterDataCreationNotAllowedErr, '');
            end;

            //int. Artikelnr./Variante zurücksetzen...
            INPRICATLine_PT."Item No. (internal)" := '';
            INPRICATLine_PT."Variant Code (internal)" := '';

        end;

        //Prüfen, ob für gemappte Informationen eine Artikelvariante existiert und ob diese bereits eine EAN hat
        CheckEanItemVariantExists(INPRICATLine_PT);

        //Startdatum für Preise definieren
        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INPRICATLine_PT."Starting Date Availability");
        if DateBuffer_L <> 0D then
            INPRICATLine_PT."Starting Date Price (int.)" := DateBuffer_L;

        //Überprüfen des EK-Preises
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INPRICATLine_PT."Catalog Price Purchase")) and (DecimalBuffer_L >= 0) then
            INPRICATLine_PT."Catalog Price Purchase (int.)" := DecimalBuffer_L
        else begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."IN PRICAT No Purchase Price", '', INPRICATLine_PT.FieldCaption("Catalog Price Purchase"));
        end;

        //Überprüfen des VK-Preises
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INPRICATLine_PT."Suggested Retail Price"))
            and ((DecimalBuffer_L > 0) or (INPRICATLine_PT."EAN existing" and (DecimalBuffer_L > 0)))
        then
            INPRICATLine_PT."Suggested Retail Price (int.)" := DecimalBuffer_L
        else begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."IN PRICAT No Gr. Sales Price", '', INPRICATLine_PT.FieldCaption("Suggested Retail Price"));
        end;

        //Überprüfen des Etikettenpreises
        if INPRICATLine_PT."Label Price (LCY)" <> '' then
            if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INPRICATLine_PT."Label Price (LCY)")) and (DecimalBuffer_L >= 0) then
                INPRICATLine_PT."Label Price (LCY) (internal)" := DecimalBuffer_L
            else begin
                INPRICATLine_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN PRICAT No Gr. Sales Price", '', INPRICATLine_PT.FieldCaption("Label Price (LCY)"));
            end;

        //Befüllen der internen Währungscode-Felder EK
        GeneralLedgerSetup_LT.Get();
        if EDIMgt_LC.GetCurrency(INPRICATLine_PT."Currency Code (Purch.)") = GeneralLedgerSetup_LT."LCY Code" then
            INPRICATLine_PT."Currency Code (Purchase)" := ''
        else
            INPRICATLine_PT."Currency Code (Purchase)" := EDIMgt_LC.GetCurrency(INPRICATLine_PT."Currency Code (Purch.)");

        //Befüllen der internen Währungscode-Felder VK
        if EDIMgt_LC.GetCurrency(INPRICATLine_PT."Currency Code (Sales)") = GeneralLedgerSetup_LT."LCY Code" then
            INPRICATLine_PT."Currency Code (Sale)" := ''
        else
            INPRICATLine_PT."Currency Code (Sale)" := EDIMgt_LC.GetCurrency(INPRICATLine_PT."Currency Code (Sales)");


        /*
        //Prüfen ob im EDI Setup gepflegt ist, wie Preise angelegt werden sollen...
        if EDISetup_LT."Create Prices" = EDISetup_LT."Create Prices"::" " then begin
          INPRICATLine_PT."Has Error" := true;
          EDIMgt_LC.CreateAssignedErrorCode(Database::"IN PRICAT Line",INPRICATLine_PT."Document No.",INPRICATLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code",StrSubstNo(Text005_L,EDISetup_LT.FieldCaption("Create Prices"),EDISetup_LT.TableCaption()),EDISetup_LT.FieldCaption("Create Prices"));
        end else begin
        
          // ! ToDo
          // muss im Workshop geklärt werden!!
        
        end;
        */

        // Falls Bruttogewicht gefüllt ist dann entsprechend auf interne Informationen übertragen ...
        if INPRICATLine_PT."Gross Weight" <> '' then
            CalcGrossWeightInternal(INPRICATLine_PT);

        // Ursprungsland befüllen ... (wird eins zu eins aus der PRICAT übernommen)
        INPRICATLine_PT."Country of Origin Code (int.)" := INPRICATLine_PT."Origin Country Code";

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INPRICATLine_PT."First Possible Order Date");
        if DateBuffer_L <> 0D then
            INPRICATLine_PT."First Poss. Order Date (int.)" := DateBuffer_L;

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INPRICATLine_PT."Last Possible Order Date");
        if DateBuffer_L <> 0D then
            INPRICATLine_PT."Last Poss. Order Date (int.)" := DateBuffer_L;

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INPRICATLine_PT."Earliest Delivery Date");
        if DateBuffer_L <> 0D then
            INPRICATLine_PT."Earliest Delivery Date (int.)" := DateBuffer_L;

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INPRICATLine_PT."Latest Delivery Date");
        if DateBuffer_L <> 0D then
            INPRICATLine_PT."Latest Delivery Date (int.)" := DateBuffer_L;

        INPRICATLine_PT.Modify();
        exit(not INPRICATLine_PT."Has Error");

    end;

    procedure CheckFields(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"): Boolean
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        HasAtLeastOneError_L: Boolean;
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1';
        NoEdiPartnerForVendorErr: Label 'No EDI Partner for Vendor %1.', Comment = '%1';
    begin
        //Pflichtfeldprüfung....

        if INPRICATLine_PT."EDI Partner Code" = '' then begin
            ErrorText_L := StrSubstNo(NoEdiPartnerForVendorErr, INPRICATLine_PT."Vendor No.");
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INPRICATLine_PT.FieldCaption("GLN Vendor"));
            exit;
        end;


        EDIPartner_LT.Get(INPRICATLine_PT."EDI Partner Code");

        if EDIPartner_LT."No Check Fields IN PRICAT" then
            exit;

        EDIErrorCodesSetup_LT.Get();

        HasAtLeastOneError_L := false;

        //Prüfen, ob GLN Kreditor gefüllt ist....
        if INPRICATLine_PT."GLN Vendor" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("GLN Vendor")), INPRICATLine_PT.FieldCaption("GLN Vendor"));
        end;

        // Prüfen, ob GLN Debitor gefüllt ist....
        if INPRICATLine_PT."GLN Customer" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("GLN Customer")), INPRICATLine_PT.FieldCaption("GLN Customer"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, das EAN gefüllt ist...
        if INPRICATLine_PT.EAN = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption(EAN)), INPRICATLine_PT.FieldCaption(EAN));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Größe gefüllt ist...
        if INPRICATLine_PT."Size 1" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("Size 1")), INPRICATLine_PT.FieldCaption("Size 1"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Farbcode gefüllt ist...
        if INPRICATLine_PT.Colour = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption(Colour)), INPRICATLine_PT.FieldCaption(Colour));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Farbbeschreibung gefüllt ist...
        if INPRICATLine_PT."Colour Description" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("Colour Description")), INPRICATLine_PT.FieldCaption("Colour Description"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob EK-Preis gefüllt ist ...
        if INPRICATLine_PT."Catalog Price Purchase" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("Catalog Price Purchase")), INPRICATLine_PT.FieldCaption("Catalog Price Purchase"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Währungscode EK gefüllt ist ...
        if INPRICATLine_PT."Currency Code (Purch.)" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("Currency Code (Purch.)")), INPRICATLine_PT.FieldCaption("Currency Code (Purch.)"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob VK-Preis gefüllt ist...
        if INPRICATLine_PT."Suggested Retail Price" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("Suggested Retail Price")), INPRICATLine_PT.FieldCaption("Suggested Retail Price"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Währungscode VK gefüllt ist ...
        if INPRICATLine_PT."Currency Code (Sales)" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("Currency Code (Sales)")), INPRICATLine_PT.FieldCaption("Currency Code (Sales)"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Kred.-Artikelnr. gefüllt ist...
        if INPRICATLine_PT."Vendor Item No." = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("Vendor Item No.")), INPRICATLine_PT.FieldCaption("Vendor Item No."));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Kred.-Artikelbeschreibung gefüllt ist...
        if INPRICATLine_PT."Vendor Item Description" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."IN PRICAT No Vendor Item Descr", '', INPRICATLine_PT.FieldCaption("Vendor Item Description"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Marke/Dimension gefüllt ist...
        if INPRICATLine_PT."Brand/Division" = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("Brand/Division")), INPRICATLine_PT.FieldCaption("Brand/Division"));
            HasAtLeastOneError_L := true;
        end;

        // Prüfen, ob Saisonkennzeichen gefüllt ist...
        if INPRICATLine_PT.Season = '' then begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption(Season)), INPRICATLine_PT.FieldCaption(Season));
            HasAtLeastOneError_L := true;
        end;

        exit(HasAtLeastOneError_L);
    end;

    procedure GetVendorFromGlnVendor(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"): Text
    var
        GLN_LT: Record "BET FN GLN";
        GLNParticipants_LT: Record "BET FN GLN Participants";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        Parameter_L: Code[10];
        VendorNo_L: Code[20];
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1';
    begin
        // Holen der Lieferantennr. aus der "GLN Lieferant"....
        // BEDAV OL CZ 14.11

        ErrorText_L := '';

        //Prüfen, ob GLN Kreditor gefüllt ist....
        if INPRICATLine_PT."GLN Vendor" = '' then begin
            ErrorText_L := StrSubstNo(FieldIsEmptyErr, INPRICATLine_PT.FieldCaption("GLN Vendor"));
            exit(ErrorText_L);
        end;

        Clear(Parameter_L);
        //Neue Funktion zum holen des Kreditoren
        if (not EDIMgt_LC.GetInternalParticipantNo4(INPRICATLine_PT."GLN Vendor", 0, Parameter_L, VendorNo_L, ErrorText_L)) and
           ((INPRICATLine_PT."Vendor No." <> VendorNo_L) or (VendorNo_L = ''))
        then begin
            //Prüfen, ob die GLN bereits in der GLN-Tabelle angelegt ist
            //Wenn nicht, dann anlegen
            if not GLN_LT.Get(INPRICATLine_PT."GLN Vendor") then begin
                GLN_LT.Init();
                GLN_LT.GLN := INPRICATLine_PT."GLN Vendor";
                GLN_LT.Insert();
            end;

            //Prüfen, ob einer leerer Datensatz für diese GLN vom Typ Kreditor existiert
            //Wenn nicht, dann anlegen
            GLNParticipants_LT.Reset();
            GLNParticipants_LT.SetRange(GLN, INPRICATLine_PT."GLN Vendor");
            GLNParticipants_LT.SetRange("Source Type", GLNParticipants_LT."Source Type"::Vendor);       //Vendor
            GLNParticipants_LT.SetRange("Source No.", '');
            if not GLNParticipants_LT.FindFirst() then begin
                GLNParticipants_LT.Init();
                GLNParticipants_LT.GLN := INPRICATLine_PT."GLN Vendor";
                GLNParticipants_LT."Source Type" := GLNParticipants_LT."Source Type"::Vendor;
                GLNParticipants_LT.Insert(true);
            end;

            INPRICATLine_PT."Vendor No." := '';

            // ErrorText_L wird in GLN Findungsfunktion befüllt !! Siehe if Bedingung
            exit(ErrorText_L);
        end else begin

            // Es sind mehrere Kreditoren dieser GLN zugeordnet
            // ErrorText_L wird in GLN Findungsfunktion befüllt !! Siehe if Bedingung
            if ErrorText_L <> '' then
                exit(ErrorText_L);

            INPRICATLine_PT."Vendor No." := VendorNo_L;
            INPRICATLine_PT.Modify();

        end;

        // Prüfen, ob Kreditor auf <> Gesperrt ist + auf "Fibu geprüft"
        EDIMgt_LC.CheckVendorBlockedChecked(INPRICATLine_PT."Vendor No.", ErrorText_L);
        exit(ErrorText_L);
    end;

    procedure CreateConversions(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"): Text[250]
    var
        EDIColourConversion_LT: Record "BET FN EDI Colour Conversion";
        EDIItemCatConversion_LT: Record "BET FN EDI Item Category Conv";
        EDISizeConversion_LT: Record "BET FN EDI Size Conversion";
        EDISeasonConversion_LT: Record "BET FN EDI Season Conversion";
        EDIBrandConversion_LT: Record "BET FN EDI Brand Conversion";
        Vendor_LT: Record Vendor;
        Colour_LT: Record "BET FN Colour";
        VendorColour_LT: Record "BET FN Vendor Colour";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorText_L: Text[250];
        FieldLengthTooShortErr: Label 'Field length in Vendor Colour table too short.';
        NoEDIPartnerFoundErr: Label 'No EDI Partner found for Vendor %1.', Comment = '%1: Vendor';
    begin
        //Neue Funktion zur Erstellung von Konvertierungsdatensätzen
        Clear(ErrorText_L);

        EDIErrorCodesSetup_LT.Get();
        EDISetup_LT.Get();

        //Wenn im Mandant keine Stammdaten angelegt werden dürfen, dann auch keine Konvertierungen anlegen!
        if not EDISetup_LT."Create Master Data" then
            exit(ErrorText_L);

        Vendor_LT.Get(INPRICATLine_PT."Vendor No.");
        if not EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(Vendor_LT."No.", 1)) then
            Error(NoEDIPartnerFoundErr);

        if EDIPartner_LT."IN PRICAT no Colour Conversion" then
            if StrLen(INPRICATLine_PT.Colour) > MaxStrLen(VendorColour_LT."Vendor Colour Code") then
                Error(FieldLengthTooShortErr);

        if EDIPartner_LT."IN PRICAT V.-Col. is int. Col." then //begin
            if StrLen(INPRICATLine_PT.Colour) > MaxStrLen(VendorColour_LT."Colour Code") then
                Error(FieldLengthTooShortErr);

        // !! if not Colour_LT.Get(INPRICATLine_PT.Colour) then
        // !!  Error(Text008_L);

        //end;

        //Farbkonvertierung
        if not EDIColourConversion_LT.Get(Vendor_LT."No.", INPRICATLine_PT.Colour,
           INPRICATLine_PT."Colour Description")
        then begin
            EDIColourConversion_LT.Init();
            EDIColourConversion_LT."Vendor No. internal" := Vendor_LT."No.";
            EDIColourConversion_LT."Vendor Colour" := INPRICATLine_PT.Colour;
            EDIColourConversion_LT."Vendor Colour Text" := INPRICATLine_PT."Colour Description";
            EDIColourConversion_LT."Creation Date" := WorkDate();
            EDIColourConversion_LT."EDI Partner Code" := Vendor_LT."BET FN EDI Partner Code";
            EDIColourConversion_LT.Insert();

            //Anlage der Kreditorenfarbe bzw. Prüfung, ob bereits vorhanden
            Vendor_LT.TestField("BET FN Unified Vend Colour Lt", true);

            VendorColour_LT.Reset();
            VendorColour_LT.SetRange("Vendor No.", EDIColourConversion_LT."Vendor No. internal");
            VendorColour_LT.SetRange("Vendor Colour Code", EDIColourConversion_LT."Vendor Colour");
            if not VendorColour_LT.FindFirst() then begin
                Clear(VendorColour_LT);
                VendorColour_LT.Init();
                VendorColour_LT."Vendor No." := EDIColourConversion_LT."Vendor No. internal";
                VendorColour_LT."Vendor Colour Code" := EDIColourConversion_LT."Vendor Colour";
                VendorColour_LT."PRICAT Colour and Description" := EDIColourConversion_LT."Vendor Colour" + ' ' + EDIColourConversion_LT."Vendor Colour Text";
                VendorColour_LT."Vendor Colour Description 2" := CopyStr(VendorColour_LT."PRICAT Colour and Description", 1, MaxStrLen(VendorColour_LT."Vendor Colour Description 2"));
                if EDIPartner_LT."IN PRICAT V.-Col. is int. Col." then
                    VendorColour_LT.Validate("Colour Code", EDIColourConversion_LT."Vendor Colour");
                VendorColour_LT.Insert();
            end;

            EDIColourConversion_LT."Vendor Colour (internal)" := VendorColour_LT."Vendor Colour Code";
            EDIColourConversion_LT."Vendor Colour Descr. (int.) 2" := VendorColour_LT."Vendor Colour Description 2";

            // Ansatzpunkt, dass Kreditorenfarbe = int. Farbcode ist
            OnBeforeCreateColourFromINPRICATLine(INPRICATLine_PT);
            if EDIPartner_LT."IN PRICAT V.-Col. is int. Col." then begin
                if not Colour_LT.Get(INPRICATLine_PT.Colour) then begin
                    Colour_LT.Init();
                    Colour_LT.Code := INPRICATLine_PT.Colour;
                    Colour_LT.Insert(true);
                end;
                EDIColourConversion_LT."Colour (internal)" := INPRICATLine_PT.Colour;
            end;

            EDIColourConversion_LT.Modify();

            //Neue Farbkonvertierung angelegt und Fehlertext, da Konvertierung nicht vorhanden
            if (EDIColourConversion_LT."Colour (internal)" = '') then begin
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN PRICAT No Colour Conversion", '', INPRICATLine_PT.FieldCaption(Colour));
                INPRICATLine_PT."Has Error" := true;
            end;

        end else begin

            // Ansatzpunkt, dass Kreditorenfarbe = int. Farbcode ist
            OnBeforeCreateColourFromINPRICATLine(INPRICATLine_PT);
            if EDIPartner_LT."IN PRICAT V.-Col. is int. Col." then begin
                if not Colour_LT.Get(INPRICATLine_PT.Colour) then begin
                    Colour_LT.Init();
                    Colour_LT.Code := INPRICATLine_PT.Colour;
                    Colour_LT.Insert(true);
                end;
                EDIColourConversion_LT."Colour (internal)" := INPRICATLine_PT.Colour;
            end;

            //Fehlertext, da Konvertierung nicht vorhanden
            if (EDIColourConversion_LT."Colour (internal)" = '') and
               not EDIPartner_LT."IN PRICAT no Colour Conversion"
            then begin
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN PRICAT No Colour Conversion", '', INPRICATLine_PT.FieldCaption(Colour));
                INPRICATLine_PT."Has Error" := true;
            end;

        end;

        INPRICATLine_PT."Vendor Colour (int.)" := EDIColourConversion_LT."Vendor Colour (internal)";
        INPRICATLine_PT."Colour (internal)" := EDIColourConversion_LT."Colour (internal)";
        INPRICATLine_PT."Colour Description (int.)" := INPRICATLine_PT."Colour Description";

        //Artikelkategoriekonvertierung
        if not EDIItemCatConversion_LT.Get(Vendor_LT."No.", INPRICATLine_PT."Product Group Code Vendor",
           INPRICATLine_PT."Product Group Code BTE", INPRICATLine_PT."Product Group Code DTB")
        then begin
            EDIItemCatConversion_LT.Init();
            EDIItemCatConversion_LT."Vendor No. internal" := Vendor_LT."No.";
            EDIItemCatConversion_LT."Vendor Item Category Code" := INPRICATLine_PT."Product Group Code Vendor";
            EDIItemCatConversion_LT."BTE Item Category Code" := INPRICATLine_PT."Product Group Code BTE";
            EDIItemCatConversion_LT."MODA Item Category Code" := INPRICATLine_PT."Product Group Code DTB";
            EDIItemCatConversion_LT."Creation Date" := WorkDate();
            EDIItemCatConversion_LT."EDI Partner Code" := Vendor_LT."BET FN EDI Partner Code";
            EDIItemCatConversion_LT.Insert();

            //Neue Artikelkategoriekonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."IN PRICAT No Item C Conversion", '', INPRICATLine_PT.FieldCaption("Item Category (internal)"));
            INPRICATLine_PT."Has Error" := true;

        end else
            //Fehlertext, da Konvertierung nicht vorhanden
            if EDIItemCatConversion_LT."Item Category Code" = '' then begin
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN PRICAT No Item C Conversion", '', INPRICATLine_PT.FieldCaption("Item Category (internal)"));
                INPRICATLine_PT."Has Error" := true;
            end;


        INPRICATLine_PT."Item Category (internal)" := EDIItemCatConversion_LT."Item Category Code";
        //INPRICATLine_PT."Product Group Code (internal)" := EDIItemCatConversion_LT."Product Group Code";  // beterna CLI 09.12.2018

        //Größenkonvertierung
        if not EDISizeConversion_LT.Get(Vendor_LT."No.", INPRICATLine_PT."Size 1", INPRICATLine_PT."Size 2",
                                        INPRICATLine_PT."Product Group Code Vendor", INPRICATLine_PT."Product Group Code BTE", INPRICATLine_PT."Product Group Code DTB")      //BEDAV OL CZ 07.08.14
        then begin
            EDISizeConversion_LT.Init();
            EDISizeConversion_LT."Vendor No. internal" := Vendor_LT."No.";
            EDISizeConversion_LT."Vendor Size Run" := INPRICATLine_PT."Size 1";
            EDISizeConversion_LT."Vendor Size" := INPRICATLine_PT."Size 2";
            EDISizeConversion_LT."Creation Date" := WorkDate();
            EDISizeConversion_LT."Vendor Item Category Code" := INPRICATLine_PT."Product Group Code Vendor";
            EDISizeConversion_LT."BTE Item Category Code" := INPRICATLine_PT."Product Group Code BTE";
            EDISizeConversion_LT."MODA Item Category Code" := INPRICATLine_PT."Product Group Code DTB";
            EDISizeConversion_LT."EDI Partner Code" := Vendor_LT."BET FN EDI Partner Code";
            EDISizeConversion_LT."Item Category Code" := EDIItemCatConversion_LT."Item Category Code";
            EDISizeConversion_LT.Insert();

            //Neue Größenkonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."IN PRICAT No Size Conversion", '', INPRICATLine_PT.FieldCaption("Size 1"));
            INPRICATLine_PT."Has Error" := true;

        end else
            //Fehlertext, da Konvertierung nicht vorhanden
            if (EDISizeConversion_LT."Size Run (internal)" = '') or
               (EDISizeConversion_LT."Size (internal)" = '')
            then begin
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN PRICAT No Size Conversion", '', INPRICATLine_PT.FieldCaption("Size 1"));
                INPRICATLine_PT."Has Error" := true;
            end;


        INPRICATLine_PT."Size Run (internal)" := EDISizeConversion_LT."Size Run (internal)";
        INPRICATLine_PT."Size (internal)" := EDISizeConversion_LT."Size (internal)";

        //Saisonkonvertierung
        if not EDISeasonConversion_LT.Get(Vendor_LT."No.", INPRICATLine_PT.Season) then begin
            EDISeasonConversion_LT.Init();
            EDISeasonConversion_LT."Vendor No. internal" := Vendor_LT."No.";
            EDISeasonConversion_LT."Vendor Season" := INPRICATLine_PT.Season;
            EDISeasonConversion_LT."Creation Date" := WorkDate();
            EDISeasonConversion_LT."EDI Partner Code" := Vendor_LT."BET FN EDI Partner Code";
            EDISeasonConversion_LT.Insert();

            //Neue Saisonkonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."IN PRICAT No Season Conversion", '', INPRICATLine_PT.FieldCaption(Season));
            INPRICATLine_PT."Has Error" := true;

        end else
            //Fehlertext, da keine Konvertierung vorhanden
            if EDISeasonConversion_LT."Season (internal)" = '' then begin
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN PRICAT No Season Conversion", '', INPRICATLine_PT.FieldCaption(Season));
                INPRICATLine_PT."Has Error" := true;
            end;


        INPRICATLine_PT."Season (internal)" := EDISeasonConversion_LT."Season (internal)";

        //Markenkonvertierung
        if not EDIBrandConversion_LT.Get(Vendor_LT."No.", INPRICATLine_PT."Brand/Division") then begin
            EDIBrandConversion_LT.Init();
            EDIBrandConversion_LT."Vendor No. internal" := Vendor_LT."No.";
            EDIBrandConversion_LT."Vendor Brand" := INPRICATLine_PT."Brand/Division";
            EDIBrandConversion_LT."Creation Date" := WorkDate();
            EDIBrandConversion_LT."EDI Partner Code" := Vendor_LT."BET FN EDI Partner Code";
            EDIBrandConversion_LT.Insert();

            //Neue Markenkonvertierung angelegt und Fehlertext, da keine Konvertierung vorhanden
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."IN PRICAT No Brand Conversion", '', INPRICATLine_PT.FieldCaption("Brand/Division"));
            INPRICATLine_PT."Has Error" := true;

        end else
            //Fehlertext, da keine Konvertierung vorhanden
            if EDIBrandConversion_LT."Brand (internal)" = '' then begin
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."IN PRICAT No Brand Conversion", '', INPRICATLine_PT.FieldCaption("Brand/Division"));
                INPRICATLine_PT."Has Error" := true;
            end;


        INPRICATLine_PT."Brand (internal)" := EDIBrandConversion_LT."Brand (internal)";

        exit(ErrorText_L);
    end;

    procedure CalcGrossWeightInternal(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DecimalBuffer_L: Decimal;
        TextInFieldIsNotValidErr: Label 'Text in Field %1 is not valid', Comment = '%1';
    begin
        // Berechnet das interne Gewicht für den Artikel
        EDIErrorCodesSetup_LT.Get();

        //Überprüfen des Gewichts
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIWeight(INPRICATLine_PT."Gross Weight")) and (DecimalBuffer_L >= 0) then
            // Prüfen der Masseinheit des Gewichts ...
            // Wert muss KGM oder leer sein
            case true of
                INPRICATLine_PT."Measuring Unit of Weights" in ['', 'KGM']:
                    INPRICATLine_PT."Gross Weight (int.)" := DecimalBuffer_L;
                INPRICATLine_PT."Measuring Unit of Weights" in ['GRM']:
                    INPRICATLine_PT."Gross Weight (int.)" := DecimalBuffer_L / 1000;
                else begin
                    INPRICATLine_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                        EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(TextInFieldIsNotValidErr, INPRICATLine_PT.FieldCaption("Measuring Unit of Weights")), INPRICATLine_PT.FieldCaption("Measuring Unit of Weights"));
                end;
            end
        else begin
            INPRICATLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(TextInFieldIsNotValidErr, INPRICATLine_PT.FieldCaption("Gross Weight")), INPRICATLine_PT.FieldCaption("Gross Weight"));
        end;
    end;

    procedure CheckEanItemVariantExists(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"): Boolean
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        EAN2_LT: Record "BET FN EAN";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // BEDAV MR CZ 01.10.15

        EDIErrorCodesSetup_LT.Get();

        //Prüfen, ob für gemappte Informationen eine Artikelvariante existiert und ob diese bereits eine EAN hat
        if (INPRICATLine_PT."Size Run (internal)" <> '') and
           (INPRICATLine_PT."Size (internal)" <> '') and
           (INPRICATLine_PT."Colour (internal)" <> '') and
           (INPRICATLine_PT."Vendor No." <> '')
        then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("Vendor Item No.", "Vendor No.");
            Item_LT.SetRange("Vendor No.", INPRICATLine_PT."Vendor No.");
            Item_LT.SetRange("Vendor Item No.", INPRICATLine_PT."Vendor Item No. (internal)");
            if Item_LT.FindFirst() then begin

                INPRICATLine_PT."New Item Variant" := false;

                ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
                ItemVariant_LT.SetRange("BET FN Size Run", INPRICATLine_PT."Size Run (internal)");
                ItemVariant_LT.SetRange("BET FN Size", INPRICATLine_PT."Size (internal)");
                ItemVariant_LT.SetRange("BET FN Colour", INPRICATLine_PT."Colour (internal)");
                if ItemVariant_LT.FindFirst() then begin
                    EAN2_LT.Reset();
                    EAN2_LT.SetCurrentKey("Item No.", "Variant Code", "Unit of Measure Code");
                    EAN2_LT.SetFilter(Code, '<>%1', INPRICATLine_PT."EAN (internal)");
                    EAN2_LT.SetRange("Item No.", Item_LT."No.");
                    EAN2_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                    if (not EAN2_LT.IsEmpty()) then begin
                        INPRICATLine_PT."Item No. (internal)" := ItemVariant_LT."Item No.";
                        INPRICATLine_PT."Variant Code (internal)" := ItemVariant_LT.Code;
                        INPRICATLine_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.",
                                                            EDIErrorCodesSetup_LT."IN PRICAT Item Variant Exist.", '', INPRICATLine_PT.FieldCaption(EAN));
                        exit(false);
                    end;
                end else
                    INPRICATLine_PT."New Item Variant" := true;

            end else
                INPRICATLine_PT."New Item Variant" := true;
        end;

        exit(true);
    end;

    procedure ProcessBatchInPricat(var INPRICATHeader_PT: Record "BET FN IN PRICAT Header"; IgnoreErrorLines_P: Boolean; FileImport_P: Boolean)
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        ProcessInPricatDocumentsLbl: Label 'Process IN PRICAT Documents: ';
    begin
        //Stapelverarbeitung für mehrere PRICAT-Köpfe

        if INPRICATHeader_PT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(INPRICATHeader_PT.Count(), ProcessInPricatDocumentsLbl);

            HideDialog_L := HideDialog_G;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);

                SetHideDialog(true);

                INPRICATHeader_LT.Get(INPRICATHeader_PT."No.");
                ProcessInPricat(INPRICATHeader_LT, IgnoreErrorLines_P, FileImport_P);

                SetHideDialog(HideDialog_L);
            until INPRICATHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure ProcessInPricat(var INPRICATHeader_PT: Record "BET FN IN PRICAT Header"; IgnoreErrorLines_P: Boolean; FileImport_P: Boolean)
    var
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        INPRICATLine2_LT: Record "BET FN IN PRICAT Line";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorText_L: Text;
        ProcessPricatLinesLbl: Label 'Process PRICAT-Lines';
    begin
        //Neue Funktion zur Verarbeitung einer IN Pricat
        if not CheckINPRICAT(INPRICATHeader_PT) and
           not IgnoreErrorLines_P
        then
            exit;

        EDIErrorCodesSetup_LT.Get();

        INPRICATLine_LT.Reset();
        INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_PT."No.");
        INPRICATLine_LT.SetRange("Has Error", false);
        INPRICATLine_LT.SetRange("No Process", false);
        if INPRICATLine_LT.FindSet(true) then begin

            //Prüfen, ob bei File-Import Pricat automatisch verarbeitet werden darf
            if FileImport_P and
               not EDIPartnerMgt_LC.CheckEdiPartnerAdhocImport(Database::"BET FN IN PRICAT Line", INPRICATLine_LT."EDI Partner Code")
            then
                exit;

            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INPRICATLine_LT.Count(), ProcessPricatLinesLbl);
            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);

                if not ProcessInPricatLine(INPRICATLine_LT, ErrorText_L, FileImport_P) then begin
                    INPRICATLine2_LT.Get(INPRICATLine_LT."Document No.", INPRICATLine_LT."Line No.");
                    INPRICATLine2_LT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN PRICAT Line", INPRICATLine2_LT."Document No.", INPRICATLine2_LT."Line No.",
                                                        EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                    INPRICATLine2_LT.Modify();
                end;

            until INPRICATLine_LT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

            OnAfterInPricatProcessed(INPRICATHeader_PT);
        end;

        //Prüfen, ob Beleg keine Zeilen mehr enthält --> Archivieren...
        INPRICATLine_LT.Reset();
        INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_PT."No.");
        if INPRICATLine_LT.IsEmpty() then
            INPRICATHeader_PT.Delete(true);
    end;

    procedure ProcessInPricatLine(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; var ErrorText_P: Text; FileImport_P: Boolean): Boolean
    var
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        INPRICATLine2_LT: Record "BET FN IN PRICAT Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        Clear(ErrorText_P);

        // Check for errors on the line...
        if not CheckEanItemVariantExists(INPRICATLine_PT) then begin
            INPRICATLine_PT.Modify();
            exit(false);
        end;

        // Processing includes commit!
        if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN IN PRICAT Line", INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.", FileImport_P, HideDialog_G) then begin
            ErrorText_P := GetLastErrorText();
            exit(false);
        end;

        INPRICATLine_PT.Get(INPRICATLine_PT."Document No.", INPRICATLine_PT."Line No.");

        INPRICATLine_LT.Reset();
        INPRICATLine_LT.SetCurrentKey("EAN (internal)", "GLN Vendor", "GLN Customer");
        INPRICATLine_LT.SetRange("GLN Customer", INPRICATLine_PT."GLN Customer");
        INPRICATLine_LT.SetRange("GLN Vendor", INPRICATLine_PT."GLN Vendor");
        INPRICATLine_LT.SetRange("EAN (internal)", INPRICATLine_PT."EAN (internal)");

        if not INPRICATLine_LT.FindSet(true) then
            exit(true);

        repeat
            INPRICATLine2_LT := INPRICATLine_LT;

            // the current line has already been adjusted in processing
            if (INPRICATLine2_LT."Document No." <> INPRICATLine_PT."Document No.") or (INPRICATLine2_LT."Line No." <> INPRICATLine_PT."Line No.") then begin
                INPRICATLine2_LT."Item No. (internal)" := INPRICATLine_PT."Item No. (internal)";
                INPRICATLine2_LT."Variant Code (internal)" := INPRICATLine_PT."Variant Code (internal)";
                INPRICATLine2_LT."EAN created" := INPRICATLine_PT."EAN created";
                INPRICATLine2_LT."EAN Creation Date" := INPRICATLine_PT."EAN Creation Date";
                INPRICATLine2_LT."EAN Creation Time" := INPRICATLine_PT."EAN Creation Time";
                INPRICATLine2_LT.Modify();
            end;

            INPRICATLine2_LT.Delete(true);
        until INPRICATLine_LT.Next() = 0;

        exit(true);
    end;

    procedure ProcessINPricatLineForItem(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    var
        Item_LT: Record Item;
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        ItemCategory_LT: Record "Item Category";
        GLSetup_LT: Record "General Ledger Setup";
        CurrExchangeRate_LT: Record "Currency Exchange Rate";
        EDISetup_LT: Record "BET FN EDI Setup";
        Vendor_LT: Record Vendor;
        CreateItemsFromOrder_LC: Codeunit "BET FN Create Items From Order";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        CodeBuffer_L: Code[10];
        IsNotValidErr: Label 'is not valid';
        MultipleItemsErr: Label 'There are multiple items for %1 %2 %3 %4.', Comment = '%1 %2 %3 %4';
    begin

        //Neue Funktion zur Verarbeitung der EDI Journal Line

        if INPRICATLine_PT."EAN existing" then begin
            //Updatefkt. für Artikel- und zugerordnete Artikelinformationen..
            UpdateItemInformation(INPRICATLine_PT);
            OnAfterUpdateItemInformation(INPRICATLine_PT)
        end else begin
            //Prüfen, ob Stammdaten angelegt werden dürfen
            EDISetup_LT.Get();
            EDISetup_LT.TestField("Create Master Data", true);

            Item_LT.Reset();
            Item_LT.SetCurrentKey("Vendor Item No.", "Vendor No.");
            Item_LT.SetRange("Vendor Item No.", INPRICATLine_PT."Vendor Item No.");
            Item_LT.SetRange("Vendor No.", INPRICATLine_PT."Vendor No.");

            if Item_LT.FindFirst() then begin
                if Item_LT.Next() <> 0 then
                    Error(MultipleItemsErr, INPRICATLine_PT.FieldCaption("Vendor No."), INPRICATLine_PT."Vendor No.",
                      INPRICATLine_PT.FieldCaption("Vendor Item No."), INPRICATLine_PT."Vendor Item No.")
            end else begin
                TempPurchaseLine_LTT.Init();
                TempPurchaseLine_LTT.Type := TempPurchaseLine_LTT.Type::Item;
                TempPurchaseLine_LTT."Document Type" := TempPurchaseLine_LTT."Document Type"::Order;

                TempPurchaseLine_LTT."Vendor Item No." := INPRICATLine_PT."Vendor Item No.";
                TempPurchaseLine_LTT.Description := CopyStr(INPRICATLine_PT."Vendor Item Description", 1, 100);
                TempPurchaseLine_LTT."Buy-from Vendor No." := INPRICATLine_PT."Vendor No.";

                TempPurchaseLine_LTT."BET FN Season" := INPRICATLine_PT."Season (internal)";
                TempPurchaseLine_LTT."Direct Unit Cost" := INPRICATLine_PT."Catalog Price Purchase (int.)";

                CodeBuffer_L := EDIMgt_LC.GetCurrency(INPRICATLine_PT."Currency Code (Purch.)");
                if CodeBuffer_L = '' then
                    INPRICATLine_PT.FieldError("Currency Code (Purch.)", IsNotValidErr);

                GLSetup_LT.Get();
                if CodeBuffer_L <> GLSetup_LT."LCY Code" then
                    TempPurchaseLine_LTT."Unit Cost (LCY)" := CurrExchangeRate_LT.ExchangeAmtFCYToLCY(WorkDate(), CodeBuffer_L,
                      INPRICATLine_PT."Catalog Price Purchase (int.)", CurrExchangeRate_LT.ExchangeRate(WorkDate(), CodeBuffer_L))
                else
                    TempPurchaseLine_LTT."Unit Cost (LCY)" := INPRICATLine_PT."Catalog Price Purchase (int.)";

                TempPurchaseLine_LTT."BET FN Gross Sales Price LCY" := INPRICATLine_PT."Suggested Retail Price (int.)";
                TempPurchaseLine_LTT."BET FN Label Price LCY" := INPRICATLine_PT."Suggested Retail Price (int.)";

                ItemCategory_LT.Get(INPRICATLine_PT."Item Category (internal)");
                TempPurchaseLine_LTT."BET FN Identification Nos Type" := ItemCategory_LT."BET FN Def Ident No Type";
                TempPurchaseLine_LTT."Item Category Code" := INPRICATLine_PT."Item Category (internal)";
                TempPurchaseLine_LTT."BET FN Brand" := INPRICATLine_PT."Brand (internal)";
                TempPurchaseLine_LTT."BET FN Division" := ItemCategory_LT."BET FN Division";
                TempPurchaseLine_LTT."BET FN Main Waregroup" := ItemCategory_LT."BET FN Main Waregroup";
                TempPurchaseLine_LTT."BET FN Label Type" := ItemCategory_LT."BET FN Def Label Type";
                //PurchaseLineTemp_LT."Product Group Code" := INPRICATLine_PT."Product Group Code (internal)";  // beterna CLI 09.12.2018

                TempPurchaseLine_LTT."BET FN Vendor Colour Code" := INPRICATLine_PT."Vendor Colour (int.)";
                TempPurchaseLine_LTT."BET FN Vendor Colour Desc" := INPRICATLine_PT."Colour Description (int.)";

                TempPurchaseLine_LTT."BET FN Colour" := INPRICATLine_PT."Colour (internal)";
                TempPurchaseLine_LTT."BET FN Colour Description" := INPRICATLine_PT."Colour Description (int.)";
                TempPurchaseLine_LTT."BET FN Size Run" := INPRICATLine_PT."Size Run (internal)";

                Vendor_LT.Get(INPRICATLine_PT."Vendor No.");
                TempPurchaseLine_LTT."BET FN Retail Consignment Type" := Vendor_LT."BET FN Retail Consignment Type";

                CreateItemsFromOrder_LC.SetCalledFromEDI(true);
                CreateItemsFromOrder_LC.CreateItemFromOrderLine(TempPurchaseLine_LTT);

                Item_LT.Get(TempPurchaseLine_LTT."No.");
                Item_LT."BET FN Created From IN PRICAT" := true;
                Item_LT."BET FN Creation Date" := WorkDate();

                Item_LT."Gross Weight" := INPRICATLine_PT."Gross Weight (int.)";
                Item_LT."Net Weight" := INPRICATLine_PT."Gross Weight (int.)";

                Item_LT.Modify();
            end;

            INPRICATLine_PT."Item No. (internal)" := Item_LT."No.";

            FillAssocTables(INPRICATLine_PT, Item_LT);
            INPRICATLine_PT.Modify();

            Item_LT.Get(Item_LT."No.");
            Item_LT.Validate("BET FN Model Status", Item_LT."BET FN Model Status"::Preparation);
            Item_LT.Modify();
            OnAfterProcessINPricatLineForItem(INPRICATLine_PT, Item_LT);
        end;
    end;

    procedure FillAssocTables(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; Item_PT: Record Item)
    var
        EAN_LT: Record "BET FN EAN";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        Vendor_LT: Record Vendor;
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        CreateVariants_LC: Codeunit "BET FN Create Vrnts And More";
        CodeBuffer_L: Code[10];
    begin
        //Neue Funktion für EAN-Anlage
        EAN_LT.Init();
        EAN_LT.Code := INPRICATLine_PT."EAN (internal)";
        EAN_LT."Item No." := Item_PT."No.";
        EAN_LT."Vendor No." := Item_PT."Vendor No.";

        EAN_LT."Size Run" := INPRICATLine_PT."Size Run (internal)";
        EAN_LT.Size := INPRICATLine_PT."Size (internal)";
        EAN_LT."Colour Code" := INPRICATLine_PT."Colour (internal)";
        EAN_LT."Vendor Colour" := INPRICATLine_PT."Vendor Colour (int.)";
        EAN_LT."Vendor Item No." := INPRICATLine_PT."Vendor Item No.";
        EAN_LT.Description := CopyStr(INPRICATLine_PT."Vendor Item Description", 1, 30);
        EAN_LT."Vendor Size Run" := INPRICATLine_PT."Size 1";
        EAN_LT."Vendor Size" := INPRICATLine_PT."Size 2";
        EAN_LT."Document No." := INPRICATLine_PT."Catalog Document No.";

        EAN_LT."First Possible Order Date" := INPRICATLine_PT."First Poss. Order Date (int.)";
        EAN_LT."Last Possible Order Date" := INPRICATLine_PT."Last Poss. Order Date (int.)";
        EAN_LT."Earliest Shipment Date" := INPRICATLine_PT."Earliest Delivery Date (int.)";
        EAN_LT."Latest Shipment Date" := INPRICATLine_PT."Latest Delivery Date (int.)";

        EAN_LT.Season := Item_PT."BET FN Season";
        EAN_LT."Item Category Code" := Item_PT."Item Category Code";
        //EAN_LT."Product Group Code" := Item_PT."Product Group Code";  // beterna CLI 09.12.2018
        EAN_LT.Brand := Item_PT."BET FN Brand";
        EAN_LT."Label Type" := Item_PT."BET FN Label Type";
        EAN_LT."Unit of Measure Code" := Item_PT."Base Unit of Measure";
        EAN_LT."Gross Sales Price (LCY)" := Item_PT."Unit Price";
        EAN_LT."Label Price (LCY)" := Item_PT."BET FN Label Price LCY";

        EAN_LT."From EDI Import" := true;

        if not ColoursAssigned_LT.Get(Item_PT."No.", INPRICATLine_PT."Colour (internal)") then begin
            ColoursAssigned_LT.Init();
            ColoursAssigned_LT.Validate("Item No.", Item_PT."No.");
            ColoursAssigned_LT."Colour Code" := INPRICATLine_PT."Colour (internal)";
            ColoursAssigned_LT."Colour Description" := INPRICATLine_PT."Colour Description (int.)";
            OnBeforeInsertColourAssigned(INPRICATLine_PT, Item_PT, ColoursAssigned_LT);
            ColoursAssigned_LT.Insert();
        end;
        OnAfterInsertColoursAssigned(INPRICATLine_PT, Item_PT, ColoursAssigned_LT);

        Vendor_LT.Get(INPRICATLine_PT."Vendor No.");
        Vendor_LT.TestField("BET FN Use Vendor Colours");
        if not VendorColoursAssigned_LT.Get(INPRICATLine_PT."Item No. (internal)", INPRICATLine_PT."Colour (internal)", INPRICATLine_PT."Vendor No.", INPRICATLine_PT."Vendor Colour (int.)") then begin
            VendorColoursAssigned_LT.Init();
            VendorColoursAssigned_LT."Item No." := INPRICATLine_PT."Item No. (internal)";
            VendorColoursAssigned_LT."Colour Code" := INPRICATLine_PT."Colour (internal)";
            VendorColoursAssigned_LT."Vendor No." := INPRICATLine_PT."Vendor No.";
            VendorColoursAssigned_LT."Vendor Colour Code" := INPRICATLine_PT."Vendor Colour (int.)";
            VendorColoursAssigned_LT."Vendor Colour Description" := INPRICATLine_PT."Colour Description (int.)";
            VendorColoursAssigned_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
            VendorColoursAssigned_LT."Statistic Colour Code" := '';
            VendorColoursAssigned_LT.Insert();
        end;

        UpdateItemColourAssignedSeason(INPRICATLine_PT);

        if not SizeRunsAssigned_LT.Get(INPRICATLine_PT."Size Run (internal)", Item_PT."No.") then begin
            SizeRunsTotal_LT.Get(INPRICATLine_PT."Size Run (internal)");
            SizeRunsAssigned_LT.Init();
            SizeRunsAssigned_LT."Size Run" := INPRICATLine_PT."Size Run (internal)";
            SizeRunsAssigned_LT."Item No." := Item_PT."No.";
            SizeRunsAssigned_LT.Description := SizeRunsTotal_LT.Description;
            SizeRunsAssigned_LT.Insert();
        end;

        //es muss unter Umständen erst die Farbe in der Colours Assigned angelegt werden,
        //bevor geprüft werden kann ob die Variante bereits existiert....
        CodeBuffer_L := CreateVariants_LC.CreateNewVariant(INPRICATLine_PT."Item No. (internal)", INPRICATLine_PT."Colour (internal)", INPRICATLine_PT."Size Run (internal)", INPRICATLine_PT."Size (internal)");

        EAN_LT."Variant Code" := CodeBuffer_L;

        EAN_LT.Insert(true);

        INPRICATLine_PT."Variant Code (internal)" := EAN_LT."Variant Code";
        INPRICATLine_PT."EAN created" := true;
        INPRICATLine_PT."EAN Creation Date" := WorkDate();
        INPRICATLine_PT."EAN Creation Time" := Time();
        OnAfterCreateVariant(INPRICATLine_PT);
        //Funktion zur Anlage von VK-Preisen zu implementieren
        UpdatePriceTables(INPRICATLine_PT);
    end;

    procedure UpdateItemColourAssignedSeason(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        SeasonColour_LT: Record "BET FN Season Colour";
    begin
        //Funktion zur Aktualisierung der Saison auf der Artikelfarbe...
        //Aktualisierung findet nur dann statt, wenn Haken im EDI Setup "Create Master Data" gesetzt ist...

        EDISetup_LT.Get();
        if not EDISetup_LT."Create Master Data" then
            exit;

        FashionSetup_LT.Get();
        if not FashionSetup_LT."Use Colour Seasons" then
            exit;

        if not SeasonColour_LT.Get(INPRICATLine_PT."Item No. (internal)", INPRICATLine_PT."Colour (internal)", INPRICATLine_PT."Season (internal)") then begin
            SeasonColour_LT.Init();
            SeasonColour_LT."Item No." := INPRICATLine_PT."Item No. (internal)";
            SeasonColour_LT."Colour Code" := INPRICATLine_PT."Colour (internal)";
            SeasonColour_LT."Season Code" := INPRICATLine_PT."Season (internal)";
            SeasonColour_LT.Insert();
        end;
    end;

    procedure UpdatePriceTables(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        ItemVariant_LT: Record "Item Variant";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        PriceManagementMgt_LC: Codeunit "BET FN Price Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        Date_L: Date;
    begin
        // Create or update prices

        EDISetup_LT.Get();
        BETFNHelpersSetup.GetFashionSetup(FashionSetup_LT);
        FashionSetup_LT.TestField("Retail Price Group");

        if not INPRICATLine_PT."New Item Variant" then begin
            // Artikelvariante existiert bereits
            // Preisänderung Verkaufspreis (wird über Price Management abgebildet).
            // Preisänderung Einkaufspreis
            if (INPRICATLine_PT."Suggested Retail Price (int.)" <> 0) then begin

                if WorkDate() < INPRICATLine_PT."Starting Date Price (int.)" then
                    Date_L := INPRICATLine_PT."Starting Date Price (int.)"
                else
                    Date_L := WorkDate() + 1;

                // Get Current sales price
                ItemVariant_LT.Get(INPRICATLine_PT."Item No. (internal)", INPRICATLine_PT."Variant Code (internal)");
                Clear(SalesPriceCalcFunctions_LC);
                SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                      '',
                                                      INPRICATLine_PT."Item No. (internal)",
                                                      ItemVariant_LT,
                                                    '',
                                                      '',
                                                      '',
                                                      FashionSetup_LT."Retail Price Group",
                                                      Date_L);

                // Create price management document if sales price is different
                if TempSalesLine_LTT."Unit Price" <> INPRICATLine_PT."Suggested Retail Price (int.)" then begin

                    Clear(PriceManagementMgt_LC);
                    PriceManagementMgt_LC.SetCreatedFromParameter(Database::"BET FN IN PRICAT Header");
                    PriceManagementMgt_LC.SetReductionDate(INPRICATLine_PT."Starting Date Price (int.)");
                    PriceManagementMgt_LC.CreatePriceMgtDoc(INPRICATLine_PT."Item No. (internal)",
                                                            INPRICATLine_PT."Variant Code (internal)",
                                                            INPRICATLine_PT."Suggested Retail Price (int.)",
                                                            Database::"BET FN IN PRICAT Header",
                                                            0,
                                                            INPRICATLine_PT."Document No.",
                                                            true,
                                                            false);
                end;
            end;
            // // Preisänderung Einkaufspreis
            if EDISetup_LT."Create Master Data" then
                UpdatePurchasePriceV16(INPRICATLine_PT);
        end else begin
            // Artikelvariante ist neu
            // Anlage von Verkaufspreis
            // Anlage von Einkaufspreis
            EDISetup_LT.TestField("Create Master Data");

            CreateDirectUnitCostForNewVariantV16(EDISetup_LT,
                     INPRICATLine_PT."Item No. (internal)",
                     INPRICATLine_PT."Variant Code (internal)",
                     '',
                     INPRICATLine_PT."Currency Code (Purchase)",
                     INPRICATLine_PT."Vendor No.",
                     INPRICATLine_PT."Starting Date Price (int.)",
                     INPRICATLine_PT."Catalog Price Purchase (int.)",
                     Enum::"BET FN Price List Source Type"::"IN PRICAT", // BET FN Source Type
                     INPRICATLine_PT."Document No.", // BET FN Source No
                     INPRICATLine_PT."Line No.", // BET FN Source Line No
                     INPRICATLine_PT.SystemId // BET FN Source ID
                     );

            FashionSetup_LT.TestField("Retail Price Group");
            CreateSalesPriceForNewVariantV16(EDISetup_LT,
                                            INPRICATLine_PT."Item No. (internal)",
                                            INPRICATLine_PT."Variant Code (internal)",
                                            '',
                                            INPRICATLine_PT."Currency Code (Sale)",
                                            Enum::"Price Source Type"::"Customer Price Group",
                                            FashionSetup_LT."Retail Price Group",
                                            INPRICATLine_PT."Starting Date Price (int.)",
                                            INPRICATLine_PT."Suggested Retail Price (int.)",
                                            INPRICATLine_PT."Label Price (LCY) (internal)",
                                            Enum::"BET FN Price List Source Type"::"IN PRICAT", // BET FN Source Type
                                            INPRICATLine_PT."Document No.", // BET FN Source No
                                            INPRICATLine_PT."Line No.", // BET FN Source Line No
                                            INPRICATLine_PT.SystemId // BET FN Source ID
                                            );
        end;
    end;

    local procedure UpdatePurchasePriceV16(INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    var
        PriceListLine: Record "Price List Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdatePurchasePrice(INPRICATLine_PT, IsHandled);
        if not IsHandled then begin
            PriceListLine.Reset();
            PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
            PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
            PriceListLine.SetRange("Source No.", INPRICATLine_PT."Vendor No.");
            PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
            PriceListLine.SetRange("Asset No.", INPRICATLine_PT."Item No. (internal)");
            PriceListLine.SetRange("Variant Code", INPRICATLine_PT."Variant Code (internal)");
            PriceListLine.SetFilter("Starting Date", '%1|<=%2', 0D, INPRICATLine_PT."Starting Date Price (int.)");
            PriceListLine.SetRange("Currency Code", INPRICATLine_PT."Currency Code (Purchase)");
            PriceListLine.LockTable();
            if PriceListLine.FindLast() then
                // Falls EK-Preis unterschiedlich wird dieser aktualisiert...
                if (PriceListLine."Direct Unit Cost" <> INPRICATLine_PT."Catalog Price Purchase (int.)") and
                (INPRICATLine_PT."Catalog Price Purchase (int.)" > 0)
                then begin
                    PriceListLine."Direct Unit Cost" := INPRICATLine_PT."Catalog Price Purchase (int.)";
                    PriceListLine.Modify();
                end;
        end;
    end;

    procedure CreateDirectUnitCostForNewVariantV16(BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; PurchPrice: Decimal; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    var
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", VendorNo);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", ItemNo);
        PriceListLine.SetRange("Variant Code", VariantCode);
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Currency Code", CurrencyCode);
        PriceListLine.SetRange("Unit of Measure Code", '');
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        if PriceListLine.IsEmpty() then begin
            CreatePurchasePriceListHeader(PriceListHeader, BETFNEDISetup, CurrencyCode, VendorNo, StartingDate, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
            CreatePurchasePriceListLine(PriceListHeader, BETFNEDISetup, ItemNo, VariantCode, UOM, CurrencyCode, VendorNo, StartingDate, PurchPrice, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
        end;
    end;

    local procedure CreatePurchasePriceListLine(PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; PurchPrice: Decimal; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListLine: Record "Price List Line";
        NextLineNo: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreatePurchasePriceListLine(PriceListHeader, BETFNEDISetup, ItemNo, VariantCode, UOM, CurrencyCode, VendorNo, StartingDate, PurchPrice, IsHandled);
        if IsHandled then
            exit;

        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                            NextLineNo, // LineNo = 0
                            PriceListHeader.Code, // PriceListCode
                            PriceListLine."Price Type"::Purchase, // PriceType
                            PriceListLine."Source Type"::Vendor, // SourceType
                            '', // ParentSourceNo
                            VendorNo, // SourceNo
                            PriceListLine."Amount Type"::Price, // AmountType
                            PriceListLine."Asset Type"::Item, // AssetType
                            ItemNo, // AssetNo
                            VariantCode, // VariantCode
                            StartingDate, // StartingDate
                            0D, // EndingDate
                            PurchPrice, // PriceValue
                            0, // DiscountValue
                            PriceListHeader.Status,
                            CurrencyCode, // CurrencyCode
                            UOM, // Unit of Measure Code
                            0, // Suggested Retail Price
                            false, // Price Including VAT
                            BETFNSourceType, // BET FN Source Type
                            BETFNSourceNo, // BET FN Source No
                            BETFNSourceLineNo, // BET FN Source Line No
                            BETFNSourceId // BET FN Source ID
                            );
    end;

    local procedure CreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
        Description: Text[250];
    begin
        OnBeforeCreatePurchasePriceListHeader(PriceListHeader, Description, CurrencyCode, VendorNo, StartingDate);

        case BETFNEDISetup."Purchase Price List Type" of
            BETFNEDISetup."Purchase Price List Type"::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr)
                end;
            BETFNEDISetup."Purchase Price List Type"::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                            Description,
                                                            Enum::"Price Source Group"::Vendor,
                                                            Enum::"Price Source Type"::Vendor,
                                                            VendorNo,
                                                            Enum::"Price Type"::Purchase,
                                                            CurrencyCode,
                                                            StartingDate,
                                                            0D,
                                                            Enum::"Price Status"::Draft,
                                                            Enum::"Price Amount Type"::Price,
                                                            false,
                                                            BETFNSourceType, // BET FN Source Type
                                                            BETFNSourceNo, // BET FN Source No
                                                            BETFNSourceLineNo, // BET FN Source Line No
                                                            BETFNSourceId, // BET FN Source ID
                                                            false);
            BETFNEDISetup."Purchase Price List Type"::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                         Enum::"Price Source Group"::Vendor,
                                        Enum::"Price Source Type"::Vendor,
                                        VendorNo,
                                        Enum::"Price Type"::Purchase,
                                        CurrencyCode,
                                        StartingDate,
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Vendor,
                                                                Enum::"Price Source Type"::Vendor,
                                                                VendorNo,
                                                                Enum::"Price Type"::Purchase,
                                                                CurrencyCode,
                                                                StartingDate,
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                BETFNSourceType, // BET FN Source Type
                                                                BETFNSourceNo, // BET FN Source No
                                                                BETFNSourceLineNo, // BET FN Source Line No
                                                                BETFNSourceId, // BET FN Source ID
                                                                false);
            else
                OnCreatePurchasePriceListHeaderPriceListType(PriceListHeader, Description, CurrencyCode, VendorNo, StartingDate);
        end;

        OnAfterCreatePurchasePriceListHeader(PriceListHeader, CurrencyCode, VendorNo, StartingDate);
        PriceListHeader.Modify();
    end;

    procedure CreateSalesPriceForNewVariantV16(BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                  StartingDate: Date;
                                                                                                                                                                                                  GrSalesPrice: Decimal;
                                                                                                                                                                                                  SuggestedRetailPrice: Decimal; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    var
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceSourceType);
        PriceListLine.SetRange("Source No.", SourceNo);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", ItemNo);
        PriceListLine.SetRange("Variant Code", VariantCode);
        PriceListLine.SetRange("Starting Date", StartingDate);
        PriceListLine.SetRange("Currency Code", CurrencyCode);
        PriceListLine.SetFilter("Unit of Measure Code", '%1|%2', '', UOMCode);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        if PriceListLine.IsEmpty() then begin
            CreateSalesPriceListHeader(PriceListHeader, BETFNEDISetup, CurrencyCode, PriceSourceType, SourceNo, StartingDate, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
            CreateSalesPriceListLine(PriceListHeader, ItemNo, VariantCode, UOMCode, CurrencyCode, PriceSourceType, SourceNo, StartingDate, GrSalesPrice, SuggestedRetailPrice, BETFNSourceType, BETFNSourceNo, BETFNSourceLineNo, BETFNSourceId);
        end;
    end;

    local procedure CreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                               StartingDate: Date; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    var
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PriceListManagement: Codeunit "Price List Management";
        Description: Text[250];
        DefaultPriceListCode: Code[20];
        PriceListMissingErr: Label 'Price List %1 does not exist. Please update the default code in %2.', Comment = '%1 price list no., %2 setup table name.';
    begin
        OnBeforeCreateSalesPriceListHeader(PriceListHeader, Description, BETFNEDISetup, CurrencyCode, PriceSourceType, SourceNo, StartingDate);

        case BETFNEDISetup."Sales Price List Type" of
            BETFNEDISetup."Sales Price List Type"::"Default Price List":
                begin
                    DefaultPriceListCode := PriceListManagement.GetDefaultPriceListCode(PriceListHeader."Price Type"::Sale, PriceListHeader."Source Group"::Customer, true);
                    if not PriceListHeader.Get(DefaultPriceListCode) then
                        Error(PriceListMissingErr)
                end;
            BETFNEDISetup."Sales Price List Type"::"New Price List":
                BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                            Description,
                                                            Enum::"Price Source Group"::Customer,
                                                            PriceSourceType,
                                                            SourceNo,
                                                            Enum::"Price Type"::Sale,
                                                            CurrencyCode,
                                                            StartingDate,
                                                            0D,
                                                            Enum::"Price Status"::Draft,
                                                            Enum::"Price Amount Type"::Price,
                                                            false,
                                                            BETFNSourceType, // BET FN Source Type
                                                            BETFNSourceNo, // BET FN Source No
                                                            BETFNSourceLineNo, // BET FN Source Line No
                                                            BETFNSourceId, // BET FN Source ID
                                                            false);
            BETFNEDISetup."Sales Price List Type"::"Existing Price List":
                if not BETFNHelpersPriceCalc.FindPriceListHeader(PriceListHeader,
                                        Enum::"Price Source Group"::Customer,
                                        PriceSourceType,
                                        SourceNo,
                                        Enum::"Price Type"::Sale,
                                        CurrencyCode, // always LCY
                                        StartingDate,
                                        0D,
                                        Enum::"Price Status"::Draft,
                                        Enum::"Price Amount Type"::Price
                                        )
                then
                    BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                                Description,
                                                                Enum::"Price Source Group"::Customer,
                                                                PriceSourceType,
                                                                SourceNo,
                                                                Enum::"Price Type"::Sale,
                                                                CurrencyCode, // always LCY
                                                                StartingDate,
                                                                0D,
                                                                Enum::"Price Status"::Draft,
                                                                Enum::"Price Amount Type"::Price,
                                                                false,
                                                                BETFNSourceType, // BET FN Source Type
                                                                BETFNSourceNo, // BET FN Source No
                                                                BETFNSourceLineNo, // BET FN Source Line No
                                                                BETFNSourceId, // BET FN Source ID
                                                                false);
            else
                OnCreateSalesPriceListHeaderPriceListType(PriceListHeader, Description, BETFNEDISetup, CurrencyCode, PriceSourceType, SourceNo, StartingDate);
        end;

        OnAfterCreateSalesPriceListHeader(PriceListHeader, BETFNEDISetup, CurrencyCode, PriceSourceType, SourceNo, StartingDate);
    end;

    local procedure CreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                             StartingDate: Date; GrSalesPrice: Decimal; SuggestedRetailPrice: Decimal; BETFNSourceType: Enum "BET FN Price List Source Type"; BETFNSourceNo: Code[20]; BETFNSourceLineNo: Integer; BETFNSourceId: Guid)
    var
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NextLineNo: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreateSalesPriceListLine(PriceListHeader, ItemNo, VariantCode, UOMCode, CurrencyCode, PriceSourceType, SourceNo, StartingDate, GrSalesPrice, SuggestedRetailPrice, IsHandled);
        if IsHandled then
            exit;

        // use gross sales price if suggested retail price is zero
        if SuggestedRetailPrice <= 0 then
            SuggestedRetailPrice := GrSalesPrice;

        if CustomerPriceGroup.Get(SourceNo) then;       // Init!

        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                    NextLineNo, // LineNo = 0
                                    PriceListHeader.Code, // PriceListCode
                                    PriceListLine."Price Type"::Sale, // PriceType
                                    PriceSourceType, // SourceType
                                    '', // ParentSourceNo
                                    SourceNo, // SourceNo
                                    PriceListLine."Amount Type"::Price, // AmountType
                                    PriceListLine."Asset Type"::Item, // AssetType
                                    ItemNo, // AssetNo
                                    VariantCode, // VariantCode
                                    StartingDate, // StartingDate
                                    0D, // EndingDate
                                    GrSalesPrice, // PriceValue
                                    0, // DiscountValue
                                    PriceListHeader.Status,
                                    CurrencyCode, // CurrencyCode
                                    UOMCode, // Unit of Measure Code
                                    SuggestedRetailPrice, // Suggested Retail Price
                                    CustomerPriceGroup."Price Includes VAT", // Price Including VAT
                                    BETFNSourceType, // BET FN Source Type
                                    BETFNSourceNo, // BET FN Source No
                                    BETFNSourceLineNo, // BET FN Source Line No
                                    BETFNSourceId // BET FN Source ID
                                    ); // Suggested Retail Price
    end;

    procedure UpdateItemInformation(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Item_LT: Record Item;
    begin
        //Aktualisiert Artikelinformation und zugeordnete Artikelinformationen...
        EDISetup_LT.Get();

        //Funktion zur Anlage/Aktualisierung von Preisen
        UpdatePriceTables(INPRICATLine_PT);

        if EDISetup_LT."Create Master Data" then begin

            // Funktion zur aktualisierung der Saison + NOS auf Artikelfarbe
            UpdateItemColourAssignedSeason(INPRICATLine_PT);

            //Aktualisierung der Artikeldimensionen...
            Item_LT.Get(INPRICATLine_PT."Item No. (internal)");

            Item_LT.Validate("BET FN Model Status", Item_LT."BET FN Model Status"::Preparation);

            Item_LT.Modify();

        end;
    end;

    procedure ArchiveInPRICAT(INPRICATHeader_PT: Record "BET FN IN PRICAT Header")
    var
        INPRICATHeader_LT: Record "BET FN IN PRICAT Header";
        INPRICATLine_LT: Record "BET FN IN PRICAT Line";
        ArchivePricatDocumentQst: Label 'Do you want to archive PRICAT Document %1?', Comment = '%1';
    begin
        //Funktion zum archivieren eines IN PRICAT Belegs...
        INPRICATHeader_LT.Reset();
        INPRICATHeader_LT.SetRange("No.", INPRICATHeader_PT."No.");
        if INPRICATHeader_LT.FindSet(true) then
            if GuiAllowed() then
                if Confirm(StrSubstNo(ArchivePricatDocumentQst, INPRICATHeader_LT."No."), false) then begin
                    //1. Setzen des Manuellen archivieren Kennzeichens auf den Zeilen..
                    INPRICATLine_LT.Reset();
                    INPRICATLine_LT.SetRange("Document No.", INPRICATHeader_LT."No.");
                    if not INPRICATLine_LT.IsEmpty() then


                        //2. Archivieren des kompletten Beleges...
                        INPRICATHeader_LT.FindSet(true);

                end;
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        // BEDAV OL CZ 31.03.15
        HideDialog_G := HideDialog_P;
    end;

    procedure SetIgnoreLine(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; SetIgnore_P: Boolean)
    begin
        //beterna BL 10.05.2017
        if INPRICATLine_PT.FindSet(true) then
            repeat
                INPRICATLine_PT.TestField("EAN created", false);
                INPRICATLine_PT."No Process" := SetIgnore_P;
                INPRICATLine_PT.Modify();
            until INPRICATLine_PT.Next() = 0;
    end;

    procedure UpdateEAN(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    var
        EAN_LT: Record "BET FN EAN";
    begin
        //beterna BL 10.05.2017
        INPRICATLine_PT.TestField("EAN created", false);
        INPRICATLine_PT.TestField("No Process", false);

        if Page.RunModal(0, EAN_LT) = Action::LookupOK then begin
            INPRICATLine_PT.EAN := EAN_LT.Code;
            INPRICATLine_PT.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; var Description: Text[250]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchasePriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; Description: Text[250]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePurchasePriceListHeader(var PriceListHeader: Record "Price List Header"; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchasePriceListLine(PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; ItemNo: Code[20]; VariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; VendorNo: Code[10]; StartingDate: Date; PurchPrice: Decimal; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; var Description: Text[250]; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                                           StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesPriceListHeaderPriceListType(var PriceListHeader: Record "Price List Header"; Description: Text[250]; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                                              StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesPriceListHeader(var PriceListHeader: Record "Price List Header"; BETFNEDISetup: Record "BET FN EDI Setup"; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                              StartingDate: Date);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesPriceListLine(PriceListHeader: Record "Price List Header"; ItemNo: Code[20]; VariantCode: Code[10]; UOMCode: Code[10]; CurrencyCode: Code[10]; PriceSourceType: Enum "Price Source Type"; SourceNo: Code[20];
                                                                                                                                                                                                           StartingDate: Date;
                                                                                                                                                                                                           GrSalesPrice: Decimal;
                                                                                                                                                                                                           SuggestedRetailPrice: Decimal;
                                                                                                                                                                                                           var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessINPricatLineForItem(var INPRICATLine: Record "BET FN IN PRICAT Line"; var Item: Record Item);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertColoursAssigned(var INPRICATLine: Record "BET FN IN PRICAT Line"; Item: Record Item; var BETFNColoursAssigned: Record "BET FN Colours Assigned");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateVariant(var INPRICATLine: Record "BET FN IN PRICAT Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdatePurchasePrice(var BETFNINPRICATLine: Record "BET FN IN PRICAT Line"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInPricatProcessed(var BETFNINPRICATHeader: Record "BET FN IN PRICAT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertColourAssigned(var INPRICATLine_PT: Record "BET FN IN PRICAT Line"; Item_PT: Record Item; var ColoursAssigned_LT: Record "BET FN Colours Assigned")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateItemInformation(var INPRICATLine_PT: Record "BET FN IN PRICAT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateColourFromINPRICATLine(var INPRICATLine: Record "BET FN IN PRICAT Line")
    begin
    end;
}