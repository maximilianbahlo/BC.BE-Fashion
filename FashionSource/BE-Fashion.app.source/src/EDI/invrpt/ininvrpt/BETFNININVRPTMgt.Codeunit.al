/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079463 "BET FN IN INVRPT Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
        tabledata "BET FN EDI Partner" = r,
        tabledata "BET FN EDI Ptnr INVRPT Doc Typ" = r,
        tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN IN INVRPT Header" = rmi,
        tabledata "BET FN IN INVRPT Line" = rmi,
        tabledata "Customer" = r,
        tabledata "Item Ledger Entry" = r,
        tabledata "Item Reference" = r,
        tabledata "Location" = r,
        tabledata "Phys. Invt. Order Header" = rim,
        tabledata "Phys. Invt. Record Header" = i,
        tabledata "Phys. Invt. Record Line" = rmi,
        tabledata "Sales Header" = rim,
        tabledata "Sales Line" = ri;

    var
        HideDialog_G: Boolean;

    [ErrorBehavior(ErrorBehavior::Collect)]
    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTHeaderBuffer_LT: Record "BET FN IN INVRPT Header";
        TempININVRPTHeader_LTT: Record "BET FN IN INVRPT Header" temporary;
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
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
        ConstKeyHeader_L := 'KOPINR';
        ConstKeyLine_L := 'POSINR';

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
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN INVRPT");
                        exit;
                    end;
                PreviousRecordKey_L := RecordKey_L;

                case RecordKey_L of
                    ConstKeyInformation_L:
                        begin
                            ININVRPTHeaderBuffer_LT.Init();
                            ININVRPTHeaderBuffer_LT."Import Date" := Today();
                            ININVRPTHeaderBuffer_LT."Import Time" := Time();
                            ININVRPTHeaderBuffer_LT."File Name" := FileName_P;
                            ININVRPTHeaderBuffer_LT."Event No." := EDIEventJournal_LT."Event No.";

                            ININVRPTHeaderBuffer_LT."Record Key" := RecordKey_L;
                            ININVRPTHeaderBuffer_LT."Message Name" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeaderBuffer_LT."Message Name"));
                            ININVRPTHeaderBuffer_LT."Message Version" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeaderBuffer_LT."Message Version"));
                            ININVRPTHeaderBuffer_LT."Message Release" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeaderBuffer_LT."Message Release"));
                            ININVRPTHeaderBuffer_LT."ID Receiver" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeaderBuffer_LT."ID Receiver"));
                            ININVRPTHeaderBuffer_LT."ID Sender" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeaderBuffer_LT."ID Sender"));
                        end;
                    ConstKeyHeader_L:
                        begin
                            ININVRPTHeader_LT.Init();
                            ININVRPTHeader_LT.TransferFields(ININVRPTHeaderBuffer_LT);
                            ININVRPTHeader_LT."No." := '';
                            ININVRPTHeader_LT.Insert(true);

                            TempININVRPTHeader_LTT.Init();
                            TempININVRPTHeader_LTT.TransferFields(ININVRPTHeader_LT);
                            TempININVRPTHeader_LTT.Insert();
                            NextLineNo_L := 10000;

                            ININVRPTHeader_LT."Record Key 2" := RecordKey_L;
                            ININVRPTHeader_LT."Inventory Report No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Inventory Report No."));
                            ININVRPTHeader_LT."Document Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Document Date"));
                            ININVRPTHeader_LT."Inventory Report Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Inventory Report Date"));
                            ININVRPTHeader_LT."Start Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Start Date"));
                            ININVRPTHeader_LT."End Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."End Date"));
                            ININVRPTHeader_LT."GLN Seller" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."GLN Seller"));
                            ININVRPTHeader_LT."GLN Supplier" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."GLN Supplier"));
                            ININVRPTHeader_LT."GLN Reporter" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."GLN Reporter"));
                            ININVRPTHeader_LT."Purchasing Department" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Purchasing Department"));
                            ININVRPTHeader_LT."GLN Location" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."GLN Location"));
                            ININVRPTHeader_LT."Report Document Type" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Report Document Type"));
                            ININVRPTHeader_LT."GLN Sender Location" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."GLN Sender Location"));
                            ININVRPTHeader_LT."GLN Receiver Location" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."GLN Receiver Location"));
                            ININVRPTHeader_LT."Transfer Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Transfer Date"));
                            ININVRPTHeader_LT."Department of Branch Inv. Rep." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Department of Branch Inv. Rep."));
                            ININVRPTHeader_LT."Department of Receiving Branch" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTHeader_LT."Department of Receiving Branch"));
                            ININVRPTHeader_LT.Modify();
                        end;
                    ConstKeyLine_L:
                        begin
                            ININVRPTLine_LT.Init();
                            ININVRPTLine_LT."Document No." := ININVRPTHeader_LT."No.";
                            ININVRPTLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            ININVRPTLine_LT."Record Key" := RecordKey_L;
                            ININVRPTLine_LT.EAN := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT.EAN));
                            ININVRPTLine_LT."Vendor Item No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Vendor Item No."));
                            ININVRPTLine_LT."Customer Item No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Customer Item No."));
                            ININVRPTLine_LT.Size := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT.Size));
                            ININVRPTLine_LT.Colour := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT.Colour));
                            ININVRPTLine_LT."Colour Description" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Colour Description"));
                            ININVRPTLine_LT."Current Inventory" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Current Inventory"));
                            ININVRPTLine_LT."Inventory Withdraw Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Inventory Withdraw Quantity"));
                            ININVRPTLine_LT."Outstanding Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Outstanding Quantity"));
                            ININVRPTLine_LT."Shortfall Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Shortfall Quantity"));
                            ININVRPTLine_LT.Receipts := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT.Receipts));
                            ININVRPTLine_LT."Inventory Movement Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Inventory Movement Quantity"));
                            ININVRPTLine_LT."Returned Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Returned Quantity"));
                            ININVRPTLine_LT."Inventory Correction Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Inventory Correction Quantity"));
                            ININVRPTLine_LT."Reserved Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Reserved Quantity"));
                            ININVRPTLine_LT."Available Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Available Quantity"));
                            ININVRPTLine_LT."Return Customer" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Return Customer"));
                            ININVRPTLine_LT."Return Central Whse. to Vendor" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Return Central Whse. to Vendor"));
                            ININVRPTLine_LT."Exchange Quantity Branch" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Exchange Quantity Branch"));
                            ININVRPTLine_LT."Realized Gross Sales Price" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(ININVRPTLine_LT."Realized Gross Sales Price"));
                            ININVRPTLine_LT."Origin EAN" := ININVRPTLine_LT.EAN;
                            ININVRPTLine_LT.Insert();
                        end;
                    else
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN INVRPT");
                end;
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', "BET FN EDI Ev. Jnl. Doc. Type"::"IN INVRPT");
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, "BET FN EDI Ev. Jnl. Doc. Type"::"IN INVRPT");

        //Commit(); - no commit here, when error in archiving -> IN SLSRPT will be imported and processed twice or more.

        EDIMgt_LC.ArchiveEDIFile(FileName_P);
        // Check if unintendet errors occurred during archiving (Archive container not available, login error e.g.)
        if HasCollectedErrors() then begin
            System.GetCollectedErrors(true).Get(1, Error);
#pragma warning disable LC0048
            Error(Error.Message()); // Rollback Everything, Event Journal Entry will be created in ImportSingleEDIFile
#pragma warning restore LC0048
        end else begin
            Commit(); // save importet data after Archiving
            TempININVRPTHeader_LTT.Reset();
            if TempININVRPTHeader_LTT.FindSet() then
                repeat
                    ININVRPTHeader_LT.Get(TempININVRPTHeader_LTT."No.");
                    ININVRPTHeader_LT."File Name (Archive)" := FileName_P;
                    ININVRPTHeader_LT.Modify();
                until TempININVRPTHeader_LTT.Next() = 0;

            TempININVRPTHeader_LTT.Reset(); // process all read messages here, not just the last one
            BatchProcessInInvrpt(TempININVRPTHeader_LTT, true);
        end;
    end;

    procedure BatchCheckInInvrpt(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header")
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckTxt: Label 'Check: ';
    begin
        if ININVRPTHeader_PT.FindSet(true) then begin
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(ININVRPTHeader_PT.Count(), CheckTxt);

            HideDialog_L := HideDialog_G;

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);

                SetHideDialog(true);

                CheckININVRPT(ININVRPTHeader_PT);

                SetHideDialog(HideDialog_L);

            until ININVRPTHeader_PT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CheckININVRPT(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        HasAtLeastOneError_L: Boolean;
        CheckLinesTxt: Label 'Check Lines: ';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
        NoLinesFoundErr: Label 'No lines found';
        ErrorText_L: Text;
    begin
        if ININVRPTHeader_PT."Document created" then
            exit(true);

        EDIErrorCodesSetup_LT.Get();
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0);

        //Prüfen, ob INVRPT im akt. Mandant verarbeitet werden darf
        if not EDIMgt_LC.CheckProcess(ErrorText_L, Database::"BET FN IN INVRPT Header") then begin
            ININVRPTHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        CheckININVRPTHeader(ININVRPTHeader_PT);

        ININVRPTLine_LT.Reset();
        ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_PT."No.");
        if ININVRPTLine_LT.FindSet(true) then begin
            Clear(DialogMgt_LC);
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(ININVRPTLine_LT.Count(), CheckLinesTxt);

            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(0);

                if not CheckININVRPTLine(ININVRPTLine_LT, ININVRPTHeader_PT) and
                   not HasAtLeastOneError_L
                then begin
                    ININVRPTHeader_PT."Has Error" := true;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                      EDIErrorCodesSetup_LT."Error in Lines", StrSubstNo(ErrorInLineErr, ININVRPTLine_LT."Line No."), '');
                    HasAtLeastOneError_L := true;
                end;
            until ININVRPTLine_LT.Next() = 0;

            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();

        end else begin
            ININVRPTHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN SLSRPT Header", ININVRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", NoLinesFoundErr, '');
        end;

        ININVRPTHeader_PT.Modify();
        exit(not ININVRPTHeader_PT."Has Error");
    end;

    local procedure CheckININVRPTHeader(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        Location_LT: Record Location;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        GenJnlCheckLine_LC: Codeunit "Gen. Jnl.-Check Line";
        DateBuffer_L: Date;
        IncorrectErr: Label '%1/%2 incorrect', Comment = '%1, %2';
        PostingDateNotAllowedErr: Label 'Posting Date not allowed';
        ErrorText_L: Text;
        CurrLocationNotValidErr: Label 'Current location %1 is a %2.\Not valid for process %3.', Comment = 'DEU=Aktueller Lagerort %1 ist ein %2.\Für den Prozess %3 nicht nicht gültig.;ENU=Current location %1 is a %2.\Not valid for process %3.';
    begin
        EDISetup_LT.Get();

        ININVRPTHeader_PT."Has Error" := false;

        EDIErrorCodesSetup_LT.Get();

        this.OnBeforeCheckININVRPTHeader(ININVRPTHeader_PT);

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(ININVRPTHeader_PT."Document Date");
        if StrLen(ININVRPTHeader_PT."Document Date") = 8 then
            ININVRPTHeader_PT."Document Date (internal)" := DateBuffer_L
        else begin
            ININVRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTHeader_PT.TableCaption(), ININVRPTHeader_PT.FieldCaption("Document Date"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, ININVRPTHeader_PT.FieldCaption("Document Date"));
        end;

        if ININVRPTHeader_PT."Inventory Report Date" = '' then
            ININVRPTHeader_PT."Inventory Report Date" := ININVRPTHeader_PT."Document Date";

        DateBuffer_L := EDIMgt_LC.ConvertEDIDate(ININVRPTHeader_PT."Inventory Report Date");
        if StrLen(ININVRPTHeader_PT."Inventory Report Date") = 8 then
            ININVRPTHeader_PT."Inventory Report Date (int.)" := DateBuffer_L
        else begin
            ININVRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTHeader_PT.TableCaption(), ININVRPTHeader_PT.FieldCaption("Inventory Report Date"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, ININVRPTHeader_PT.FieldCaption("Inventory Report Date"));
        end;

        CheckININVRPTGLN(ININVRPTHeader_PT);

        if ININVRPTHeader_PT."Process Transfer" then begin
            DateBuffer_L := EDIMgt_LC.ConvertEDIDate(ININVRPTHeader_PT."Transfer Date");
            if StrLen(ININVRPTHeader_PT."Transfer Date") = 8 then
                ININVRPTHeader_PT."Transfer Date (internal)" := DateBuffer_L
            else begin
                ININVRPTHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTHeader_PT.TableCaption(), ININVRPTHeader_PT.FieldCaption("Transfer Date"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

            if ININVRPTHeader_PT."New Posting Date" <> 0D then begin
                if GenJnlCheckLine_LC.DateNotAllowed(ININVRPTHeader_PT."New Posting Date") then begin
                    ININVRPTHeader_PT."Has Error" := true;
                    ErrorText_L := PostingDateNotAllowedErr;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end else
                if GenJnlCheckLine_LC.DateNotAllowed(ININVRPTHeader_PT."Transfer Date (internal)") then begin
                    ININVRPTHeader_PT."Has Error" := true;
                    ErrorText_L := PostingDateNotAllowedErr;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
        end;

        #region [shadow-stock]
        if Location_LT.Get(ININVRPTHeader_PT."Location Code (internal)")
            and Location_LT."BET FN Shadow Location"
        then begin
            if ININVRPTHeader_PT."Process Transfer" then;
            //nothing to do;

            if ININVRPTHeader_PT."Process Transit Transfer" then;
            //nothing to do;

            if ININVRPTHeader_PT."Process Inventory Withdraw" then begin
                ININVRPTHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CurrLocationNotValidErr,
                                          Location_LT.Code,
                                          Location_LT.FieldCaption("BET FN Shadow Location"),
                                          ININVRPTHeader_PT.FieldCaption("Process Inventory Withdraw"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header",
                                                  ININVRPTHeader_PT."No.",
                                                  0,
                                                  EDIErrorCodesSetup_LT."Default Error Code",
                                                  ErrorText_L,
                                                  '');
            end;

            if ININVRPTHeader_PT."Process Inventory Correction" and ININVRPTHeader_PT."Post INVRPT Correction as Sale" then begin
                ININVRPTHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CurrLocationNotValidErr,
                                          Location_LT.Code,
                                          Location_LT.FieldCaption("BET FN Shadow Location"),
                                          ININVRPTHeader_PT.FieldCaption("Process Inventory Correction"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header",
                                                  ININVRPTHeader_PT."No.",
                                                  0,
                                                  EDIErrorCodesSetup_LT."Default Error Code",
                                                  ErrorText_L,
                                                  '');
            end;

            if ININVRPTHeader_PT."Process Returned Quantity" then begin
                ININVRPTHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CurrLocationNotValidErr,
                                          Location_LT.Code,
                                          Location_LT.FieldCaption("BET FN Shadow Location"),
                                          ININVRPTHeader_PT.FieldCaption("Process Returned Quantity"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header",
                                                  ININVRPTHeader_PT."No.",
                                                  0,
                                                  EDIErrorCodesSetup_LT."Default Error Code",
                                                  ErrorText_L,
                                                  '');
            end;

            if ININVRPTHeader_PT."Process Inventory" then;
            //nothing to do;
        end;
        #endregion [shadow-stock]

        if ININVRPTHeader_PT."Process Inventory" or
          ININVRPTHeader_PT."Process Transit Transfer" or
          ININVRPTHeader_PT."Process Inventory Correction" or
          ININVRPTHeader_PT."Process Returned Quantity" or
          ININVRPTHeader_PT."Process Inventory Withdraw"
        then
            if ININVRPTHeader_PT."Inventory Report Date (int.)" = 0D then begin
                ININVRPTHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTHeader_PT.TableCaption(), ININVRPTHeader_PT.FieldCaption("Inventory Report Date"));
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

        if ININVRPTHeader_PT."Process Inventory" or
          ININVRPTHeader_PT."Process Transit Transfer" or
          ININVRPTHeader_PT."Process Inventory Correction" or
          ININVRPTHeader_PT."Process Returned Quantity" or
          ININVRPTHeader_PT."Process Inventory Withdraw"
        then
            if ININVRPTHeader_PT."New Posting Date" <> 0D then begin
                if GenJnlCheckLine_LC.DateNotAllowed(ININVRPTHeader_PT."New Posting Date") then begin
                    ININVRPTHeader_PT."Has Error" := true;
                    ErrorText_L := PostingDateNotAllowedErr;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end else
                if GenJnlCheckLine_LC.DateNotAllowed(ININVRPTHeader_PT."Inventory Report Date (int.)") then begin
                    ININVRPTHeader_PT."Has Error" := true;
                    ErrorText_L := PostingDateNotAllowedErr;
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
        if ININVRPTHeader_PT."Process Inventory" then
            if not CheckExistingPhysInventoryOrder2(ININVRPTHeader_PT, ErrorText_L) then begin
                ININVRPTHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

        this.OnAfterCheckININVRPTHeaderOnBeforeModify(ININVRPTHeader_PT);

        ININVRPTHeader_PT.Modify();
        exit(not ININVRPTHeader_PT."Has Error");
    end;

    local procedure CheckININVRPTLine(var ININVRPTLine_PT: Record "BET FN IN INVRPT Line"; ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        ItemReference: Record "Item Reference";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DecimalBuffer_L: Decimal;
        IncorrectErr: Label '%1/%2 incorrect', Comment = '%1 %2';
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
        ErrorText_L: Text;

    begin
        if ININVRPTLine_PT."Ignore Line" then
            exit(true);

        EDISetup_LT.Get();
        EDIErrorCodesSetup_LT.Get();
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.");

        ININVRPTLine_PT."Has Error" := false;

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", ININVRPTLine_PT.EAN);

        if not ItemReference.FindFirst() then begin
            ININVRPTLine_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTLine_PT.TableCaption(), ININVRPTLine_PT.FieldCaption(EAN));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end else begin
            ININVRPTLine_PT."Item No. (internal)" := ItemReference."Item No.";
            ININVRPTLine_PT."Variant Code (internal)" := ItemReference."Variant Code";
        end;


        //Inventur
        if ININVRPTHeader_PT."Process Inventory" then begin
            if (ININVRPTLine_PT."Current Inventory" = '')
              and not ININVRPTHeader_PT."Allow Lines without Phys. Inv"
            then begin
                ININVRPTLine_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(ValueMustNotBeEmptyFashionSetupErr, ININVRPTLine_PT.FieldCaption("Current Inventory"), ININVRPTLine_PT.TableCaption());
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;
            if ININVRPTLine_PT."Current Inventory" <> '' then begin
                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(ININVRPTLine_PT."Current Inventory")) then
                    ININVRPTLine_PT."Inventory Qty. (internal)" := DecimalBuffer_L
                else begin
                    ININVRPTLine_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTLine_PT.TableCaption(), ININVRPTLine_PT.FieldCaption("Current Inventory"));
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end else
                ININVRPTLine_PT."Inventory Qty. (internal)" := 0;
        end;

        //Umlagerung
        if ININVRPTHeader_PT."Process Transfer" then begin
            if ININVRPTLine_PT."Inventory Movement Quantity" = '' then begin
                ININVRPTLine_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(ValueMustNotBeEmptyFashionSetupErr, ININVRPTLine_PT.FieldCaption("Inventory Movement Quantity"), ININVRPTLine_PT.TableCaption());
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
            end;

            if ININVRPTLine_PT."Inventory Movement Quantity" <> '' then
                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(ININVRPTLine_PT."Inventory Movement Quantity")) and
                  (DecimalBuffer_L > 0) then  // negative Mengen können nicht gebucht werden ??QuellZiellagerort tauschen
                    ININVRPTLine_PT."Transfer Qty. (internal)" := DecimalBuffer_L
                else begin
                    ININVRPTLine_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTLine_PT.TableCaption(), ININVRPTLine_PT.FieldCaption("Inventory Movement Quantity"));
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
        end;

        //Umlagerungen mit Transit
        if ININVRPTHeader_PT."Process Transit Transfer" then
            //Filialaustausch
            if ININVRPTLine_PT."Exchange Quantity Branch" <> '' then begin
                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(ININVRPTLine_PT."Exchange Quantity Branch"))
                then
                    ININVRPTLine_PT."Exchange Quantity Branch (int)" := DecimalBuffer_L
                else begin
                    ININVRPTLine_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTLine_PT.TableCaption(), ININVRPTLine_PT.FieldCaption("Exchange Quantity Branch"));
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end else
                ININVRPTLine_PT."Exchange Quantity Branch (int)" := 0;

        //Bestandskorrektur
        if ININVRPTHeader_PT."Process Inventory Correction" then
            if ININVRPTLine_PT."Inventory Correction Quantity" <> '' then begin
                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(ININVRPTLine_PT."Inventory Correction Quantity"))
                then
                    ININVRPTLine_PT."Inv. Correction Qty. (int.)" := DecimalBuffer_L
                else begin
                    ININVRPTLine_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTLine_PT.TableCaption(), ININVRPTLine_PT.FieldCaption("Inventory Correction Quantity"));
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end else
                ININVRPTLine_PT."Inv. Correction Qty. (int.)" := 0;

        //Retoure an Konsi an Lieferant
        if ININVRPTHeader_PT."Process Returned Quantity" then
            if ININVRPTLine_PT."Return Central Whse. to Vendor" <> '' then begin
                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(ININVRPTLine_PT."Return Central Whse. to Vendor"))
                then
                    ININVRPTLine_PT."Return Qty. to Vendor (int.)" := DecimalBuffer_L
                else begin
                    ININVRPTLine_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTLine_PT.TableCaption(), ININVRPTLine_PT.FieldCaption("Return Central Whse. to Vendor"));
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end else
                ININVRPTLine_PT."Return Qty. to Vendor (int.)" := 0;

        //Bestandsentnahme entspricht Verkauf und Kundenretoure
        if ININVRPTHeader_PT."Process Inventory Withdraw" then begin
            //Verkauf
            if ININVRPTLine_PT."Inventory Withdraw Quantity" <> '' then begin
                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(ININVRPTLine_PT."Inventory Withdraw Quantity"))
                then
                    ININVRPTLine_PT."Inventory Withdraw Qty. (int.)" := DecimalBuffer_L
                else begin
                    ININVRPTLine_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTLine_PT.TableCaption(), ININVRPTLine_PT.FieldCaption("Inventory Withdraw Quantity"));
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end else
                ININVRPTLine_PT."Inventory Withdraw Qty. (int.)" := 0;

            //Kundenretoure
            if ININVRPTLine_PT."Return Customer" <> '' then begin
                if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIQuantity(ININVRPTLine_PT."Return Customer"))
                then
                    ININVRPTLine_PT."Return Qty. Customer (int.)" := DecimalBuffer_L
                else begin
                    ININVRPTLine_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(IncorrectErr, ININVRPTLine_PT.TableCaption(), ININVRPTLine_PT.FieldCaption("Return Customer"));
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Line", ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end else
                ININVRPTLine_PT."Return Qty. Customer (int.)" := 0;
        end;

        ININVRPTLine_PT.Modify();
        exit(not ININVRPTLine_PT."Has Error");
    end;

    procedure CheckININVRPTGLN(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIPartnerINVRPTDocType_LT: Record "BET FN EDI Ptnr INVRPT Doc Typ";
        EDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartner_L: Code[10];
        LocationCode_L: Code[10];
        CustomerNo_L: Code[20];
        CouldNotFindErr: Label 'Could not find %1', Comment = '%1';
        DoesNotExistErr: Label '%1 %2 does not exist', Comment = '%1, %2';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        //EDI Partner -> GLN Berichterstatter / GLN Verkäufer
        //Verk. an -> GLN Bestandsmeldung + Abteilung, Abteilung ist Optional
        //Umlagerung von -> GLN Abgebende Filiale + Abteilung, Abteilung ist Optional
        //Umlagerung an -> GLN Empfänger FIliale + Abteilung, Abteilung ist Optional
        EDIErrorCodesSetup_LT.Get();

        IsHandled := false;
        this.OnBeforeCheckININVRPTGLN2(ININVRPTHeader_PT, IsHandled);
        if IsHandled then
            exit(not ININVRPTHeader_PT."Has Error");

#pragma warning disable AL0432
        this.OnBeforeCheckININVRPTGLN(ININVRPTHeader_PT);
#pragma warning restore AL0432

        //1. EDI Partner finden
        //Reihenfolge GLN Reporter -> GLN Seller -> GLN Filiale
        ININVRPTHeader_PT."EDI Partner Code" := '';
        if ININVRPTHeader_PT."GLN Reporter" <> '' then
            if GetEDIPartnerFromGLN(ININVRPTHeader_PT."GLN Reporter", EDIPartner_L) then
                ININVRPTHeader_PT."EDI Partner Code" := EDIPartner_L;
        if (ININVRPTHeader_PT."EDI Partner Code" = '') and (ININVRPTHeader_PT."GLN Seller" <> '') then
            if GetEDIPartnerFromGLN(ININVRPTHeader_PT."GLN Seller", EDIPartner_L) then
                ININVRPTHeader_PT."EDI Partner Code" := EDIPartner_L;
        if (ININVRPTHeader_PT."EDI Partner Code" = '') and (ININVRPTHeader_PT."GLN Location" <> '') then
            if GetEDIPartnerFromGLN(ININVRPTHeader_PT."GLN Location", EDIPartner_L) then
                ININVRPTHeader_PT."EDI Partner Code" := EDIPartner_L;
        if (ININVRPTHeader_PT."EDI Partner Code" = '') and (ININVRPTHeader_PT."GLN Sender Location" <> '') then
            if GetEDIPartnerFromGLN(ININVRPTHeader_PT."GLN Sender Location", EDIPartner_L) then
                ININVRPTHeader_PT."EDI Partner Code" := EDIPartner_L;
        if ININVRPTHeader_PT."EDI Partner Code" = '' then begin
            ININVRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CouldNotFindErr, ININVRPTHeader_PT.FieldCaption("EDI Partner Code"));
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        //EDI Partner prüfen
        if not EDIPartner_LT.Get(ININVRPTHeader_PT."EDI Partner Code") then begin
            ININVRPTHeader_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), ININVRPTHeader_PT."EDI Partner Code");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;
        ININVRPTHeader_PT."Post INVRPT Correction as Sale" := EDIPartner_LT."Post INVRPT Correction as Sale";
        ININVRPTHeader_PT."Post INVRPT Returned Qty Imm." := EDIPartner_LT."Post INVRPT Returned Qty Imm.";
        ININVRPTHeader_PT."Post INVRPT Inventory Imm." := EDIPartner_LT."Post INVRPT Inventory Imm.";
        ININVRPTHeader_PT."Allow Lines without Phys. Inv" := EDIPartner_LT."Allow Lines without Phys. Inv";
        ININVRPTHeader_PT."Return Order Mandatory" := EDIPartner_LT."Return Order Mandatory";
        ININVRPTHeader_PT."Return Order for Invt. Withdr." := EDIPartner_LT."Return Order for Invt. Withdr.";
        ININVRPTHeader_PT."Multiple INVRPTs allowed" := EDIPartner_LT."Multiple INVRPTs allowed";
        ININVRPTHeader_PT."Invoice No. is SLSRPT No." := EDIPartner_LT."Invoice No. is SLSRPT No.";

        //Verarbeitungsarten abstimmen
        if not EDIPartnerINVRPTDocType_LT.Get(ININVRPTHeader_PT."EDI Partner Code", ININVRPTHeader_PT."Report Document Type") then begin
            ININVRPTHeader_PT."Has Error" := true;
            ErrorText_L := ININVRPTHeader_PT.FieldCaption("Report Document Type");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        ININVRPTHeader_PT."Process Inventory" := EDIPartnerINVRPTDocType_LT."Process Inventory";
        ININVRPTHeader_PT."Process Transfer" := EDIPartnerINVRPTDocType_LT."Process Transfer";
        ININVRPTHeader_PT."Process Transit Transfer" := EDIPartnerINVRPTDocType_LT."Process Transit Transfer";
        ININVRPTHeader_PT."Process Inventory Correction" := EDIPartnerINVRPTDocType_LT."Process Inventory Correction";
        ININVRPTHeader_PT."Process Returned Quantity" := EDIPartnerINVRPTDocType_LT."Process Returned Quantity";
        ININVRPTHeader_PT."Process Inventory Withdraw" := EDIPartnerINVRPTDocType_LT."Process Inventory Withdraw";

        if ININVRPTHeader_PT."EDI Partner Code" <> '' then
            if EDIPartnerMgt.CheckEdiPartnerBlocked(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."EDI Partner Code") then begin
                ININVRPTHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."No Process EDI Partner", '', ININVRPTHeader_PT.FieldCaption("EDI Partner Code"));
            end;

        //2. Verkauf an
        ININVRPTHeader_PT."Sell-to Customer No." := '';
        //Prüfung auf Lagerort nur, wenn Bewegung gebucht werden soll (alles außer Umlagerung)
        if ININVRPTHeader_PT."Process Inventory" or
          ININVRPTHeader_PT."Process Transit Transfer" or
          ININVRPTHeader_PT."Process Inventory Correction" or
          ININVRPTHeader_PT."Process Returned Quantity" or
          ININVRPTHeader_PT."Process Inventory Withdraw"
        then begin
            if not GetCustomerLocationFromGLN2(ININVRPTHeader_PT."GLN Location", CustomerNo_L, LocationCode_L, EDIPartner_L, ErrorText_L) then begin
                ININVRPTHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, ININVRPTHeader_PT.FieldCaption("GLN Location"));
            end;
            ININVRPTHeader_PT."Sell-to Customer No." := CustomerNo_L;
            ININVRPTHeader_PT."Location Code (internal)" := LocationCode_L;
        end;

        //3. Umlagerung
        if ININVRPTHeader_PT."Process Transfer" then begin
            if not GetCustomerLocationFromGLN2(ININVRPTHeader_PT."GLN Sender Location", CustomerNo_L, LocationCode_L, EDIPartner_L, ErrorText_L) then begin
                ININVRPTHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, ININVRPTHeader_PT.FieldCaption("GLN Sender Location"));
            end;
            ININVRPTHeader_PT."Transfer-From Loc. Code (int.)" := LocationCode_L;
            if not GetCustomerLocationFromGLN2(ININVRPTHeader_PT."GLN Receiver Location", CustomerNo_L, LocationCode_L, EDIPartner_L, ErrorText_L) then begin
                ININVRPTHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0,
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, ININVRPTHeader_PT.FieldCaption("GLN Receiver Location"));
            end;
            ININVRPTHeader_PT."Transfer-To Loc. Code (int.)" := LocationCode_L;
        end;

        //4. Transit Umlagerung
        if ININVRPTHeader_PT."Process Transit Transfer" then begin
            ININVRPTHeader_PT."Transit Location Code Branch" := EDIPartner_LT."Transit Location Code Branch";
            ININVRPTHeader_PT."Transit Location Code Central" := EDIPartner_LT."Transit Location Code Central";
        end;

        this.OnAfterCheckININVRPTGLN(ININVRPTHeader_PT);

        exit(not ININVRPTHeader_PT."Has Error");
    end;

    internal procedure GetEDIPartnerFromGLN(GLN_P: Text[13]; var EDIPartner_P: Code[10]): Boolean
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        InternalParticipantNo_L: Code[20];
        ErrorText_L: Text;
    begin
        Clear(EDIMgt_LC);
        this.OnBeforeGetEDIPartnerFromGLN(GLN_P);
        EDIMgt_LC.GetInternalParticipantNo4(GLN_P, Enum::"BET FN EDI Source Part. Type"::Customer, InternalParticipantNo_L, ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIPartner_P := '';
            exit(false);
        end else
            EDIPartner_P := EDIPartnerMgt_LC.GetEdiPartnerCode(InternalParticipantNo_L, 0);

        exit(true);
    end;

    procedure GetCustomerLocationFromGLN2(GLN: Text[13]; var CustomerNo: Code[20]; var LocationCode: Code[10]; EDIPartner: Code[10]; var ErrorText: Text): Boolean
    var
        Customer: Record Customer;
        EDIMgt: Codeunit "BET FN EDI Mgt";
        InternalParticipantNo: Code[20];
        CouldNotFindErr: Label 'Could not find %1 or %2 in %3 %4', Comment = 'DEU=%1 oder %2 für %3 %4 konnte nicht ermittelt werden;ENU=Could not find %1 or %2 in %3 %4';
    begin

        LocationCode := '';
        CustomerNo := '';

        this.OnBeforeGetCustomerLocationFromGLN(GLN);

        EDIMgt.GetInternalParticipantNo4(GLN, Enum::"BET FN EDI Source Part. Type"::Customer, InternalParticipantNo, ErrorText);
        if ErrorText <> '' then begin
            LocationCode := '';
            exit(false);
        end else
            if not Customer.Get(InternalParticipantNo) then
                exit(false);

        if (Customer."BET FN Transfer Cust Loc Code" <> '') or (Customer."BET FN Shadow Location Code" <> '') then begin
            LocationCode := Customer."BET FN Transfer Cust Loc Code";
            if LocationCode = '' then
                LocationCode := Customer."BET FN Shadow Location Code";
            CustomerNo := Customer."No.";
            exit(true);
        end else begin
            ErrorText := StrSubstNo(CouldNotFindErr, Customer.FieldCaption("BET FN Transfer Cust Loc Code"), Customer.FieldCaption("BET FN Shadow Location Code"), Customer.TableCaption(), Customer."No.");
            exit(false);
        end;

        exit(false);
    end;

    procedure CheckExistingPhysInventoryOrder2(ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; var ErrorText_P: Text): Boolean
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        IsDifferentToINVRPTErr: Label '%1 from existing Phys. Inventory Order is different to INVRPT.', Comment = '%1';
    begin
        PhysInventoryOrderHeader_LT.Reset();
        PhysInventoryOrderHeader_LT.SetRange("Location Code", ININVRPTHeader_PT."Location Code (internal)");
        if PhysInventoryOrderHeader_LT.FindFirst() then
            if ININVRPTHeader_PT."New Posting Date" <> 0D then begin
                if PhysInventoryOrderHeader_LT."Order Date" <> ININVRPTHeader_PT."New Posting Date" then begin
                    ErrorText_P := StrSubstNo(IsDifferentToINVRPTErr, PhysInventoryOrderHeader_LT.FieldCaption("Order Date"));
                    exit(false);
                end;
                if PhysInventoryOrderHeader_LT."Posting Date" <> ININVRPTHeader_PT."New Posting Date" then begin
                    ErrorText_P := StrSubstNo(IsDifferentToINVRPTErr, PhysInventoryOrderHeader_LT.FieldCaption("Posting Date"));
                    exit(false);
                end;
            end else begin
                if PhysInventoryOrderHeader_LT."Order Date" <> ININVRPTHeader_PT."Inventory Report Date (int.)" then begin
                    ErrorText_P := StrSubstNo(IsDifferentToINVRPTErr, PhysInventoryOrderHeader_LT.FieldCaption("Order Date"));
                    exit(false);
                end;
                if PhysInventoryOrderHeader_LT."Posting Date" <> ININVRPTHeader_PT."Inventory Report Date (int.)" then begin
                    ErrorText_P := StrSubstNo(IsDifferentToINVRPTErr, PhysInventoryOrderHeader_LT.FieldCaption("Posting Date"));
                    exit(false);
                end;
            end;
        exit(true);
    end;


    procedure BatchProcessInInvrpt(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; FileImport_P: Boolean)
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        ProcessININVRPTTxt: Label 'Process IN INVRPT Documents: ';
    begin
        // Funktion zur Stapelverarbeitung IN INVRPT
        if ININVRPTHeader_PT.FindSet(true) then begin
            if not HideDialog_G then
                DialogMgt_LC.OpenDialog(ININVRPTHeader_PT.Count(), ProcessININVRPTTxt);
            HideDialog_L := HideDialog_G;
            repeat
                if not HideDialog_G then
                    DialogMgt_LC.UpdateDialog(5);
                SetHideDialog(true);
                StartProcessInInvrpt(ININVRPTHeader_PT, FileImport_P);
                SetHideDialog(HideDialog_L);
            until ININVRPTHeader_PT.Next() = 0;
            if not HideDialog_G then
                DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure StartProcessInInvrpt(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; FileImport_P: Boolean)
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Verarbeitung enthält ein COMMIT !!!!
        if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."No.", 0, FileImport_P, HideDialog_G) then begin
            ININVRPTHeader_LT.Get(ININVRPTHeader_PT."No.");
            ININVRPTHeader_LT."Has Error" := true;
            EDIErrorCodesSetup_LT.Get();
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN INVRPT Header", ININVRPTHeader_LT."No.", 0,
                                              EDIErrorCodesSetup_LT."Default Error Code", GetLastErrorText(), '');
            ININVRPTHeader_LT.Modify();
        end;
    end;

    procedure ProcessInInvrpt(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; FileImport_P: Boolean): Boolean
    var
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        NoProcessOnFileImportMsg: Label 'No Process on File Import.';
        IsHandled: Boolean;
        DeleteINVRPTHeader: Boolean;
    begin
        ININVRPTHeader_PT.TestField("Document created", false);

        //Überprüfung des Belegs, falls Fehler keine Verabeitung...
        if not CheckININVRPT(ININVRPTHeader_PT) then
            exit(false);

        this.OnAfterCheckININVRPT(ININVRPTHeader_PT, FileImport_P, IsHandled, DeleteINVRPTHeader);
        if IsHandled then
            exit(DeleteINVRPTHeader);

        //Prüfen, ob bei File-Import INVRPT automatisch verarbeitet werden darf
        if FileImport_P and
           not EDIPartnerMgt_LC.CheckEdiPartnerAdhocImport(Database::"BET FN IN INVRPT Header", ININVRPTHeader_PT."EDI Partner Code")
        then begin
            if GuiAllowed() and
               not HideDialog_G
            then
                Message(NoProcessOnFileImportMsg);

            exit(false);
        end;

        if ININVRPTHeader_PT."Process Transfer" then
            ProcessTransfer(ININVRPTHeader_PT, false, true);

        if ININVRPTHeader_PT."Process Transit Transfer" then
            ProcessTransitTransfer(ININVRPTHeader_PT, false, true);

        if ININVRPTHeader_PT."Process Inventory Withdraw" then
            ProcessInventoryWithdraw(ININVRPTHeader_PT, false, true);

        if ININVRPTHeader_PT."Process Inventory Correction" then
            ProcessInventoryCorrection(ININVRPTHeader_PT, false, true);

        if ININVRPTHeader_PT."Process Returned Quantity" then
            ProcessReturnToVendor(ININVRPTHeader_PT, false, true);

        if ININVRPTHeader_PT."Process Inventory" then
            ProcessPhysInventory(ININVRPTHeader_PT, false, true);

        ININVRPTHeader_PT."Document created" := true;
        ININVRPTHeader_PT."Document Creation Date" := Today();
        ININVRPTHeader_PT."Document Creation Time" := Time();
        ININVRPTHeader_PT.Modify();

        exit(true);
    end;

    procedure ProcessTransfer(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; UpdateHeader_P: Boolean; ShowDialog_P: Boolean)
    var
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        ItemJournalLine_LT: Record "Item Journal Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        PostingDate_L: Date;
        IsHandled: Boolean;
        ProcessTransferTxt: Label 'Process Transfer';
    begin
        OnBeforeProcessTransfer(ININVRPTHeader_PT, UpdateHeader_P, ShowDialog_P, IsHandled);
        if IsHandled then
            exit;

        ININVRPTHeader_PT.TestField("Process Transfer");

        ININVRPTLine_LT.Reset();
        ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_PT."No.");
        if ININVRPTLine_LT.FindSet(true) then begin
            if ShowDialog_P then
                DialogMgt_LC.OpenDialog(ININVRPTLine_LT.Count(), ProcessTransferTxt);
            repeat
                if ShowDialog_P then
                    DialogMgt_LC.UpdateDialog(0);
                if not ININVRPTLine_LT."Ignore Line" and
                    (ININVRPTLine_LT."Transfer Qty. (internal)" <> 0)
                then begin
                    if ININVRPTHeader_PT."New Posting Date" <> 0D then
                        PostingDate_L := ININVRPTHeader_PT."New Posting Date"
                    else
                        PostingDate_L := ININVRPTHeader_PT."Transfer Date (internal)";

                    Clear(ItemJnlPostLine_LC);

                    if CheckInventory(ININVRPTLine_LT."Item No. (internal)", ININVRPTLine_LT."Variant Code (internal)", ININVRPTHeader_PT."Transfer-From Loc. Code (int.)", ININVRPTLine_LT."Transfer Qty. (internal)") then begin
                        //Umlagerung mit Bestand
                        CreateItemJournalLine(ININVRPTHeader_PT,
                                              ININVRPTLine_LT,
                                              '',
                                              '',
                                              0,
                                              Enum::"BET FN EDI Inv. Entry Type"::Transfer,
                                              PostingDate_L,
                                              ININVRPTLine_LT."Transfer Qty. (internal)",
                                              ININVRPTHeader_PT."Transfer-From Loc. Code (int.)",
                                              ININVRPTHeader_PT."Transfer-To Loc. Code (int.)",
                                              ItemJournalLine_LT);

                        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
                    end else begin
                        //Umlagerung ohne Bestand
                        CreateItemJournalLine(ININVRPTHeader_PT,
                                              ININVRPTLine_LT,
                                              '',
                                              '',
                                              0,
                                              Enum::"BET FN EDI Inv. Entry Type"::NegativeAdj,
                                              PostingDate_L,
                                              ININVRPTLine_LT."Transfer Qty. (internal)",
                                              ININVRPTHeader_PT."Transfer-From Loc. Code (int.)",
                                              '',
                                              ItemJournalLine_LT);
                        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);

                        CreateItemJournalLine(ININVRPTHeader_PT,
                                              ININVRPTLine_LT,
                                              '',
                                              '',
                                              0,
                                              Enum::"BET FN EDI Inv. Entry Type"::PositiveAdj, //Entry Type Positive Adjmt.
                                              PostingDate_L,
                                              ININVRPTLine_LT."Transfer Qty. (internal)",
                                              ININVRPTHeader_PT."Transfer-To Loc. Code (int.)",
                                              '',
                                              ItemJournalLine_LT);
                        ItemJnlPostLine_LC.Run(ItemJournalLine_LT);

                    end;
                end;
            until ININVRPTLine_LT.Next() = 0;
            if ShowDialog_P then
                DialogMgt_LC.CloseDialog();
        end;
        if UpdateHeader_P then begin
            ININVRPTHeader_PT."Document created" := true;
            ININVRPTHeader_PT."Document Creation Date" := WorkDate();
            ININVRPTHeader_PT."Document Creation Time" := Time();
            ININVRPTHeader_PT.Modify();
        end;
    end;

    procedure CreateItemJournalLine(ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; ININVRPTLine_PT: Record "BET FN IN INVRPT Line"; JournalTemplateName_P: Code[10]; JournalBatchName_P: Code[10]; LineNo_P: Integer; EntryType_P: Enum "BET FN EDI Inv. Entry Type"; PostingDate_P: Date; Quantity_P: Decimal; LocationCode_P: Code[10]; ToLocationCode_P: Code[10]; var ItemJournalLine_PT: Record "Item Journal Line")
    begin
        ItemJournalLine_PT.Init();
        ItemJournalLine_PT."Journal Template Name" := JournalTemplateName_P;
        ItemJournalLine_PT."Journal Batch Name" := JournalBatchName_P;
        ItemJournalLine_PT."Line No." := LineNo_P;
        case EntryType_P of
            EntryType_P::Transfer:
                ItemJournalLine_PT."Entry Type" := ItemJournalLine_PT."Entry Type"::Transfer;
            EntryType_P::PositiveAdj:
                ItemJournalLine_PT."Entry Type" := ItemJournalLine_PT."Entry Type"::"Positive Adjmt.";
            EntryType_P::NegativeAdj:
                ItemJournalLine_PT."Entry Type" := ItemJournalLine_PT."Entry Type"::"Negative Adjmt.";
        end;

        ItemJournalLine_PT."Posting Date" := PostingDate_P;
        ItemJournalLine_PT."Document Date" := PostingDate_P;

        ItemJournalLine_PT.Validate("Item No.", ININVRPTLine_PT."Item No. (internal)");
        ItemJournalLine_PT.Validate("Variant Code", ININVRPTLine_PT."Variant Code (internal)");

        ItemJournalLine_PT."BET FN GTIN Code" := ININVRPTLine_PT.EAN;

        if EntryType_P = EntryType_P::Transfer then begin
            ItemJournalLine_PT.Validate("Location Code", LocationCode_P);
            ItemJournalLine_PT.Validate("New Location Code", ToLocationCode_P);
        end else
            ItemJournalLine_PT.Validate("Location Code", LocationCode_P);

        // Shadow Stock inside
        CreateItemJournalLineHandlePostingGroups(ININVRPTHeader_PT, EntryType_P, LocationCode_P, ItemJournalLine_PT);

        ItemJournalLine_PT."Document No." := ININVRPTHeader_PT."No.";
        ItemJournalLine_PT."Document Line No." := ININVRPTLine_PT."Line No.";
        ItemJournalLine_PT.Validate(Quantity, Quantity_P);

        OnAfterCreateItemJournalLine(ININVRPTHeader_PT, ININVRPTLine_PT, JournalTemplateName_P, JournalBatchName_P, LineNo_P, EntryType_P, PostingDate_P, Quantity_P, LocationCode_P, ToLocationCode_P, ItemJournalLine_PT);
    end;

    procedure ProcessTransitTransfer(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; UpdateHeader_P: Boolean; ShowDialog_P: Boolean)
    var
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        TransferFromLocation_L: Code[10];
        TransferToLocation_L: Code[10];
        TransferQty_L: Decimal;
        IsHandled: Boolean;
        ProcessTransferTxt: Label 'Process Transfer';
    begin
        IsHandled := false;
        OnBeforeProcessTransitTransfer(ININVRPTHeader_PT, UpdateHeader_P, ShowDialog_P, IsHandled);
        if IsHandled then
            exit;

        ININVRPTHeader_PT.TestField("Process Transit Transfer");

        ININVRPTLine_LT.Reset();
        ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_PT."No.");
        if ININVRPTLine_LT.FindSet(true) then begin
            if ShowDialog_P then
                DialogMgt_LC.OpenDialog(ININVRPTLine_LT.Count(), ProcessTransferTxt);
            repeat
                if ShowDialog_P then
                    DialogMgt_LC.UpdateDialog(0);
                if not ININVRPTLine_LT."Ignore Line" then begin
                    if ININVRPTLine_LT."Exchange Quantity Branch (int)" <> 0 then begin
                        TransferQty_L := Abs(ININVRPTLine_LT."Exchange Quantity Branch (int)");
                        if ININVRPTLine_LT."Exchange Quantity Branch (int)" > 0 then begin
                            //Umlagerung aus Transitlager in Filiale
                            TransferFromLocation_L := ININVRPTHeader_PT."Transit Location Code Branch";
                            TransferToLocation_L := ININVRPTHeader_PT."Location Code (internal)";
                        end else begin
                            //Umlagerung aus Filiale in transitlager
                            TransferFromLocation_L := ININVRPTHeader_PT."Location Code (internal)";
                            TransferToLocation_L := ININVRPTHeader_PT."Transit Location Code Branch";
                        end;
                        PostTransitTransfer(ININVRPTHeader_PT, ININVRPTLine_LT, TransferQty_L, TransferFromLocation_L, TransferToLocation_L);
                    end;
                    if ININVRPTLine_LT."Internal Receipts (int.)" <> 0 then begin
                        TransferQty_L := Abs(ININVRPTLine_LT."Internal Receipts (int.)");
                        if ININVRPTLine_LT."Internal Receipts (int.)" > 0 then begin
                            //Umlagerung aus Transitlager in Filiale
                            TransferFromLocation_L := ININVRPTHeader_PT."Transit Location Code Central";
                            TransferToLocation_L := ININVRPTHeader_PT."Location Code (internal)";
                        end else begin
                            //Umlagerung aus Filiale in transitlager
                            TransferFromLocation_L := ININVRPTHeader_PT."Location Code (internal)";
                            TransferToLocation_L := ININVRPTHeader_PT."Transit Location Code Central";
                        end;
                        PostTransitTransfer(ININVRPTHeader_PT, ININVRPTLine_LT, TransferQty_L, TransferFromLocation_L, TransferToLocation_L);
                    end;
                end;
            until ININVRPTLine_LT.Next() = 0;
            if ShowDialog_P then
                DialogMgt_LC.CloseDialog();
        end;
        if UpdateHeader_P then begin
            ININVRPTHeader_PT."Document created" := true;
            ININVRPTHeader_PT."Document Creation Date" := WorkDate();
            ININVRPTHeader_PT."Document Creation Time" := Time();
            ININVRPTHeader_PT.Modify();
        end;
    end;

    procedure PostTransitTransfer(ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; ININVRPTLine_PT: Record "BET FN IN INVRPT Line"; TransferQty_P: Decimal; TransferFromLocation_P: Code[10]; TransferToLocation_P: Code[10])
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        PostingDate_L: Date;
    begin

        if ININVRPTHeader_PT."New Posting Date" <> 0D then
            PostingDate_L := ININVRPTHeader_PT."New Posting Date"
        else
            PostingDate_L := ININVRPTHeader_PT."Inventory Report Date (int.)";

        if CheckInventory(ININVRPTLine_PT."Item No. (internal)", ININVRPTLine_PT."Variant Code (internal)", TransferFromLocation_P, TransferQty_P) then begin
            //Umlagerung mit Bestand
            CreateItemJournalLine(ININVRPTHeader_PT,
                                  ININVRPTLine_PT,
                                  '',
                                   '',
                                  0,
                                  Enum::"BET FN EDI Inv. Entry Type"::Transfer,
                                  PostingDate_L,
                                  TransferQty_P,
                                  TransferFromLocation_P,
                                  TransferToLocation_P,
                                  ItemJournalLine_LT);

            ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
        end else begin
            //Umlagerung ohne Bestand
            CreateItemJournalLine(ININVRPTHeader_PT,
                                  ININVRPTLine_PT,
                                  '',
                                   '',
                                  0,
                                  Enum::"BET FN EDI Inv. Entry Type"::NegativeAdj,
                                  PostingDate_L,
                                  TransferQty_P,
                                  TransferFromLocation_P,
                                  '',
                                  ItemJournalLine_LT);
            ItemJnlPostLine_LC.Run(ItemJournalLine_LT);

            CreateItemJournalLine(ININVRPTHeader_PT,
                                  ININVRPTLine_PT,
                                  '',
                                   '',
                                  0,
                                  Enum::"BET FN EDI Inv. Entry Type"::PositiveAdj,
                                  PostingDate_L,
                                  TransferQty_P,
                                  TransferToLocation_P,
                                  '',
                                  ItemJournalLine_LT);
            ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
        end;
    end;

    procedure ProcessInventoryWithdraw(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; UpdateHeader_P: Boolean; ShowDialog_P: Boolean)
    var
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        ReturnSalesHeader_LT: Record "Sales Header";
        SalesHeader_LT: Record "Sales Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        HeaderCreated_L: Boolean;
        ReturnHeaderCreated_L: Boolean;
        IsHandled: Boolean;
        NextLineNo_L: Integer;
        NextReturnLineNo_L: Integer;
        ProcessInventoryWithdrawTxt: Label 'Process Inventory Withdraw';
    begin
        IsHandled := false;
        OnBeforeProcessInventoryWithdraw(ININVRPTHeader_PT, UpdateHeader_P, ShowDialog_P, IsHandled);
        if IsHandled then
            exit;

        ININVRPTHeader_PT.TestField("Process Inventory Withdraw");

        ININVRPTLine_LT.Reset();
        ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_PT."No.");
        if ININVRPTLine_LT.FindSet(true) then begin
            if ShowDialog_P then
                DialogMgt_LC.OpenDialog(ININVRPTLine_LT.Count(), ProcessInventoryWithdrawTxt);
            repeat
                if ShowDialog_P then
                    DialogMgt_LC.UpdateDialog(0);
                if not ININVRPTLine_LT."Ignore Line" and
                    ((ININVRPTLine_LT."Inventory Withdraw Qty. (int.)" <> 0) or (ININVRPTLine_LT."Return Qty. Customer (int.)" <> 0))
                then begin
                    if (ININVRPTLine_LT."Return Qty. Customer (int.)" <> 0) then
                        if ININVRPTHeader_PT."Return Order Mandatory" then begin
                            if not ReturnHeaderCreated_L then begin
                                CreateSalesOrderHeader(ININVRPTHeader_PT, ReturnSalesHeader_LT, false, true);
                                ReturnHeaderCreated_L := true;
                                NextReturnLineNo_L := 10000;
                            end;
                        end else
                            if not HeaderCreated_L then begin
                                CreateSalesOrderHeader(ININVRPTHeader_PT, SalesHeader_LT, false, false);
                                HeaderCreated_L := true;
                                NextLineNo_L := 10000;
                            end;

                    if (ININVRPTLine_LT."Inventory Withdraw Qty. (int.)" <> 0) then
                        if (ININVRPTLine_LT."Inventory Withdraw Qty. (int.)" < 0) and ININVRPTHeader_PT."Return Order for Invt. Withdr." then begin
                            if not ReturnHeaderCreated_L then begin
                                CreateSalesOrderHeader(ININVRPTHeader_PT, ReturnSalesHeader_LT, false, true);
                                ReturnHeaderCreated_L := true;
                                NextReturnLineNo_L := 10000;
                            end;
                        end else
                            if not HeaderCreated_L then begin
                                CreateSalesOrderHeader(ININVRPTHeader_PT, SalesHeader_LT, false, false);
                                HeaderCreated_L := true;
                                NextLineNo_L := 10000;
                            end;

                    if ININVRPTLine_LT."Inventory Withdraw Qty. (int.)" <> 0 then
                        if (ININVRPTLine_LT."Inventory Withdraw Qty. (int.)" < 0) and ININVRPTHeader_PT."Return Order for Invt. Withdr." then
                            CreateSalesLine(ININVRPTLine_LT, ReturnSalesHeader_LT, -ININVRPTLine_LT."Inventory Withdraw Qty. (int.)", NextReturnLineNo_L)
                        else
                            CreateSalesLine(ININVRPTLine_LT, SalesHeader_LT, ININVRPTLine_LT."Inventory Withdraw Qty. (int.)", NextLineNo_L);

                    if ININVRPTLine_LT."Return Qty. Customer (int.)" <> 0 then
                        if ININVRPTHeader_PT."Return Order Mandatory" then
                            CreateSalesLine(ININVRPTLine_LT, ReturnSalesHeader_LT, -ININVRPTLine_LT."Return Qty. Customer (int.)", NextReturnLineNo_L)
                        else
                            CreateSalesLine(ININVRPTLine_LT, SalesHeader_LT, -ININVRPTLine_LT."Return Qty. Customer (int.)", NextLineNo_L);
                end;
            until ININVRPTLine_LT.Next() = 0;
            if ShowDialog_P then
                DialogMgt_LC.CloseDialog();
            if HeaderCreated_L then begin
                SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
                SalesHeader_LT.Invoice := false;
                SalesHeader_LT.Ship := true;
                Clear(BETFNSalesPostingFunctions);
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_LT);
            end;
            if ReturnHeaderCreated_L then begin
                ReturnSalesHeader_LT.Get(ReturnSalesHeader_LT."Document Type", ReturnSalesHeader_LT."No.");
                ReturnSalesHeader_LT.Invoice := false;
                ReturnSalesHeader_LT.Receive := true;
                Clear(BETFNSalesPostingFunctions);
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_LT);
            end;
        end;
        if UpdateHeader_P then begin
            ININVRPTHeader_PT."Document created" := true;
            ININVRPTHeader_PT."Document Creation Date" := WorkDate();
            ININVRPTHeader_PT."Document Creation Time" := Time();
            ININVRPTHeader_PT.Modify();
        end;
    end;

    procedure CreateSalesOrderHeader(ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; var SalesHeader_PT: Record "Sales Header"; ReturnToVendor_P: Boolean; CreateReturnOrder_P: Boolean)
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        EDISetup_LT.Get();
        if EDISetup_LT."Order Type Consignation" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("Order Type Consignation"));
        if EDISetup_LT."Return Reason Consignation" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("Return Reason Consignation"));
        if ReturnToVendor_P then begin
            FashionSetup_LT.Get();
            if FashionSetup_LT."Central Warehouse Whole Sale" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Central Warehouse Whole Sale"));
        end;

        ININVRPTHeader_PT.TestField("Location Code (internal)");

        SalesHeader_PT.Init();
        if ReturnToVendor_P or CreateReturnOrder_P then
            SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::"Return Order"
        else
            SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::Order;

        SalesHeader_PT."No." := '';
        SalesHeader_PT.Insert(true);
        SalesHeader_PT.SetHideValidationDialog(true);

        SalesHeader_PT.Validate("BET FN Order Type Variable", EDISetup_LT."Order Type Consignation");
        SalesHeader_PT.Validate("Sell-to Customer No.", ININVRPTHeader_PT."Sell-to Customer No.");

        if (SalesHeader_PT."Bill-to Customer No." <> ININVRPTHeader_PT."Bill-to Customer No.") and
           (ININVRPTHeader_PT."Bill-to Customer No." <> '')
        then
            SalesHeader_PT.Validate("Bill-to Customer No.", ININVRPTHeader_PT."Bill-to Customer No.");

        if SalesHeader_PT."Ship-to Code" <> '' then
            SalesHeader_PT.Validate("Ship-to Code", '');

        if ININVRPTHeader_PT."New Posting Date" <> 0D then begin
            SalesHeader_PT.Validate("Document Date", ININVRPTHeader_PT."New Posting Date");
            SalesHeader_PT.Validate("Posting Date", ININVRPTHeader_PT."New Posting Date");
        end else begin
            SalesHeader_PT.Validate("Document Date", ININVRPTHeader_PT."Inventory Report Date (int.)");
            SalesHeader_PT.Validate("Posting Date", ININVRPTHeader_PT."Inventory Report Date (int.)");
        end;

        SalesHeader_PT.Validate("Currency Code", ININVRPTHeader_PT."Currency Code (internal)");

        if ReturnToVendor_P then begin
            SalesHeader_PT.Validate("BET FN Transfer Customer", true);
            SalesHeader_PT.Validate("BET FN Transfer Cust Loc Code", ININVRPTHeader_PT."Location Code (internal)");
            SalesHeader_PT.Validate("Location Code", FashionSetup_LT."Central Warehouse Whole Sale");
        end else begin
            SalesHeader_PT.Validate("BET FN Transfer Customer", false);
            SalesHeader_PT.Validate("BET FN Transfer Cust Loc Code", '');
            SalesHeader_PT.Validate("Location Code", ININVRPTHeader_PT."Location Code (internal)");
        end;

        SalesHeader_PT."BET FN Source Type" := Database::"BET FN IN INVRPT Header";
        SalesHeader_PT."BET FN Source No" := ININVRPTHeader_PT."No.";

        SalesHeader_PT."External Document No." := ININVRPTHeader_PT."Inventory Report No.";

        SalesHeader_PT.Modify();
    end;

    procedure CreateSalesLine(var ININVRPTLine_PT: Record "BET FN IN INVRPT Line"; SalesHeader_PT: Record "Sales Header"; Quantity_P: Decimal; var NextLineNo_P: Integer)
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        SalesLine_LT: Record "Sales Line";
    begin
        EDISetup_LT.Get();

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
        SalesLine_LT."Line No." := NextLineNo_P;
        NextLineNo_P := NextLineNo_P + 10000;

        SalesLine_LT.SetHideValidationDialog(true);

        SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.Validate("BET FN GTIN Code", ININVRPTLine_PT.EAN);
        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo")
          or (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order")
        then begin
            SalesLine_LT.Validate(Quantity, -Quantity_P);
            SalesLine_LT."Return Reason Code" := EDISetup_LT."Return Reason Consignation";
        end else
            SalesLine_LT.Validate(Quantity, Quantity_P);

        if (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo") or
           (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Return Order")
        then
            SalesLine_LT.InitQtyToReceive()
        else
            SalesLine_LT.InitQtyToShip();

        SalesLine_LT.Insert(true);
    end;

    procedure ProcessInventoryCorrection(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; UpdateHeader_P: Boolean; ShowDialog_P: Boolean)
    var
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        ItemJournalLine_LT: Record "Item Journal Line";
        ReturnSalesHeader_LT: Record "Sales Header";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        HeaderCreated_L: Boolean;
        ReturnHeaderCreated_L: Boolean;
        IsHandled: Boolean;
        PostingDate_L: Date;
        NextLineNo_L: Integer;
        NextReturnLineNo_L: Integer;
        ProcessInventoryCorrectionTxt: Label 'Process Inventory Correction';
    begin
        IsHandled := false;
        OnBeforeProcessInventoryCorrection(ININVRPTHeader_PT, UpdateHeader_P, ShowDialog_P, IsHandled);
        if IsHandled then
            exit;

        ININVRPTHeader_PT.TestField("Process Inventory Correction");

        ININVRPTLine_LT.Reset();
        ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_PT."No.");
        if ININVRPTLine_LT.FindSet(true) then begin
            if ShowDialog_P then
                DialogMgt_LC.OpenDialog(ININVRPTLine_LT.Count(), ProcessInventoryCorrectionTxt);
            repeat
                if ShowDialog_P then
                    DialogMgt_LC.UpdateDialog(0);
                if not ININVRPTLine_LT."Ignore Line" and
                    (ININVRPTLine_LT."Inv. Correction Qty. (int.)" <> 0)
                then
                    if ININVRPTHeader_PT."Post INVRPT Correction as Sale" then begin
                        if ININVRPTHeader_PT."Return Order Mandatory" and (ININVRPTLine_LT."Inv. Correction Qty. (int.)" > 0) then begin
                            if not ReturnHeaderCreated_L then begin
                                CreateSalesOrderHeader(ININVRPTHeader_PT, ReturnSalesHeader_LT, false, true);
                                ReturnHeaderCreated_L := true;
                                NextReturnLineNo_L := 10000;
                            end;
                            CreateSalesLine(ININVRPTLine_LT, ReturnSalesHeader_LT, -ININVRPTLine_LT."Inv. Correction Qty. (int.)", NextReturnLineNo_L);
                        end else begin
                            if not HeaderCreated_L then begin
                                CreateSalesOrderHeader(ININVRPTHeader_PT, SalesHeader_LT, false, false);
                                HeaderCreated_L := true;
                                NextLineNo_L := 10000;
                            end;
                            CreateSalesLine(ININVRPTLine_LT, SalesHeader_LT, -ININVRPTLine_LT."Inv. Correction Qty. (int.)", NextLineNo_L);
                        end;
                    end else begin
                        if ININVRPTHeader_PT."New Posting Date" <> 0D then
                            PostingDate_L := ININVRPTHeader_PT."New Posting Date"
                        else
                            PostingDate_L := ININVRPTHeader_PT."Inventory Report Date (int.)";

                        if ININVRPTLine_LT."Inv. Correction Qty. (int.)" < 0 then begin
                            CreateItemJournalLine(ININVRPTHeader_PT,
                                                  ININVRPTLine_LT,
                                                  '',
                                                  '',
                                                  0,
                                                  Enum::"BET FN EDI Inv. Entry Type"::NegativeAdj,
                                                  PostingDate_L,
                                                  -ININVRPTLine_LT."Inv. Correction Qty. (int.)",
                                                  ININVRPTHeader_PT."Location Code (internal)",
                                                  '',
                                                  ItemJournalLine_LT);
                            ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
                        end else begin
                            CreateItemJournalLine(ININVRPTHeader_PT,
                                                  ININVRPTLine_LT,
                                                  '',
                                                  '',
                                                  0,
                                                  Enum::"BET FN EDI Inv. Entry Type"::PositiveAdj,
                                                  PostingDate_L,
                                                  ININVRPTLine_LT."Inv. Correction Qty. (int.)",
                                                  ININVRPTHeader_PT."Location Code (internal)",
                                                  '',
                                                  ItemJournalLine_LT);
                            ItemJnlPostLine_LC.Run(ItemJournalLine_LT);
                        end;
                    end;
            until ININVRPTLine_LT.Next() = 0;
            if ShowDialog_P then
                DialogMgt_LC.CloseDialog();

            if ININVRPTHeader_PT."Post INVRPT Correction as Sale" and HeaderCreated_L then begin
                SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
                SalesHeader_LT.Invoice := false;
                SalesHeader_LT.Ship := true;
                SalesLine_LT.Reset();
                SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
                SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
                Clear(BETFNSalesPostingFunctions);
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_LT);
            end;
            if ININVRPTHeader_PT."Post INVRPT Correction as Sale" and ReturnHeaderCreated_L then begin
                ReturnSalesHeader_LT.Get(ReturnSalesHeader_LT."Document Type", ReturnSalesHeader_LT."No.");
                ReturnSalesHeader_LT.Invoice := false;
                ReturnSalesHeader_LT.Receive := true;
                SalesLine_LT.Reset();
                SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                SalesLine_LT.SetRange("Document No.", ReturnSalesHeader_LT."No.");
                SalesLine_LT.SetRange("Document Type", ReturnSalesHeader_LT."Document Type");
                Clear(BETFNSalesPostingFunctions);
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(ReturnSalesHeader_LT);
            end;

        end;

        if UpdateHeader_P then begin
            ININVRPTHeader_PT."Document created" := true;
            ININVRPTHeader_PT."Document Creation Date" := WorkDate();
            ININVRPTHeader_PT."Document Creation Time" := Time();
            ININVRPTHeader_PT.Modify();
        end;
    end;

    procedure ProcessReturnToVendor(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; UpdateHeader_P: Boolean; ShowDialog_P: Boolean)
    var
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        SalesHeader_LT: Record "Sales Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        HeaderCreated_L: Boolean;
        IsHandled: Boolean;
        NextLineNo_L: Integer;
        ProcessReturnToVendorTxt: Label 'Process Return to Vendor';
    begin
        IsHandled := false;
        OnBeforeProcessReturnToVendor(ININVRPTHeader_PT, UpdateHeader_P, ShowDialog_P, IsHandled);
        if IsHandled then
            exit;

        ININVRPTHeader_PT.TestField("Process Returned Quantity");

        ININVRPTLine_LT.Reset();
        ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_PT."No.");
        if ININVRPTLine_LT.FindSet(true) then begin
            if ShowDialog_P then
                DialogMgt_LC.OpenDialog(ININVRPTLine_LT.Count(), ProcessReturnToVendorTxt);
            repeat
                if ShowDialog_P then
                    DialogMgt_LC.UpdateDialog(0);
                if not ININVRPTLine_LT."Ignore Line" and (ININVRPTLine_LT."Return Qty. to Vendor (int.)" <> 0) then begin
                    if not HeaderCreated_L then begin
                        CreateSalesOrderHeader(ININVRPTHeader_PT, SalesHeader_LT, true, false);
                        HeaderCreated_L := true;
                        NextLineNo_L := 10000;
                    end;
                    CreateSalesLine(ININVRPTLine_LT, SalesHeader_LT, -ININVRPTLine_LT."Return Qty. to Vendor (int.)", NextLineNo_L);
                end;
            until ININVRPTLine_LT.Next() = 0;
            if ShowDialog_P then
                DialogMgt_LC.CloseDialog();
            if ININVRPTHeader_PT."Post INVRPT Returned Qty Imm."
              and HeaderCreated_L
            then begin
                SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
                SalesHeader_LT.Invoice := false;
                SalesHeader_LT.Receive := true;
                Clear(BETFNSalesPostingFunctions);
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_LT);
            end;
        end;
        if UpdateHeader_P then begin
            ININVRPTHeader_PT."Document created" := true;
            ININVRPTHeader_PT."Document Creation Date" := WorkDate();
            ININVRPTHeader_PT."Document Creation Time" := Time();
            ININVRPTHeader_PT.Modify();
        end;
    end;

    procedure ProcessPhysInventory(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; UpdateHeader_P: Boolean; ShowDialog_P: Boolean)
    var
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PhysInvtRecordingHeader_LT: Record "Phys. Invt. Record Header";
        PhysInvtRecordingLine_LT: Record "Phys. Invt. Record Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        PhysInvtOrderPostFunct_LC: Codeunit "BET FN Phys Invt Ord Post Func";
        PhysInvtOrderFinish_LC: Codeunit "Phys. Invt. Order-Finish";
        PhysInvtOrderPost_LC: Codeunit "Phys. Invt. Order-Post";
        PhysInvtRecFinish_LC: Codeunit "Phys. Invt. Rec.-Finish";
        NextLineNo_L: Integer;
        IsHandled: Boolean;
        ProcessPhysicalInventoryLbl: Label 'Process Physical Inventory';
    begin
        IsHandled := false;
        OnBeforeProcessPhysInventory(ININVRPTHeader_PT, UpdateHeader_P, ShowDialog_P, IsHandled);
        if IsHandled then
            exit;

        ININVRPTHeader_PT.TestField("Process Inventory");

        if ININVRPTHeader_PT."Multiple INVRPTs allowed" then begin
            if not GetPhysInventoryOrder(ININVRPTHeader_PT, PhysInventoryOrderHeader_LT) then
                CreatePhysInventoryOrder(ININVRPTHeader_PT, PhysInventoryOrderHeader_LT);
        end else
            CreatePhysInventoryOrder(ININVRPTHeader_PT, PhysInventoryOrderHeader_LT);


        CreatePhysInventoryRecord(ININVRPTHeader_PT, PhysInventoryOrderHeader_LT, PhysInvtRecordingHeader_LT);
        NextLineNo_L := 10000;

        ININVRPTLine_LT.Reset();
        ININVRPTLine_LT.SetRange("Document No.", ININVRPTHeader_PT."No.");
        if ININVRPTLine_LT.FindSet(true) then begin
            if ShowDialog_P then
                DialogMgt_LC.OpenDialog(ININVRPTLine_LT.Count(), ProcessPhysicalInventoryLbl);
            repeat
                if ShowDialog_P then
                    DialogMgt_LC.UpdateDialog(0);
                if not ININVRPTLine_LT."Ignore Line" then begin
                    PhysInvtRecordingLine_LT.Reset();
                    PhysInvtRecordingLine_LT.SetCurrentKey("Order No.", "Item No.", "Variant Code");
                    PhysInvtRecordingLine_LT.SetRange("Order No.", PhysInvtRecordingHeader_LT."Order No.");
                    PhysInvtRecordingLine_LT.SetRange("Recording No.", PhysInvtRecordingHeader_LT."Recording No.");
                    PhysInvtRecordingLine_LT.SetRange("Item No.", ININVRPTLine_LT."Item No. (internal)");
                    PhysInvtRecordingLine_LT.SetRange("Variant Code", ININVRPTLine_LT."Variant Code (internal)");
                    if not PhysInvtRecordingLine_LT.FindFirst() then begin
                        PhysInvtRecordingLine_LT.Init();
                        PhysInvtRecordingLine_LT."Order No." := PhysInvtRecordingHeader_LT."Order No.";
                        PhysInvtRecordingLine_LT."Recording No." := PhysInvtRecordingHeader_LT."Recording No.";
                        PhysInvtRecordingLine_LT."Line No." := NextLineNo_L;
                        NextLineNo_L := NextLineNo_L + 10000;

                        PhysInvtRecordingLine_LT.Validate("Item No.", ININVRPTLine_LT."Item No. (internal)");
                        PhysInvtRecordingLine_LT.Validate("Variant Code", ININVRPTLine_LT."Variant Code (internal)");
                        PhysInvtRecordingLine_LT.Insert();
                    end;
                    PhysInvtRecordingLine_LT.Validate(Quantity, PhysInvtRecordingLine_LT.Quantity +
                                                               ININVRPTLine_LT."Inventory Qty. (internal)");

                    PhysInvtRecordingLine_LT.Modify(true);
                end;
            until ININVRPTLine_LT.Next() = 0;
            if ShowDialog_P then
                DialogMgt_LC.CloseDialog();

            Clear(PhysInvtRecFinish_LC);
            PhysInvtRecFinish_LC.Run(PhysInvtRecordingHeader_LT);
            Clear(PhysInvtOrderFinish_LC);
            PhysInventoryOrderHeader_LT.Find('=');
            PhysInvtOrderFinish_LC.Run(PhysInventoryOrderHeader_LT);
            if ININVRPTHeader_PT."Post INVRPT Inventory Imm." then begin
                Clear(PhysInvtOrderPost_LC);
                PhysInventoryOrderHeader_LT.Find('=');
                Clear(PhysInvtOrderPostFunct_LC);
                PhysInvtOrderPostFunct_LC.CallPhysInvtOrdPostWithSupressedCommit(PhysInventoryOrderHeader_LT);
            end;

        end;

        if UpdateHeader_P then begin
            ININVRPTHeader_PT."Document created" := true;
            ININVRPTHeader_PT."Document Creation Date" := WorkDate();
            ININVRPTHeader_PT."Document Creation Time" := Time();
            ININVRPTHeader_PT.Modify();
        end;
    end;

    procedure CreatePhysInventoryOrder(ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; var PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header")
    var
        Item_LT: Record Item;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Location_LT: Record Location;
        CalcPhysInvtOrderLinesWithQuery: Report "BET FN CalcPhysInvtOrderLines";
        CalcPhysInvtOrderLines: Report "Calc. Phys. Invt. Order Lines";
        PhysInvtManagement: Codeunit "BET FN Physical Inventory Mgt";
        PhysInvtOrderAlreadyExistingErr: Label 'Phys. Inventory Order already existing for Location %1', Comment = '%1';
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        PhysInventoryOrderHeader_PT.Reset();

        PhysInventoryOrderHeader_PT.SetRange("Location Code", ININVRPTHeader_PT."Location Code (internal)");
        if not PhysInventoryOrderHeader_PT.IsEmpty() then
            Error(PhysInvtOrderAlreadyExistingErr, ININVRPTHeader_PT."Location Code (internal)");

        PhysInventoryOrderHeader_PT.Reset();
        PhysInventoryOrderHeader_PT.Init();
        PhysInventoryOrderHeader_PT."No." := '';
        PhysInventoryOrderHeader_PT.Insert(true);

        if ININVRPTHeader_PT."New Posting Date" <> 0D then begin
            PhysInventoryOrderHeader_PT."Order Date" := ININVRPTHeader_PT."New Posting Date";
            PhysInventoryOrderHeader_PT."Posting Date" := ININVRPTHeader_PT."New Posting Date";
        end else begin
            PhysInventoryOrderHeader_PT."Order Date" := ININVRPTHeader_PT."Inventory Report Date (int.)";
            PhysInventoryOrderHeader_PT."Posting Date" := ININVRPTHeader_PT."Inventory Report Date (int.)";
        end;
        PhysInventoryOrderHeader_PT."Location Code" := ININVRPTHeader_PT."Location Code (internal)";

        PhysInventoryOrderHeader_PT."BET FN Source Type" := Database::"BET FN IN INVRPT Header";
        PhysInventoryOrderHeader_PT."BET FN Source No" := ININVRPTHeader_PT."No.";

        #region [shadow-stock]
        FashionSetup_LT.Get();
        if FashionSetup_LT."Pos.Adj.Shadow Posting Group" = '' then
            Error(ValueMustNotBeEmptyFashionSetupErr, FashionSetup_LT.FieldCaption("Pos.Adj.Shadow Posting Group"), FashionSetup_LT.TableCaption());

        Location_LT.Get(PhysInventoryOrderHeader_PT."Location Code");
        if Location_LT."BET FN Shadow Location" then
            PhysInventoryOrderHeader_PT."Gen. Bus. Posting Group" := FashionSetup_LT."Pos.Adj.Shadow Posting Group";
        #endregion [shadow-stock]

        PhysInventoryOrderHeader_PT.Modify(true);

        //Bestand berechnen
        PhysInventoryOrderHeader_PT.TestField("Location Code");
        Item_LT.Reset();
        Item_LT.SetRange("Location Filter", PhysInventoryOrderHeader_PT."Location Code");
        Item_LT.SetRange("Date Filter", 0D, PhysInventoryOrderHeader_PT."Posting Date");

        if not PhysInvtManagement.GetFnSetupUsePhysInventoryQuery() then begin
            Clear(CalcPhysInvtOrderLines);
            CalcPhysInvtOrderLines.SetTableView(Item_LT);
            CalcPhysInvtOrderLines.InitializeRequest(false, true); // statt SetCalcExpectedQty_FN(true);
            CalcPhysInvtOrderLines.SetPhysInvtOrderHeader(PhysInventoryOrderHeader_PT);
            CalcPhysInvtOrderLines.SetHideValidationDialog(true);
            CalcPhysInvtOrderLines.UseRequestPage(false);
            CalcPhysInvtOrderLines.RunModal();
        end else begin
            Clear(CalcPhysInvtOrderLinesWithQuery);
            CalcPhysInvtOrderLinesWithQuery.SetTableView(Item_LT);
            CalcPhysInvtOrderLinesWithQuery.InitializeRequest(false, true);
            CalcPhysInvtOrderLinesWithQuery.SetPhysInvtOrderHeader(PhysInventoryOrderHeader_PT);
            CalcPhysInvtOrderLinesWithQuery.SetHideValidationDialog(true);
            CalcPhysInvtOrderLinesWithQuery.UseRequestPage(false);
            CalcPhysInvtOrderLinesWithQuery.RunModal();
        end;
    end;

    procedure CreatePhysInventoryRecord(ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var PhysInvtRecordingHeader_PT: Record "Phys. Invt. Record Header")
    begin
        PhysInvtRecordingHeader_PT.Init();
        PhysInvtRecordingHeader_PT."Order No." := PhysInventoryOrderHeader_PT."No.";
        PhysInvtRecordingHeader_PT."Recording No." := 0;
        PhysInvtRecordingHeader_PT."Person Responsible" := PhysInventoryOrderHeader_PT."Person Responsible";
        PhysInvtRecordingHeader_PT."Location Code" := PhysInventoryOrderHeader_PT."Location Code";
        PhysInvtRecordingHeader_PT."Bin Code" := PhysInventoryOrderHeader_PT."Bin Code";
        PhysInvtRecordingHeader_PT."Allow Recording Without Order" := true;
        PhysInvtRecordingHeader_PT."BET FN Source Type" := Database::"BET FN IN INVRPT Header";
        PhysInvtRecordingHeader_PT."BET FN Source No" := ININVRPTHeader_PT."No.";

        PhysInvtRecordingHeader_PT.Insert(true);
    end;

    procedure GetPhysInventoryOrder(ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; var PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"): Boolean
    var
        PhysInvtOrderReopen_LC: Codeunit "Phys. Invt. Order-Reopen";
        PhysInvtOrderAlreadyExistingErr: Label 'Phys. Inventory Order already existing for Location %1.\%2 is different to INVRPT.', Comment = '%1 %2';
    begin
        PhysInventoryOrderHeader_PT.Reset();

        PhysInventoryOrderHeader_PT.SetRange("Location Code", ININVRPTHeader_PT."Location Code (internal)");
        if PhysInventoryOrderHeader_PT.FindFirst() then begin
            if ININVRPTHeader_PT."New Posting Date" <> 0D then begin
                if PhysInventoryOrderHeader_PT."Order Date" <> ININVRPTHeader_PT."New Posting Date" then
                    Error(PhysInvtOrderAlreadyExistingErr, ININVRPTHeader_PT."Location Code (internal)", PhysInventoryOrderHeader_PT.FieldCaption("Order Date"));
                if PhysInventoryOrderHeader_PT."Posting Date" <> ININVRPTHeader_PT."New Posting Date" then
                    Error(PhysInvtOrderAlreadyExistingErr, ININVRPTHeader_PT."Location Code (internal)", PhysInventoryOrderHeader_PT.FieldCaption("Posting Date"));
            end else begin
                if PhysInventoryOrderHeader_PT."Order Date" <> ININVRPTHeader_PT."Inventory Report Date (int.)" then
                    Error(PhysInvtOrderAlreadyExistingErr, ININVRPTHeader_PT."Location Code (internal)", PhysInventoryOrderHeader_PT.FieldCaption("Order Date"));
                if PhysInventoryOrderHeader_PT."Posting Date" <> ININVRPTHeader_PT."Inventory Report Date (int.)" then
                    Error(PhysInvtOrderAlreadyExistingErr, ININVRPTHeader_PT."Location Code (internal)", PhysInventoryOrderHeader_PT.FieldCaption("Posting Date"));
            end;

            if PhysInventoryOrderHeader_PT.Status <> PhysInventoryOrderHeader_PT.Status::Open then begin
                PhysInvtOrderReopen_LC.Run(PhysInventoryOrderHeader_PT);
                PhysInventoryOrderHeader_PT.Find('=');
            end;

            exit(true);
        end else
            exit(false);
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    local procedure CheckInventory(ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Code[10]; Quantity_P: Decimal): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin

        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code");
        ItemLedgerEntry_LT.SetRange("Item No.", ItemNo_P);
        ItemLedgerEntry_LT.SetRange("Variant Code", VariantCode_P);
        ItemLedgerEntry_LT.SetRange("Location Code", Location_P);
        if not ItemLedgerEntry_LT.IsEmpty() then begin
            ItemLedgerEntry_LT.CalcSums(Quantity);
            exit(ItemLedgerEntry_LT.Quantity >= Quantity_P);
        end else
            exit(false);
    end;

    internal procedure CreateItemJournalLineHandlePostingGroups(var ININVRPTHeader: Record "BET FN IN INVRPT Header"; EntryType: Enum "BET FN EDI Inv. Entry Type"; LocationCode: Code[10]; var ItemJournalLine: Record "Item Journal Line")
    var
        FashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        Customer: Record Customer;
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        #region [shadow-stock]
        // Behandlung abweichender Lagerbuchungs und Produktbuchungsgruppen bei Schattenlager

        FashionSetup.Get();
        Location.Get(LocationCode);
        if Location."BET FN Shadow Location" then
            case EntryType of
                EntryType::Transfer:
                    begin
                        if FashionSetup."Transfer Shadow Inv.PostingGrp" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, FashionSetup.FieldCaption("Transfer Shadow Inv.PostingGrp"), FashionSetup.TableCaption());
                        if FashionSetup."Transfer Shadow Posting Group" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, FashionSetup.FieldCaption("Transfer Shadow Posting Group"), FashionSetup.TableCaption());
                        ItemJournalLine."Inventory Posting Group" := FashionSetup."Transfer Shadow Inv.PostingGrp";
                        ItemJournalLine."Gen. Bus. Posting Group" := FashionSetup."Transfer Shadow Posting Group";
                    end;
                EntryType::PositiveAdj:
                    begin
                        if FashionSetup."Pos.Adj.Shadow Inv.PostingGrp" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, FashionSetup.FieldCaption("Pos.Adj.Shadow Inv.PostingGrp"), FashionSetup.TableCaption());
                        if FashionSetup."Pos.Adj.Shadow Posting Group" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, FashionSetup.FieldCaption("Pos.Adj.Shadow Posting Group"), FashionSetup.TableCaption());

                        ItemJournalLine."Inventory Posting Group" := FashionSetup."Pos.Adj.Shadow Inv.PostingGrp";
                        ItemJournalLine."Gen. Bus. Posting Group" := FashionSetup."Pos.Adj.Shadow Posting Group";
                    end;
                EntryType::NegativeAdj:
                    begin
                        if FashionSetup."Neg.Adj.Shadow Inv.PostingGrp" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, FashionSetup.FieldCaption("Neg.Adj.Shadow Inv.PostingGrp"), FashionSetup.TableCaption());
                        if FashionSetup."Neg.Adj.Shadow Posting Group" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, FashionSetup.FieldCaption("Neg.Adj.Shadow Posting Group"), FashionSetup.TableCaption());
                        ItemJournalLine."Inventory Posting Group" := FashionSetup."Neg.Adj.Shadow Inv.PostingGrp";
                        ItemJournalLine."Gen. Bus. Posting Group" := FashionSetup."Neg.Adj.Shadow Posting Group";
                    end;
            end
        #endregion [shadow-stock]
        else
            if ItemJournalLine."Gen. Bus. Posting Group" = '' then
                if EntryType = EntryType::Transfer then
                    ItemJournalLine."Gen. Bus. Posting Group" := FashionSetup."Gen. Bus. Posting Group Tr."
                else begin
                    Customer.Reset();
                    Customer.SetRange("BET FN Transfer Cust Loc Code", LocationCode);
                    Customer.SetRange("BET FN Transfer Customer", true);
                    if Customer.FindFirst() then
                        ItemJournalLine."Gen. Bus. Posting Group" := Customer."Gen. Bus. Posting Group";
                end;
    end;

    procedure SetIgnoreLine(var ININVRPTLine_PT: Record "BET FN IN INVRPT Line"; SetIgnore_P: Boolean)
    var
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
    begin
        if ININVRPTLine_PT.FindSet(true) then
            repeat
                if ININVRPTHeader_LT."No." <> ININVRPTLine_PT."Document No." then begin
                    ININVRPTHeader_LT.Get(ININVRPTLine_PT."Document No.");
                    ININVRPTHeader_LT.TestField("Document created", false);
                end;
                ININVRPTLine_PT."Ignore Line" := SetIgnore_P;
                ININVRPTLine_PT.Modify();
            until ININVRPTLine_PT.Next() = 0;
    end;

    procedure UpdateEAN(ININVRPTLine_PT: Record "BET FN IN INVRPT Line")
    var
        ItemReference: Record "Item Reference";
        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
        ININVRPTLine_LT: Record "BET FN IN INVRPT Line";
    begin
        ININVRPTLine_LT.Get(ININVRPTLine_PT."Document No.", ININVRPTLine_PT."Line No.");
        ININVRPTHeader_LT.Get(ININVRPTLine_PT."Document No.");
        ININVRPTHeader_LT.TestField("Document created", false);

        ItemReference.Reset();
        ItemReference.FilterGroup(2);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FilterGroup(0);

        if Page.RunModal(0, ItemReference) = Action::LookupOK then begin
            ININVRPTLine_LT.EAN := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(ININVRPTLine_LT.EAN));
            ININVRPTLine_LT.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemJournalLine(ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; ININVRPTLine_PT: Record "BET FN IN INVRPT Line"; JournalTemplateName_P: Code[10]; JournalBatchName_P: Code[10]; LineNo_P: Integer; EntryType_P: Enum "BET FN EDI Inv. Entry Type"; PostingDate_P: Date; Quantity_P: Decimal; LocationCode_P: Code[10]; ToLocationCode_P: Code[10]; var ItemJournalLine_PT: Record "Item Journal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetCustomerLocationFromGLN(GLN: Text[13])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEDIPartnerFromGLN(GLN: Text[13])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessTransfer(var ININVRPTHeader_PT: Record "BET FN IN INVRPT Header"; UpdateHeader_P: Boolean; ShowDialog_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessTransitTransfer(var ININVRPTHeader: Record "BET FN IN INVRPT Header"; UpdateHeader: Boolean; ShowDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInventoryWithdraw(var ININVRPTHeader: Record "BET FN IN INVRPT Header"; UpdateHeader: Boolean; ShowDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessInventoryCorrection(var ININVRPTHeader: Record "BET FN IN INVRPT Header"; UpdateHeader: Boolean; ShowDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessReturnToVendor(var ININVRPTHeader: Record "BET FN IN INVRPT Header"; UpdateHeader: Boolean; ShowDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessPhysInventory(var ININVRPTHeader: Record "BET FN IN INVRPT Header"; UpdateHeader: Boolean; ShowDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckININVRPTHeader(var ININVRPTHeader: Record "BET FN IN INVRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckININVRPTHeaderOnBeforeModify(var ININVRPTHeader: Record "BET FN IN INVRPT Header")
    begin
    end;

    [Obsolete('#49535 Pending removal - Use OnBeforeCheckININVRPTGLN2 (will be removed in 30.2)', '28.2')]
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckININVRPTGLN(var ININVRPTHeader: Record "BET FN IN INVRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckININVRPTGLN2(var ININVRPTHeader: Record "BET FN IN INVRPT Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckININVRPTGLN(var ININVRPTHeader: Record "BET FN IN INVRPT Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckININVRPT(var ININVRPTHeader: Record "BET FN IN INVRPT Header"; FileImport: Boolean; var IsHandled: Boolean; var DeleteINVRPTHeader: Boolean)
    begin
    end;
}