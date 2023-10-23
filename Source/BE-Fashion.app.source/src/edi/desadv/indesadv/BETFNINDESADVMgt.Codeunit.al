/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079467 "BET FN IN DESADV Mgt"
{
    // YB  30.11.2016 - Benutzung von Dialog Mgt. statt Dialog ("if GUIALLOWED then" gelöscht)  (Ticket 758).
    // BL  10.05.2017 - Fkt. UpdateEAN,SetIgnoreLine (#820).
    // BL  30.07.2018 - Ignore Line beachten.
    // CLI 09.08.2019 - Code-Isolierung: Kennzeichen "Allow Overship" in TAB7316 setzen (Fkt. CreateWhseReceiptLines).
    // SKe 26.08.2021 - FN Ticket 1581 #15200.


    trigger OnRun()
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        BETFNEDISetup: Record "BET FN EDI Setup";
        RecordVariant: Variant;
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
    begin
        //BatchProcessInDESADV(INDESADVHeader_LT, true);
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("DESADV Message name");
        RecordVariant := INDESADVHeader_LT;
        BETFNINEDIMessageMgt.Process(BETFNEDISetup."DESADV Message name", RecordVariant, true, true, HideDialog_G);
    end;

    var
        HideDialog_G: Boolean;

    [Obsolete('#27999 Pending removal - Replaced by procedure ImportFromFile2', '23.0')]
    procedure ImportFromFile(FileName_P: Text[250])
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        INDESADVHeaderBuffer_LT: Record "BET FN IN DESADV Header";
        TempINDESADVHeader_LTT: Record "BET FN IN DESADV Header" temporary;
        INDESADVLineSearch_LT: Record "BET FN IN DESADV Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempVERPACLine_LTT: Record "BET FN VERPAC Line" temporary;
        VERPACLine_LT: Record "BET FN VERPAC Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        Line_L: Text[1024];
        RecordKey_L: Text[6];
        PreviousRecordKey_L: Text[6];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeyVerpac_L: Text[6];
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        VerpacLineNo_L: Integer;
        CreateVerpacLine_L: Boolean;
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileLbl: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEDES';
        ConstKeyLine_L := 'DESADV';
        ConstKeyVerpac_L := 'VERPAC';
        CreateVerpacLine_L := false;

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

                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L = ConstKeyLine_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN DESADV");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN DESADV Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INDESADVHeaderBuffer_LT.Init();
                            INDESADVHeaderBuffer_LT."Import Date" := Today();
                            INDESADVHeaderBuffer_LT."Import Time" := Time();
                            INDESADVHeaderBuffer_LT."File Name" := FileName_P;
                            INDESADVHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INDESADVHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INDESADVHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                        end;
                    ConstKeyVerpac_L:
                        begin
                            TempVERPACLine_LTT.Init();
                            TempVERPACLine_LTT."Record Key" := 'VERPAC';
                            TempVERPACLine_LTT."Document No." := TempINDESADVHeader_LTT."No.";
                            TempVERPACLine_LTT."Hierarchical ID No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."No. of packages per hierarchy" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Packing Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Total Net Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Total Gross Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Measuring Unit Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT.Length := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT.Width := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT.Height := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Measuring Unit of Dimensions" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Label Indicator Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."First ID NVE" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Last ID NVE" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            VerpacLineNo_L := VerpacLineNo_L + 10000;
                            TempVERPACLine_LTT."Line No." := VerpacLineNo_L;

                            TempVERPACLine_LTT.Insert();

                            CreateVerpacLine_L := true;

                        end;
                    ConstKeyLine_L:
                        begin
                            INDESADVLine_LT.Init();
                            INDESADVLine_LT."Record Key" := RecordKey_L;
                            INDESADVLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Vendor Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Delivery Receipt No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Delivery Receipt Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Shipping Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Customer Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Order Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Consignee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.Size := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Delivery Qty" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Measuring Unit" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Order Response No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Distributive Channel" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Additional Partner ID Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Branch" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Carrier" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Purchasing Dept. Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.EPC := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.EK := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            TempINDESADVHeader_LTT.Reset();
                            TempINDESADVHeader_LTT.SetCurrentKey("GLN Vendor (internal)", "Delivery Receipt No. (int.)");
                            TempINDESADVHeader_LTT.SetRange("GLN Vendor (internal)", INDESADVLine_LT."GLN Vendor");
                            TempINDESADVHeader_LTT.SetRange("Delivery Receipt No. (int.)", INDESADVLine_LT."Delivery Receipt No.");
                            if not TempINDESADVHeader_LTT.FindFirst() then begin
                                INDESADVHeader_LT.Init();
                                INDESADVHeader_LT.TransferFields(INDESADVHeaderBuffer_LT);
                                INDESADVHeader_LT."No." := '';
                                INDESADVHeader_LT."GLN Vendor (internal)" := INDESADVLine_LT."GLN Vendor";
                                INDESADVHeader_LT."Delivery Receipt No. (int.)" := INDESADVLine_LT."Delivery Receipt No.";
                                INDESADVHeader_LT.Insert(true);

                                TempINDESADVHeader_LTT.Init();
                                TempINDESADVHeader_LTT.TransferFields(INDESADVHeader_LT);
                                TempINDESADVHeader_LTT.Insert();

                                NextLineNo_L := 10000;
                            end else begin
                                INDESADVHeader_LT.Get(TempINDESADVHeader_LTT."No.");
                                INDESADVLineSearch_LT.Reset();
                                INDESADVLineSearch_LT.SetRange("Document No.", INDESADVHeader_LT."No.");
                                INDESADVLineSearch_LT.LockTable();
                                if INDESADVLineSearch_LT.FindLast() then
                                    NextLineNo_L := INDESADVLineSearch_LT."Line No." + 10000
                                else
                                    NextLineNo_L := 10000;
                            end;

                            INDESADVLine_LT."Document No." := INDESADVHeader_LT."No.";
                            INDESADVLine_LT."Line No." := NextLineNo_L;
                            INDESADVLine_LT."VERPAC Line No." := TempVERPACLine_LTT."Line No.";
                            NextLineNo_L := NextLineNo_L + 10000;

                            INDESADVLine_LT."Origin EAN" := INDESADVLine_LT.EAN;

                            INDESADVLine_LT.Insert();

                            if CreateVerpacLine_L then begin
                                VERPACLine_LT.Init();
                                TempVERPACLine_LTT."Document No." := TempINDESADVHeader_LTT."No.";
                                VERPACLine_LT.TransferFields(TempVERPACLine_LTT);
                                VERPACLine_LT.Insert();
                                CreateVerpacLine_L := false;
                            end;

                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN DESADV");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN DESADV Header", EDIEventJournal_LT."Event No.");
                    end;
                end;
                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN DESADV");

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN DESADV");

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempINDESADVHeader_LTT.Reset(); // process all read messages here, not just the last one
        BatchProcessInDESADV(TempINDESADVHeader_LTT, true);
    end;

    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        INDESADVHeaderBuffer_LT: Record "BET FN IN DESADV Header";
        TempINDESADVHeader_LTT: Record "BET FN IN DESADV Header" temporary;
        INDESADVLineSearch_LT: Record "BET FN IN DESADV Line";
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        TempVERPACLine_LTT: Record "BET FN VERPAC Line" temporary;
        VERPACLine_LT: Record "BET FN VERPAC Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        ImportFileList: List of [Text];
        Line_L: Text[1024];
        RecordKey_L: Text[6];
        PreviousRecordKey_L: Text[6];
        ConstSeparator_L: Text[1];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeyVerpac_L: Text[6];
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        VerpacLineNo_L: Integer;
        CreateVerpacLine_L: Boolean;
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileLbl: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(Separator);
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEDES';
        ConstKeyLine_L := 'DESADV';
        ConstKeyVerpac_L := 'VERPAC';
        CreateVerpacLine_L := false;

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

                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);

                RecordKey_L := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L = ConstKeyLine_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN DESADV");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN DESADV Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INDESADVHeaderBuffer_LT.Init();
                            INDESADVHeaderBuffer_LT."Import Date" := Today();
                            INDESADVHeaderBuffer_LT."Import Time" := Time();
                            INDESADVHeaderBuffer_LT."File Name" := FileName_P;
                            INDESADVHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INDESADVHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INDESADVHeaderBuffer_LT."Message Name" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVHeaderBuffer_LT."ID Receiver" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVHeaderBuffer_LT."ID Sender" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                        end;
                    ConstKeyVerpac_L:
                        begin
                            TempVERPACLine_LTT.Init();
                            TempVERPACLine_LTT."Record Key" := 'VERPAC';
                            TempVERPACLine_LTT."Document No." := TempINDESADVHeader_LTT."No.";
                            TempVERPACLine_LTT."Hierarchical ID No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."No. of packages per hierarchy" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Packing Type" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Total Net Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Total Gross Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Measuring Unit Weight" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT.Length := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT.Width := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT.Height := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Measuring Unit of Dimensions" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Label Indicator Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."First ID NVE" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            TempVERPACLine_LTT."Last ID NVE" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            VerpacLineNo_L := VerpacLineNo_L + 10000;
                            TempVERPACLine_LTT."Line No." := VerpacLineNo_L;

                            TempVERPACLine_LTT.Insert();

                            CreateVerpacLine_L := true;

                        end;
                    ConstKeyLine_L:
                        begin
                            INDESADVLine_LT.Init();
                            INDESADVLine_LT."Record Key" := RecordKey_L;
                            INDESADVLine_LT."Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Vendor Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Delivery Receipt No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Delivery Receipt Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Shipping Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Customer Order No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Order Position No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Order Date" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Customer" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Consignee" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.EAN := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Vendor Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.Size := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.Colour := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Colour Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Item Description" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Delivery Qty" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Measuring Unit" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Order Response No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Customer Item No." := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Distributive Channel" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Additional Partner ID Vendor" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Branch" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."GLN Carrier" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT."Purchasing Dept. Code" := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.EPC := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);
                            INDESADVLine_LT.EK := EDIMgt_LC.GetNextToken(Line_L, ConstSeparator_L);

                            TempINDESADVHeader_LTT.Reset();
                            TempINDESADVHeader_LTT.SetCurrentKey("GLN Vendor (internal)", "Delivery Receipt No. (int.)");
                            TempINDESADVHeader_LTT.SetRange("GLN Vendor (internal)", INDESADVLine_LT."GLN Vendor");
                            TempINDESADVHeader_LTT.SetRange("Delivery Receipt No. (int.)", INDESADVLine_LT."Delivery Receipt No.");
                            if not TempINDESADVHeader_LTT.FindFirst() then begin
                                INDESADVHeader_LT.Init();
                                INDESADVHeader_LT.TransferFields(INDESADVHeaderBuffer_LT);
                                INDESADVHeader_LT."No." := '';
                                INDESADVHeader_LT."GLN Vendor (internal)" := INDESADVLine_LT."GLN Vendor";
                                INDESADVHeader_LT."Delivery Receipt No. (int.)" := INDESADVLine_LT."Delivery Receipt No.";
                                INDESADVHeader_LT.Insert(true);

                                TempINDESADVHeader_LTT.Init();
                                TempINDESADVHeader_LTT.TransferFields(INDESADVHeader_LT);
                                TempINDESADVHeader_LTT.Insert();

                                NextLineNo_L := 10000;
                            end else begin
                                INDESADVHeader_LT.Get(TempINDESADVHeader_LTT."No.");
                                INDESADVLineSearch_LT.Reset();
                                INDESADVLineSearch_LT.SetRange("Document No.", INDESADVHeader_LT."No.");
                                INDESADVLineSearch_LT.LockTable();
                                if INDESADVLineSearch_LT.FindLast() then
                                    NextLineNo_L := INDESADVLineSearch_LT."Line No." + 10000
                                else
                                    NextLineNo_L := 10000;
                            end;

                            INDESADVLine_LT."Document No." := INDESADVHeader_LT."No.";
                            INDESADVLine_LT."Line No." := NextLineNo_L;
                            INDESADVLine_LT."VERPAC Line No." := TempVERPACLine_LTT."Line No.";
                            NextLineNo_L := NextLineNo_L + 10000;

                            INDESADVLine_LT."Origin EAN" := INDESADVLine_LT.EAN;

                            INDESADVLine_LT.Insert();

                            if CreateVerpacLine_L then begin
                                VERPACLine_LT.Init();
                                TempVERPACLine_LTT."Document No." := TempINDESADVHeader_LTT."No.";
                                VERPACLine_LT.TransferFields(TempVERPACLine_LTT);
                                VERPACLine_LT.Insert();
                                CreateVerpacLine_L := false;
                            end;

                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), EDIEventJournal_LT."Document Type"::"IN DESADV");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN DESADV Header", EDIEventJournal_LT."Event No.");
                    end;
                end;
                // Fashion BEDAV YB 30.11.16 ...
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            // ... Fashion BEDAV YB 30.11.16
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', EDIEventJournal_LT."Document Type"::"IN DESADV");

            // Fashion BEDAV YB 30.11.16 ...
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
            // ... Fashion BEDAV YB 30.11.16
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, EDIEventJournal_LT."Document Type"::"IN DESADV");

        Commit();

        EDIMgt_LC.ArchiveFile(FileName_P);

        TempINDESADVHeader_LTT.Reset(); // process all read messages here, not just the last one
        BatchProcessInDESADV(TempINDESADVHeader_LTT, true);
    end;

    procedure BatchCheckINDESADV(var INDESADVHeader_PT: Record "BET FN IN DESADV Header")
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckDocumentsLbl: Label 'Check Documents: ';
    begin
        if INDESADVHeader_PT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INDESADVHeader_PT.Count(), CheckDocumentsLbl);
            HideDialog_L := HideDialog_G;
            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(2);

                SetHideDialog(true);
                INDESADVHeader_LT.Get(INDESADVHeader_PT."No.");
                CheckINDESADV(INDESADVHeader_PT);
                SetHideDialog(HideDialog_L);

            until INDESADVHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CheckINDESADV(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"): Boolean
    var
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
        WhseReceiptHeader_LT: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        DateBuffer_L: Date;
        InternalParticipantNo_L: Code[20];
        Parameter_L: Code[10];
        ErrorText_L: Text;
        HasAtLeastOneError_L: Boolean;
        NoLinesFoundErr: Label 'No lines found';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
        XForDeliveryReceiptNoAlreadyExistingErr: Label '%1 for Delivery Rcpt. No. %2 already exists. Document No.: %3.', Comment = '%1 %2 %3';
        CheckLinesLbl: Label 'Check Lines: ';
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1';
    begin
        //Neue Funktion zur Überprüfung der DESADV
        INDESADVHeader_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0);
        EDIErrorCodesSetup_LT.Get();

        INDESADVLine_LT.Reset();
        INDESADVLine_LT.SetRange("Document No.", INDESADVHeader_PT."No.");
        INDESADVLine_LT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if INDESADVLine_LT.FindSet(true) then begin

            //Prüfen, ob DESADV im akt. Mandant verarbeitet werden darf
            if not EDIMgt_LC.CheckProcess(ErrorText_L, Database::"BET FN IN DESADV Header") then begin
                INDESADVHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."No Process", ErrorText_L, '');
            end;

            //Prüfen, ob GLN Vendor gefüllt ist
            if INDESADVHeader_PT."GLN Vendor (internal)" = '' then begin
                INDESADVHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INDESADVHeader_PT.FieldCaption("GLN Vendor (internal)")), INDESADVHeader_PT.FieldCaption("GLN Vendor (internal)"));
            end;

            //interne Teilnehmernummer
            EDIMgt_LC.GetInternalParticipantNo4(INDESADVHeader_PT."GLN Vendor (internal)", 0, Parameter_L, InternalParticipantNo_L, ErrorText_L);
            if ErrorText_L <> '' then begin
                INDESADVHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, INDESADVHeader_PT.FieldCaption("GLN Vendor (internal)"));
            end;

            INDESADVHeader_PT."Buy-from Vendor No." := InternalParticipantNo_L;

            // Prüfen, ob Kreditor auf <> Gesperrt ist + auf "Fibu geprüft"
            EDIMgt_LC.CheckVendorBlockedChecked(INDESADVHeader_PT."Buy-from Vendor No.", ErrorText_L);
            if ErrorText_L <> '' then begin
                INDESADVHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, INDESADVHeader_PT.FieldCaption("GLN Vendor (internal)"));
            end;

            //Prüfen, ob DESADV mit EdiPartnerCode verarbeitet werden darf
            INDESADVHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(INDESADVHeader_PT."Buy-from Vendor No.", 1);

            if INDESADVHeader_PT."EDI Partner Code" <> '' then
                if EDIPartnerMgt_LC.CheckEdiPartnerBlocked(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."EDI Partner Code") then begin
                    INDESADVHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."No Process EDI Partner", '', INDESADVHeader_PT.FieldCaption("EDI Partner Code"));
                end;

            //Prüfung Lieferscheindatum
            DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INDESADVLine_LT."Delivery Receipt Date");
            if DateBuffer_L <> 0D then
                INDESADVHeader_PT."Delivery Receipt Date (int.)" := DateBuffer_L
            else begin
                INDESADVHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."IN DESADV Del. Rcpt. Date nVal", '', INDESADVHeader_PT.FieldCaption("Delivery Receipt Date (int.)"));
            end;

            //Prüfung der Zeilen
            if not HideDialog_G then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(INDESADVLine_LT.Count(), CheckLinesLbl);
            end;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);

                if not CheckINDESADVLine(INDESADVHeader_PT, INDESADVLine_LT) and not HasAtLeastOneError_L then begin
                    INDESADVHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                        EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ErrorInLineErr, INDESADVLine_LT."Line No."), '');
                    HasAtLeastOneError_L := true;
                end;
            until INDESADVLine_LT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end else begin
            INDESADVHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", NoLinesFoundErr, '');
        end;

        if not INDESADVHeader_PT."Document created" then begin
            //Prüfung, ob Wareneingang bereits existiert...
            WhseReceiptHeader_LT.Reset();
            WhseReceiptHeader_LT.SetRange("BET FN Vendor No", INDESADVHeader_PT."Buy-from Vendor No.");
            WhseReceiptHeader_LT.SetRange("Vendor Shipment No.", INDESADVHeader_PT."Delivery Receipt No. (int.)");
            if WhseReceiptHeader_LT.FindFirst() then begin
                INDESADVHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."IN DESADV Existing Whse. Rcpt.",
                                                    StrSubstNo(XForDeliveryReceiptNoAlreadyExistingErr, WhseReceiptHeader_LT.TableCaption(), INDESADVHeader_PT."Delivery Receipt No. (int.)", WhseReceiptHeader_LT."No."), INDESADVHeader_PT.FieldCaption("Delivery Receipt No. (int.)"));
            end;

            //Prüfung, ob geb. Wareneingang bereits existiert...
            PostedWhseReceiptHeader_LT.Reset();
            PostedWhseReceiptHeader_LT.SetRange("BET FN Vendor No", INDESADVHeader_PT."Buy-from Vendor No.");
            PostedWhseReceiptHeader_LT.SetRange("Vendor Shipment No.", INDESADVHeader_PT."Delivery Receipt No. (int.)");
            if PostedWhseReceiptHeader_LT.FindFirst() then begin
                INDESADVHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."IN DESADV Existing Whse. Rcpt.",
                                                    StrSubstNo(XForDeliveryReceiptNoAlreadyExistingErr, PostedWhseReceiptHeader_LT.TableCaption(), INDESADVHeader_PT."Delivery Receipt No. (int.)", PostedWhseReceiptHeader_LT."No."), INDESADVHeader_PT.FieldCaption("Delivery Receipt No. (int.)"));
            end;
        end;

        INDESADVHeader_PT.Modify();
        exit(not INDESADVHeader_PT."Has Error");
    end;

    procedure CheckINDESADVLine(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line"): Boolean
    var
        EAN_LT: Record "BET FN EAN";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DecimalBuffer_L: Decimal;
        InternalParticipantNo_L: Code[20];
        Parameter_L: Code[10];
        ErrorText_L: Text;
        InvalidValueInFieldErr: Label 'The value of field %1 is not valid.', Comment = '%1';
        ExistingINORDRSPTxt: Label 'Existing IN ORDRSP Documents. Vendor No. %1, Vendor Order No. %2.', Comment = '%1 %2';
    begin
        // beterna BL 30.07.2018 ...
        if INDESADVLine_PT."Ignore Line" then
            exit(true);
        // ... beterna BL 30.07.2018

        //Neue Funktion zur Überprüfung der DESADV
        INDESADVLine_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.");
        EDIErrorCodesSetup_LT.Get();

        //Pflichtfeldprüfung...
        CheckFields(INDESADVLine_PT);

        //Prüfung auf Gültigkeit der EAN (Prüfziffer)
        if not FashionCheckMgt_LC.CheckEANCode(INDESADVLine_PT.EAN, false) then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."EAN not Valid", '', INDESADVLine_PT.FieldCaption(EAN));
        end;

        //Prüfung ob EAN vorhanden...

        if not EAN_LT.Get(INDESADVLine_PT.EAN) then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."EAN Not Existing", '', INDESADVLine_PT.FieldCaption(EAN));
        end else
            INDESADVLine_PT."EAN (internal)" := INDESADVLine_PT.EAN;

        INDESADVLine_PT."Item No. (internal)" := EAN_LT."Item No.";
        INDESADVLine_PT."Variant Code (internal)" := EAN_LT."Variant Code";

        //interne Teilnehmernummer...
        EDIMgt_LC.GetInternalParticipantNo4(INDESADVLine_PT."GLN Consignee", 2, Parameter_L, InternalParticipantNo_L, ErrorText_L);
        if ErrorText_L <> '' then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."No Internal Participant", ErrorText_L, INDESADVLine_PT.FieldCaption("GLN Consignee"));
        end;

        INDESADVLine_PT."Location Code (internal)" := InternalParticipantNo_L;

        //Liefermenge DESADV...
        if (Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(INDESADVLine_PT."Delivery Qty")) and (DecimalBuffer_L > 0)) then
            INDESADVLine_PT."Delivery Qty (internal)" := DecimalBuffer_L
        else begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Order Quantity not Valid", StrSubstNo(InvalidValueInFieldErr, INDESADVLine_PT.FieldCaption("Delivery Qty")), INDESADVLine_PT.FieldCaption("Delivery Qty"));
        end;

        INDESADVLine_PT."Delivery Receipt No. (int.)" := INDESADVHeader_PT."Delivery Receipt No. (int.)";
        INDESADVLine_PT."Vendor No. (int.)" := INDESADVHeader_PT."Buy-from Vendor No.";
        INDESADVLine_PT."Vendor Order No. (int.)" := INDESADVLine_PT."Vendor Order No.";

        // Prüfung, ob DESADV-Zeile eine EK-Bestellung findet ...
        // nur wenn bei Überprüfung vorher kein Fehler aufgetreten ist ...
        INDESADVLine_PT."Check Purchase Order" := false;
        if not INDESADVLine_PT."Has Error" then
            if not GetPurchaseLine(INDESADVHeader_PT, INDESADVLine_PT, true) then
                INDESADVLine_PT."Check Purchase Order" := true;

        // Prüfen, ob es für die IN DESADV-Zeile eine IN ORDRSP-Zeile gibt..
        INORDRSPHeader_LT.Reset();
        INORDRSPHeader_LT.SetCurrentKey("GLN Vendor (internal)", "Order Response No. (internal)", "Vendor Order No. (internal)");
        INORDRSPHeader_LT.SetRange("GLN Vendor (internal)", INDESADVLine_PT."GLN Vendor");
        INORDRSPHeader_LT.SetRange("Vendor Order No. (internal)", INDESADVLine_PT."Vendor Order No. (int.)");
        if not INORDRSPHeader_LT.IsEmpty() then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Order Quantity not Valid", StrSubstNo(ExistingINORDRSPTxt, INDESADVLine_PT."Vendor No. (int.)", INDESADVLine_PT."Vendor Order No. (int.)"), INDESADVLine_PT.FieldCaption("Vendor Order No. (int.)"));
        end;


        INDESADVLine_PT.Modify();
        exit(not INDESADVLine_PT."Has Error");
    end;

    procedure CheckFields(var INDESADVLine_PT: Record "BET FN IN DESADV Line")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        FieldIsEmptyErr: Label 'Field %1 is empty.', Comment = '%1';
    begin
        //Pflichtfeldprüfung, ob Werte gefüllt sind
        EDIErrorCodesSetup_LT.Get();

        //Prüfen ob Kred.-Auftragsnr. gefüllt ist...
        if INDESADVLine_PT."Vendor Order No." = '' then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INDESADVLine_PT.FieldCaption("Vendor Order No.")), INDESADVLine_PT.FieldCaption("Vendor Order No."));
        end;

        //Prüfen ob Lieferscheinnr. gefüllt ist....
        if INDESADVLine_PT."Delivery Receipt No." = '' then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INDESADVLine_PT.FieldCaption("Delivery Receipt No.")), INDESADVLine_PT.FieldCaption("Delivery Receipt No."));
        end;

        //Prüfen ob Lieferscheindatum gefüllt ist....
        if INDESADVLine_PT."Delivery Receipt Date" = '' then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INDESADVLine_PT.FieldCaption("Delivery Receipt Date")), INDESADVLine_PT.FieldCaption("Delivery Receipt Date"));
        end;

        //Prüfen ob GLN Warenempfänger gefüllt ist...
        if INDESADVLine_PT."GLN Consignee" = '' then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INDESADVLine_PT.FieldCaption("GLN Consignee")), INDESADVLine_PT.FieldCaption("GLN Consignee"));
        end;

        //Prüfen ob EAN gefüllt...
        if INDESADVLine_PT.EAN = '' then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INDESADVLine_PT.FieldCaption(EAN)), INDESADVLine_PT.FieldCaption(EAN));
        end;

        //Prüfen ob Liefermenge gefüllt ist...
        if INDESADVLine_PT."Delivery Qty" = '' then begin
            INDESADVLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Line", INDESADVLine_PT."Document No.", INDESADVLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(FieldIsEmptyErr, INDESADVLine_PT.FieldCaption("Delivery Qty")), INDESADVLine_PT.FieldCaption("Delivery Qty"));
        end;
    end;

    procedure BatchProcessInDESADV(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; FileImport_P: Boolean): Boolean
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        ProcessINDESADVTxt: Label 'Process IN DESADV Documents: ';
    begin
        //Neue Funktion zur Stapelverarbeitung IN ORDRSP
        if INDESADVHeader_PT.FindSet(true) then begin
            if not HideDialog_G then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(INDESADVHeader_PT.Count(), ProcessINDESADVTxt);
            end;

            HideDialog_L := HideDialog_G;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);
                SetHideDialog(true);

                StartProcessInDESADV(INDESADVHeader_PT, FileImport_P);

                SetHideDialog(HideDialog_L);
            until INDESADVHeader_PT.Next() = 0;

            SetHideDialog(false);

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end;
    end;

    procedure StartProcessInDESADV(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; FileImport_P: Boolean)
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Verarbeitung enthält COMMIT !!!!
        if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0, FileImport_P, HideDialog_G) then begin
            INDESADVHeader_LT.Get(INDESADVHeader_PT."No.");
            INDESADVHeader_LT."Has Error" := true;

            EDIErrorCodesSetup_LT.Get();
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_LT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", GetLastErrorText(), '');
            INDESADVHeader_LT.Modify();
        end;
    end;

    procedure ProcessInDESADV(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; FileImport_P: Boolean): Boolean
    var
        TempINDESADVLine_LTT: Record "BET FN IN DESADV Line" temporary;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorInCheckingProcessMsg: Label 'IN DESADV Document %1 could not be processed, because errors occured in the checking process.', Comment = '%1';
        NoProcessOnFileImportMsg: Label 'No Process on File Import.';
        WHSReceiptDocumentHasBeenCreatedErr: Label 'For IN DESADV Document %1 Whse. Receipt Document has been created.', Comment = '%1';
    begin
        //Neue Funktion zur Verarbeitung einer IN DESADV
        if not CheckINDESADV(INDESADVHeader_PT) then begin
            if GuiAllowed() and not HideDialog_G then
                Message(ErrorInCheckingProcessMsg);

            exit(false);
        end;

        //Prüfen, ob bei File-Import DESADV automatisch verarbeitet werden darf
        if FileImport_P and
           not EDIPartnerMgt_LC.CheckEdiPartnerAdhocImport(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."EDI Partner Code")
        then begin
            if GuiAllowed() and not HideDialog_G then
                Message(NoProcessOnFileImportMsg);

            exit(false);
        end;

        //Prüfen, ob WE-Köpfe noch nicht erstellt wurden
        if INDESADVHeader_PT."Document created" then
            Error(WHSReceiptDocumentHasBeenCreatedErr, INDESADVHeader_PT."No.");

        //Komprimieren der IN DESADV Zeilen
        CompressInDESADVLine(INDESADVHeader_PT, TempINDESADVLine_LTT);

        //Verarbeite für EK-Bestellung
        if not ProcessInDESADVforPurchaseOrder(INDESADVHeader_PT, TempINDESADVLine_LTT, true) then
            exit(false);

        //Verarbeite Für WE-Erstellung
        ProcessInDESADVforWhseReceipt(INDESADVHeader_PT, TempINDESADVLine_LTT);

        INDESADVHeader_PT."Document created" := true;
        INDESADVHeader_PT."Document Creation Date" := WorkDate();
        INDESADVHeader_PT."Document Creation Time" := Time();
        INDESADVHeader_PT.Modify();

        //Verbuche WE automatisch an Hand EDI Partner Code,
        ProcessPostWhseReceipts(INDESADVHeader_PT, true);

        //Error('ABBRUCH');
    end;

    procedure CompressInDESADVLine(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PTT: Record "BET FN IN DESADV Line" temporary)
    var
        INDESADVLine_LT: Record "BET FN IN DESADV Line";
    begin
        INDESADVLine_PTT.Reset();
        INDESADVLine_PTT.DeleteAll();

        INDESADVLine_LT.Reset();
        INDESADVLine_LT.SetCurrentKey("Delivery Receipt No. (int.)", "Vendor Order No.", "Customer Order No.", "GLN Consignee", "Purchase Order No. (int.)", "Purchase Order Line No. (int.)", "EAN (internal)");
        INDESADVLine_LT.SetRange("Document No.", INDESADVHeader_PT."No.");
        INDESADVLine_LT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if INDESADVLine_LT.FindSet() then
            repeat

                INDESADVLine_PTT.Reset();
                INDESADVLine_PTT.SetRange("Delivery Receipt No.", INDESADVLine_LT."Delivery Receipt No.");
                INDESADVLine_PTT.SetRange("Vendor Order No.", INDESADVLine_LT."Vendor Order No.");
                INDESADVLine_PTT.SetRange("Customer Order No.", INDESADVLine_LT."Customer Order No.");
                INDESADVLine_PTT.SetRange("GLN Consignee", INDESADVLine_LT."GLN Consignee");
                INDESADVLine_PTT.SetRange("Purchase Order No. (int.)", INDESADVLine_LT."Purchase Order No. (int.)");
                INDESADVLine_PTT.SetRange("Purchase Order Line No. (int.)", INDESADVLine_LT."Purchase Order Line No. (int.)");
                //    INDESADVLine_PTT.SetRange("EAN (internal)",INDESADVLine_LT."EAN (internal)");
                INDESADVLine_PTT.SetRange("Item No. (internal)", INDESADVLine_LT."Item No. (internal)");
                INDESADVLine_PTT.SetRange("Variant Code (internal)", INDESADVLine_LT."Variant Code (internal)");
                if not INDESADVLine_PTT.FindFirst() then begin
                    INDESADVLine_PTT.Init();
                    INDESADVLine_PTT.TransferFields(INDESADVLine_LT);
                    if (INDESADVLine_PTT."Purchase Order No. (int.)" = '') or
                       (INDESADVLine_PTT."Purchase Order Line No. (int.)" = 0)
                    then
                        INDESADVLine_PTT."Check Purchase Order" := true;
                    INDESADVLine_PTT.Insert();
                end else begin
                    INDESADVLine_PTT."Delivery Qty (internal)" := INDESADVLine_PTT."Delivery Qty (internal)" + INDESADVLine_LT."Delivery Qty (internal)";
                    INDESADVLine_PTT.Modify();
                end;

            until INDESADVLine_LT.Next() = 0;

    end;

    procedure StartManualProcessInDESADVforPurchaseOrder(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"): Boolean
    var
        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
        TempINDESADVLine_LTT: Record "BET FN IN DESADV Line" temporary;
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
        RecordVariant: Variant;
        Result: Boolean;
        IsHandled: Boolean;
    begin
        //Manuelle Verarbeitung einer IN DESADV zum finden der EK-Bestellzeilen
        BETFNEDISetup.Get();
        BETFNEDISetup.TestField("DESADV Message name");

        BETFNINDESADVHeader := INDESADVHeader_PT;
        BETFNINDESADVHeader.SetRecFilter();

        RecordVariant := BETFNINDESADVHeader;

        //if not CheckINDESADV(INDESADVHeader_PT) then
        BETFNINEDIMessageMgt.Check(BETFNEDISetup."DESADV Message name", RecordVariant, HideDialog_G);

        INDESADVHeader_PT.Find('=');

        if INDESADVHeader_PT."Has Error" then
            exit(false);

        INDESADVHeader_PT.TestField("Document created", false);

        Result := false;
        IsHandled := false;

        // subscribe to this event to replace the calls to CompressInDESADVLine and ProcessInDESADVforPurchaseOrder with your own code
        // the function StartManualProcessInDESADVforPurchaseOrder is not part of the interface "BET FN IN EDI Message" since it is DESADV specific
        OnStartManualProcessInDESADVforPurchaseOrder(INDESADVHeader_PT, Result, IsHandled);

        if not IsHandled then begin
            //Komprimieren der IN DESADV Zeilen
            CompressInDESADVLine(INDESADVHeader_PT, TempINDESADVLine_LTT);

            if ProcessInDESADVforPurchaseOrder(INDESADVHeader_PT, TempINDESADVLine_LTT, false) then begin
                BETFNINDESADVHeader := INDESADVHeader_PT;
                BETFNINDESADVHeader.SetRecFilter();
                RecordVariant := BETFNINDESADVHeader;

                //exit(CheckINDESADV(INDESADVHeader_PT));
                BETFNINEDIMessageMgt.Check(BETFNEDISetup."DESADV Message name", RecordVariant, HideDialog_G);
                INDESADVHeader_PT.Find('=');

                exit(not INDESADVHeader_PT."Has Error");
            end;

            exit(false);
        end else
            exit(Result);
    end;

    procedure ProcessInDESADVforPurchaseOrder(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line"; FromProcessInDESADV_P: Boolean): Boolean
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        TempPurchaseHeaderForRelease_LTT: Record "Purchase Header" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        PurchaseOrdersCannotBeCreatedErr: Label 'Purchase Orders cannot be created by processing DESADVs.';
    begin
        //Prüfung ob EK-Bestellungen vorhanden sind und autmoatisch erstellt werden dürfen....
        EDIPartner_LT.Get(INDESADVHeader_PT."EDI Partner Code");

        INDESADVLine_PT.Reset();
        INDESADVLine_PT.SetRange("Document No.", INDESADVHeader_PT."No.");
        INDESADVLine_PT.SetRange("Check Purchase Order", true);
        INDESADVLine_PT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if not INDESADVLine_PT.IsEmpty() then
            if not EDIPartner_LT."IN DESADV Cr. Purch. Order" and
               FromProcessInDESADV_P
            then begin

                INDESADVHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN DESADV Header", INDESADVHeader_PT."No.", 0,
                                                    EDIErrorCodesSetup_LT."Default Error Code", PurchaseOrdersCannotBeCreatedErr, '');
                INDESADVHeader_PT.Modify();
                if GuiAllowed() and
                   not HideDialog_G
                then
                    Message(PurchaseOrdersCannotBeCreatedErr);

                exit(false);
            end;

        TempPurchaseHeaderForRelease_LTT.Reset();
        TempPurchaseHeaderForRelease_LTT.DeleteAll();

        INDESADVLine_PT.Reset();
        INDESADVLine_PT.SetRange("Document No.", INDESADVHeader_PT."No.");
        INDESADVLine_PT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if INDESADVLine_PT.FindSet() then
            repeat
                //Prüfe, ob EK-Bestellzeile existiert
                if not GetPurchaseLine(INDESADVHeader_PT, INDESADVLine_PT, true) then
                    //Wenn keine EK-Bestellzeile existiert, Erstellung einer EK-Bestellzeile
                    ProcessInDESADVForPurchLine(INDESADVHeader_PT, INDESADVLine_PT, TempPurchaseHeaderForRelease_LTT)
                else
                    //EK-Köpfe in Temp. Tabelle schreiben, damit diese später freigegeben werden können
                    if not TempPurchaseHeaderForRelease_LTT.Get(TempPurchaseHeaderForRelease_LTT."Document Type"::Order, INDESADVLine_PT."Purchase Order No. (int.)") then begin
                        PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, INDESADVLine_PT."Purchase Order No. (int.)");
                        TempPurchaseHeaderForRelease_LTT.Init();
                        TempPurchaseHeaderForRelease_LTT.TransferFields(PurchaseHeader_LT);
                        TempPurchaseHeaderForRelease_LTT.Insert();
                    end;

                INDESADVLine_PT."Check Purchase Order" := false;
                INDESADVLine_PT.Modify();
            until INDESADVLine_PT.Next() = 0;

        //EK-Köpfe freigeben notfalls
        TempPurchaseHeaderForRelease_LTT.Reset();
        if TempPurchaseHeaderForRelease_LTT.FindSet() then
            repeat
                PurchaseHeader_LT.Get(TempPurchaseHeaderForRelease_LTT."Document Type", TempPurchaseHeaderForRelease_LTT."No.");
                if PurchaseHeader_LT.Status = PurchaseHeader_LT.Status::Open then begin
                    PurchaseHeader_LT."BET FN Send As EDI" := false;
                    PurchaseHeader_LT.Modify();
                    ReleasePurchaseDocument_LC.PerformManualRelease(PurchaseHeader_LT);
                end;
            until TempPurchaseHeaderForRelease_LTT.Next() = 0;

        exit(true);
    end;

    procedure GetPurchaseLine(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line"; HasRemainingQty_P: Boolean): Boolean
    var
        PurchaseLine_LT: Record "Purchase Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IntCustomerOrderNo_L: Code[35];
    begin
        //Artikelnr., Variantencode, Vendor No. müssen gefüllt sein!!
        if INDESADVLine_PT."Item No. (internal)" = '' then
            exit(false);

        if INDESADVLine_PT."Variant Code (internal)" = '' then
            exit(false);

        if INDESADVLine_PT."Vendor No. (int.)" = '' then
            exit(false);

        //Suchen der EK-Bestellzeile für komprimierte IN DESADV Zeile
        //0. Prüfen, ob EK-Bestellnr. + EK-Bestellzeilennr. in komprimierter IN DESADV Zeile bereits vorhanden
        if (INDESADVLine_PT."Purchase Order No. (int.)" <> '') and
           (INDESADVLine_PT."Purchase Order Line No. (int.)" <> 0)
        then
            if PurchaseLine_LT.Get(PurchaseLine_LT."Document Type"::Order, INDESADVLine_PT."Purchase Order No. (int.)", INDESADVLine_PT."Purchase Order Line No. (int.)") then
                exit(true);

        //Prüfe, ob Kundenauftragsnummer als Filter zu verwenden ist...
        IntCustomerOrderNo_L := INDESADVLine_PT."Customer Order No.";

        //1. Suchen mit Vendor Order No. + Customer Order No.
        if (IntCustomerOrderNo_L <> '') and (INDESADVLine_PT."Vendor Order No. (int.)" <> '') then
            if EDIMgt_LC.FindPurchaseOrderByQuery(INDESADVLine_PT."Purchase Order No. (int.)",          //EK-Bestellnr.
                                                    INDESADVLine_PT."Purchase Order Line No. (int.)",     //EK-Bestellzeilennr.
                                                    1,                                                    //EK-Belegartfilter
                                                    IntCustomerOrderNo_L,                                 //Belegnummernfilter (aus IN DESADV-Zeile)
                                                    INDESADVLine_PT."Vendor Order No. (int.)",            //Kreditorenauftragsnummernfilter
                                                    INDESADVLine_PT."Vendor No. (int.)",                  //Kreditorennummernfilter
                                                    INDESADVLine_PT."Item No. (internal)",                //Artikelnummernfilter
                                                    INDESADVLine_PT."Variant Code (internal)",            //Variantencodefilter
                                                    INDESADVLine_PT."Location Code (internal)",                      //Lagerortfilter
                                                    HasRemainingQty_P,                                    //Hat Restbestellungsmenge
                                                    '')                                                   //OrderDateFilter
            then
                exit(true);

        //2. Suchen mit Vendor Order No.
        if (INDESADVLine_PT."Vendor Order No. (int.)" <> '') then
            if EDIMgt_LC.FindPurchaseOrderByQuery(INDESADVLine_PT."Purchase Order No. (int.)",          //EK-Bestellnr.
                                                    INDESADVLine_PT."Purchase Order Line No. (int.)",     //EK-Bestellzeilennr.
                                                    1,                                                    //EK-Belegartfilter
                                                    '',                                                   //Belegnummernfilter (aus IN DESADV-Zeile)
                                                    INDESADVLine_PT."Vendor Order No. (int.)",            //Kreditorenauftragsnummernfilter
                                                    INDESADVLine_PT."Vendor No. (int.)",                  //Kreditorennummernfilter
                                                    INDESADVLine_PT."Item No. (internal)",                //Artikelnummernfilter
                                                    INDESADVLine_PT."Variant Code (internal)",            //Variantencodefilter
                                                    INDESADVLine_PT."Location Code (internal)",                      //Lagerortfilter
                                                    HasRemainingQty_P,                                    //Hat Restbestellungsmenge
                                                    '')                                                   //OrderDateFilter
            then
                exit(true);

        //3. Suchen mit Customer Order No.
        if (IntCustomerOrderNo_L <> '') then
            if EDIMgt_LC.FindPurchaseOrderByQuery(INDESADVLine_PT."Purchase Order No. (int.)",          //EK-Bestellnr.
                                                    INDESADVLine_PT."Purchase Order Line No. (int.)",     //EK-Bestellzeilennr.
                                                    1,                                                    //EK-Belegartfilter
                                                    IntCustomerOrderNo_L,                                 //Belegnummernfilter (aus IN DESADV-Zeile)
                                                    '',                                                   //Kreditorenauftragsnummernfilter
                                                    INDESADVLine_PT."Vendor No. (int.)",                  //Kreditorennummernfilter
                                                    INDESADVLine_PT."Item No. (internal)",                //Artikelnummernfilter
                                                    INDESADVLine_PT."Variant Code (internal)",            //Variantencodefilter
                                                    INDESADVLine_PT."Location Code (internal)",                      //Lagerortfilter
                                                    HasRemainingQty_P,                                    //Hat Restbestellungsmenge
                                                    '')                                                   //OrderDateFilter
            then
                exit(true);

        // Nicht weiter nach noch offener EK-Bestellzeile suchen....
        exit(false);

        // //4. Suchen ob eine EK-Bestellzeile überhaupt vorhanden ist mit Restbestellungsmenge
        // if EDIMgt_LC.FindPurchaseOrderByQuery(INDESADVLine_PT."Purchase Order No. (int.)",          //EK-Bestellnr.
        //                                         INDESADVLine_PT."Purchase Order Line No. (int.)",     //EK-Bestellzeilennr.
        //                                         1,                                                    //EK-Belegartfilter
        //                                         '',                                                   //Belegnummernfilter (aus IN DESADV-Zeile)
        //                                         '',                                                   //Kreditorenauftragsnummernfilter
        //                                         INDESADVLine_PT."Vendor No. (int.)",                  //Kreditorennummernfilter
        //                                         INDESADVLine_PT."Item No. (internal)",                //Artikelnummernfilter
        //                                         INDESADVLine_PT."Variant Code (internal)",            //Variantencodefilter
        //                                         INDESADVLine_PT."Location Code (internal)",                      //Lagerortfilter
        //                                         true,                                                 //Hat Restbestellungsmenge
        //                                         '')                                                   //OrderDateFilter
        // then
        //     exit(true);

        // exit(false);
    end;

    procedure ProcessInDESADVForPurchLine(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line"; var PurchaseHeader_PTT: Record "Purchase Header" temporary)
    var
        PurchaseHeader_LT: Record "Purchase Header";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
    begin
        //Erstellen einer EK-Bestellzeile
        //4.1. Prüfen, ob eine EK-Bestellung existiert
        //Ansonsten EK-Bestellung erstellen
        if FindPurchHeader(INDESADVHeader_PT, INDESADVLine_PT) then
            PurchaseHeader_LT.Get(PurchaseHeader_LT."Document Type"::Order, INDESADVLine_PT."Purchase Order No. (int.)")
        else
            CreatePurchHeader(INDESADVHeader_PT, INDESADVLine_PT, PurchaseHeader_LT);

        ReleasePurchaseDocument_LC.Reopen(PurchaseHeader_LT);

        if not PurchaseHeader_PTT.Get(PurchaseHeader_LT."Document Type", PurchaseHeader_LT."No.") then begin
            PurchaseHeader_PTT.Init();
            PurchaseHeader_PTT.TransferFields(PurchaseHeader_LT);
            PurchaseHeader_PTT.Insert();
        end;

        //4.2 Erstellen der EK-Bestellzeile
        CreatePurchLine(INDESADVHeader_PT, INDESADVLine_PT);
    end;

    procedure FindPurchHeader(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line"): Boolean
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IntCustomerOrderNo_L: Code[35];
    begin
        //Prüfe, ob Kundenauftragsnummer als Filter zu verwenden ist...
        IntCustomerOrderNo_L := INDESADVLine_PT."Customer Order No.";

        //0. Suchen mit Vendor Order No. + Customer ORder No.
        if EDIMgt_LC.FindPurchaseOrderByQuery(INDESADVLine_PT."Purchase Order No. (int.)",          //EK-Bestellnr.
                                                INDESADVLine_PT."Purchase Order Line No. (int.)",     //EK-Bestellzeilennr.
                                                1,                                                    //EK-Belegartfilter
                                                IntCustomerOrderNo_L,                                 //Belegnummernfilter (aus IN DESADV-Zeile)
                                                INDESADVLine_PT."Vendor Order No. (int.)",            //Kreditorenauftragsnummernfilter
                                                INDESADVLine_PT."Vendor No. (int.)",                  //Kreditorennummernfilter
                                                '',                                                   //Artikelnummernfilter
                                                '',                                                   //Variantencodefilter
                                                INDESADVLine_PT."Location Code (internal)",           //Lagerortfilter
                                                false,                                                //Hat Restbestellungsmenge
                                                '')                                                   //OrderDateFilter
        then
            exit(true);

        //1. Suchen mit Vendor Order No.
        if EDIMgt_LC.FindPurchaseOrderByQuery(INDESADVLine_PT."Purchase Order No. (int.)",          //EK-Bestellnr.
                                                INDESADVLine_PT."Purchase Order Line No. (int.)",     //EK-Bestellzeilennr.
                                                1,                                                    //EK-Belegartfilter
                                                '',                                                   //Belegnummernfilter (aus IN DESADV-Zeile)
                                                INDESADVLine_PT."Vendor Order No. (int.)",            //Kreditorenauftragsnummernfilter
                                                INDESADVLine_PT."Vendor No. (int.)",                  //Kreditorennummernfilter
                                                '',                                                   //Artikelnummernfilter
                                                '',                                                   //Variantencodefilter
                                                INDESADVLine_PT."Location Code (internal)",           //Lagerortfilter
                                                false,                                                //Hat Restbestellungsmenge
                                                '')                                                   //OrderDateFilter
        then
            exit(true);

        //2. Suchen mit Customer Order No.
        //wenn IntCustomerOrderNo_L leer, dann exit(false)
        //sonst würde die erste EK-Bestellung des Lieferanten gefunden werden
        if IntCustomerOrderNo_L = '' then
            exit(false);

        if EDIMgt_LC.FindPurchaseOrderByQuery(INDESADVLine_PT."Purchase Order No. (int.)",          //EK-Bestellnr.
                                                INDESADVLine_PT."Purchase Order Line No. (int.)",     //EK-Bestellzeilennr.
                                                1,                                                    //EK-Belegartfilter
                                                IntCustomerOrderNo_L,                                 //Belegnummernfilter (aus IN DESADV-Zeile)
                                                '',                                                   //Kreditorenauftragsnummernfilter
                                                INDESADVLine_PT."Vendor No. (int.)",                  //Kreditorennummernfilter
                                                '',                                                   //Artikelnummernfilter
                                                '',                                                   //Variantencodefilter
                                                INDESADVLine_PT."Location Code (internal)",           //Lagerortfilter
                                                false,                                                //Hat Restbestellungsmenge
                                                '')                                                   //OrderDateFilter
        then
            exit(true);

        exit(false);
    end;

    procedure CreatePurchHeader(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line"; var PurchaseHeader_PT: Record "Purchase Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        //Erstellung EK-Kopf aus IN DESADV
        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Purch. Reorder Order Type");

        PurchaseHeader_PT.Init();
        PurchaseHeader_PT."Document Type" := PurchaseHeader_PT."Document Type"::Order;
        PurchaseHeader_PT."No." := '';
        PurchaseHeader_PT.Insert(true);

        PurchaseHeader_PT.Validate("Buy-from Vendor No.", INDESADVHeader_PT."Buy-from Vendor No.");     //Olymp-Spezifisch

        PurchaseHeader_PT."BET FN EDI Order No Vendor" := INDESADVLine_PT."Vendor Order No. (int.)";
        PurchaseHeader_PT.Validate("Order Date", INDESADVHeader_PT."Delivery Receipt Date (int.)");
        PurchaseHeader_PT.Validate("Location Code", INDESADVLine_PT."Location Code (internal)");

        PurchaseHeader_PT."Vendor Order No." := INDESADVLine_PT."Vendor Order No. (int.)";
        PurchaseHeader_PT.Validate("Expected Receipt Date", INDESADVHeader_PT."Delivery Receipt Date (int.)");
        PurchaseHeader_PT.Validate("Posting Date", INDESADVHeader_PT."Delivery Receipt Date (int.)");
        PurchaseHeader_PT.Validate("BET FN Order Type Variable", FashionSetup_LT."Purch. Reorder Order Type");

        PurchaseHeader_PT."BET FN Source Type" := Database::"BET FN IN DESADV Header";
        PurchaseHeader_PT."BET FN Source Subtype" := 0;
        PurchaseHeader_PT."BET FN Source No" := INDESADVHeader_PT."No.";

        PurchaseHeader_PT.Modify();

        //Merken der EK-Bestellnr...
        INDESADVLine_PT."Purchase Order No. (int.)" := PurchaseHeader_PT."No.";
    end;

    procedure CreatePurchLine(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line")
    var
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLine2_LT: Record "Purchase Line";
        LineNo_L: Integer;
    begin
        //Erstellung EK-Zeile aus IN DESADV
        PurchaseLine2_LT.Reset();
        PurchaseLine2_LT.SetRange("Document Type", PurchaseLine2_LT."Document Type"::Order);
        PurchaseLine2_LT.SetRange("Document No.", INDESADVLine_PT."Purchase Order No. (int.)");
        if PurchaseLine2_LT.FindLast() then
            LineNo_L := PurchaseLine2_LT."Line No." + 10000
        else
            LineNo_L := 10000;

        PurchaseLine_LT.Reset();

        PurchaseLine_LT.Init();
        PurchaseLine_LT."Document Type" := PurchaseLine_LT."Document Type"::Order;
        PurchaseLine_LT."Document No." := INDESADVLine_PT."Purchase Order No. (int.)";
        PurchaseLine_LT.Type := PurchaseLine_LT.Type::Item;
        PurchaseLine_LT."Line No." := LineNo_L;
        PurchaseLine_LT.Insert();

        PurchaseLine_LT.Validate("No.", INDESADVLine_PT."Item No. (internal)");
        PurchaseLine_LT.Validate("Location Code", INDESADVLine_PT."Location Code (internal)");
        PurchaseLine_LT.Validate("Variant Code", INDESADVLine_PT."Variant Code (internal)");
        PurchaseLine_LT."BET FN EAN Code" := INDESADVLine_PT."EAN (internal)";
        PurchaseLine_LT.Validate(Quantity, INDESADVLine_PT."Delivery Qty (internal)");

        PurchaseLine_LT."BET FN Source Type" := Database::"BET FN IN DESADV Line";
        PurchaseLine_LT."BET FN Source Subtype" := 0;
        PurchaseLine_LT."BET FN Source No" := INDESADVLine_PT."Document No.";
        PurchaseLine_LT."BET FN Source Line No" := INDESADVLine_PT."Line No.";

        PurchaseLine_LT.Modify();

        //Merken der EK-Bestellnr. + EK-Bestellzeilennr.
        INDESADVLine_PT."Purchase Order No. (int.)" := PurchaseLine_LT."Document No.";
        INDESADVLine_PT."Purchase Order Line No. (int.)" := PurchaseLine_LT."Line No.";
    end;

    procedure ProcessInDESADVforWhseReceipt(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line")
    begin
        //Erstellung aller WE-Köpfe
        CreateWhseReceipts(INDESADVHeader_PT, INDESADVLine_PT);
    end;

    procedure CreateWhseReceipts(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line")
    var
        TempINDESADVLine_LTT: Record "BET FN IN DESADV Line" temporary;
        WhseRqst_LT: Record "Warehouse Request";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        GetSourceDocuments_LR: Report "Get Source Documents";
        BETFNSkipWhseRcptLineCr: Codeunit "BET FN Skip Whse Rcpt Line Cr";
    begin
        //WE-Köpfe werden erstellt
        INDESADVLine_PT.Reset();
        INDESADVLine_PT.SetCurrentKey("Delivery Receipt No. (int.)", "Location Code (internal)");
        INDESADVLine_PT.SetRange("Document No.", INDESADVHeader_PT."No.");
        INDESADVLine_PT.SetRange("Ignore Line", false); // beterna BL 30.07.2018
        if INDESADVLine_PT.FindSet() then begin
            repeat
                //Ein WE-Kopf pro Lagerort + Lieferschein anlegen
                if TempINDESADVLine_LTT."Location Code (internal)" <> INDESADVLine_PT."Location Code (internal)" then begin
                    Clear(GetSourceDocuments_LR);

                    //Suchen des Whse. Requests....
                    WhseRqst_LT.Reset();
                    WhseRqst_LT.SetRange(Type, WhseRqst_LT.Type::Inbound);

                    //Herkunftstypen definieren, EK-Bestellzeile + EK-Bestellung + EK-Bestellnr...
                    WhseRqst_LT.SetRange("Source Type", Database::"Purchase Line");
                    WhseRqst_LT.SetRange("Source Subtype", 1);
                    WhseRqst_LT.SetRange("Source No.", INDESADVLine_PT."Purchase Order No. (int.)");

                    WhseRqst_LT.SetRange("Location Code", INDESADVLine_PT."Location Code (internal)");
                    WhseRqst_LT.SetRange("Document Status", WhseRqst_LT."Document Status"::Released);
                    WhseRqst_LT.SetRange("Completely Handled", false);

                    WhseRqst_LT.SetRange("Destination Type", WhseRqst_LT."Destination Type"::Vendor);
                    WhseRqst_LT.SetRange("Destination No.", INDESADVLine_PT."Vendor No. (int.)");

                    WhseRqst_LT.FindFirst();


                    //Erstellung des WE-Kopfes mit Funktion aus Report 5753 + Holen des WE-Kopfes....
                    Clear(GetSourceDocuments_LR);
                    GetSourceDocuments_LR.UseRequestPage(false);
                    GetSourceDocuments_LR.SetTableView(WhseRqst_LT);
                    GetSourceDocuments_LR.SetHideDialog(true);
                    GetSourceDocuments_LR.SetSuppressCommit(true);

                    Clear(BETFNSkipWhseRcptLineCr);
                    BETFNSkipWhseRcptLineCr.SetSkipLineCreation(true); // skip warehouse receipt line creation via single instance codeunit
                    GetSourceDocuments_LR.RunModal(); // Damit Warehouse Request gesetzt ist
                    BETFNSkipWhseRcptLineCr.SetSkipLineCreation(false);
                    Clear(BETFNSkipWhseRcptLineCr);

                    GetSourceDocuments_LR.GetLastReceiptHeader(WarehouseReceiptHeader_LT);


                    WarehouseReceiptHeader_LT."BET FN Expected Receipt Date" := INDESADVHeader_PT."Delivery Receipt Date (int.)";
                    WarehouseReceiptHeader_LT."Posting Date" := INDESADVHeader_PT."Delivery Receipt Date (int.)";

                    WarehouseReceiptHeader_LT."Vendor Shipment No." := INDESADVLine_PT."Delivery Receipt No. (int.)";

                    WarehouseReceiptHeader_LT."BET FN Source Type" := Database::"BET FN IN DESADV Header";
                    WarehouseReceiptHeader_LT."BET FN Source No" := INDESADVHeader_PT."No.";
                    WarehouseReceiptHeader_LT."BET FN Source Subtype" := 0;

                    WarehouseReceiptHeader_LT.Modify();

                    Clear(TempINDESADVLine_LTT);
                    TempINDESADVLine_LTT.Init();
                    TempINDESADVLine_LTT.TransferFields(INDESADVLine_PT);
                    TempINDESADVLine_LTT.Insert();
                end;

                //Erstellung der WE-Zeilen
                CreateWhseReceiptLines(INDESADVHeader_PT, INDESADVLine_PT, WarehouseReceiptHeader_LT);

            until INDESADVLine_PT.Next() = 0;

            // Letzte WE-Nummer auf dem IN DESADV Kopf hinterlegen
            INDESADVHeader_PT."Document No." := WarehouseReceiptHeader_LT."No.";
        end;
    end;

    procedure CreateWhseReceiptLines(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; var INDESADVLine_PT: Record "BET FN IN DESADV Line"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        EDIPartner_LT: Record "BET FN EDI Partner";
        WhseCreateSourceDocument_LC: Codeunit "Whse.-Create Source Document";
    begin
        //Erstellung der WE-Zeilen für IN DESADV Zeilen

        EDIPartner_LT.Get(INDESADVHeader_PT."EDI Partner Code");

        //Holen der EK-Zeile
        PurchaseLine_LT.Get(PurchaseLine_LT."Document Type"::Order, INDESADVLine_PT."Purchase Order No. (int.)", INDESADVLine_PT."Purchase Order Line No. (int.)");

        //Erstellen WE-Zeile aus WE-Kopf & EK-Zeile
        Clear(WhseCreateSourceDocument_LC);
        WhseCreateSourceDocument_LC.PurchLine2ReceiptLine(WarehouseReceiptHeader_PT, PurchaseLine_LT);

        //Befüllen der Menge aus IN DESADV Zeile für entsprechende WE-Zeile
        WarehouseReceiptLine_LT.Reset();
        // statt:
        // WhseCreateSourceDocument_LC.GetWhseRcptLine_FN(WarehouseReceiptLine_LT);
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_PT."No.");
        WarehouseReceiptLine_LT.FindLast();

        //Damit notfalls auch eine Überlieferung möglich ist...
        // beterna CLI 09.08.19...
        // WarehouseReceiptLine_LT.AllowingOverShip_FN(true);
        WarehouseReceiptHeader_PT."BET FN Allowance Overship" := true;
        WarehouseReceiptHeader_PT.Modify();
        // ...beterna CLI 09.08.19
        WarehouseReceiptLine_LT."BET FN IN DESADV Quantity" := INDESADVLine_PT."Delivery Qty (internal)";

        // Wenn die Menge der DESADV Zeile größer ist als die EK-Bestellmenge, dann muss zunächst die Bestellmenge angepasst werden...
        WarehouseReceiptLine_LT.Validate("Qty. to Receive", INDESADVLine_PT."Delivery Qty (internal)");   //  dadurch erfolgt die gff. Mengenanpassung in der EK-Bestellung

        WarehouseReceiptLine_LT.Validate(Quantity, INDESADVLine_PT."Delivery Qty (internal)" + WarehouseReceiptLine_LT."Qty. Received");

        if EDIPartner_LT."Fill Del. Qty. From IN DESADV" then
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", INDESADVLine_PT."Delivery Qty (internal)")
        else
            WarehouseReceiptLine_LT.Validate("Qty. to Receive", 0);

        WarehouseReceiptLine_LT."BET FN Diff Qty IN DESADV" := WarehouseReceiptLine_LT."Qty. to Receive" - WarehouseReceiptLine_LT."BET FN IN DESADV Quantity";

        WarehouseReceiptLine_LT.Modify();
    end;

    procedure StartProcessManualPostWhseReceipts(var INDESADVHeader_PT: Record "BET FN IN DESADV Header")
    begin
        //Manuell die Wareneingänge aus IN DESADV buchen
        ProcessPostWhseReceipts(INDESADVHeader_PT, false);
    end;

    procedure ProcessPostWhseReceipts(var INDESADVHeader_PT: Record "BET FN IN DESADV Header"; FromProcessInDESADV_P: Boolean)
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WhsePostReceiptFN_LC: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        //zugehörige Wareneingänge aus IN DESADV evtl. buchen,
        //siehe Einstellung EDI Partner Code
        EDIPartner_LT.Get(INDESADVHeader_PT."EDI Partner Code");

        INDESADVHeader_PT.TestField("Document created", true);

        if EDIPartner_LT."IN DESADV Post Whse. Rcpt." or
           (not FromProcessInDESADV_P)
        then begin
            WarehouseReceiptHeader_LT.Reset();
            WarehouseReceiptHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header");
            WarehouseReceiptHeader_LT.SetRange("BET FN Source No", INDESADVHeader_PT."No.");
            if WarehouseReceiptHeader_LT.FindSet() then
                repeat

                    Clear(WhsePostReceiptFN_LC);
                    WarehouseReceiptLine_LT.Reset();
                    WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
                    if WarehouseReceiptLine_LT.FindSet() then
                        // !ToDo WhsePostReceipt_LC.IsCalledFromDESADVPosting(true);    // wenn keine Scannzeilen vorhanden sind, dann hiermit keine Rückfrage ob gebucht werden soll --> analog IC Posting
                        WhsePostReceiptFN_LC.Run(WarehouseReceiptLine_LT);
                until WarehouseReceiptHeader_LT.Next() = 0;
        end else
            OnAfterImportINDESADVWithoutWhseRecPosting(INDESADVHeader_PT);

    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure SetIgnoreLine(var INDESADVLine_PT: Record "BET FN IN DESADV Line"; SetIgnore_P: Boolean)
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
    begin
        //beterna BL 10.05.2017
        if INDESADVLine_PT.FindSet(true) then begin
            if INDESADVHeader_LT."No." <> INDESADVLine_PT."Document No." then begin
                INDESADVHeader_LT.Get(INDESADVLine_PT."Document No.");
                INDESADVHeader_LT.TestField("Document created", false);
            end;

            repeat
                INDESADVLine_PT."Ignore Line" := SetIgnore_P;
                INDESADVLine_PT.Modify();
            until INDESADVLine_PT.Next() = 0;
        end;
    end;

    procedure UpdateEAN(var INDESADVLine_PT: Record "BET FN IN DESADV Line")
    var
        EAN_LT: Record "BET FN EAN";
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
    begin
        //beterna BL 10.05.2017
        INDESADVHeader_LT.Get(INDESADVLine_PT."Document No.");
        INDESADVHeader_LT.TestField("Document created", false);
        INDESADVLine_PT.TestField("Ignore Line", false);

        if Page.RunModal(0, EAN_LT) = Action::LookupOK then begin
            INDESADVLine_PT.EAN := EAN_LT.Code;
            INDESADVLine_PT.Modify();
        end;
    end;

    procedure UpdateDESADV_FN(var WhseRcptHeader: Record "Warehouse Receipt Header")
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
    begin
        // Zugehörige DESADV aktualisieren
        if (WhseRcptHeader."BET FN Source Type" = Database::"BET FN IN DESADV Header") and (WhseRcptHeader."BET FN Source No" <> '') then begin
            INDESADVHeader_LT.LockTable();
            if INDESADVHeader_LT.Get(WhseRcptHeader."BET FN Source No") then begin
                INDESADVHeader_LT."Posted Document No." := WhseRcptHeader."Last Receiving No.";
                INDESADVHeader_LT.Modify();

                WarehouseReceiptHeader_LT.Reset();
                WarehouseReceiptHeader_LT.SetFilter("No.", '<>%1', WhseRcptHeader."No.");
                WarehouseReceiptHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header");
                WarehouseReceiptHeader_LT.SetRange("BET FN Source No", WhseRcptHeader."BET FN Source No");
                if WarehouseReceiptHeader_LT.IsEmpty() then
                    INDESADVHeader_LT.Delete(true);

            end;
        end;
    end;

    procedure ClearAssignedINDESADV(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7316 "Warehouse Receipt Header" OnDelete().
        if WarehouseReceiptHeader_PT."BET FN Source Type" = Database::"BET FN IN DESADV Header" then
            if INDESADVHeader_LT.Get(WarehouseReceiptHeader_PT."BET FN Source No") then begin
                INDESADVHeader_LT."Document created" := false;
                INDESADVHeader_LT."Document No." := '';
                INDESADVHeader_LT."Document Creation Date" := 0D;
                INDESADVHeader_LT.Modify();
            end;
    end;

    /// <summary>
    ///  Remove references from Purchase Order.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    procedure UpdateINDESADVOnPurchaseDelete(PurchaseHeader: Record "Purchase Header")
    var
        BETFNINDESADVLine: Record "BET FN IN DESADV Line";
    begin
        if not (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Order) then
            exit;

        BETFNINDESADVLine.Reset();
        BETFNINDESADVLine.SetRange("Purchase Order No. (int.)", PurchaseHeader."No.");

        BETFNINDESADVLine.ModifyAll("Purchase Order No. (int.)", '');
        BETFNINDESADVLine.ModifyAll("Purchase Order Line No. (int.)", 0);
    end;


    /// <summary>
    /// Skip warehouse line creation in report 5753 if called from in desadv processing
    /// </summary>
    /// <param name="IsHandled"></param>
    procedure SetSkipWhseRecLineCreation(var IsHandled: Boolean)
    var
        BETFNSkipWhseRcptLineCr: Codeunit "BET FN Skip Whse Rcpt Line Cr";
    begin
        IsHandled := BETFNSkipWhseRcptLineCr.GetSkipLineCreation();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterImportINDESADVWithoutWhseRecPosting(var INDESADVHeader_PT: Record "BET FN IN DESADV Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnStartManualProcessInDESADVforPurchaseOrder(var BETFNINDESADVHeader: Record "BET FN IN DESADV Header"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;
}