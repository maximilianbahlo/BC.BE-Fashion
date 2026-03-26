/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079462 "BET FN IN SLSRPT Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Event Journal" = r,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN IN SLSRPT Header" = rmi,
                      tabledata "BET FN IN SLSRPT Header Arch" = rm,
                      tabledata "BET FN IN SLSRPT Line" = rmi,
                      tabledata "BET FN IN SLSRPT Statistic Ent" = ri,
                      tabledata "Currency" = r,
                      tabledata "Currency Exchange Rate" = r,
                      tabledata "Customer" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Return Reason" = r,
                      tabledata "Return Receipt Header" = r,
                      tabledata "Return Receipt Line" = r,
                      tabledata "Sales Header" = rmid,
                      tabledata "Sales Line" = ri,
                      tabledata "Sales Shipment Header" = r,
                      tabledata "Sales Shipment Line" = r;

    var
        HideDialog_G: Boolean;

    [ErrorBehavior(ErrorBehavior::Collect)]
    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTHeaderBuffer_LT: Record "BET FN IN SLSRPT Header";
        TempINSLSRPTHeader_LTT: Record "BET FN IN SLSRPT Header" temporary;
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileTxt: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1';
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyHeader_L: Text[6];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        PreviousRecordKey_L: Text[6];
        RecordKey_L: Text[6];
        Line_L: Text;
        Error: ErrorInfo;
    begin
        EDISetup_LT.Get();
        if EDISetup_LT.Separator = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo(Separator));
        ConstSeparator_L := EDISetup_LT.Separator;
        ConstKeyInformation_L := 'BTEEDI';
        ConstKeyHeader_L := 'KOPSLS';
        ConstKeyLine_L := 'ORTSLS';
        OnAfterSetConstKeyVariables(ConstKeyInformation_L, ConstKeyHeader_L, ConstKeyLine_L);
        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileTxt);
            end;

            repeat
                LineIndex_L := LineIndex_L + 1;
                Line_L := ImportFileList.Get(LineIndex_L);
                if LineIndex_L = 1 then
                    EDIMgt_LC.RemoveBOM(Line_L);

                RecordKey_L := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(RecordKey_L));

                if (PreviousRecordKey_L <> '') and EDISetup_LT."Check BTE Key Sequence" then
                    if not (((PreviousRecordKey_L = ConstKeyInformation_L) and (RecordKey_L = ConstKeyHeader_L)) or
                       ((PreviousRecordKey_L = ConstKeyHeader_L) and (RecordKey_L = ConstKeyLine_L)) or
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L in [ConstKeyLine_L, ConstKeyHeader_L])))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN SLSRPT");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN SLSRPT Header", EDIEventJournal_LT."Event No.");
                        exit;
                    end;

                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            INSLSRPTHeaderBuffer_LT.Init();
                            INSLSRPTHeaderBuffer_LT."Import Date" := Today();
                            INSLSRPTHeaderBuffer_LT."Import Time" := Time();
                            INSLSRPTHeaderBuffer_LT."File Name" := FileName_P;
                            INSLSRPTHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            INSLSRPTHeaderBuffer_LT."Record Key" := RecordKey_L;
                            INSLSRPTHeaderBuffer_LT."Message Name" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeaderBuffer_LT."Message Name"));
                            INSLSRPTHeaderBuffer_LT."Message Version" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeaderBuffer_LT."Message Version"));
                            INSLSRPTHeaderBuffer_LT."Message Release" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeaderBuffer_LT."Message Release"));
                            INSLSRPTHeaderBuffer_LT."ID Receiver" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeaderBuffer_LT."ID Receiver"));
                            INSLSRPTHeaderBuffer_LT."ID Sender" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeaderBuffer_LT."ID Sender"));
                        end;
                    ConstKeyHeader_L:
                        begin
                            INSLSRPTHeader_LT.Init();
                            INSLSRPTHeader_LT.TransferFields(INSLSRPTHeaderBuffer_LT);
                            INSLSRPTHeader_LT."No." := '';
                            INSLSRPTHeader_LT.Insert(true);

                            TempINSLSRPTHeader_LTT.Init();
                            TempINSLSRPTHeader_LTT.TransferFields(INSLSRPTHeader_LT);
                            TempINSLSRPTHeader_LTT.Insert();

                            NextLineNo_L := 10000;

                            INSLSRPTHeader_LT."Record Key 2" := RecordKey_L;
                            INSLSRPTHeader_LT."Salesreport No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeader_LT."Salesreport No."));
                            INSLSRPTHeader_LT."Document Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeader_LT."Document Date"));
                            INSLSRPTHeader_LT."Sales Period Beginning" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeader_LT."Sales Period Beginning"));
                            INSLSRPTHeader_LT."Sales Period End" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeader_LT."Sales Period End"));
                            INSLSRPTHeader_LT."GLN Sender/Seller" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeader_LT."GLN Sender/Seller"));
                            INSLSRPTHeader_LT."GLN Receiver/Supplier" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeader_LT."GLN Receiver/Supplier"));
                            INSLSRPTHeader_LT."Currency Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeader_LT."Currency Code"));
                            INSLSRPTHeader_LT."Purchasing Department" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTHeader_LT."Purchasing Department"));
#pragma warning disable AA0139
                            OnBeforeModifyINSLSRPTHeader(INSLSRPTHeader_LT, Line_L, ConstSeparator_L);
#pragma warning restore AA0139
                            INSLSRPTHeader_LT.Modify();
                        end;
                    ConstKeyLine_L:
                        begin
                            INSLSRPTLine_LT.Init();
                            INSLSRPTLine_LT."Document No." := INSLSRPTHeader_LT."No.";
                            INSLSRPTLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INSLSRPTLine_LT."Record Key" := RecordKey_L;
                            INSLSRPTLine_LT."GLN Point of Sale" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."GLN Point of Sale"));
                            INSLSRPTLine_LT."Sales Period Beginning" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Sales Period Beginning"));
                            INSLSRPTLine_LT."Sales Period End" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Sales Period End"));
                            INSLSRPTLine_LT."Position No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Position No."));
                            INSLSRPTLine_LT.EAN := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT.EAN));
                            INSLSRPTLine_LT."Vendor Item No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Vendor Item No."));
                            INSLSRPTLine_LT."Customer Item No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Customer Item No."));
                            INSLSRPTLine_LT.Size := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT.Size));
                            INSLSRPTLine_LT.Colour := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT.Colour));
                            INSLSRPTLine_LT."Colour Description" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Colour Description"));
                            INSLSRPTLine_LT."Sales Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Sales Quantity"));
                            INSLSRPTLine_LT."Unit of Measure" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Unit of Measure"));
                            INSLSRPTLine_LT."Realized Sales Price" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Realized Sales Price"));
                            INSLSRPTLine_LT."Original Sales Price" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Original Sales Price"));
                            INSLSRPTLine_LT."Sales Slip No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Sales Slip No."));
                            INSLSRPTLine_LT."Time (Sales Slip)" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Time (Sales Slip)"));
                            INSLSRPTLine_LT."Customer No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Customer No."));
                            INSLSRPTLine_LT."Reduction Type" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INSLSRPTLine_LT."Reduction Type"));
                            INSLSRPTLine_LT."Origin EAN" := INSLSRPTLine_LT.EAN;
#pragma warning disable AA0139
                            OnBeforeInsertINSLSRPTLine(INSLSRPTLine_LT, Line_L, ConstSeparator_L);
#pragma warning restore AA0139
                            INSLSRPTLine_LT.Insert();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN SLSRPT");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN SLSRPT Header", EDIEventJournal_LT."Event No.");
                    end;
                end;
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', "BET FN EDI Ev. Jnl. Doc. Type"::"IN SLSRPT");
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, "BET FN EDI Ev. Jnl. Doc. Type"::"IN SLSRPT");

        //Commit(); - no commit here, when error in archiving -> IN SLSRPT will be imported and processed twice or more.

        EDIMgt_LC.ArchiveEDIFile(FileName_P);
        // Check if unintendet errors occurred during archiving (Archive container not available, login error e.g.)
        if HasCollectedErrors then begin
            System.GetCollectedErrors(true).Get(1, Error);
            Error(Error.Message); // Rollback Everything, Event Journal Entry will be created in ImportSingleEDIFile
        end else begin
            Commit(); // save importet data after Archiving
            TempINSLSRPTHeader_LTT.Reset();
            if TempINSLSRPTHeader_LTT.FindSet() then
                repeat
                    INSLSRPTHeader_LT.Get(TempINSLSRPTHeader_LTT."No.");
                    INSLSRPTHeader_LT."File Name (Archive)" := FileName_P;
                    INSLSRPTHeader_LT.Modify();
                until TempINSLSRPTHeader_LTT.Next() = 0;
            TempINSLSRPTHeader_LTT.Reset(); // process all read messages here, not just the last one
            BatchProcessInSLSRPT(TempINSLSRPTHeader_LTT, true);
        end;
    end;

    procedure BatchCheckINSLSRPT(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header")
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckTxt: Label 'Check: ';
    begin
        if INSLSRPTHeader_PT.FindSet(true) then begin
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INSLSRPTHeader_PT.Count(), CheckTxt);

            HideDialog_L := HideDialog_G;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);

                SetHideDialog(true);

                CheckINSLSRPT(INSLSRPTHeader_PT);

                SetHideDialog(HideDialog_L);

            until INSLSRPTHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CheckINSLSRPT(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        TempCheckedCustomer_LTT: Record Customer temporary;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        HasAtLeastOneError_L: Boolean;
        CheckLinesTxt: Label 'Check Lines: ';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
        NoLinesFoundErr: Label 'No lines found';
        ErrorText_L: Text;
    begin

        INSLSRPTHeader_PT."Has Error" := false;
        EDIErrorCodesSetup_LT.Get();

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0);

        if INSLSRPTHeader_PT."Document created" then begin
            INSLSRPTHeader_PT.Modify();
            exit(true);
        end;


        CheckINSLSRPTHeader(INSLSRPTHeader_PT);

        //Prüfen, ob SLSRPT im akt. Mandant verarbeitet werden darf
        if not EDIMgt_LC.CheckProcess(ErrorText_L, Database::"BET FN IN SLSRPT Header") then begin
            INSLSRPTHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        //Prüfung der Zeilen....
        INSLSRPTLine_LT.Reset();
        INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_PT."No.");
        INSLSRPTLine_LT.SetRange("Ignore Line", false);
        if INSLSRPTLine_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INSLSRPTLine_LT.Count(), CheckLinesTxt);

            TempCheckedCustomer_LTT.Reset();
            TempCheckedCustomer_LTT.DeleteAll();

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);

                if not CheckINSLSRPTLine(INSLSRPTHeader_PT, INSLSRPTLine_LT, TempCheckedCustomer_LTT) and
                   not HasAtLeastOneError_L
                then begin
                    INSLSRPTHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                                      EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ErrorInLineErr, INSLSRPTLine_LT."Line No."), '');
                    HasAtLeastOneError_L := true;
                end;
            until INSLSRPTLine_LT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end else begin
            INSLSRPTHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", NoLinesFoundErr, '');
        end;

        INSLSRPTHeader_PT.Modify();
        exit(not INSLSRPTHeader_PT."Has Error");
    end;

    procedure CheckINSLSRPTHeader(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTHeaderArchive_LT: Record "BET FN IN SLSRPT Header Arch";
        GLSetup_LT: Record "General Ledger Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        CodeBuffer_L: Code[10];
        DateBuffer_L: Date;
        IDReceiverDoesNotMatchErr: Label 'ID Receiver does not match to Own GLN (%1 %2).', Comment = '%1 %2';
        IsNotValidErr: Label '%1 is not valid for Field %2.', Comment = '%1 %2';
        ErrorText_L: Text;
        TextText_L: Text;
    begin
        EDISetup_LT.Get();

        INSLSRPTHeader_PT."Has Error" := false;

        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0);
        EDIErrorCodesSetup_LT.Get();

        INSLSRPTHeader_PT."Bill-to Customer No." := '';
        INSLSRPTHeader_PT."Bill-to Address Code" := '';
        INSLSRPTHeader_PT."EDI Partner Code" := '';
        INSLSRPTHeader_PT."SLSRPT Proccesing Type" := INSLSRPTHeader_PT."SLSRPT Proccesing Type"::" ";
        INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" := INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::" "; //HB AxS 06.06.14
        INSLSRPTHeader_PT."Has Error" := false;
        INSLSRPTHeader_PT."Error Text" := '';

        OnBeforeCheckINSLSRPTHeader(INSLSRPTHeader_PT);

        if EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L) = '' then begin
            INSLSRPTHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTHeader_PT.FieldCaption("ID Receiver"));
        end;

        if INSLSRPTHeader_PT."ID Receiver" <> EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L) then begin
            INSLSRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(IDReceiverDoesNotMatchErr, INSLSRPTHeader_PT."ID Receiver", EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', TextText_L));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTHeader_PT.FieldCaption("ID Receiver"));
        end;

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INSLSRPTHeader_PT."Document Date");
        if StrLen(INSLSRPTHeader_PT."Document Date") = 8 then
            INSLSRPTHeader_PT."Document Date (internal)" := DateBuffer_L
        else begin
            INSLSRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(IsNotValidErr, INSLSRPTHeader_PT."Document Date", INSLSRPTHeader_PT.FieldCaption("Document Date"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTHeader_PT.FieldCaption("Document Date"));
        end;

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INSLSRPTHeader_PT."Sales Period Beginning");
        if StrLen(INSLSRPTHeader_PT."Sales Period Beginning") = 8 then
            INSLSRPTHeader_PT."Sales Period Beginning (int.)" := DateBuffer_L
        else begin
            INSLSRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(IsNotValidErr, INSLSRPTHeader_PT."Sales Period Beginning", INSLSRPTHeader_PT.FieldCaption("Sales Period Beginning"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTHeader_PT.FieldCaption("Sales Period Beginning"));
        end;

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INSLSRPTHeader_PT."Sales Period End");
        if StrLen(INSLSRPTHeader_PT."Sales Period End") = 8 then
            INSLSRPTHeader_PT."Sales Period End (internal)" := DateBuffer_L
        else begin
            INSLSRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(IsNotValidErr, INSLSRPTHeader_PT."Sales Period End", INSLSRPTHeader_PT.FieldCaption("Sales Period End"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTHeader_PT.FieldCaption("Sales Period End"));
        end;

        GLSetup_LT.Get();
        CodeBuffer_L := EDIMgt_LC.GetCurrency(INSLSRPTHeader_PT."Currency Code");
        if CodeBuffer_L <> '' then begin
            if CodeBuffer_L <> GLSetup_LT."LCY Code" then
                INSLSRPTHeader_PT."Currency Code (internal)" := CodeBuffer_L
            else
                INSLSRPTHeader_PT."Currency Code (internal)" := '';
        end else begin
            INSLSRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(IsNotValidErr, INSLSRPTHeader_PT."Currency Code", INSLSRPTHeader_PT.FieldCaption("Currency Code"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTHeader_PT.FieldCaption("Currency Code"));
        end;

        //Prüfen, ob Nummer des Verkaufberichts bereits existiert...
        INSLSRPTHeader_LT.Reset();
        INSLSRPTHeader_LT.SetCurrentKey("Salesreport No.");
        INSLSRPTHeader_LT.SetFilter("No.", '<>%1', INSLSRPTHeader_PT."No.");
        INSLSRPTHeader_LT.SetRange("ID Sender", INSLSRPTHeader_PT."ID Sender");
        INSLSRPTHeader_LT.SetRange("Salesreport No.", INSLSRPTHeader_PT."Salesreport No.");
        this.OnFilterDuplicateCheckINSLSRPT(INSLSRPTHeader_LT, INSLSRPTHeader_PT);
        if not INSLSRPTHeader_LT.IsEmpty() then begin
            INSLSRPTHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Document Copy", '', INSLSRPTHeader_PT.FieldCaption("Salesreport No."));
        end;

        INSLSRPTHeaderArchive_LT.Reset();
        INSLSRPTHeaderArchive_LT.SetCurrentKey("Salesreport No.");
        INSLSRPTHeaderArchive_LT.SetFilter("No.", '<>%1', INSLSRPTHeader_PT."No.");
        INSLSRPTHeaderArchive_LT.SetRange("ID Sender", INSLSRPTHeader_PT."ID Sender");
        INSLSRPTHeaderArchive_LT.SetRange("Salesreport No.", INSLSRPTHeader_PT."Salesreport No.");
        INSLSRPTHeaderArchive_LT.SetRange("Is Duplicate", false);
        this.OnFilterDuplicateCheckINSLSRPTArchive(INSLSRPTHeaderArchive_LT, INSLSRPTHeader_PT);
        if not INSLSRPTHeaderArchive_LT.IsEmpty() then begin
            INSLSRPTHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Document Copy", '', INSLSRPTHeader_PT.FieldCaption("Salesreport No."));
        end;
        OnBeforeModifyINSLSRPTAfterCheckINSLSRPTHeader(INSLSRPTHeader_LT);
        INSLSRPTHeader_PT.Modify();
        exit(not INSLSRPTHeader_PT."Has Error");
    end;

    procedure CheckINSLSRPTLine(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; var CheckedCustomer_PTT: Record Customer temporary): Boolean
    var
        ItemReference: Record "Item Reference";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        Customer_LT: Record Customer;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        GenJnlCheckLine_LC: Codeunit "Gen. Jnl.-Check Line";
        DateBuffer_L: Date;
        DecimalBuffer_L: Decimal;
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 %2';
        NotValidErr: Label '%1 not valid.', Comment = '%1';
        PostingDateNotAllowedErr: Label 'Posting Date not allowed';
        ErrorText_L: Text;
    begin
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.");
        EDIErrorCodesSetup_LT.Get();

        INSLSRPTLine_PT."Has Error" := false;

        if not CheckINSLSRPTGLN(INSLSRPTHeader_PT, INSLSRPTLine_PT) then begin
            INSLSRPTLine_PT.Modify();
            exit(false);
        end;
        if not CheckInternalCustomerCodes(INSLSRPTHeader_PT, INSLSRPTLine_PT, CheckedCustomer_PTT) then begin
            INSLSRPTLine_PT.Modify();
            exit(false);
        end;

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INSLSRPTLine_PT."Sales Period Beginning");
        if StrLen(INSLSRPTLine_PT."Sales Period Beginning") = 8 then
            INSLSRPTLine_PT."Sales Period Beginning (int.)" := DateBuffer_L
        else begin
            INSLSRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INSLSRPTLine_PT.FieldCaption("Sales Period Beginning"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTLine_PT.FieldCaption("Sales Period Beginning"));
        end;

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INSLSRPTLine_PT."Sales Period End");
        if StrLen(INSLSRPTLine_PT."Sales Period End") = 8 then
            INSLSRPTLine_PT."Sales Period End (internal)" := DateBuffer_L
        else begin
            INSLSRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INSLSRPTLine_PT.FieldCaption("Sales Period End"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTLine_PT.FieldCaption("Sales Period End"));
        end;


        if INSLSRPTHeader_PT."SLSRPT Proccesing Type" <> INSLSRPTHeader_PT."SLSRPT Proccesing Type"::"Statistic only" then begin
            GetEDIPartner(INSLSRPTHeader_PT."EDI Partner Code", EDIPartner_LT);

            // this should only be checked if the line date will be used for posting
            if not (EDIPartner_LT."SLSRPT Invoice Posting Date" in [EDIPartner_LT."SLSRPT Invoice Posting Date"::"Sales Period End (Header)", EDIPartner_LT."SLSRPT Invoice Posting Date"::"Document Date"]) then
                if INSLSRPTHeader_PT."New Posting Date" <> 0D then begin
                    if GenJnlCheckLine_LC.DateNotAllowed(INSLSRPTHeader_PT."New Posting Date") then begin
                        INSLSRPTLine_PT."Has Error" := true;
                        ErrorText_L := PostingDateNotAllowedErr;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                          EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                    end;
                end else
                    if GenJnlCheckLine_LC.DateNotAllowed(INSLSRPTLine_PT."Sales Period End (internal)") then begin
                        INSLSRPTLine_PT."Has Error" := true;
                        ErrorText_L := PostingDateNotAllowedErr;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                    end;
        end;

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", INSLSRPTLine_PT.EAN);

        if not ItemReference.FindFirst() then begin
            INSLSRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(DoesNotExistErr, INSLSRPTLine_PT.FieldCaption(EAN), INSLSRPTLine_PT.EAN);
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTLine_PT.FieldCaption(EAN));
        end;

        INSLSRPTLine_PT."Item No. (internal)" := ItemReference."Item No.";
        INSLSRPTLine_PT."Variant Code (internal)" := ItemReference."Variant Code";

        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(INSLSRPTLine_PT."Sales Quantity")) then
            INSLSRPTLine_PT."Sales Quantity (internal)" := DecimalBuffer_L
        else begin
            INSLSRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INSLSRPTLine_PT.FieldCaption("Sales Quantity"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTLine_PT.FieldCaption("Sales Quantity"));
        end;

        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INSLSRPTLine_PT."Realized Sales Price", 0)) and (DecimalBuffer_L >= 0) then
            INSLSRPTLine_PT."Realized Sales Price (int.)" := DecimalBuffer_L
        else begin
            INSLSRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INSLSRPTLine_PT.FieldCaption("Realized Sales Price"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTLine_PT.FieldCaption("Realized Sales Price"));
        end;

        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INSLSRPTLine_PT."Original Sales Price", 0)) and (DecimalBuffer_L >= 0) then
            INSLSRPTLine_PT."Original Sales Price (int.)" := DecimalBuffer_L
        else begin
            INSLSRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NotValidErr, INSLSRPTLine_PT.FieldCaption("Original Sales Price"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INSLSRPTLine_PT.FieldCaption("Original Sales Price"));
        end;


        if INSLSRPTHeader_PT."EDI Partner Code" <> '' then begin
            GetEDIPartner(INSLSRPTHeader_PT."EDI Partner Code", EDIPartner_LT);

            INSLSRPTLine_PT."Realized Sales Price incl. VAT" := EDIPartner_LT."Realized Sales Price incl. VAT";
            INSLSRPTLine_PT."Real. Gross Sales Price VAT %" := EDIPartner_LT."Realized Sales Price VAT %";
            if not GetINSLSRPTCalculation(INSLSRPTHeader_PT, INSLSRPTLine_PT, EDIPartner_LT) then begin
                INSLSRPTLine_PT.Modify();
                exit(false);
            end;
        end;

        Customer_LT.Get(INSLSRPTLine_PT."Bill-to Customer No.");
        if not CalculateUnitPrice(INSLSRPTHeader_PT, INSLSRPTLine_PT, Customer_LT) then
            INSLSRPTHeader_PT."Has Error" := true;

        if not UpdateLCYPriceFields(INSLSRPTHeader_PT, INSLSRPTLine_PT) then
            INSLSRPTHeader_PT."Has Error" := true;
        OnCheckINSLSRPTLineBeforeSLSRPTLnModify(INSLSRPTHeader_PT, INSLSRPTLine_PT);
        INSLSRPTLine_PT.Modify();
        exit(not INSLSRPTLine_PT."Has Error");
    end;

    local procedure GetEDIPartner(EDIPartnerCode: Code[10]; var BETFNEDIPartner: Record "BET FN EDI Partner")
    begin
        if BETFNEDIPartner.Code = EDIPartnerCode then
            exit;

        BETFNEDIPartner.Get(EDIPartnerCode);    // must exist
    end;

    procedure CheckINSLSRPTGLN(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        InternalParticipantNo_L: Code[20];
        ErrorText_L: Text;
    begin
        //Verk. an -> GLN Verkaufsort + Abteilung, Abteilung ist Optional
        //Rech. an -> Aus Verk. an Debitor
        //Liefer an -> Nicht verwendet
        EDIErrorCodesSetup_LT.Get();

        OnBeforeCheckINSLSRPTGLN(INSLSRPTHeader_PT, INSLSRPTLine_PT);

        //1. Verkauf an
        INSLSRPTLine_PT."Sell-to Customer No." := '';

        EDIMgt_LC.GetInternalParticipantNo4(INSLSRPTLine_PT."GLN Point of Sale", Enum::"BET FN EDI Source Part. Type"::Customer, InternalParticipantNo_L, ErrorText_L);
        INSLSRPTLine_PT."Sell-to Customer No." := InternalParticipantNo_L;
        if InternalParticipantNo_L = '' then begin
            INSLSRPTLine_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        exit(not INSLSRPTLine_PT."Has Error");
    end;

    procedure CheckInternalCustomerCodes(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; var CheckedCustomer_PTT: Record Customer temporary): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        Customer_LT: Record Customer;
        Location_LT: Record Location;
        ReturnReason_LT: Record "Return Reason";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        GenJnlCheckLine_LC: Codeunit "Gen. Jnl.-Check Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        DateNotAllowed_L: Boolean;
        DoesNotExistErr: Label '%1 %2 does not exist', Comment = '%1 %2';
        HasToBeEmptyErr: Label '%1 has to be empty or %2 in %3 %4', Comment = '%1 %2 %3 %4';
        IsNotAssignedErr: Label '%1 not assigned to %2 %3', Comment = '%1 %2 %3';
        IsNotDefinedErr: Label '%1 not defined', Comment = '%1';
        IsNotEqualToMasterDataErr: Label '%1 is not equal to Master Data', Comment = '%1';
        PostingDateNotAllowedErr: Label 'Posting Date not allowed.';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin

        EDIErrorCodesSetup_LT.Get();

        if CheckedCustomer_PTT.Get(INSLSRPTLine_PT."Sell-to Customer No.") then begin
            if CheckedCustomer_PTT."Bill-to Customer No." <> '' then
                INSLSRPTLine_PT."Bill-to Customer No." := CheckedCustomer_PTT."Bill-to Customer No."
            else
                INSLSRPTLine_PT."Bill-to Customer No." := CheckedCustomer_PTT."No.";
            exit(true);
        end;

        if not Customer_LT.Get(INSLSRPTLine_PT."Sell-to Customer No.") then begin
            INSLSRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(DoesNotExistErr, INSLSRPTLine_PT.FieldCaption("Sell-to Customer No."), INSLSRPTLine_PT."Sell-to Customer No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            exit(false);
        end;

        //EDI Partner aus ersten Verk. an Debitor ermitteln und prüfen, ob für alle Zeilen gleich
        if INSLSRPTHeader_PT."EDI Partner Code" = '' then begin

            INSLSRPTHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(INSLSRPTLine_PT."Sell-to Customer No.", 0);
            if INSLSRPTHeader_PT."EDI Partner Code" = '' then begin
                INSLSRPTLine_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), Customer_LT."BET FN EDI Partner Code");
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

            if not EDIPartner_LT.Get(INSLSRPTHeader_PT."EDI Partner Code") then
                Clear(EDIPartner_LT);

            if INSLSRPTHeader_PT."EDI Partner Code" <> '' then
                if EDIPartnerMgt_LC.CheckEdiPartnerBlocked(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."EDI Partner Code") then begin
                    INSLSRPTHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                                      EDIErrorCodesSetup_LT."No Process EDI Partner", '', INSLSRPTHeader_PT.FieldCaption("EDI Partner Code"));
                end;

            if EDIPartner_LT."IN SLSRPT Proccesing Type" = EDIPartner_LT."IN SLSRPT Proccesing Type"::" " then begin
                INSLSRPTHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(IsNotDefinedErr, EDIPartner_LT.FieldCaption("IN SLSRPT Proccesing Type"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                /*
                EDIMgt_LC.CreateAssignedErrorCode(Database::"IN SLSRPT Line",INSLSRPTLine_PT."Document No.",INSLSRPTLine_PT."Line No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code",ErrorText_L,'');
                */
            end;

            if (EDIPartner_LT."SLSRPT Invoice Posting Date" = EDIPartner_LT."SLSRPT Invoice Posting Date"::" ")
              and (EDIPartner_LT."IN SLSRPT Proccesing Type" = EDIPartner_LT."IN SLSRPT Proccesing Type"::"Shipment and Invoice")
            then begin
                INSLSRPTHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(IsNotDefinedErr, EDIPartner_LT.FieldCaption("SLSRPT Invoice Posting Date"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, EDIPartner_LT.FieldCaption("SLSRPT Invoice Posting Date"));
                /* statt:
                INSLSRPTHeader_PT."Has Error" := true;
                INSLSRPTHeader_PT."Error Text" := StrSubstNo(Text006_L,EDIPartner_LT.FieldCaption("SLSRPT Invoice Posting Date"));
                exit(false);
                */
            end;
            INSLSRPTHeader_PT."SLSRPT Proccesing Type" := EDIPartner_LT."IN SLSRPT Proccesing Type";
            INSLSRPTHeader_PT."Create Inv. per Sell-to Cust." := EDIPartner_LT."Create Inv. per Sell-to Cust."; //HB AxS 04.06.14
            INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" := EDIPartner_LT."SLSRPT Invoice Posting Date"; //HB AxS 06.06.14
            INSLSRPTHeader_PT."Return Order Mandatory" := EDIPartner_LT."Return Order Mandatory"; //HB AxS 07.08.14

            // Buchungsdatum prüfen
            if (INSLSRPTHeader_PT."SLSRPT Proccesing Type" = INSLSRPTHeader_PT."SLSRPT Proccesing Type"::"Shipment and Invoice") then begin
                if INSLSRPTHeader_PT."New Posting Date" <> 0D then
                    DateNotAllowed_L := GenJnlCheckLine_LC.DateNotAllowed(INSLSRPTHeader_PT."New Posting Date")
                else
                    case INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" of
                        INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Document Date":
                            DateNotAllowed_L := GenJnlCheckLine_LC.DateNotAllowed(INSLSRPTHeader_PT."Document Date (internal)");
                        INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Header)":
                            DateNotAllowed_L := GenJnlCheckLine_LC.DateNotAllowed(INSLSRPTHeader_PT."Sales Period End (internal)");
                        else
                            DateNotAllowed_L := false;
                    end;
                if DateNotAllowed_L then begin
                    INSLSRPTHeader_PT."Has Error" := true;
                    ErrorText_L := PostingDateNotAllowedErr;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0,
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                    /*statt:
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"IN SLSRPT Line",INSLSRPTLine_PT."Document No.",INSLSRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code",ErrorText_L,'');
                    */
                    exit(false);
                end;
            end;
        end else
            if INSLSRPTHeader_PT."EDI Partner Code" <> Customer_LT."BET FN EDI Partner Code" then begin
                INSLSRPTLine_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(IsNotAssignedErr, INSLSRPTHeader_PT.FieldCaption("EDI Partner Code"), INSLSRPTLine_PT.FieldCaption("Sell-to Customer No."), INSLSRPTLine_PT."Sell-to Customer No.");
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

        if not EDIMgt_LC.CheckCustomerForOrderImport(Customer_LT, false, Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.") then
            INSLSRPTLine_PT."Has Error" := true;
        if INSLSRPTHeader_PT."SLSRPT Proccesing Type" <> INSLSRPTHeader_PT."SLSRPT Proccesing Type"::"Statistic only" then begin
            if (Customer_LT."BET FN Transfer Cust Loc Code" = '') and (Customer_LT."BET FN Shadow Location Code" = '') then begin
                INSLSRPTLine_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(IsNotDefinedErr, Customer_LT.FieldCaption("BET FN Transfer Cust Loc Code"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;
            if not Location_LT.Get(Customer_LT."BET FN Transfer Cust Loc Code") and not Location_LT.Get(Customer_LT."BET FN Shadow Location Code") then begin
                INSLSRPTLine_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(DoesNotExistErr, Location_LT.TableCaption(), Customer_LT."BET FN Transfer Cust Loc Code");
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end else begin
                EDISetup_LT.Get();
                if EDISetup_LT."Return Reason Consignation" = '' then
                    BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("Return Reason Consignation"));
                ReturnReason_LT.Get(EDISetup_LT."Return Reason Consignation");
                if (Customer_LT."BET FN Transfer Cust Loc Code" <> ReturnReason_LT."Default Location Code") and (ReturnReason_LT."Default Location Code" <> '') then begin
                    INSLSRPTLine_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(HasToBeEmptyErr, Customer_LT.FieldCaption("BET FN Transfer Cust Loc Code"),
                                                        Customer_LT."BET FN Transfer Cust Loc Code",
                                                        ReturnReason_LT.TableCaption(),
                                                        ReturnReason_LT.Code);
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                        EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end;
        end;
        // Rechnungsempfänger kann pro Zeile definiert werden
        if Customer_LT."Bill-to Customer No." <> '' then
            INSLSRPTLine_PT."Bill-to Customer No." := Customer_LT."Bill-to Customer No."
        else
            INSLSRPTLine_PT."Bill-to Customer No." := Customer_LT."No.";

        if not Customer_LT.Get(INSLSRPTLine_PT."Bill-to Customer No.") then begin
            INSLSRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(DoesNotExistErr, INSLSRPTLine_PT.FieldCaption("Bill-to Customer No."), INSLSRPTLine_PT."Bill-to Customer No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        if not EDIMgt_LC.CheckCustomerForOrderImport(Customer_LT, true, Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.") then begin
            INSLSRPTLine_PT."Has Error" := true;
            exit(false);
        end;

        // Rechnungsempfänger muss noch extra als Verk. an Debitor geprüft werden, da er in der Rechung entsprechend verwendet wird
        if not INSLSRPTHeader_PT."Create Inv. per Sell-to Cust." then
            if not EDIMgt_LC.CheckCustomerForOrderImport(Customer_LT, false, Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.") then begin
                INSLSRPTLine_PT."Has Error" := true;
                exit(false);
            end;

        OnCheckInternalCustomerCodesBeforeCheckCurrency(Customer_LT, INSLSRPTHeader_PT, INSLSRPTLine_PT, IsHandled);
        if not IsHandled then
            if Customer_LT."Currency Code" <> INSLSRPTHeader_PT."Currency Code (internal)" then begin
                INSLSRPTLine_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(IsNotEqualToMasterDataErr, INSLSRPTHeader_PT.FieldCaption("Currency Code (internal)"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

        Customer_LT.Get(INSLSRPTLine_PT."Sell-to Customer No.");
        CheckedCustomer_PTT.Init();
        CheckedCustomer_PTT := Customer_LT;
        CheckedCustomer_PTT.Insert();

        exit(true);

    end;

    procedure GetINSLSRPTCalculation(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; EDIPartner_PT: Record "BET FN EDI Partner"): Boolean
    var
        NotDefinedErr: Label '%1 not defined', Comment = '%1';
    begin

        Clear(INSLSRPTLine_PT."SLSRPT Price Type");
        Clear(INSLSRPTLine_PT."SLSRPT Price Calculation %");
        Clear(INSLSRPTLine_PT."Invoice Disc. Code");

        INSLSRPTLine_PT."SLSRPT Price Type" := EDIPartner_PT."SLSRPT Price Type";
        INSLSRPTLine_PT."SLSRPT Price Calculation %" := EDIPartner_PT."SLSRPT Price Calculation %";

        case INSLSRPTLine_PT."SLSRPT Price Type" of
            INSLSRPTLine_PT."SLSRPT Price Type"::"Customer Price Group":
                CheckSLSRPTLineCustPriceGroup(INSLSRPTHeader_PT, INSLSRPTLine_PT);
            INSLSRPTLine_PT."SLSRPT Price Type"::Calculation:
                if INSLSRPTLine_PT."SLSRPT Price Calculation %" = 0 then
                    INSLSRPTLine_PT.WriteError(StrSubstNo(NotDefinedErr, INSLSRPTLine_PT.FieldCaption("SLSRPT Price Calculation %")));
            else
                INSLSRPTLine_PT.WriteError(StrSubstNo(NotDefinedErr, INSLSRPTLine_PT.FieldCaption("SLSRPT Price Type")));

        end;
        OnAfterGetINSLSRPTCalculation(INSLSRPTHeader_PT, INSLSRPTLine_PT, EDIPartner_PT);
        exit(not INSLSRPTLine_PT."Has Error");
    end;

    procedure CalculateUnitPrice(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; Customer_PT: Record Customer): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        Currency_LT: Record Currency;
        ItemVariant_LT: Record "Item Variant";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        CannotCalculateRealizedGrossSalesPriceErr: Label 'Realized Gross Sales Price cannot be calculated.';
        UnitPriceNotFoundErr: Label 'Unit Price not found';
        ErrorText_L: Text;
    begin
        EDIErrorCodesSetup_LT.Get();

        Clear(INSLSRPTLine_PT."Unit Price");
        if INSLSRPTHeader_PT."Currency Code (internal)" <> '' then
            Currency_LT.Get(INSLSRPTHeader_PT."Currency Code (internal)")
        else
            Currency_LT.InitRoundingPrecision();
        Currency_LT.TestField("Unit-Amount Rounding Precision");
        Currency_LT.TestField("Amount Rounding Precision");


        case INSLSRPTLine_PT."SLSRPT Price Type" of
            INSLSRPTLine_PT."SLSRPT Price Type"::"Customer Price Group":
                begin
                    if not ItemVariant_LT.Get(INSLSRPTLine_PT."Item No. (internal)", INSLSRPTLine_PT."Variant Code (internal)") then
                        exit(false);
                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                          INSLSRPTLine_PT."Bill-to Customer No.",
                                                          INSLSRPTLine_PT."Item No. (internal)",
                                                          ItemVariant_LT,
                                                          '',
                                                          Currency_LT.Code,
                                                          '',
                                                          Customer_PT."Customer Price Group",
                                                          INSLSRPTLine_PT."Sales Period End (internal)");
                    INSLSRPTLine_PT."Unit Price" := TempSalesLine_LTT."Unit Price";
                end;
            INSLSRPTLine_PT."SLSRPT Price Type"::Calculation:
                INSLSRPTLine_PT."Unit Price" := Round(INSLSRPTLine_PT."Realized Sales Price (int.)" * (INSLSRPTLine_PT."SLSRPT Price Calculation %" / 100), Currency_LT."Unit-Amount Rounding Precision");
        end;
        OnAfterCalculateUnitPrice(INSLSRPTHeader_PT, INSLSRPTLine_PT, Customer_PT, Currency_LT, ItemVariant_LT);
        INSLSRPTLine_PT."Line Amount" := Round(INSLSRPTLine_PT."Sales Quantity (internal)" * INSLSRPTLine_PT."Unit Price", Currency_LT."Amount Rounding Precision");

        if (INSLSRPTLine_PT."Unit Price" = 0)
          and (INSLSRPTHeader_PT."SLSRPT Proccesing Type" <> INSLSRPTHeader_PT."SLSRPT Proccesing Type"::"Statistic only")
          and (INSLSRPTHeader_PT."SLSRPT Proccesing Type" <> INSLSRPTHeader_PT."SLSRPT Proccesing Type"::"Item Posting only") //HB AxS 05.03.15
        then
            if INSLSRPTLine_PT."No Unit Price" then begin
                if not ItemVariant_LT.Get(INSLSRPTLine_PT."Item No. (internal)", INSLSRPTLine_PT."Variant Code (internal)") then
                    exit(false);
                SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                      INSLSRPTLine_PT."Bill-to Customer No.",
                                                      INSLSRPTLine_PT."Item No. (internal)",
                                                      ItemVariant_LT,
                                                       '',
                                                      Currency_LT.Code,
                                                      '',
                                                      Customer_PT."Customer Price Group",
                                                      INSLSRPTLine_PT."Sales Period End (internal)");
                INSLSRPTLine_PT."Unit Price" := TempSalesLine_LTT."Unit Price";
                if INSLSRPTLine_PT."Unit Price" = 0 then begin
                    INSLSRPTLine_PT."Has Error" := true;
                    ErrorText_L := UnitPriceNotFoundErr;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
                INSLSRPTLine_PT."Line Amount" := 0;
            end else begin
                INSLSRPTLine_PT."Has Error" := true;
                ErrorText_L := UnitPriceNotFoundErr;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

        if INSLSRPTLine_PT."Realized Sales Price incl. VAT" then
            INSLSRPTLine_PT."Real. Gross Sales Price (int.)" := INSLSRPTLine_PT."Realized Sales Price (int.)"
        else
            if INSLSRPTLine_PT."Real. Gross Sales Price VAT %" <> 0 then
                INSLSRPTLine_PT."Real. Gross Sales Price (int.)" := Round(INSLSRPTLine_PT."Realized Sales Price (int.)" * (100 + INSLSRPTLine_PT."Real. Gross Sales Price VAT %") / 100, Currency_LT."Unit-Amount Rounding Precision")
            else begin
                INSLSRPTLine_PT."Has Error" := true;
                ErrorText_L := CannotCalculateRealizedGrossSalesPriceErr;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine_PT."Document No.", INSLSRPTLine_PT."Line No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

        OnCalculateUnitPriceBeforeExit(INSLSRPTHeader_PT, INSLSRPTLine_PT, Customer_PT, Currency_LT, ItemVariant_LT);

        exit(true);
    end;

    local procedure UpdateLCYPriceFields(INSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine: Record "BET FN IN SLSRPT Line"): Boolean
    var
        EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        EDIMgt: Codeunit "BET FN EDI Mgt";
    begin
        if TryUpdateLCYPriceFields(INSLSRPTHeader, INSLSRPTLine) then
            exit(true);

        INSLSRPTLine."Has Error" := true;

        EDIErrorCodesSetup.Get();
        EDIMgt.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Line", INSLSRPTLine."Document No.", INSLSRPTLine."Line No.",
                                       EDIErrorCodesSetup."Default Error Code", GetLastErrorText(), '');
        exit(false);
    end;

    [TryFunction]
    local procedure TryUpdateLCYPriceFields(INSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine: Record "BET FN IN SLSRPT Line")
    var
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        Clear(INSLSRPTLine."Realized Sls. Price (LCY int.)");
        Clear(INSLSRPTLine."Original Sls. Price (LCY int.)");
        Clear(INSLSRPTLine."Posting Date (int.)");
        Clear(INSLSRPTLine."Currency Factor (int.)");

        INSLSRPTLine."Posting Date (int.)" := GetEffectiveInvoicePostingDate(INSLSRPTHeader, INSLSRPTLine);

        if INSLSRPTHeader."Currency Code (internal)" <> '' then
            INSLSRPTLine."Currency Factor (int.)" := CurrencyExchangeRate.ExchangeRate(INSLSRPTLine."Posting Date (int.)", INSLSRPTHeader."Currency Code (internal)")
        else
            INSLSRPTLine."Currency Factor (int.)" := 1;

        if INSLSRPTHeader."Currency Code (internal)" <> '' then begin
            if INSLSRPTLine."Real. Gross Sales Price (int.)" <> 0 then
                INSLSRPTLine."Realized Sls. Price (LCY int.)" := Round(
                    CurrencyExchangeRate.ExchangeAmtFCYToLCY(
                        INSLSRPTLine."Posting Date (int.)",
                        INSLSRPTHeader."Currency Code (internal)",
                        INSLSRPTLine."Real. Gross Sales Price (int.)",
                        INSLSRPTLine."Currency Factor (int.)"));

            if INSLSRPTLine."Original Sales Price (int.)" <> 0 then
                INSLSRPTLine."Original Sls. Price (LCY int.)" := Round(
                    CurrencyExchangeRate.ExchangeAmtFCYToLCY(
                        INSLSRPTLine."Posting Date (int.)",
                        INSLSRPTHeader."Currency Code (internal)",
                        INSLSRPTLine."Original Sales Price (int.)",
                        INSLSRPTLine."Currency Factor (int.)"));
        end else begin
            INSLSRPTLine."Realized Sls. Price (LCY int.)" := INSLSRPTLine."Real. Gross Sales Price (int.)";
            INSLSRPTLine."Original Sls. Price (LCY int.)" := INSLSRPTLine."Original Sales Price (int.)";
        end;
    end;

    local procedure GetEffectiveInvoicePostingDate(INSLSRPTHeader: Record "BET FN IN SLSRPT Header"; INSLSRPTLine: Record "BET FN IN SLSRPT Line"): Date
    begin
        if INSLSRPTHeader."New Posting Date" <> 0D then
            exit(INSLSRPTHeader."New Posting Date");

        case INSLSRPTHeader."SLSRPT Invoice Posting Date" of
            INSLSRPTHeader."SLSRPT Invoice Posting Date"::"Document Date":
                exit(INSLSRPTHeader."Document Date (internal)");
            INSLSRPTHeader."SLSRPT Invoice Posting Date"::"Sales Period End (Header)":
                exit(INSLSRPTHeader."Sales Period End (internal)");
            INSLSRPTHeader."SLSRPT Invoice Posting Date"::"Sales Period End (Line)":
                exit(INSLSRPTLine."Sales Period End (internal)");
        end;

        exit(INSLSRPTLine."Sales Period End (internal)");
    end;

    procedure BatchProcessInSLSRPT(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; FileImport_P: Boolean): Boolean
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        ProcessINSLSRPTTxt: Label 'Process IN SLSRPT Documents: ';
    begin
        // Funktion zur Stapelverarbeitung IN INVRPT
        if INSLSRPTHeader_PT.FindSet(true) then begin
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(INSLSRPTHeader_PT.Count(), ProcessINSLSRPTTxt);
            HideDialog_L := HideDialog_G;
            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);
                SetHideDialog(true);
                StartProcessInSLSRPT(INSLSRPTHeader_PT, FileImport_P);
                SetHideDialog(HideDialog_L);
            until INSLSRPTHeader_PT.Next() = 0;
            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure StartProcessInSLSRPT(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; FileImport_P: Boolean)
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Verarbeitung enthält ein COMMIT !!!!
        if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."No.", 0, FileImport_P, HideDialog_G) then begin
            INSLSRPTHeader_LT.Get(INSLSRPTHeader_PT."No.");
            INSLSRPTHeader_LT."Has Error" := true;

            EDIErrorCodesSetup_LT.Get();
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_LT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", GetLastErrorText(), '');

            INSLSRPTHeader_LT.Modify();
        end;
    end;

    procedure ProcessInSLSRPT(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; FileImport_P: Boolean): Boolean
    var
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        NoProcessOnFileImportMsg: Label 'No Process on File Import.';
    begin
        //Neue Funktion zur Verarbeitung eines IN SLSRPT

        INSLSRPTHeader_PT.TestField("Document created", false);

        //Überprüfung des Belegs, falls Fehler keine Verabeitung...
        if not CheckINSLSRPT(INSLSRPTHeader_PT) then
            exit(false);

        //Prüfen, ob bei File-Import SLSRPT automatisch verarbeitet werden darf
        if FileImport_P and
           not EDIPartnerMgt_LC.CheckEdiPartnerAdhocImport(Database::"BET FN IN SLSRPT Header", INSLSRPTHeader_PT."EDI Partner Code")
        then begin
            if GuiAllowed() and
               not HideDialog_G
            then
                Message(NoProcessOnFileImportMsg);

            exit(false);
        end;

        case INSLSRPTHeader_PT."SLSRPT Proccesing Type" of
            INSLSRPTHeader_PT."SLSRPT Proccesing Type"::"Statistic only":
                CreateStatEntriesForSLSRPT(INSLSRPTHeader_PT, true);
            INSLSRPTHeader_PT."SLSRPT Proccesing Type"::Shipment:
                begin
                    CreateStatEntriesForSLSRPT(INSLSRPTHeader_PT, false);
                    ProcessSLSRPTwithSalesOrder(INSLSRPTHeader_PT, false);
                end;
            INSLSRPTHeader_PT."SLSRPT Proccesing Type"::"Shipment and Invoice":
                begin
                    CreateStatEntriesForSLSRPT(INSLSRPTHeader_PT, false);
                    ProcessSLSRPTwithSalesOrder(INSLSRPTHeader_PT, true);
                end;
            INSLSRPTHeader_PT."SLSRPT Proccesing Type"::"Item Posting only":
                begin
                    CreateStatEntriesForSLSRPT(INSLSRPTHeader_PT, false);
                    ProcessSLSRPTwithItemJournal(INSLSRPTHeader_PT);
                end;
            else
                if GuiAllowed() then
                    INSLSRPTHeader_PT.FieldError("SLSRPT Proccesing Type")
                else
                    exit;
        end;

        exit(true);
    end;

    procedure ProcessSLSRPTwithSalesOrder(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; Invoice_P: Boolean)
    var
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeaderCreated_LTT: Record "Sales Header" temporary;
        TempSalesInvoiceBuffer_LTT: Record "Sales Header" temporary;
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        SalesGetReturnRec_LC: Codeunit "Sales-Get Return Receipts";
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        NextLineNo_L: Integer;
        CreateDocumentTxt: Label 'Create Document';
        PostInvoiceTxt: Label 'Post Invoice';
        PostShipmentTxt: Label 'Post Shipment';
    begin
        TempSalesHeaderCreated_LTT.Reset();
        TempSalesHeaderCreated_LTT.DeleteAll();
        TempSalesInvoiceBuffer_LTT.Reset();
        TempSalesInvoiceBuffer_LTT.DeleteAll();

        INSLSRPTLine_LT.Reset();
        INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_PT."No.");
        if INSLSRPTLine_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(INSLSRPTLine_LT.Count(), CreateDocumentTxt);

            repeat
                if not INSLSRPTLine_LT."Ignore Line" then begin //HB AxS 24.07.14
                    if not FindSalesHeader(INSLSRPTHeader_PT, INSLSRPTLine_LT, Invoice_P, TempSalesHeaderCreated_LTT, SalesHeader_LT) then
                        CreateSalesOrderHeader(INSLSRPTHeader_PT, INSLSRPTLine_LT, Invoice_P, TempSalesHeaderCreated_LTT, SalesHeader_LT);
                    NextLineNo_L := 0;
                    CreateSalesLine(INSLSRPTLine_LT, SalesHeader_LT, NextLineNo_L);
                    if Invoice_P then
                        UpdateSalesInvoiceBuffer(INSLSRPTHeader_PT, INSLSRPTLine_LT, TempSalesInvoiceBuffer_LTT);
                end;
                DialogMgt_LC.UpdateDialog(0);
            until INSLSRPTLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        //Lieferung buchen
        TempSalesHeaderCreated_LTT.Reset();
        if TempSalesHeaderCreated_LTT.FindSet() then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(TempSalesHeaderCreated_LTT.Count(), PostShipmentTxt);
            repeat
                SalesHeader_LT.Get(TempSalesHeaderCreated_LTT."Document Type", TempSalesHeaderCreated_LTT."No.");
                SalesHeader_LT.Invoice := false;
                case SalesHeader_LT."Document Type" of
                    SalesHeader_LT."Document Type"::Order:
                        SalesHeader_LT.Ship := true;
                    SalesHeader_LT."Document Type"::"Return Order":
                        SalesHeader_LT.Receive := true;
                end;
                Clear(BETFNSalesPostingFunctions);
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_LT);

                DialogMgt_LC.UpdateDialog(0);
            until TempSalesHeaderCreated_LTT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        //Rechnung erstellen und buchen
        if Invoice_P then begin
            TempSalesInvoiceBuffer_LTT.Reset();
            if TempSalesInvoiceBuffer_LTT.FindSet() then begin
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(TempSalesInvoiceBuffer_LTT.Count(), PostInvoiceTxt);
                repeat
                    DialogMgt_LC.UpdateDialog(0);
                    CreateSalesInvoiceHeader(INSLSRPTHeader_PT, TempSalesInvoiceBuffer_LTT, SalesHeader_LT);

                    if SalesHeader_LT."Document Type" = SalesHeader_LT."Document Type"::Invoice then begin
                        SalesShipmentHeader_LT.Reset();
                        SalesShipmentHeader_LT.SetRange("Bill-to Customer No.", SalesHeader_LT."Bill-to Customer No.");
                        if INSLSRPTHeader_PT."Create Inv. per Sell-to Cust." then
                            SalesShipmentHeader_LT.SetRange("Sell-to Customer No.", SalesHeader_LT."Sell-to Customer No.");
                        if (INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" = INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Line)") and
                          (INSLSRPTHeader_PT."New Posting Date" = 0D) //HB AxS 16.03.15
                        then
                            SalesShipmentHeader_LT.SetRange("Posting Date", SalesHeader_LT."Posting Date");

                        SalesShipmentHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
                        SalesShipmentHeader_LT.SetRange("BET FN Source Subtype", 0);
                        SalesShipmentHeader_LT.SetRange("BET FN Source No", INSLSRPTHeader_PT."No.");

                        if SalesShipmentHeader_LT.FindSet() then
                            repeat
                                SalesShipmentLine_LT.Reset();
                                SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
                                SalesShipmentLine_LT.SetRange("BET FN Complete In Invoice", false);
                                SalesShipmentLine_LT.SetFilter("Qty. Shipped Not Invoiced", '<>0');
                                if not SalesShipmentLine_LT.IsEmpty() then begin
                                    Clear(SalesGetShipment_LC);
                                    SalesGetShipment_LC.SetSalesHeader(SalesHeader_LT);
                                    SalesGetShipment_LC.CreateInvLines(SalesShipmentLine_LT);
                                end;
                            until SalesShipmentHeader_LT.Next() = 0;
                    end else begin
                        // Kundenrückgaben, wurden gebuchte "Return Receipt Header"
                        ReturnReceiptHeader_LT.Reset();
                        ReturnReceiptHeader_LT.SetRange("Bill-to Customer No.", SalesHeader_LT."Bill-to Customer No.");
                        if INSLSRPTHeader_PT."Create Inv. per Sell-to Cust." then
                            ReturnReceiptHeader_LT.SetRange("Sell-to Customer No.", SalesHeader_LT."Sell-to Customer No.");
                        if (INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" = INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Line)") and
                          (INSLSRPTHeader_PT."New Posting Date" = 0D)
                        then
                            ReturnReceiptHeader_LT.SetRange("Posting Date", SalesHeader_LT."Posting Date");

                        ReturnReceiptHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
                        ReturnReceiptHeader_LT.SetRange("BET FN Source Subtype", 0);
                        ReturnReceiptHeader_LT.SetRange("BET FN Source No", INSLSRPTHeader_PT."No.");
                        if ReturnReceiptHeader_LT.FindSet() then
                            repeat
                                ReturnReceiptLine_LT.Reset();
                                ReturnReceiptLine_LT.SetRange("Document No.", ReturnReceiptHeader_LT."No.");
                                ReturnReceiptLine_LT.SetFilter("Return Qty. Rcd. Not Invd.", '<>0');
                                if not ReturnReceiptLine_LT.IsEmpty() then begin
                                    Clear(SalesGetReturnRec_LC);
                                    SalesGetReturnRec_LC.SetSalesHeader(SalesHeader_LT);
                                    SalesGetReturnRec_LC.CreateInvLines(ReturnReceiptLine_LT);
                                end;
                            until ReturnReceiptHeader_LT.Next() = 0;
                    end;

                    SalesHeader_LT.Find('=');
                    Clear(BETFNSalesPostingFunctions);
                    BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_LT);

                until TempSalesInvoiceBuffer_LTT.Next() = 0;
                DialogMgt_LC.CloseDialog();
            end;
        end;

        INSLSRPTHeader_PT."Document created" := true;
        INSLSRPTHeader_PT."Document Creation Date" := WorkDate();
        INSLSRPTHeader_PT."Document Creation Time" := Time();
        INSLSRPTHeader_PT.Modify();
    end;

    procedure FindSalesHeader(INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; Invoice_P: Boolean; var SalesHeaderCreated_LTT: Record "Sales Header" temporary; var SalesHeader_PT: Record "Sales Header"): Boolean
    begin
        SalesHeaderCreated_LTT.Reset();
        if not Invoice_P and INSLSRPTHeader_PT."Return Order Mandatory" then
            if INSLSRPTLine_PT."Sales Quantity (internal)" < 0 then
                SalesHeaderCreated_LTT.SetRange("Document Type", SalesHeaderCreated_LTT."Document Type"::"Return Order")
            else
                SalesHeaderCreated_LTT.SetRange("Document Type", SalesHeaderCreated_LTT."Document Type"::Order);
        SalesHeaderCreated_LTT.SetRange("Sell-to Customer No.", INSLSRPTLine_PT."Sell-to Customer No.");
        SalesHeaderCreated_LTT.SetRange("Posting Date", INSLSRPTLine_PT."Posting Date (int.)");    
        OnAfterFilterSalesHeader(SalesHeaderCreated_LTT, INSLSRPTHeader_PT, INSLSRPTLine_PT);
        if SalesHeaderCreated_LTT.FindFirst() then begin
            SalesHeader_PT.Get(SalesHeaderCreated_LTT."Document Type", SalesHeaderCreated_LTT."No.");
            exit(true);
        end else
            exit(false);
    end;

    procedure CreateSalesOrderHeader(INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; Invoice_P: Boolean; var SalesHeaderCreated_LTT: Record "Sales Header" temporary; var SalesHeader_PT: Record "Sales Header")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        Customer_LT: Record Customer;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        CreateReturnOrder_L: Boolean;
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = RecordId';
        ValueMustBeEmptyErr: Label 'The value of the field "%1" of record "%2" must be empty.', Comment = '%1 = Fieldcaption, %2 = RecordId';
        IsHandled: Boolean;
    begin
        OnBeforeCreateSalesOrderHeader(INSLSRPTHeader_PT, INSLSRPTLine_PT, Invoice_P, SalesHeaderCreated_LTT, SalesHeader_PT, IsHandled);
        if IsHandled then
            exit;

        EDISetup_LT.Get();
        if EDISetup_LT."Order Type Consignation" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("Order Type Consignation"));
        if EDISetup_LT."Return Reason Consignation" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("Return Reason Consignation"));

        Customer_LT.Get(INSLSRPTLine_PT."Sell-to Customer No.");
        if Customer_LT."BET FN Transfer Cust Loc Code" = '' then
            Error(ValueMustNotBeEmptyErr, Customer_LT.FieldCaption("BET FN Transfer Cust Loc Code"), Customer_LT.RecordId());
        if Customer_LT."BET FN Shadow Location Code" <> '' then
            Error(ValueMustBeEmptyErr, Customer_LT.FieldCaption("BET FN Shadow Location Code"), Customer_LT.RecordId());

        CreateReturnOrder_L := false;
        if Invoice_P then begin
            INSLSRPTLine_LT.Reset();
            INSLSRPTLine_LT.SetCurrentKey("Document No.", "Sell-to Customer No.");
            INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_PT."No.");
            if INSLSRPTHeader_PT."Create Inv. per Sell-to Cust." then
                INSLSRPTLine_LT.SetRange("Sell-to Customer No.", INSLSRPTLine_PT."Sell-to Customer No.");
            if INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" = INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Line)" then
                INSLSRPTLine_LT.SetRange("Sales Period End (internal)", INSLSRPTLine_PT."Sales Period End (internal)");
            INSLSRPTLine_LT.CalcSums("Line Amount");
            if INSLSRPTLine_LT."Line Amount" < 0 then
                CreateReturnOrder_L := true;
        end else
            if INSLSRPTHeader_PT."Return Order Mandatory" and (INSLSRPTLine_PT."Sales Quantity (internal)" < 0) then
                CreateReturnOrder_L := true;
        OnBeforeInitSalesHeader(SalesHeader_PT, INSLSRPTHeader_PT, INSLSRPTLine_PT, CreateReturnOrder_L, Invoice_P);
        SalesHeader_PT.Init();
        if CreateReturnOrder_L then
            SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::"Return Order"
        else
            SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::Order;

        SalesHeader_PT."No." := '';
        SalesHeader_PT.Insert(true);
        SalesHeader_PT.SetHideValidationDialog(true);

        SalesHeader_PT.Validate("BET FN Order Type Variable", EDISetup_LT."Order Type Consignation");
        SalesHeader_PT.Validate("Sell-to Customer No.", INSLSRPTLine_PT."Sell-to Customer No.");

        if SalesHeader_PT."Bill-to Customer No." <> INSLSRPTLine_PT."Bill-to Customer No." then
            SalesHeader_PT.Validate("Bill-to Customer No.", INSLSRPTLine_PT."Bill-to Customer No.");

        if SalesHeader_PT."Ship-to Code" <> '' then
            SalesHeader_PT.Validate("Ship-to Code", '');

        SalesHeader_PT.Validate("Document Date", INSLSRPTLine_PT."Sales Period End (internal)");
        SalesHeader_PT.Validate("Posting Date", INSLSRPTLine_PT."Posting Date (int.)");
        
        SalesHeader_PT.Validate("Shipment Date", SalesHeader_PT."Posting Date");
        SalesHeader_PT.Validate("Order Date", SalesHeader_PT."Posting Date");
        SalesHeader_PT.Validate("Currency Code", INSLSRPTHeader_PT."Currency Code (internal)");

        SalesHeader_PT.Validate("Invoice Disc. Code", INSLSRPTLine_PT."Invoice Disc. Code");

        SalesHeader_PT.Validate("BET FN Transfer Customer", false);
        SalesHeader_PT.Validate("BET FN Transfer Cust Loc Code", '');
        SalesHeader_PT.Validate("Location Code", Customer_LT."BET FN Transfer Cust Loc Code");

        if SalesHeader_PT."Shipping Agent Code" <> '' then
            SalesHeader_PT.Validate("Shipping Agent Code", '');

        SalesHeader_PT."BET FN Source Type" := Database::"BET FN IN SLSRPT Header";
        SalesHeader_PT."BET FN Source Subtype" := 0;
        SalesHeader_PT."BET FN Source No" := INSLSRPTHeader_PT."No.";

        SalesHeader_PT."External Document No." := INSLSRPTHeader_PT."Salesreport No.";
        OnAfterCreateSalesOrderHeaderBeforeModify(SalesHeader_PT, INSLSRPTHeader_PT, INSLSRPTLine_PT, Customer_LT);
        SalesHeader_PT.Modify();

        SalesHeaderCreated_LTT.Init();
        SalesHeaderCreated_LTT := SalesHeader_PT;
        SalesHeaderCreated_LTT.Insert();
    end;

    procedure CreateSalesInvoiceHeader(INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; SalesInvoiceBuffer_PT: Record "Sales Header" temporary; var SalesHeader_PT: Record "Sales Header")
    var
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        CreateCreditMemo_L: Boolean;
        IsHandled: Boolean;
    begin
        OnBeforeCreateSalesInvoiceHeader(INSLSRPTHeader_PT, SalesInvoiceBuffer_PT, SalesHeader_PT, IsHandled);
        if IsHandled then
            exit;
        CreateCreditMemo_L := false;
        INSLSRPTLine_LT.Reset();
        INSLSRPTLine_LT.SetCurrentKey("Document No.", "Sell-to Customer No.");
        INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_PT."No.");
        if INSLSRPTHeader_PT."Create Inv. per Sell-to Cust." then
            INSLSRPTLine_LT.SetRange("Sell-to Customer No.", SalesInvoiceBuffer_PT."Sell-to Customer No.");
        if (INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" = INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Line)")
            and (INSLSRPTHeader_PT."New Posting Date" = 0D)
        then
            INSLSRPTLine_LT.SetRange("Sales Period End (internal)", SalesInvoiceBuffer_PT."Posting Date");

        INSLSRPTLine_LT.CalcSums("Line Amount");
        if INSLSRPTLine_LT."Line Amount" < 0 then
            CreateCreditMemo_L := true;

        SalesHeader_PT.Init();
        if CreateCreditMemo_L then
            SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::"Credit Memo"
        else
            SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::Invoice;

        SalesHeader_PT."No." := '';
        SalesHeader_PT.Insert(true);

        SalesHeader_PT.SetHideValidationDialog(true);
        SalesHeader_PT.Validate("Sell-to Customer No.", SalesInvoiceBuffer_PT."Sell-to Customer No.");
        if SalesHeader_PT."Bill-to Customer No." <> SalesInvoiceBuffer_PT."Bill-to Customer No." then
            SalesHeader_PT.Validate("Bill-to Customer No.", SalesInvoiceBuffer_PT."Bill-to Customer No.");

        if SalesHeader_PT."Ship-to Code" <> '' then
            SalesHeader_PT.Validate("Ship-to Code", '');

        SalesHeader_PT.Validate("Document Date", INSLSRPTHeader_PT."Document Date (internal)");
        SalesHeader_PT.Validate("Posting Date", SalesInvoiceBuffer_PT."Posting Date");
        SalesHeader_PT.Validate("Shipment Date", SalesHeader_PT."Posting Date");
        SalesHeader_PT.Validate("Order Date", SalesHeader_PT."Posting Date");
        SalesHeader_PT.Validate("Currency Code", INSLSRPTHeader_PT."Currency Code (internal)");
        SalesHeader_PT.Validate("Invoice Disc. Code", SalesInvoiceBuffer_PT."Invoice Disc. Code");

        if SalesHeader_PT."Shipping Agent Code" <> '' then
            SalesHeader_PT.Validate("Shipping Agent Code", '');

        SalesHeader_PT."BET FN Source Type" := Database::"BET FN IN SLSRPT Header";
        SalesHeader_PT."BET FN Source Subtype" := 0;
        SalesHeader_PT."BET FN Source No" := INSLSRPTHeader_PT."No.";
        SalesHeader_PT."External Document No." := INSLSRPTHeader_PT."Salesreport No.";
        OnAfterCreateSalesInvoiceHeaderBeforeModify(SalesHeader_PT, INSLSRPTHeader_PT);
        SalesHeader_PT.Modify();
    end;

    procedure CreateSalesLine(var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; SalesHeader_PT: Record "Sales Header"; var NextLineNo_P: Integer)
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        SalesLine_LT: Record "Sales Line";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        IsHandled: Boolean;
    begin
        OnBeforeCreateSalesLine(INSLSRPTLine_PT, SalesHeader_PT, NextLineNo_P, IsHandled);
        if IsHandled then
            exit;

        if NextLineNo_P = 0 then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
            SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
            if SalesLine_LT.FindLast() then
                NextLineNo_P := SalesLine_LT."Line No.";
            SalesLine_LT.Reset();
        end;

        SalesLine_LT.Init();
        SalesLine_LT."Document Type" := SalesHeader_PT."Document Type";
        SalesLine_LT."Document No." := SalesHeader_PT."No.";

        NextLineNo_P := NextLineNo_P + 10000;
        SalesLine_LT."Line No." := NextLineNo_P;
        SalesLine_LT.SetHideValidationDialog(true);
        SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.Validate("No.", INSLSRPTLine_PT."Item No. (internal)");
        SalesLine_LT.Validate("Variant Code", INSLSRPTLine_PT."Variant Code (internal)");
        SalesLine_LT."BET FN GTIN Code" := INSLSRPTLine_PT.EAN;
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo")
          or (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order")
        then
            SalesLine_LT.Validate(Quantity, -INSLSRPTLine_PT."Sales Quantity (internal)")
        else
            SalesLine_LT.Validate(Quantity, INSLSRPTLine_PT."Sales Quantity (internal)");

        SalesLine_LT.Validate("Unit Price", INSLSRPTLine_PT."Unit Price");

        if INSLSRPTLine_PT."Real. Gross Sales Price (int.)" <> 0 then begin
            if SalesHeader_PT."Currency Code" <> '' then
                INSLSRPTLine_PT."Realized Sls. Price (LCY int.)" := Round(CurrencyExchangeRate.ExchangeAmtFCYToLCY(SalesHeader_PT."Posting Date", SalesHeader_PT."Currency Code", INSLSRPTLine_PT."Real. Gross Sales Price (int.)", SalesHeader_PT."Currency Factor"))
            else
                INSLSRPTLine_PT."Realized Sls. Price (LCY int.)" := INSLSRPTLine_PT."Real. Gross Sales Price (int.)";

            INSLSRPTLine_PT.Modify();
        end;

        SalesLine_LT."BET FN Real Gs Sales Pr LCY" := INSLSRPTLine_PT."Realized Sls. Price (LCY int.)";

        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo")
          or (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order")
        then
            SalesLine_LT.InitQtyToReceive()
        else
            SalesLine_LT.InitQtyToShip();
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo")
          or (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order")
        then begin
            EDISetup_LT.Get();
            SalesLine_LT.Validate("Return Reason Code", EDISetup_LT."Return Reason Consignation");
        end;
        OnAfterCreateSalesLineBeforeModify(INSLSRPTLine_PT, SalesHeader_PT, SalesLine_LT);
        SalesLine_LT.Insert(true);

        INSLSRPTLine_PT."Document created" := true;
        INSLSRPTLine_PT."Destination Document Type" := SalesLine_LT."Document Type";
        INSLSRPTLine_PT."Destination Document No." := SalesLine_LT."Document No.";
        INSLSRPTLine_PT."Destination Document Line No." := SalesLine_LT."Line No.";
        INSLSRPTLine_PT."Document Creation Date" := WorkDate();
        INSLSRPTLine_PT.Modify();
    end;

    procedure ProcessSLSRPTwithItemJournal(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header")
    var
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        ItemJournalLine_LT: Record "Item Journal Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        CreateDocumentLbl: Label 'Create Document';
    begin
        INSLSRPTLine_LT.Reset();
        INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_PT."No.");
        if INSLSRPTLine_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(INSLSRPTLine_LT.Count(), CreateDocumentLbl);

            repeat
                if not INSLSRPTLine_LT."Ignore Line" then begin //HB AxS 24.07.14
                    CreateItemJnlLine(INSLSRPTHeader_PT, INSLSRPTLine_LT, ItemJournalLine_LT);
                    Clear(ItemJnlPostLine_LC);
                    ItemJnlPostLine_LC.Run(ItemJournalLine_LT);

                    INSLSRPTLine_LT."Document created" := true;
                    INSLSRPTLine_LT."Document Creation Date" := WorkDate();
                    INSLSRPTLine_LT.Modify();
                end;
                DialogMgt_LC.UpdateDialog(0);
            until INSLSRPTLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;

        INSLSRPTHeader_PT."Document created" := true;
        INSLSRPTHeader_PT."Document Creation Date" := WorkDate();
        INSLSRPTHeader_PT."Document Creation Time" := Time();
        INSLSRPTHeader_PT.Modify();
    end;

    [Obsolete('use CreateItemJournalLineEx instead', '26.1')]
    procedure CreateItemJournalLine(INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; var ItemJournalLine_PT: Record "Item Journal Line")
    var
        Customer_LT: Record Customer;
        Location: Record Location;
        FashionSetup: Record "BET FN Fashion Setup";
        LocationCodesNotDefinedErr: Label '%1 and %2 not defined', Comment = 'DEU=%1 und %2 nicht definiert;ENU=%1 and %2 not defined';
        LocationCode: Code[10];
        EqualValueErr: Label 'The value of field "%1" of record "%2" must not be the same as the value of field "%3" of record "%4".', Comment = '%1 = FieldCaption, %2 = Customer.RecordId, %3 = FieldCaption", %4 = Location.RecordId';
        NotEqualValueErr: Label 'The value of field "%1" of record "%2" must be the same as the value of field "%3" of record "%4".', Comment = '%1 = FieldCaption, %2 = Customer.RecordId, %3 = FieldCaption", %4 = Location.RecordId';
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        Customer_LT.Get(INSLSRPTLine_PT."Sell-to Customer No.");

        if (Customer_LT."BET FN Transfer Cust Loc Code" = '') and
            (Customer_LT."BET FN Shadow Location Code" = '')
        then
            Error(LocationCodesNotDefinedErr, Customer_LT.FieldCaption("BET FN Transfer Cust Loc Code"), Customer_LT.FieldCaption("BET FN Shadow Location Code"));

        LocationCode := Customer_LT."BET FN Transfer Cust Loc Code";
        if LocationCode = '' then
            LocationCode := Customer_LT."BET FN Shadow Location Code";

        Location.Get(LocationCode);

        if Customer_LT."BET FN Transfer Customer" = Location."BET FN Shadow Location" then
            Error(EqualValueErr, Customer_LT.FieldCaption("BET FN Transfer Customer"), Customer_LT.RecordId(), Location.FieldCaption("BET FN Shadow Location"), Location.RecordId());
        if Customer_LT."BET FN Shadow Loc Customer" <> Location."BET FN Shadow Location" then
            Error(NotEqualValueErr, Customer_LT.FieldCaption("BET FN Shadow Loc Customer"), Customer_LT.RecordId(), Location.FieldCaption("BET FN Shadow Location"), Location.RecordId());
        if Location."BET FN Shadow Location" then begin
            FashionSetup.Get();
            if FashionSetup."Pos.Adj.Shadow Posting Group" = '' then
                Error(ValueMustNotBeEmptyErr, FashionSetup.FieldCaption("Pos.Adj.Shadow Posting Group"), FashionSetup.TableCaption());
            if FashionSetup."Pos.Adj.Shadow Inv.PostingGrp" = '' then
                Error(ValueMustNotBeEmptyErr, FashionSetup.FieldCaption("Pos.Adj.Shadow Inv.PostingGrp"), FashionSetup.TableCaption());
        end;

        ItemJournalLine_PT.Init();
        ItemJournalLine_PT.Validate("Entry Type", ItemJournalLine_PT."Entry Type"::Sale);
        ItemJournalLine_PT."Document No." := INSLSRPTLine_PT."Document No.";
        ItemJournalLine_PT."Document Line No." := INSLSRPTLine_PT."Line No.";
        if INSLSRPTHeader_PT."New Posting Date" <> 0D then
            ItemJournalLine_PT.Validate("Posting Date", INSLSRPTHeader_PT."New Posting Date")
        else
            ItemJournalLine_PT.Validate("Posting Date", INSLSRPTLine_PT."Sales Period End (internal)");

        ItemJournalLine_PT."Source Type" := ItemJournalLine_PT."Source Type"::Customer;
        ItemJournalLine_PT."Source No." := INSLSRPTLine_PT."Sell-to Customer No.";
        Customer_LT.TestField("Gen. Bus. Posting Group");
        ItemJournalLine_PT.Validate("Gen. Bus. Posting Group", Customer_LT."Gen. Bus. Posting Group");

        ItemJournalLine_PT.Validate("Item No.", INSLSRPTLine_PT."Item No. (internal)");
        ItemJournalLine_PT.Validate("Variant Code", INSLSRPTLine_PT."Variant Code (internal)");
        ItemJournalLine_PT."BET FN EAN Code" := INSLSRPTLine_PT.EAN;

        ItemJournalLine_PT.Validate("Location Code", Location.Code);

        ItemJournalLine_PT.Validate(Quantity, INSLSRPTLine_PT."Sales Quantity (internal)");
        ItemJournalLine_PT.Validate("BET FN Real Gs Sales Pr LCY", INSLSRPTLine_PT."Real. Gross Sales Price (int.)");
        ItemJournalLine_PT.Validate("Unit Amount", INSLSRPTLine_PT."Unit Price");

        #region [shadow-stock]
        // Bei Zugang auf Schattenlager werden die Buchungsgruppen verwendet. das muss dann beim verkauf auch so sein!
        if Location."BET FN Shadow Location" then begin
            ItemJournalLine_PT.Validate("Gen. Bus. Posting Group", FashionSetup."Pos.Adj.Shadow Posting Group");
            ItemJournalLine_PT.Validate("Inventory Posting Group", FashionSetup."Pos.Adj.Shadow Inv.PostingGrp");
        end;
        #endregion [shadow-stock]

        OnAfterCreateItemJournalLine(ItemJournalLine_PT, INSLSRPTLine_PT, INSLSRPTHeader_PT);
    end;

    [Obsolete('use CreateItemJnlLine', '27.5')]
    procedure CreateItemJournalLineEx(BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; var ItemJournalLine: Record "Item Journal Line"; CurrencyFactor: Decimal)
    begin
        if CurrencyFactor <> 0 then; //CurrencyFactor is persisted on INSLSRPT Line

        CreateItemJnlLine(BETFNINSLSRPTHeader, BETFNINSLSRPTLine, ItemJournalLine);
    end;

    local procedure CreateItemJnlLine(BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; var ItemJournalLine: Record "Item Journal Line")
    var
        Customer: Record Customer;
        Location: Record Location;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LocationCodesNotDefinedErr: Label '%1 and %2 not defined', Comment = 'DEU=%1 und %2 nicht definiert;ENU=%1 and %2 not defined';
        LocationCode: Code[10];
        EqualValueErr: Label 'The value of field "%1" of record "%2" must not be the same as the value of field "%3" of record "%4".', Comment = '%1 = FieldCaption, %2 = Customer.RecordId, %3 = FieldCaption", %4 = Location.RecordId';
        NotEqualValueErr: Label 'The value of field "%1" of record "%2" must be the same as the value of field "%3" of record "%4".', Comment = '%1 = FieldCaption, %2 = Customer.RecordId, %3 = FieldCaption", %4 = Location.RecordId';
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        Customer.Get(BETFNINSLSRPTLine."Sell-to Customer No.");

        if (Customer."BET FN Transfer Cust Loc Code" = '') and (Customer."BET FN Shadow Location Code" = '') then
            Error(LocationCodesNotDefinedErr, Customer.FieldCaption("BET FN Transfer Cust Loc Code"), Customer.FieldCaption("BET FN Shadow Location Code"));

        LocationCode := Customer."BET FN Transfer Cust Loc Code";
        if LocationCode = '' then
            LocationCode := Customer."BET FN Shadow Location Code";

        Location.Get(LocationCode);

        if Customer."BET FN Transfer Customer" = Location."BET FN Shadow Location" then
            Error(EqualValueErr, Customer.FieldCaption("BET FN Transfer Customer"), Customer.RecordId(), Location.FieldCaption("BET FN Shadow Location"), Location.RecordId());

        if Customer."BET FN Shadow Loc Customer" <> Location."BET FN Shadow Location" then
            Error(NotEqualValueErr, Customer.FieldCaption("BET FN Shadow Loc Customer"), Customer.RecordId(), Location.FieldCaption("BET FN Shadow Location"), Location.RecordId());

        if Location."BET FN Shadow Location" then begin
            BETFNFashionSetup.Get();

            if BETFNFashionSetup."Pos.Adj.Shadow Posting Group" = '' then
                Error(ValueMustNotBeEmptyErr, BETFNFashionSetup.FieldCaption("Pos.Adj.Shadow Posting Group"), BETFNFashionSetup.TableCaption());

            if BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp" = '' then
                Error(ValueMustNotBeEmptyErr, BETFNFashionSetup.FieldCaption("Pos.Adj.Shadow Inv.PostingGrp"), BETFNFashionSetup.TableCaption());
        end;

        ItemJournalLine.Init();
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Sale);
        ItemJournalLine."Document No." := BETFNINSLSRPTLine."Document No.";
        ItemJournalLine."Document Line No." := BETFNINSLSRPTLine."Line No.";

        ItemJournalLine.Validate("Posting Date", BETFNINSLSRPTLine."Posting Date (int.)");

        ItemJournalLine."Source Type" := ItemJournalLine."Source Type"::Customer;
        ItemJournalLine."Source No." := BETFNINSLSRPTLine."Sell-to Customer No.";
        Customer.TestField("Gen. Bus. Posting Group");
        ItemJournalLine.Validate("Gen. Bus. Posting Group", Customer."Gen. Bus. Posting Group");

        ItemJournalLine.Validate("Item No.", BETFNINSLSRPTLine."Item No. (internal)");
        ItemJournalLine.Validate("Variant Code", BETFNINSLSRPTLine."Variant Code (internal)");
        ItemJournalLine."BET FN GTIN Code" := BETFNINSLSRPTLine.EAN;

        ItemJournalLine.Validate("Location Code", Location.Code);

        ItemJournalLine.Validate(Quantity, BETFNINSLSRPTLine."Sales Quantity (internal)");
        ItemJournalLine.Validate("BET FN Real Gs Sales Pr LCY", BETFNINSLSRPTLine."Realized Sls. Price (LCY int.)");
        ItemJournalLine.Validate("Unit Amount", BETFNINSLSRPTLine."Unit Price");

        #region [shadow-stock]
        // Bei Zugang auf Schattenlager werden die Buchungsgruppen verwendet. das muss dann beim verkauf auch so sein!
        if Location."BET FN Shadow Location" then begin
            ItemJournalLine.Validate("Gen. Bus. Posting Group", BETFNFashionSetup."Pos.Adj.Shadow Posting Group");
            ItemJournalLine.Validate("Inventory Posting Group", BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp");
        end;
        #endregion [shadow-stock]

        OnAfterCreateItemJournalLine(ItemJournalLine, BETFNINSLSRPTLine, BETFNINSLSRPTHeader);
    end;

    procedure UpdateSalesInvoiceBuffer(INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; var SalesInvoiceBuffer_PTT: Record "Sales Header" temporary)
    begin
        SalesInvoiceBuffer_PTT.Reset();
        SalesInvoiceBuffer_PTT.SetRange("Bill-to Customer No.", INSLSRPTLine_PT."Bill-to Customer No.");
        if INSLSRPTHeader_PT."Create Inv. per Sell-to Cust." then
            SalesInvoiceBuffer_PTT.SetRange("Sell-to Customer No.", INSLSRPTLine_PT."Sell-to Customer No.");
        if INSLSRPTHeader_PT."New Posting Date" <> 0D then
            SalesInvoiceBuffer_PTT.SetRange("Posting Date", INSLSRPTHeader_PT."New Posting Date")
        else
            case INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" of
                INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Document Date":
                    SalesInvoiceBuffer_PTT.SetRange("Posting Date", INSLSRPTHeader_PT."Document Date (internal)");
                INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Header)":
                    SalesInvoiceBuffer_PTT.SetRange("Posting Date", INSLSRPTHeader_PT."Sales Period End (internal)");
                INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Line)":
                    SalesInvoiceBuffer_PTT.SetRange("Posting Date", INSLSRPTLine_PT."Sales Period End (internal)");
            end;
        SalesInvoiceBuffer_PTT.SetRange("Invoice Disc. Code", INSLSRPTLine_PT."Invoice Disc. Code"); //HB AxS 26.06.14
        OnAfterFilterSalesInvoiceBuffer(SalesInvoiceBuffer_PTT, INSLSRPTLine_PT, INSLSRPTHeader_PT);
        if not SalesInvoiceBuffer_PTT.FindFirst() then begin
            SalesInvoiceBuffer_PTT.Init();
            SalesInvoiceBuffer_PTT."Document Type" := SalesInvoiceBuffer_PTT."Document Type"::Invoice;
            SalesInvoiceBuffer_PTT."No." := Format(INSLSRPTLine_PT."Line No."); //Nur Fortlaufende Nummer notwendig
            if INSLSRPTHeader_PT."Create Inv. per Sell-to Cust." then
                SalesInvoiceBuffer_PTT."Sell-to Customer No." := INSLSRPTLine_PT."Sell-to Customer No."
            else
                SalesInvoiceBuffer_PTT."Sell-to Customer No." := INSLSRPTLine_PT."Bill-to Customer No.";

            SalesInvoiceBuffer_PTT."Bill-to Customer No." := INSLSRPTLine_PT."Bill-to Customer No.";
            //HB AxS 16.03.15...
            if INSLSRPTHeader_PT."New Posting Date" <> 0D then
                SalesInvoiceBuffer_PTT."Posting Date" := INSLSRPTHeader_PT."New Posting Date"
            else
                case INSLSRPTHeader_PT."SLSRPT Invoice Posting Date" of
                    INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Document Date":
                        SalesInvoiceBuffer_PTT."Posting Date" := INSLSRPTHeader_PT."Document Date (internal)";
                    INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Header)":
                        SalesInvoiceBuffer_PTT."Posting Date" := INSLSRPTHeader_PT."Sales Period End (internal)";
                    INSLSRPTHeader_PT."SLSRPT Invoice Posting Date"::"Sales Period End (Line)":
                        SalesInvoiceBuffer_PTT."Posting Date" := INSLSRPTLine_PT."Sales Period End (internal)";
                end;
            SalesInvoiceBuffer_PTT."Invoice Disc. Code" := INSLSRPTLine_PT."Invoice Disc. Code"; //HB AxS 26.06.14
            OnBeforeInsertSalesInvoiceBuffer(SalesInvoiceBuffer_PTT, INSLSRPTLine_PT, INSLSRPTHeader_PT);
            SalesInvoiceBuffer_PTT.Insert();
        end;
    end;

    procedure FillStatisticEntry(var INSLSRPTStatisticEntry_PT: Record "BET FN IN SLSRPT Statistic Ent"; INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; var NextEntryNo_P: Integer)
    var
        ItemReference: Record "Item Reference";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        GLSetup_LT: Record "General Ledger Setup";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Customer_LT: Record "Customer";
    begin
        INSLSRPTHeader_LT.Get(INSLSRPTLine_PT."Document No.");
        GLSetup_LT.Get();

        INSLSRPTStatisticEntry_PT.Init();
        INSLSRPTStatisticEntry_PT."Entry No." := NextEntryNo_P;
        NextEntryNo_P := NextEntryNo_P + 1;

        INSLSRPTStatisticEntry_PT."Statistic Only" := INSLSRPTHeader_LT."SLSRPT Proccesing Type" = INSLSRPTHeader_LT."SLSRPT Proccesing Type"::"Statistic only";
        INSLSRPTStatisticEntry_PT."Posting Date" := INSLSRPTLine_PT."Posting Date (int.)";
        INSLSRPTStatisticEntry_PT."IN SLSRPT Document No." := INSLSRPTLine_PT."Document No.";
        INSLSRPTStatisticEntry_PT."IN SLSRPT Line No." := INSLSRPTLine_PT."Line No.";
        INSLSRPTStatisticEntry_PT."IN SLSPRT Position No." := INSLSRPTLine_PT."Position No.";
        INSLSRPTStatisticEntry_PT."Sales Period Beginning" := INSLSRPTLine_PT."Sales Period Beginning (int.)";
        INSLSRPTStatisticEntry_PT."Sales Period End" := INSLSRPTLine_PT."Sales Period End (internal)";
        INSLSRPTStatisticEntry_PT."Sales Quantity" := INSLSRPTLine_PT."Sales Quantity (internal)";
        INSLSRPTStatisticEntry_PT."Realized Sales Price (LCY)" := INSLSRPTLine_PT."Realized Sls. Price (LCY int.)";
        INSLSRPTStatisticEntry_PT."Original Sales Price (LCY)" := INSLSRPTLine_PT."Original Sls. Price (LCY int.)";

        if INSLSRPTStatisticEntry_PT."Original Sales Price (LCY)" <> 0 then
            INSLSRPTStatisticEntry_PT."Discount Amount Gross (LCY)" :=
                    Round((INSLSRPTLine_PT."Original Sls. Price (LCY int.)" - INSLSRPTLine_PT."Realized Sls. Price (LCY int.)") *
                           INSLSRPTLine_PT."Sales Quantity (internal)", GLSetup_LT."Amount Rounding Precision")
        else
            INSLSRPTStatisticEntry_PT."Discount Amount Gross (LCY)" := 0;

        //HB AxS 17.10.14...
        INSLSRPTStatisticEntry_PT."Currency Code" := INSLSRPTHeader_LT."Currency Code (internal)";
        INSLSRPTStatisticEntry_PT."Currency Factor" := INSLSRPTLine_PT."Currency Factor (int.)";
        INSLSRPTStatisticEntry_PT."Realized Sales Price" := INSLSRPTLine_PT."Real. Gross Sales Price (int.)";
        INSLSRPTStatisticEntry_PT."Original Sales Price" := INSLSRPTLine_PT."Original Sales Price (int.)";

        INSLSRPTStatisticEntry_PT."Amount Gross (LCY)" := Round(INSLSRPTStatisticEntry_PT."Realized Sales Price (LCY)" *
                                   INSLSRPTLine_PT."Sales Quantity (internal)", GLSetup_LT."Amount Rounding Precision");

        INSLSRPTStatisticEntry_PT.GTIN := INSLSRPTLine_PT.EAN;
        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", INSLSRPTLine_PT.EAN);

        if ItemReference.FindFirst() then begin
            ItemVariant_LT.Get(ItemReference."Item No.", ItemReference."Variant Code");
            Item_LT.Get(ItemReference."Item No.");

            INSLSRPTStatisticEntry_PT."Item No." := ItemVariant_LT."Item No.";
            INSLSRPTStatisticEntry_PT."Variant Code" := ItemVariant_LT.Code;
            INSLSRPTStatisticEntry_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
            INSLSRPTStatisticEntry_PT.Size := ItemVariant_LT."BET FN Size";
            INSLSRPTStatisticEntry_PT.Colour := ItemVariant_LT."BET FN Colour";
        end;

        INSLSRPTStatisticEntry_PT."Sell-to Customer No." := INSLSRPTLine_PT."Sell-to Customer No.";
        INSLSRPTStatisticEntry_PT."Bill-to Customer No." := INSLSRPTLine_PT."Bill-to Customer No.";


        if Customer_LT.Get(INSLSRPTStatisticEntry_PT."Sell-to Customer No.") then begin
            if Customer_LT."BET FN Transfer Customer" then
                INSLSRPTStatisticEntry_PT."Location Code" := Customer_LT."BET FN Transfer Cust Loc Code";
            if Customer_LT."BET FN Shadow Loc Customer" then
                INSLSRPTStatisticEntry_PT."Location Code" := Customer_LT."BET FN Shadow Location Code";
        end;

        OnAfterFillStatisticEntry(INSLSRPTStatisticEntry_PT, INSLSRPTLine_PT, NextEntryNo_P, ItemVariant_LT);
    end;

    procedure InsertStatisticEntry(var INSLSRPTStatisticEntry_PT: Record "BET FN IN SLSRPT Statistic Ent")
    var
        INSLSRPTStatisticEntry_LT: Record "BET FN IN SLSRPT Statistic Ent";
    begin
        if INSLSRPTStatisticEntry_PT."Entry No." = 0 then begin
            INSLSRPTStatisticEntry_LT.ReadIsolation := INSLSRPTStatisticEntry_LT.ReadIsolation::UpdLock;

            if INSLSRPTStatisticEntry_LT.FindLast() then
                INSLSRPTStatisticEntry_PT."Entry No." := INSLSRPTStatisticEntry_LT."Entry No." + 1
            else
                INSLSRPTStatisticEntry_PT."Entry No." := 1;
        end;

        INSLSRPTStatisticEntry_PT.Insert();
    end;

    procedure CreateStatEntriesForSLSRPT(INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; UpdateSalesReport_P: Boolean)
    var
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
        INSLSRPTLine_LT: Record "BET FN IN SLSRPT Line";
        INSLSRPTStatisticEntry_LT: Record "BET FN IN SLSRPT Statistic Ent";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        NextEntryNo_L: Integer;
    begin
        if INSLSRPTHeader_PT."Has Error" or INSLSRPTHeader_PT."Document created" then
            exit;

        INSLSRPTLine_LT.Reset();
        INSLSRPTLine_LT.SetRange("Document No.", INSLSRPTHeader_PT."No.");
        if INSLSRPTLine_LT.FindSet(false) then begin

            NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN IN SLSRPT Statistic Ent");

            Clear(INSLSRPTStatisticEntry_LT);

            repeat
                FillStatisticEntry(INSLSRPTStatisticEntry_LT, INSLSRPTLine_LT, NextEntryNo_L);
                InsertStatisticEntry(INSLSRPTStatisticEntry_LT);
            until INSLSRPTLine_LT.Next() = 0;
        end;

        if UpdateSalesReport_P then begin
            INSLSRPTHeader_LT.Get(INSLSRPTHeader_PT."No.");
            INSLSRPTHeader_LT."Document created" := true;
            INSLSRPTHeader_LT."Document Creation Date" := WorkDate();
            INSLSRPTHeader_LT."Document Creation Time" := Time();
            INSLSRPTHeader_LT.Modify();
        end;
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure SetIgnoreLine(var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; SetIgnore_P: Boolean)
    var
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
    begin
        if INSLSRPTLine_PT.FindSet(true) then
            repeat
                if INSLSRPTHeader_LT."No." <> INSLSRPTLine_PT."Document No." then begin
                    INSLSRPTHeader_LT.Get(INSLSRPTLine_PT."Document No.");
                    INSLSRPTHeader_LT.TestField("Document created", false);
                end;
                INSLSRPTLine_PT."Ignore Line" := SetIgnore_P;
                INSLSRPTLine_PT.Modify();
            until INSLSRPTLine_PT.Next() = 0;
    end;

    procedure UpdateEAN(var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line")
    var
        ItemReference: Record "Item Reference";
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
    begin
        if INSLSRPTLine_PT.FindSet() then begin
            INSLSRPTHeader_LT.Get(INSLSRPTLine_PT."Document No.");
            INSLSRPTHeader_LT.TestField("Document created", false);

            ItemReference.Reset();
            ItemReference.FilterGroup(2);
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.FilterGroup(0);

            if Page.RunModal(0, ItemReference) = Action::LookupOK then
                repeat
                    INSLSRPTLine_PT.EAN := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(INSLSRPTLine_PT.EAN));
                    INSLSRPTLine_PT.Modify();
                until INSLSRPTLine_PT.Next() = 0;
        end;
    end;

    procedure SetNoUnitPrice(var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; SetNoUnitPrice_P: Boolean)
    var
        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
    begin
        if INSLSRPTLine_PT.FindSet(true) then
            repeat
                if INSLSRPTHeader_LT."No." <> INSLSRPTLine_PT."Document No." then begin
                    INSLSRPTHeader_LT.Get(INSLSRPTLine_PT."Document No.");
                    INSLSRPTHeader_LT.TestField("Document created", false);
                end;
                INSLSRPTLine_PT."No Unit Price" := SetNoUnitPrice_P;
                INSLSRPTLine_PT.Modify();
            until INSLSRPTLine_PT.Next() = 0;
    end;

    /// <summary>
    /// Check Customer Price Group can be found for INSLSRPT Line Price Calculation
    /// </summary>
    /// <param name="INSLSRPTHeader"></param>
    /// <param name="INSLSRPTLine"></param>
    procedure CheckSLSRPTLineCustPriceGroup(INSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine: Record "BET FN IN SLSRPT Line")
    var
        Customer: Record Customer;
        CustPriceGrErr: Label 'Cust. Price Group is empty on Customer %1', Comment = '%1 is Customer No. of Bill to Customer of SLSRPT Header';
    begin

        if not Customer.Get(INSLSRPTLine."Bill-to Customer No.") then
            if not Customer.Get(INSLSRPTHeader."Bill-to Customer No.") then
                INSLSRPTLine.WriteError(INSLSRPTHeader.FieldCaption("Bill-to Customer No."));

        if Customer."Customer Price Group" = '' then
            INSLSRPTLine.WriteError(StrSubstNo(CustPriceGrErr, Customer."No."));
    end;

    internal procedure SetDuplicate(var BETFNINSLSRPTHeaderArch: Record "BET FN IN SLSRPT Header Arch"; SetDuplicateFlag: Boolean)
    begin
        if not BETFNINSLSRPTHeaderArch.IsEmpty then
            BETFNINSLSRPTHeaderArch.ModifyAll("Is Duplicate", SetDuplicateFlag);
    end;

    internal procedure SetDuplicate(var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; SetDuplicateFlag: Boolean)
    begin
        if not BETFNINSLSRPTHeader.IsEmpty then
            BETFNINSLSRPTHeader.ModifyAll("Is Duplicate", SetDuplicateFlag);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetConstKeyVariables(var ConstKeyInformation: Text[6]; var ConstKeyHeader: Text[6]; var ConstKeyLine: Text[6])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckINSLSRPTLineBeforeSLSRPTLnModify(var INSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine: Record "BET FN IN SLSRPT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertINSLSRPTLine(var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; var Line_L: Text[1024]; ConstSeparator_L: Text[1])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyINSLSRPTHeader(var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var Line_L: Text[1024]; ConstSeparator_L: Text[1])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyINSLSRPTAfterCheckINSLSRPTHeader(var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterSalesHeader(var TempSalesHeader: Record "Sales Header" temporary; BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitSalesHeader(var SalesHeader: Record "Sales Header"; var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line"; var CreateReturnOrder: Boolean; var Invoice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesOrderHeaderBeforeModify(var SalesHeader: Record "Sales Header"; BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; Customer: Record Customer)
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesOrderHeader(var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; Invoice_P: Boolean; var TempSalesHeader: Record "Sales Header" temporary; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesInvoiceHeaderBeforeModify(var SalesHeader: Record "Sales Header"; var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesInvoiceHeader(var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var TEMPSalesHeader: Record "Sales Header" temporary; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesLineBeforeModify(var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesLine(var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; var SalesHeader: Record "Sales Header"; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemJournalLine(var ItemJournalLine: Record "Item Journal Line"; BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterSalesInvoiceBuffer(var TempSalesHeader: Record "Sales Header" temporary; BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSalesInvoiceBuffer(var TempSalesHeader: Record "Sales Header" temporary; BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillStatisticEntry(var BETFNINSLSRPTStatisticEntry: Record "BET FN IN SLSRPT Statistic Ent"; BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; var NextEntryNo: Integer; ItemVariant: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetINSLSRPTCalculation(var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; var BETFNEDIPartner: Record "BET FN EDI Partner")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalculateUnitPrice(var BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var BETFNINSLSRPTLine: Record "BET FN IN SLSRPT Line"; Customer: Record Customer; Currency: Record Currency; ItemVariant_LT: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckInternalCustomerCodesBeforeCheckCurrency(Customer: Record Customer; var INSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine: Record "BET FN IN SLSRPT Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckINSLSRPTHeader(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckINSLSRPTGLN(var INSLSRPTHeader_PT: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine_PT: Record "BET FN IN SLSRPT Line")
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnFilterDuplicateCheckINSLSRPT(var INSLSRPTHeaderFilter: Record "BET FN IN SLSRPT Header"; INSLSRPTHeaderCurrent: Record "BET FN IN SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFilterDuplicateCheckINSLSRPTArchive(var INSLSRPTHeaderArchFilter: Record "BET FN IN SLSRPT Header Arch"; INSLSRPTHeaderCurrent: Record "BET FN IN SLSRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalculateUnitPriceBeforeExit(var INSLSRPTHeader: Record "BET FN IN SLSRPT Header"; var INSLSRPTLine: Record "BET FN IN SLSRPT Line"; Customer: Record Customer; Currency: Record Currency; ItemVariant: Record "Item Variant")
    begin
    end;
}