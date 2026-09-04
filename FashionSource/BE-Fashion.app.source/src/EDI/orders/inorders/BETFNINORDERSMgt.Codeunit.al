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
    //                   BatchProcess/BatchCheck
    //                       Korrekte Tabellen-ID in Fehlertabelle nutzen (#796)
    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
        tabledata "BET FN EDI Partner" = r,
        tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN IN ORDERS Header" = rmi,
        tabledata "BET FN IN Orders Line" = rmi,
        tabledata "BET FN Order Type" = r,
        tabledata "Customer" = r,
        tabledata "General Ledger Setup" = r,
        tabledata "Item Reference" = r,
        tabledata "Item Variant" = r,
        tabledata "Sales Header" = rmi,
        tabledata "Sales Line" = rmi;

    trigger OnRun()
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNINORDERSHeader: Record "BET FN IN ORDERS Header";
        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        RecordVariant: Variant;
    begin
        //BatchProcessInORDERS(INORDERSHeader_LT, true);
        BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

        if BETFNEDISetup."ORDERS Message name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("ORDERS Message name"));

        RecordVariant := BETFNINORDERSHeader;
        BETFNINEDIMessageMgt.Process(BETFNEDISetup."ORDERS Message name", RecordVariant, true, true, HideDialog_G);
    end;

    var
        HideDialog_G: Boolean;

    [ErrorBehavior(ErrorBehavior::Collect)]
    procedure ImportFromFile2(FileName_P: Text[2048])
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        INORDERSHeaderBuffer_LT: Record "BET FN IN ORDERS Header";
        TempINORDERSHeader_LTT: Record "BET FN IN ORDERS Header" temporary;
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        DialogMgt_L: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LineIndex_L: Integer;
        NextLineNo_L: Integer;
        BETFNEDIStorage: Interface "BET FN EDI Storage";
        CouldNotBeOpenedErr: Label 'Could not be opened.';
        ImportFromFileLbl: Label 'Import from file';
        UnexpectedRecordKeyErr: Label 'Unexpected Record Key on line %1', Comment = '%1 = line number';
        UnknownRecordKeyErr: Label 'Unknown Record Key on line %1', Comment = '%1 = line number';
        ImportFileList: List of [Text];
        ConstSeparator_L: Text[1];
        ConstKeyHeader_L: Text[6];
        ConstKeyInformation_L: Text[6];
        ConstKeyLine_L: Text[6];
        ConstKeySum_L: Text[6];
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
        ConstKeyHeader_L := 'KOPORD';
        ConstKeyLine_L := 'POSORD';
        ConstKeySum_L := 'ENDORD';

        EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, true);

        BETFNEDIStorage := EDISetup_LT."Storage Provider";
        ImportFileList := BETFNEDIStorage.ReadFile(FileName_P);

        if ImportFileList.Count() > 0 then begin
            if not HideDialog_G then begin
                Clear(DialogMgt_L);
                DialogMgt_L.OpenDialog(ImportFileList.Count(), ImportFromFileLbl);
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
                       ((PreviousRecordKey_L = ConstKeyLine_L) and (RecordKey_L in [ConstKeyLine_L, ConstKeySum_L, ConstKeyHeader_L])) or
                       ((PreviousRecordKey_L = ConstKeySum_L) and (RecordKey_L = ConstKeyHeader_L)))
                    then begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnexpectedRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN ORDERS");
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
                            INORDERSHeaderBuffer_LT."Message Name" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeaderBuffer_LT."Message Name"));
                            INORDERSHeaderBuffer_LT."Message Version" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeaderBuffer_LT."Message Version"));
                            INORDERSHeaderBuffer_LT."Message Release" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeaderBuffer_LT."Message Release"));
                            INORDERSHeaderBuffer_LT."ID Receiver" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeaderBuffer_LT."ID Receiver"));
                            INORDERSHeaderBuffer_LT."ID Sender" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeaderBuffer_LT."ID Sender"));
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
                            INORDERSHeader_LT."Order Type Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Order Type Code"));
                            INORDERSHeader_LT."Order No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Order No."));
                            INORDERSHeader_LT."Blanket Order No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Blanket Order No."));
                            INORDERSHeader_LT."Message Function Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Message Function Code"));
                            INORDERSHeader_LT."Order Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Order Date"));
                            INORDERSHeader_LT."First Delivery Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."First Delivery Date"));
                            INORDERSHeader_LT."Last Delivery Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Last Delivery Date"));
                            INORDERSHeader_LT."GLN Vendor" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."GLN Vendor"));
                            INORDERSHeader_LT."GLN Invoicing Party" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."GLN Invoicing Party"));
                            INORDERSHeader_LT."GLN Customer" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."GLN Customer"));
                            INORDERSHeader_LT."GLN Invoice Recipient" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."GLN Invoice Recipient"));
                            INORDERSHeader_LT."GLN Consignee" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."GLN Consignee"));
                            INORDERSHeader_LT."Sales Campaign Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Sales Campaign Code"));
                            INORDERSHeader_LT."Price Catalog Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Price Catalog Code"));
                            INORDERSHeader_LT."Currency Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Currency Code"));
                            INORDERSHeader_LT."GLN Distributive Channel" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."GLN Distributive Channel"));
                            INORDERSHeader_LT."Purchasing Dept. Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Purchasing Dept. Code"));
                            INORDERSHeader_LT."Contact Customer" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Contact Customer"));
                            INORDERSHeader_LT."Vendor Account No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Vendor Account No."));
                            INORDERSHeader_LT."Valuta Date" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Valuta Date"));
                            INORDERSHeader_LT."Type Of Shipping" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Type Of Shipping"));
                            INORDERSHeader_LT."Carrier Name" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Carrier Name"));
                            INORDERSHeader_LT."Consignee Name" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Consignee Name"));
                            INORDERSHeader_LT."Consignee Address" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Consignee Address"));
                            INORDERSHeader_LT."Consignee City" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Consignee City"));
                            INORDERSHeader_LT."Consignee Post Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Consignee Post Code"));
                            INORDERSHeader_LT."Remain Correction Indicator" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Remain Correction Indicator"));
                            INORDERSHeader_LT.Modify();
                        end;
                    ConstKeyLine_L:
                        begin
                            INORDERSLine_LT.Init();
                            INORDERSLine_LT."Document No." := INORDERSHeader_LT."No.";
                            INORDERSLine_LT."Line No." := NextLineNo_L;
                            NextLineNo_L := NextLineNo_L + 10000;

                            INORDERSLine_LT."Record Key" := RecordKey_L;
                            INORDERSLine_LT."Position No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Position No."));
                            INORDERSLine_LT."Flag Main-/Sub Item" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Flag Main-/Sub Item"));
                            INORDERSLine_LT.EAN := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT.EAN));
                            INORDERSLine_LT."Vendor Item No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Vendor Item No."));
                            INORDERSLine_LT."Customer Item No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Customer Item No."));
                            INORDERSLine_LT.Size := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT.Size));
                            INORDERSLine_LT.Colour := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT.Colour));
                            INORDERSLine_LT."Colour Description" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Colour Description"));
                            INORDERSLine_LT."Item Description" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Item Description"));
                            INORDERSLine_LT."Order Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Order Quantity"));
                            INORDERSLine_LT."Unit of Measure" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Unit of Measure"));
                            INORDERSLine_LT."Net Price" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Net Price"));
                            INORDERSLine_LT."Suggested Retail Price" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Suggested Retail Price"));
                            INORDERSLine_LT."Form-/Model Code" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Form-/Model Code"));
                            INORDERSLine_LT."Form-/Model Description" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Form-/Model Description"));
                            INORDERSLine_LT."Number of Packages" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Number of Packages"));
                            INORDERSLine_LT."Packing Type" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Packing Type"));
                            INORDERSLine_LT."Stock No." := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."Stock No."));
                            INORDERSLine_LT."GLN Branch" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSLine_LT."GLN Branch"));
                            INORDERSLine_LT."Origin EAN" := INORDERSLine_LT.EAN;
                            INORDERSLine_LT.Insert();
                        end;
                    ConstKeySum_L:
                        begin
                            INORDERSHeader_LT."Record Key 3" := RecordKey_L;
                            INORDERSHeader_LT."Number of Lines" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Number of Lines"));
                            INORDERSHeader_LT."Total Order Quantity" := CopyStr(EDIMgt_LC.GetNextEDIToken(Line_L, ConstSeparator_L), 1, MaxStrLen(INORDERSHeader_LT."Total Order Quantity"));
                            INORDERSHeader_LT.Modify();
                        end;
                    else begin
                        EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, StrSubstNo(UnknownRecordKeyErr, LineIndex_L), "BET FN EDI Ev. Jnl. Doc. Type"::"IN ORDERS");
                        EDIMgt_LC.RollbackImport(Database::"BET FN IN ORDERS Header", EDIEventJournal_LT."Event No.");
                    end;
                end;
                if not HideDialog_G then
                    DialogMgt_L.UpdateDialogToIndexValue(ImportFileList.Count());
            until ImportFileList.Count() = LineIndex_L;

            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, false, '', "BET FN EDI Ev. Jnl. Doc. Type"::"IN ORDERS");
            if not HideDialog_G then
                DialogMgt_L.CloseDialog();
        end else
            EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, FileName_P, true, CouldNotBeOpenedErr, "BET FN EDI Ev. Jnl. Doc. Type"::"IN ORDERS");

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
            TempINORDERSHeader_LTT.Reset();
            if TempINORDERSHeader_LTT.FindSet() then
                repeat
                    INORDERSHeader_LT.Get(TempINORDERSHeader_LTT."No.");
                    INORDERSHeader_LT."File Name (Archive)" := FileName_P;
                    INORDERSHeader_LT.Modify();
                until TempINORDERSHeader_LTT.Next() = 0;
            TempINORDERSHeader_LTT.Reset(); // process all read messages here, not just the last one
            BatchProcessInORDERS(TempINORDERSHeader_LTT, true);
        end;
    end;

    procedure BatchCheckINORDERS(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header")
    var
        INORDERSHeader_LT: Record "BET FN IN ORDERS Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        HideDialog_L: Boolean;
        CheckDocumentsTxt: Label 'Check Documents: ';
    begin
        INORDERSHeader_LT.SetView(INORDERSHeader_PT.GetView());
        INORDERSHeader_PT.SetCurrentKey("No.");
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

        INORDERSHeader_PT.SetView(INORDERSHeader_LT.GetView());
    end;

    procedure CheckINORDERS(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDISetup_LT: Record "BET FN EDI Setup";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        CheckingAvailabilityFailedErr: Label 'Checking Availabilities failed';
        CheckLinesTxt: Label 'Check Lines: ';
        ErrorInLineErr: Label 'Error in line %1', Comment = '%1';
        NoLinesFoundErr: Label 'No lines found';
        ErrorText_L: Text;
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
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        Customer_LT: Record Customer;
        GLSetup_LT: Record "General Ledger Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        CodeBuffer_L: Code[10];
        EDIPartnerCode_L: Code[10];
        EDIPartnerOrderType_L: Code[10];
        DateBuffer_L: Date;
        CustomerFound_L: Boolean;
        CustomerEmptyOrNotFoundErr: Label '%1 %2 is empty or cannot be found.', Comment = '%1, %2';
        EDIPartnerBlockedErr: Label 'EDI Partner %1 is blocked for processing IN ORDERS.', Comment = '%1';
        EmptyOrNotFoundErr: Label '%1 in %2 %3 is empty or cannot be found.', Comment = '%1, %2, %3';
        NoEdiPartnerFoundErr: Label 'No EDI Partner for %1 %2 found.', Comment = '%1, %2';
        NoOrderTypeConversionFoundErr: Label 'No Order Type Conversion for %1 %2 (%3 %4) found.', Comment = '%1, %2, %3, %4';
        NotValidErr: Label '%1 %2 is not valid', Comment = '%1 %2';
        ErrorText_L: Text;
    begin
        EDISetup_LT.Get();

        EDIErrorCodesSetup_LT.Get();

        this.OnBeforeCheckINORDERSHeader(INORDERSHeader_PT);

        //### KOPF (Übertragung) ###
        //Empfänger ID
        if INORDERSHeader_PT."ID Receiver" <> EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L) then begin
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

        //Check Last Delivery Date
        if INORDERSHeader_PT."Last Delivery Date" <> '' then begin
            DateBuffer_L := EDIMgt_LC.ConvertEDIDate(INORDERSHeader_PT."Last Delivery Date");
            if StrLen(INORDERSHeader_PT."Last Delivery Date") = 8 then
                INORDERSHeader_PT."Last Delivery Date (internal)" := DateBuffer_L
            else begin
                INORDERSHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(NotValidErr, INORDERSHeader_PT.FieldCaption("Last Delivery Date"), INORDERSHeader_PT."Last Delivery Date");
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."IN ORDRSP Date not valid", ErrorText_L, INORDERSHeader_PT.FieldCaption("Last Delivery Date"));
            end;
        end;

        //GLN Käufer - - muss gefunden werden, darüber wird EDI Partner ermittelt
        GetEDIParticipantCustomerGLN(INORDERSHeader_PT, EDIErrorCodesSetup_LT, Customer_LT);

        //GLN Rechnungsempfänger
        GetEDIParticipantInvoiceGLN(INORDERSHeader_PT, EDIErrorCodesSetup_LT, Customer_LT);

        //GLN Warenempfänger
        GetParticipantConsigneeGLN(INORDERSHeader_PT, EDIErrorCodesSetup_LT, CodeBuffer_L);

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
                                                                                        INORDERSHeader_PT."Transf./ Shadow Loc. Customer",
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

        //Wenn Umlagerungs-/ Schattenlagerdebitor, dann muss am Customer der Lagerort hinterlegt sein
        if INORDERSHeader_PT."Transf./ Shadow Loc. Customer" then begin
            CustomerFound_L := Customer_LT.Get(INORDERSHeader_PT."Sell-to Customer No.");

            if not CustomerFound_L then begin
                INORDERSHeader_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CustomerEmptyOrNotFoundErr, INORDERSHeader_PT.FieldCaption("Sell-to Customer No."), INORDERSHeader_PT."Sell-to Customer No.");
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDERSHeader_PT.FieldCaption("Sell-to Customer No."));
            end else
                if Customer_LT."BET FN Transfer Customer" then begin
                    if Customer_LT."BET FN Transfer Cust Loc Code" = '' then begin
                        INORDERSHeader_PT."Has Error" := true;
                        ErrorText_L := StrSubstNo(EmptyOrNotFoundErr, Customer_LT.FieldCaption("BET FN Transfer Cust Loc Code"), Customer_LT.TableCaption(), Customer_LT."No.");
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDERSHeader_PT.FieldCaption("Transf./ Shadow Loc. Customer"));
                    end;
                end else
                    if Customer_LT."BET FN Shadow Loc Customer" then
                        if Customer_LT."BET FN Shadow Location Code" = '' then begin
                            INORDERSHeader_PT."Has Error" := true;
                            ErrorText_L := StrSubstNo(EmptyOrNotFoundErr, Customer_LT.FieldCaption("BET FN Shadow Location Code"), Customer_LT.TableCaption(), Customer_LT."No.");
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, INORDERSHeader_PT.FieldCaption("Transf./ Shadow Loc. Customer"));
                        end;
        end;

        this.OnAfterCheckINORDERSHeaderOnBeforeModify(INORDERSHeader_PT);

        INORDERSHeader_PT.Modify();
        exit(not INORDERSHeader_PT."Has Error");
    end;

    local procedure CheckINORDERSLine(var INORDERSLine_PT: Record "BET FN IN Orders Line"; INORDERSHeader_PT: Record "BET FN IN ORDERS Header"): Boolean
    var
        ItemReference: Record "Item Reference";
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        DecimalBuffer_L: Decimal;
        NotValidErr: Label '%1 %2 not valid.', Comment = '%1 %2';
        ErrorText_L: Text;
    begin
        if INORDERSLine_PT."Ignore Line" then
            exit(true);

        INORDERSLine_PT."Has Error" := false;

        EDIErrorCodesSetup_LT.Get();
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN IN Orders Line", INORDERSLine_PT."Document No.", INORDERSLine_PT."Line No.");

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", INORDERSLine_PT.EAN);

        //EAN prüfen
        if ItemReference.FindFirst() then begin
            INORDERSLine_PT."Item No. (internal)" := ItemReference."Item No.";
            INORDERSLine_PT."Variant Code (internal)" := ItemReference."Variant Code";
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
        if Evaluate(DecimalBuffer_L, EDIMgt_LC.ConvertEDIPrice(INORDERSLine_PT."Net Price", 0)) and (DecimalBuffer_L >= 0) then begin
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
        OnCheckINORDERSLineBeforeModify(INORDERSLine_PT, INORDERSHeader_PT, EDIErrorCodesSetup_LT, EDIPartner_LT);
        INORDERSLine_PT.Modify();
        exit(not INORDERSLine_PT."Has Error");
    end;

    local procedure CheckAvailability(INORDERSHeader_PT: Record "BET FN IN ORDERS Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        DialogMgt_LT: Codeunit "BET FN Dialog Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        HasAtLeastOneError_L: Boolean;
        AvailabilityCannotBeCheckedErr: Label 'Availability couldn''t be checked in at least one line.';
        AvailabilityCannotBeCheckedIsEmptyErr: Label 'Availability cannot be checked. %1 is empty or could not be found.', Comment = '%1';
        CheckingAvailabilityTxt: Label 'Checking Availability';
        ErrorText_L: Text;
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
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        OrderType_LT: Record "BET FN Order Type";
        ItemVariant_LT: Record "Item Variant";
        AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        CheckAvailability_L: Boolean;
        HasAtLeastOneError_L: Boolean;
        AvailableQty_L: Decimal;
        AvailabilityCannotBeCheckedIsEmptyErr: Label 'Availability cannot be checked. %1 is empty or could not be found.', Comment = '%1';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        if INORDERSLine_PT."Ignore Line" then
            exit(true);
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

            if not HasAtLeastOneError_L then begin
                //Mengen füllen, wenn berechnet
                OnBeforeGetVariantAvailability(INORDERSHeader_PT, INORDERSLine_PT, IsHandled);
                if not IsHandled then begin
                    AvailableQty_L := AvailabilityCalcMgt_LC.GetVariantAvailability(ItemVariant_LT, INORDERSLine_PT."Delivery Date (internal)", FashionSetup_LT."Central Warehouse Whole Sale");
                    if AvailableQty_L >= INORDERSLine_PT."Order Quantity (internal)" then
                        INORDERSLine_PT."Available Quantity" := INORDERSLine_PT."Order Quantity (internal)"
                    else
                        if AvailableQty_L > 0 then begin
                            INORDERSLine_PT."Available Quantity" := AvailableQty_L;
                            INORDERSLine_PT."Not Available Quantity" := INORDERSLine_PT."Order Quantity (internal)" - INORDERSLine_PT."Available Quantity";
                        end else
                            INORDERSLine_PT."Not Available Quantity" := INORDERSLine_PT."Order Quantity (internal)";
                end;
            end;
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
        INORDERSAlreadyProcessedErr: Label 'IN ORDERS %1 has already been processed.', Comment = '%1';
        NoProcessOnFileImportErr: Label 'No Process on File Import %1.', Comment = '%1';
    begin
        //Verarbeitung einer IN ORDERS
        if not CheckINORDERS(INORDERSHeader_PT) then begin
            OnBeforeProcessINORDERSOnAfterCheck(INORDERSHeader_PT, FileImport_P);
            if GuiAllowed() and not HideDialog_G and INORDERSHeader_PT.Get(INORDERSHeader_PT."No.") then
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
        INORDERSLine_LT: Record "BET FN IN Orders Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ReleaseSalesDocumentFN_LC: Codeunit "BET FN Release Sales Doc FN";
        CreatingDocumentTxt: Label 'Creating Document';
        NextLineNo_L: Integer;
    begin
        CreateSalesHeaderFromINORDERS(SalesHeader_LT, INORDERSHeader_PT);

        INORDERSLine_LT.Reset();
        INORDERSLine_LT.SetRange("Document No.", INORDERSHeader_PT."No.");

        if INORDERSLine_LT.FindSet(true) then begin
            DialogMgt_LC.OpenDialog(INORDERSLine_LT.Count(), CreatingDocumentTxt);
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
            SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
            SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
            SalesLine_LT.ReadIsolation := SalesLine_LT.ReadIsolation::UpdLock;

            if SalesLine_LT.FindLast() then
                NextLineNo_L := SalesLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            repeat
                CreateSalesLineFromINORDERS(SalesHeader_LT, INORDERSLine_LT, INORDERSHeader_PT, NextLineNo_L);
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

        Commit(); // persist the created sales order before releasing it
        if not INORDERSHeader_PT."No Sales Order Relase" then begin
            Clear(ReleaseSalesDocumentFN_LC);
            SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
            if not ReleaseSalesDocumentFN_LC.Run(SalesHeader_LT) then begin
                INORDERSHeader_PT."Has Error" := true;
                INORDERSHeader_PT.Modify();
            end;
        end;

        OnAfterCreateSalesOrderFromINORDERS(INORDERSHeader_PT, SalesHeader_LT);
        exit(true);
    end;

    local procedure CreateSalesHeaderFromINORDERS(var SalesHeader_PT: Record "Sales Header"; var INORDERSHeader_PT: Record "BET FN IN ORDERS Header")
    var
        Customer_LT: Record Customer;
        IsHandled: Boolean;
    begin
        SalesHeader_PT.Init();
        SalesHeader_PT."Document Type" := SalesHeader_PT."Document Type"::Order;
        SalesHeader_PT."No." := '';
        SalesHeader_PT.Insert(true);

        SalesHeader_PT.SetHideValidationDialog(true);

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
            if SalesHeader_PT."Ship-to Code" <> '' then
                SalesHeader_PT.Validate("Ship-to Code", '');
            IsHandled := false;
            OnCrtSlsHdrFromINORDEROnBeforeShipToCodeValidate(SalesHeader_PT, INORDERSHeader_PT, IsHandled);
            if not IsHandled then begin
                SalesHeader_PT."Ship-to Name" := CopyStr(INORDERSHeader_PT."Consignee Name", 1, MaxStrLen(SalesHeader_PT."Ship-to Name"));
                SalesHeader_PT."Ship-to Address" := CopyStr(INORDERSHeader_PT."Consignee Address", 1, MaxStrLen(SalesHeader_PT."Ship-to Address"));
                SalesHeader_PT."Ship-to City" := CopyStr(INORDERSHeader_PT."Consignee City", 1, MaxStrLen(SalesHeader_PT."Ship-to City"));
                SalesHeader_PT."Ship-to Post Code" := CopyStr(INORDERSHeader_PT."Consignee Post Code", 1, MaxStrLen(SalesHeader_PT."Ship-to Post Code"));
            end;
        end;

        IsHandled := false;
        OnCreateSalesHeaderFromINORDERSBeforeTransferCustomer(SalesHeader_PT, INORDERSHeader_PT, IsHandled);
        if not IsHandled then
            if (not INORDERSHeader_PT."Transf./ Shadow Loc. Customer") or
               (SalesHeader_PT."BET FN Transfer Customer" <> INORDERSHeader_PT."Transf./ Shadow Loc. Customer") or
               (SalesHeader_PT."BET FN Shadow Loc Customer" <> INORDERSHeader_PT."Transf./ Shadow Loc. Customer") then
                if not INORDERSHeader_PT."Transf./ Shadow Loc. Customer" then begin //EDI Order Type says No transfer and/or shadow  
                    SalesHeader_PT."BET FN Transfer Customer" := false;
                    SalesHeader_PT."BET FN Transfer Cust Loc Code" := '';
                    SalesHeader_PT."BET FN Shadow Loc Customer" := false;
                    SalesHeader_PT."BET FN Shadow Location Code" := '';
                end else begin
                    Customer_LT.Get(INORDERSHeader_PT."Sell-to Customer No.");

                    SalesHeader_PT."BET FN Transfer Customer" := Customer_LT."BET FN Transfer Customer";
                    if SalesHeader_PT."BET FN Transfer Customer" then
                        SalesHeader_PT."BET FN Transfer Cust Loc Code" := Customer_LT."BET FN Transfer Cust Loc Code"
                    else
                        SalesHeader_PT."BET FN Transfer Cust Loc Code" := '';

                    SalesHeader_PT."BET FN Shadow Loc Customer" := Customer_LT."BET FN Shadow Loc Customer";
                    if SalesHeader_PT."BET FN Shadow Loc Customer" then
                        SalesHeader_PT."BET FN Shadow Location Code" := Customer_LT."BET FN Shadow Location Code"
                    else
                        SalesHeader_PT."BET FN Shadow Location Code" := '';
                end;

        SalesHeader_PT."BET FN Order Type Variable" := INORDERSHeader_PT."Order Type (variable)";

        SalesHeader_PT."BET FN Source Type" := Database::"BET FN IN ORDERS Header";
        SalesHeader_PT."BET FN Source Subtype" := 0;
        SalesHeader_PT."BET FN Source No" := INORDERSHeader_PT."No.";
        OnCrtSlsHdrFromINORDEROnBeforeSalesHeaderModify(SalesHeader_PT, INORDERSHeader_PT);
        SalesHeader_PT.Modify();
    end;

    local procedure CreateSalesLineFromINORDERS(SalesHeader_PT: Record "Sales Header"; INORDERSLine_PT: Record "BET FN IN Orders Line"; INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; var NextLineNo_P: Integer)
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        SalesLine_LT: Record "Sales Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if INORDERSLine_PT."Ignore Line" then
            exit;

        SalesLine_LT.Init();
        SalesLine_LT."Document Type" := SalesHeader_PT."Document Type";
        SalesLine_LT."Document No." := SalesHeader_PT."No.";
        SalesLine_LT."Line No." := NextLineNo_P;
        NextLineNo_P += 10000;
        SalesLine_LT.SetHideValidationDialog(true);

        SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
        OnBeforeValidateSalesLineQtyINORDERS(SalesLine_LT, INORDERSLine_PT, INORDERSHeader_PT);
        SalesLine_LT.Validate("BET FN GTIN Code", INORDERSLine_PT.EAN);

        SalesLine_LT.Validate(Quantity, INORDERSLine_PT."Available Quantity" + INORDERSLine_PT."Not Available Quantity");
        SalesLine_LT.Validate("Shipment Date", INORDERSLine_PT."Delivery Date (internal)");

        EDIPartner_LT.Get(INORDERSHeader_PT."EDI Partner Code");
        if EDIPartner_LT."Use IN ORDERS Prices" then
            SalesLine_LT.Validate("Unit Price", INORDERSLine_PT."Net Price (internal)");
        OnCrtSlsLnFromINORDEROnBeforeSalesLineInsert(SalesLine_LT, INORDERSHeader_PT, INORDERSLine_PT);
        SalesLine_LT.Insert(true);

        if INORDERSLine_PT."Not Available Quantity" <> 0 then begin
            EDISetup_LT.Get();
            if EDISetup_LT."Cancel Reason Not Avail. Qty." = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("Cancel Reason Not Avail. Qty."));
            if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then begin
                SalesLine_LT.Validate("BET FN Canceled Quantity", INORDERSLine_PT."Not Available Quantity");
                SalesLine_LT."BET FN Cancel Reason Code" := EDISetup_LT."Cancel Reason Not Avail. Qty.";
            end else begin
                SalesLine_LT."BET FN Cancel Reason Code" := EDISetup_LT."Cancel Reason Not Avail. Qty.";
                SalesLine_LT.Validate("BET FN Qty. to Cancel", INORDERSLine_PT."Not Available Quantity");
            end;
            SalesLine_LT.Modify(true);
        end;
    end;

    /// <summary>
    /// Get Sell-to Customer from GLN Buyer.
    /// </summary>
    /// <param name="INORDERSHeader_PT">IN ORDERS header being validated.</param>
    /// <param name="EDIErrorCodesSetup">EDI error code setup used for logging validation errors.</param>
    /// <param name="Customer">Resolved sell-to customer.</param>

    local procedure GetEDIParticipantCustomerGLN(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; var EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; var Customer: Record Customer)
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
        ErrorText_L: Text;
    begin
        IsHandled := false;
        OnBeforeGetEDIParticipantForCustomerGLN(INORDERSHeader_PT, Customer, IsHandled);
        if IsHandled then
            exit;

        if not EDIMgt_LC.GetInternalParticipantNo4(INORDERSHeader_PT."GLN Customer", Enum::"BET FN EDI Source Part. Type"::Customer, INORDERSHeader_PT."Sell-to Customer No.", ErrorText_L) then begin
            INORDERSHeader_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup."IN ORDERS GLN Not Valid", ErrorText_L, INORDERSHeader_PT.FieldCaption("GLN Customer"));
        end else begin
            Customer.Get(INORDERSHeader_PT."Sell-to Customer No.");
            if not EDIMgt_LC.CheckCustomerForOrderImport(Customer, false, Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0) then
                INORDERSHeader_PT."Has Error" := true;
        end;
    end;

    /// <summary>
    /// Get Bill-to Customer INORDER from GLN Invoice Recipient
    /// </summary>
    /// <param name="INORDERSHeader_PT">IN ORDERS header being validated.</param>
    /// <param name="EDIErrorCodesSetup">EDI error code setup used for logging validation errors.</param>
    /// <param name="Customer">Resolved bill-to customer.</param>

    local procedure GetEDIParticipantInvoiceGLN(var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; var EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; var Customer: Record Customer)
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
        ErrorText_L: Text;
    begin
        OnBeforeGetEDIParticipantForInvoiceGLN(INORDERSHeader_PT, Customer, IsHandled);
        if IsHandled then
            exit;
        if INORDERSHeader_PT."GLN Invoice Recipient" <> '' then
            if not EDIMgt_LC.GetInternalParticipantNo4(INORDERSHeader_PT."GLN Invoice Recipient", Enum::"BET FN EDI Source Part. Type"::Customer, INORDERSHeader_PT."Bill-to Customer No.", ErrorText_L) then begin
                INORDERSHeader_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0, EDIErrorCodesSetup."IN ORDERS GLN Not Valid", ErrorText_L, INORDERSHeader_PT.FieldCaption("GLN Invoice Recipient"));
            end else begin
                Customer.Get(INORDERSHeader_PT."Bill-to Customer No.");
                if not EDIMgt_LC.CheckCustomerForOrderImport(Customer, true, Database::"BET FN IN ORDERS Header", INORDERSHeader_PT."No.", 0) then
                    INORDERSHeader_PT."Has Error" := true;
            end;
    end;

    /// <summary>
    /// Get Ship-to Code from GLN Consignee
    /// </summary>
    /// <param name="INORDERSHeader">IN ORDERS header being validated.</param>
    /// <param name="EDIErrorCodesSetup">EDI error code setup used for logging validation errors.</param>
    /// <param name="CodeBuffer_L">Resolved ship-to code.</param>

    local procedure GetParticipantConsigneeGLN(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; var CodeBuffer_L: Code[10])
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
        CannotBeEmptyErr: Label '%1 cannot be empty, if %2 is empty.', Comment = '%1 %2';
        ErrorText_L: Text;
    begin
        OnBeforeGetParticipantForConsigneeGLN(INORDERSHeader, IsHandled);
        if IsHandled then
            exit;
        if INORDERSHeader."GLN Consignee" <> '' then begin
            if EDIMgt_LC.GetInternalParticipantNo3(INORDERSHeader."GLN Consignee", Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", INORDERSHeader."Sell-to Customer No.", CodeBuffer_L, ErrorText_L) then
                INORDERSHeader."Ship-to Code" := CodeBuffer_L
            else begin
                INORDERSHeader."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN IN ORDERS Header", INORDERSHeader."No.", 0, EDIErrorCodesSetup."IN ORDERS GLN Not Valid", ErrorText_L, INORDERSHeader.FieldCaption("GLN Consignee"));
            end;
        end else begin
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
        if InOrdersLine_PT.FindSet(true) then
            repeat
                InOrdersLine_PT.TestField("Document created", false);
                InOrdersLine_PT."Ignore Line" := SetIgnore_P;
                InOrdersLine_PT.Modify();
            until InOrdersLine_PT.Next() = 0;
    end;

    procedure UpdateEAN(InOrdersLine_PT: Record "BET FN IN Orders Line")
    var
        ItemReference: Record "Item Reference";
    begin
        InOrdersLine_PT.TestField("Document created", false);
        InOrdersLine_PT.TestField("Ignore Line", false);

        ItemReference.Reset();
        ItemReference.FilterGroup(2);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.FilterGroup(0);

        if Page.RunModal(0, ItemReference) = Action::LookupOK then begin
            InOrdersLine_PT.EAN := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(InOrdersLine_PT.EAN));
            InOrdersLine_PT.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEDIParticipantForCustomerGLN(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var Customer: Record Customer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetEDIParticipantForInvoiceGLN(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var Customer: Record Customer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetParticipantForConsigneeGLN(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCrtSlsHdrFromINORDEROnBeforeSalesHeaderModify(var SalesHeader: Record "Sales Header"; BETFNINORDERSHeader: Record "BET FN IN ORDERS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateSalesLineQtyINORDERS(SalesLine: Record "Sales Line"; INORDERSLine: Record "BET FN IN Orders Line"; INORDERSHeader: Record "BET FN IN ORDERS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessINORDERSOnAfterCheck(INORDERSHeader: Record "BET FN IN ORDERS Header"; FileImport: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCrtSlsLnFromINORDEROnBeforeSalesLineInsert(var SalesLine: Record "Sales Line"; INORDERSHeader: Record "BET FN IN ORDERS Header"; INORDERSLine: Record "BET FN IN Orders Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetVariantAvailability(INORDERSHeader: Record "BET FN IN ORDERS Header"; var INORDERSLine: Record "BET FN IN Orders Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckINORDERSLineBeforeModify(var INORDERSLine_PT: Record "BET FN IN Orders Line"; INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; EDIErrorCodesSetup_PT: Record "BET FN EDI Error Codes Setup"; EDIPartner_PT: Record "BET FN EDI Partner")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCrtSlsHdrFromINORDEROnBeforeShipToCodeValidate(var SalesHeader_PT: Record "Sales Header"; var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateSalesHeaderFromINORDERSBeforeTransferCustomer(var SalesHeader_PT: Record "Sales Header"; var INORDERSHeader_PT: Record "BET FN IN ORDERS Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSalesOrderFromINORDERS(var INORDERSHeader: Record "BET FN IN ORDERS Header"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckINORDERSHeader(var INORDERSHeader: Record "BET FN IN ORDERS Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckINORDERSHeaderOnBeforeModify(var INORDERSHeader: Record "BET FN IN ORDERS Header")
    begin
    end;
}