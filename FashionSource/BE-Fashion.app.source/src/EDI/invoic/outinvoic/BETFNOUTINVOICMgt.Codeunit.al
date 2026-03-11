/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079461 "BET FN OUT INVOIC Mgt"
{
    //                   GetFileName um Parameter erweitert
    //                   AddBom hinzugefügt
    //                   Use UTF-8 Files ergänzt
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                              tabledata "BET FN EDI Charge Sign" = rd,
                              tabledata "BET FN EDI Error Codes Setup" = r,
                              tabledata "BET FN EDI Event Journal" = r,
                              tabledata "BET FN EDI Export Handler" = rm,
                              tabledata "BET FN EDI Partner" = r,
                              tabledata "BET FN EDI Setup" = r,
                              tabledata "BET FN IN INVOIC Header" = rm,
                              tabledata "BET FN OUT INVOIC Hdr Ext" = rmid,
                              tabledata "BET FN OUT INVOIC Header" = rmid,
                              tabledata "BET FN OUT INVOIC Line" = rmid,
                              tabledata "Company Information" = r,
                              tabledata "Customer" = r,
                              tabledata "Item" = r,
                              tabledata "Posted Whse. Shipment Line" = r,
                              tabledata "Resource" = r,
                              tabledata "Return Receipt Line" = r,
                              tabledata "Sales Cr.Memo Line" = r,
                              tabledata "Sales Invoice Line" = r,
                              tabledata "Sales Shipment Line" = r;

    trigger OnRun()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT INVOIC Header", '', 0, false, HideDialog_G);
    end;

    var
        TempOUTINVOICHeader_GTT: Record "BET FN OUT INVOIC Header" temporary;
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        HideDialog_G: Boolean;

    procedure ExportGlobalTempRecToFile(SummarizedExport_P: Boolean)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTINVOICHeaderExtension_LT: Record "BET FN OUT INVOIC Hdr Ext";
        OUTINVOICHeader2_LT: Record "BET FN OUT INVOIC Header";
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        TempOUTINVOICHeaderTemp_LTT: Record "BET FN OUT INVOIC Header" temporary;
        OUTINVOICLine_LT: Record "BET FN OUT INVOIC Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        RecRef_LTR: RecordRef;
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
        IsHandled: Boolean;
    begin
        if TempOUTINVOICHeader_GTT.IsEmpty() then
            exit;

        EDISetup_LT.Get();
        if EDISetup_LT.Separator = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo(Separator));
        ConstSeparator_L := EDISetup_LT.Separator;
        StartTime := Time();

        TempOUTINVOICHeader_GTT.Reset();
        TempOUTINVOICHeader_GTT.SetCurrentKey("ID Receiver");
        if TempOUTINVOICHeader_GTT.FindSet(true) then
            repeat
                if SummarizedExport_P then begin
                    if (LastReceiverID <> '') and (LastReceiverID <> TempOUTINVOICHeader_GTT."ID Receiver") then begin
                        TempOUTINVOICHeaderTemp_LTT.Reset();

                        if TempOUTINVOICHeaderTemp_LTT.FindSet() then begin
                            FileName_L := EDIMgt_LC.GetFileName(TempOUTINVOICHeaderTemp_LTT."Message Name", TempOUTINVOICHeaderTemp_LTT."No.");
                            BETFNEDIStorage := EDISetup_LT."Storage Provider";
                            WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTINVOICHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                            EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT INVOIC".AsInteger(), StartTime);

                            repeat
                                OUTINVOICHeader_LT.ReadIsolation := OUTINVOICHeader_LT.ReadIsolation::UpdLock;
                                OUTINVOICHeader_LT.Get(TempOUTINVOICHeaderTemp_LTT."No.");
                                if WriteStatus then begin
                                    OUTINVOICHeader_LT."File created" := true;
                                    OUTINVOICHeader_LT."File Creation Date" := Today();
                                    OUTINVOICHeader_LT."File Creation Time" := System.Time();
                                    OUTINVOICHeader_LT."File Name" := CopyStr(FullFileName, 1, MaxStrLen(OUTINVOICHeader_LT."File Name"));
                                end;
                                OUTINVOICHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                                OUTINVOICHeader_LT.Modify();

                                if WriteStatus then begin
                                    //Aktualisieren des Status bei zugehörigem Export Handler
                                    OUTINVOICHeader2_LT.Reset();
                                    OUTINVOICHeader2_LT.SetFilter("No.", '<>%1', OUTINVOICHeader_LT."No.");
                                    OUTINVOICHeader2_LT.SetRange("Export Entry No.", OUTINVOICHeader_LT."Export Entry No.");
                                    OUTINVOICHeader2_LT.SetRange("File created", false);

                                    if OUTINVOICHeader2_LT.IsEmpty() then
                                        EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTINVOICHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);

                                    OnExportGlobalTempRecToFile_AfterWriteStatus(OUTINVOICHeader_LT);
                                end;
                            until TempOUTINVOICHeaderTemp_LTT.Next() = 0;

                            Commit();   // make sure that the created file is not rolled back
                        end;

                        Clear(ExportFileList);
                        TempOUTINVOICHeaderTemp_LTT.Reset();
                        TempOUTINVOICHeaderTemp_LTT.DeleteAll();
                    end;

                    if not TempOUTINVOICHeaderTemp_LTT.Get(TempOUTINVOICHeader_GTT."No.") then begin
                        TempOUTINVOICHeaderTemp_LTT.Init();
                        TempOUTINVOICHeaderTemp_LTT."No." := TempOUTINVOICHeader_GTT."No.";
                        TempOUTINVOICHeaderTemp_LTT."ID Receiver" := TempOUTINVOICHeader_GTT."ID Receiver";
                        TempOUTINVOICHeaderTemp_LTT."Message Name" := TempOUTINVOICHeader_GTT."Message Name";
                        TempOUTINVOICHeaderTemp_LTT.Insert();
                    end;
                    LastReceiverID := TempOUTINVOICHeader_GTT."ID Receiver";
                end;
                // Datei Kopfsatz
                RecRef_LTR.GetTable(TempOUTINVOICHeader_GTT);
                LastFieldNo_L := TempOUTINVOICHeader_GTT.FieldNo("ID Sender");
                if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTINVOICHeader_GTT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, EDISetup_LT."Export File Add BOM", false) then
                    ExportFileList.Add(Line_L);

                // INVKOP
                IsHandled := false;
                OnExportGlobalTempRecToFileBeforeINVKOP(TempOUTINVOICHeader_GTT, ExportFileList, IsHandled);
                if not IsHandled then begin
                    RecRef_LTR.GetTable(TempOUTINVOICHeader_GTT);
                    LastFieldNo_L := TempOUTINVOICHeader_GTT.FieldNo("Valuta Days");
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTINVOICHeader_GTT.FieldNo("Record Key 2"), LastFieldNo_L, ConstSeparator_L, false, false) then
                        ExportFileList.Add(Line_L);
                end;

                // INVKO2
                IsHandled := false;
                OnExportGlobalTempRecToFileBeforeINVKO2(TempOUTINVOICHeader_GTT, ExportFileList, IsHandled);
                if not IsHandled then
                    if OUTINVOICHeaderExtension_LT.Get(TempOUTINVOICHeader_GTT."No.") then begin
                        RecRef_LTR.GetTable(OUTINVOICHeaderExtension_LT);
                        LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTINVOICHeaderExtension_LT);
                        if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTINVOICHeaderExtension_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, false) then
                            ExportFileList.Add(Line_L);
                    end;

                // Positionsdaten
                IsHandled := false;
                OnExportGlobalTempRecToFileBeforePositionData(TempOUTINVOICHeader_GTT, ExportFileList, IsHandled);
                if not IsHandled then begin
                    OUTINVOICLine_LT.Reset();
                    OUTINVOICLine_LT.SetRange("Document No.", TempOUTINVOICHeader_GTT."No.");
                    if OUTINVOICLine_LT.Find('-') then begin
                        LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTINVOICLine_LT);
                        if not HideDialog_G then
                            DialogMgt_LC.OpenDialog(OUTINVOICLine_LT.Count(), ExportingToFileTxt);
                        repeat
                            RecRef_LTR.GetTable(OUTINVOICLine_LT);
                            if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTINVOICLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, false) then
                                ExportFileList.Add(Line_L);
                            if not HideDialog_G then
                                DialogMgt_LC.UpdateDialog(0);
                        until OUTINVOICLine_LT.Next() = 0;
                        if not HideDialog_G then
                            DialogMgt_LC.CloseDialog();
                    end;
                end;

                // Summensatz
                IsHandled := false;
                OnExportGlobalTempRecToFileBeforeINVSUM(TempOUTINVOICHeader_GTT, ExportFileList, IsHandled);
                if not IsHandled then begin
                    RecRef_LTR.GetTable(TempOUTINVOICHeader_GTT);
                    LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(TempOUTINVOICHeader_GTT);
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTINVOICHeader_GTT.FieldNo("Record Key 3"), LastFieldNo_L, ConstSeparator_L, false, false) then
                        ExportFileList.Add(Line_L);
                end;

                if not SummarizedExport_P then begin
                    FileName_L := EDIMgt_LC.GetFileName(TempOUTINVOICHeader_GTT."Message Name", TempOUTINVOICHeader_GTT."No.");
                    BETFNEDIStorage := EDISetup_LT."Storage Provider";
                    WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTINVOICHeader_GTT."ID Receiver", ErrorResponse, FullFileName);
                    EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT INVOIC".AsInteger(), StartTime);

                    OUTINVOICHeader_LT.ReadIsolation := OUTINVOICHeader_LT.ReadIsolation::UpdLock;
                    OUTINVOICHeader_LT.Get(TempOUTINVOICHeader_GTT."No.");
                    if WriteStatus then begin
                        OUTINVOICHeader_LT."File created" := true;
                        OUTINVOICHeader_LT."File Creation Date" := Today;
                        OUTINVOICHeader_LT."File Creation Time" := System.Time();
                        OUTINVOICHeader_LT."File Name" := FullFileName;
                    end;
                    OUTINVOICHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                    OUTINVOICHeader_LT.Modify();

                    if WriteStatus then begin
                        //Aktualisieren des Status bei zugehörigem Export Handler
                        OUTINVOICHeader2_LT.Reset();
                        OUTINVOICHeader2_LT.SetFilter("No.", '<>%1', OUTINVOICHeader_LT."No.");
                        OUTINVOICHeader2_LT.SetRange("Export Entry No.", OUTINVOICHeader_LT."Export Entry No.");
                        OUTINVOICHeader2_LT.SetRange("File created", false);

                        if OUTINVOICHeader2_LT.IsEmpty() then
                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTINVOICHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);

                        OnExportGlobalTempRecToFile_OnAfterExportRec_FN(OUTINVOICHeader_LT);
                    end;

                    Commit();   // make sure that the created file is not rolled back

                    Clear(ExportFileList);
                end else
                    OnSummarizedExportGlobalTempRecToFile_OnAfterExportRec_FN(TempOUTINVOICHeader_GTT);
            until TempOUTINVOICHeader_GTT.Next() = 0;

        if SummarizedExport_P then begin
            TempOUTINVOICHeaderTemp_LTT.Reset();

            if TempOUTINVOICHeaderTemp_LTT.FindSet() then begin
                FileName_L := EDIMgt_LC.GetFileName(TempOUTINVOICHeaderTemp_LTT."Message Name", TempOUTINVOICHeaderTemp_LTT."No.");
                BETFNEDIStorage := EDISetup_LT."Storage Provider";
                WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTINVOICHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT INVOIC".AsInteger(), StartTime);

                repeat
                    OUTINVOICHeader_LT.ReadIsolation := OUTINVOICHeader_LT.ReadIsolation::UpdLock;
                    OUTINVOICHeader_LT.Get(TempOUTINVOICHeaderTemp_LTT."No.");
                    if WriteStatus then begin
                        OUTINVOICHeader_LT."File created" := true;
                        OUTINVOICHeader_LT."File Creation Date" := Today();
                        OUTINVOICHeader_LT."File Creation Time" := System.Time();
                        OUTINVOICHeader_LT."File Name" := FullFileName;
                    end;
                    OUTINVOICHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                    OUTINVOICHeader_LT.Modify();

                    if WriteStatus then begin
                        //Aktualisieren des Status bei zugehörigem Export Handler
                        OUTINVOICHeader2_LT.Reset();
                        OUTINVOICHeader2_LT.SetFilter("No.", '<>%1', OUTINVOICHeader_LT."No.");
                        OUTINVOICHeader2_LT.SetRange("Export Entry No.", OUTINVOICHeader_LT."Export Entry No.");
                        OUTINVOICHeader2_LT.SetRange("File created", false);

                        if OUTINVOICHeader2_LT.IsEmpty() then
                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTINVOICHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);

                        OnExportGlobalTempRecToFile_OnAfterExportRec_FN(OUTINVOICHeader_LT);
                    end;
                until TempOUTINVOICHeaderTemp_LTT.Next() = 0;

                Commit();   // make sure that the created file is not rolled back
            end;
            Clear(ExportFileList);
        end;

        OnAfterExportGlobalTempRecToFile(OUTINVOICHeader_LT);
    end;

    procedure AddINVOICToGlobalTempRec(OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        IsHandled: Boolean;
    begin
        if not OUTINVOICHeader_LT.Get(OUTINVOICHeader_PT."No.") then
            exit;

        OnBeforeAddINVOICToGlobalTempRec(OUTINVOICHeader_PT, IsHandled);
        if IsHandled then
            exit;

        OUTINVOICHeader_LT.TestField("File created", false);

        EDIExportHandler_LT.Get(OUTINVOICHeader_LT."Export Entry No.");
        EDIExportHandler_LT.TestField(Status, EDIExportHandler_LT.Status::Export);

        TempOUTINVOICHeader_GTT.Init();
        TempOUTINVOICHeader_GTT.TransferFields(OUTINVOICHeader_LT);
        TempOUTINVOICHeader_GTT.Insert();
    end;

    procedure CheckEDIInfoOnSlsInvoice(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        NoLinesInErr: Label 'No %1-Lines in %2 %3.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin
        // check before the document is created
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        CheckEDIInfoOnSlsInvHeader(EDIExportHandler_PT, SalesInvoiceHeader_PT, EDIMgt_LC);

        // check lines
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");
        SalesInvoiceLine_LT.SetRange(Type, SalesInvoiceLine_LT.Type::Item);
        SalesInvoiceLine_LT.SetFilter(Quantity, '<>%1', 0);
        OnCheckEDIInfoOnSlsInvoiceAfterSalesInvoiceLineFilter(SalesInvoiceLine_LT);

        if SalesInvoiceLine_LT.FindSet() then
            repeat
                CheckEDIInfoOnSlsInvLine(EDIExportHandler_PT, SalesInvoiceHeader_PT, SalesInvoiceLine_LT, EDIMgt_LC);
            until SalesInvoiceLine_LT.Next() = 0
        else begin
            // no lines found
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoLinesInErr, SalesInvoiceLine_LT.TableCaption(), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    local procedure CheckEDIInfoOnSlsInvHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; EDIMgt_PC: Codeunit "BET FN EDI Mgt"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        EDIPartnerCode_L: Code[10];
        CannotBeEarlierThanErr: Label '%1 (%2) cannot be earlier than %3 (%4).', Comment = '%1 %2 %3 %4';
        CannotBeEmptyErr: Label '%1 in %2 %3 cannot be empty', Comment = '%1 %2 %3';
        CannotBeFoundOrIsEmptyErr: Label '%1 cannot be found or is empty', Comment = '%1';
        ErrorText_L: Text;
        SkipCheckInvoiceRecipient: Boolean;
        IsHandled: Boolean;
        SkipCheckGoodsRecipient: Boolean;
    begin
        OnBeforeCheckEDIInfoOnSlsInvHeader(EDIExportHandler_PT, SalesInvoiceHeader_PT, IsHandled);
        if IsHandled then
            exit;

        EDIErrorCodesSetup_LT.Get();
        EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesInvoiceHeader_PT."Sell-to Customer No.", 0);
        EDIPartner_LT.Get(EDIPartnerCode_L);

        //Kopf Übertragung
        if GetINVOICReceiverFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L) = '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesInvoiceHeader_PT."Bill-to Customer No.", '', ErrorText_L);

        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("ID Receiver"));
        end;

        //Absender ID - Eigene GLN
        if EDIMgt_PC.GetSenderFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L) = '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("ID Sender"));
        end;

        //Kopfsatz
        //Belegnummer
        if SalesInvoiceHeader_PT."No." = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceHeader_PT.FieldCaption("No."), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("No."));
        end;

        //Datum der Rechnung
        if EDIMgt_PC.ConvertInternalDate(SalesInvoiceHeader_PT."Posting Date") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceHeader_PT.FieldCaption("Posting Date"), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("Invoice Date"));
        end;

        //GLN Käufer
        EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesInvoiceHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Customer"));
        end;

        //GLN Kreditor
        EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Vendor"));
        end;

        //GLN Warenempfänger
        SkipCheckGoodsRecipient := false;
        OnBeforeCheckGoodsRecipientSlsInv(EDIPartner_LT, SalesInvoiceHeader_PT, SkipCheckGoodsRecipient);
        if not SkipCheckGoodsRecipient then begin
            if SalesInvoiceHeader_PT."Ship-to Code" <> '' then
                EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesInvoiceHeader_PT."Sell-to Customer No.", SalesInvoiceHeader_PT."Ship-to Code", ErrorText_L)
            else
                EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesInvoiceHeader_PT."Sell-to Customer No.", '', ErrorText_L);

            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Consignee"));
            end;
        end;

        //GLN Rechnungsempfänger
        SkipCheckInvoiceRecipient := false;
        OnBeforeCheckInvoiceRecipientSlsInv(EDIPartner_LT, SalesInvoiceHeader_PT, SkipCheckInvoiceRecipient);
        if not SkipCheckInvoiceRecipient then begin
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesInvoiceHeader_PT."Bill-to Customer No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Invoice Recipient"));
            end;
        end;

        //GLN Rechnungssteller
        EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Invoicing Party"));
        end;

        //Währung, codiert
        if EDIMgt_PC.GetEDICurrency(SalesInvoiceHeader_PT."Currency Code") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTINVOICHeader_LT.FieldCaption("Currency Code"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("Currency Code"));
        end;

        //Nettozahlungsziel, Datum
        if EDIMgt_PC.ConvertInternalDate(SalesInvoiceHeader_PT."Due Date") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceHeader_PT.FieldCaption("Due Date"), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("Payment Target Date"));
        end else
            //Nettozahlungsziel in Tagen
            if (CalcDateDifference(SalesInvoiceHeader_PT."Due Date", SalesInvoiceHeader_PT."BET FN Value Date Date") < 0)
               and (EDIMgt_PC.ConvertInternalDate(SalesInvoiceHeader_PT."BET FN Value Date Date") = '')
            then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEarlierThanErr, OUTINVOICHeader_LT.FieldCaption("Valuta Date"), SalesInvoiceHeader_PT."BET FN Value Date Date", OUTINVOICHeader_LT.FieldCaption("Payment Target Date"), SalesInvoiceHeader_PT."Due Date");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("Payment Target Days"));
            end;

        //Extension
        CheckEDIInfoOnSlsInvHeaderExtension(EDIExportHandler_PT, SalesInvoiceHeader_PT, EDIMgt_PC);

        //Prüfung Zu-/Abschlagsberechnung  - für Summensatz
        SalesInvoiceHeader_PT.CalcFields(Amount, "Amount Including VAT");
        GetResourcesFromSalesInvoice(OUTINVOICHeader_LT, SalesInvoiceHeader_PT, ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        OnAfterCheckEDIInfoOnSlsInvHeader(EDIExportHandler_PT, SalesInvoiceHeader_PT, EDIMgt_PC);
    end;

    local procedure CheckEDIInfoOnSlsInvHeaderExtension(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        OUTINVOICHeaderExtension_LT: Record "BET FN OUT INVOIC Hdr Ext";
        CompanyInformation_LT: Record "Company Information";
        CannotBeEmptyErr: Label '%1 in %2 %3 cannot be empty.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin
        //Extension
        //Rechnungssteller Adresse
        CompanyInformation_LT.Get();
        if CompanyInformation_LT.Name = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT.FieldCaption(Name), CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party Name 1"));
        end;

        if CompanyInformation_LT.Address = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT.FieldCaption(Address), CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party Address"));
        end;

        if CompanyInformation_LT."Post Code" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT.FieldCaption("Post Code"), CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party Post Code"));
        end;

        if CompanyInformation_LT.City = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT.FieldCaption(City), CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party City"));
        end;

        if CompanyInformation_LT."Country/Region Code" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT.FieldCaption("Country/Region Code"), CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party Country Code"));
        end;

        //Rechnungsempfänger Adresse
        if SalesInvoiceHeader_PT."Bill-to Name" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceHeader_PT.FieldCaption("Bill-to Name"), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient Name 1"));
        end;

        if SalesInvoiceHeader_PT."Bill-to Address" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceHeader_PT.FieldCaption("Bill-to Address"), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient Address"));
        end;

        if SalesInvoiceHeader_PT."Bill-to Post Code" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceHeader_PT.FieldCaption("Bill-to Post Code"), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient Post Code"));
        end;

        if SalesInvoiceHeader_PT."Bill-to City" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceHeader_PT.FieldCaption("Bill-to City"), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient City"));
        end;

        if SalesInvoiceHeader_PT."Bill-to Country/Region Code" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceHeader_PT.FieldCaption("Bill-to Country/Region Code"), SalesInvoiceHeader_PT.TableCaption(), SalesInvoiceHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient Country Code"));
        end;
        OnAfterCheckEDIInfoOnSlsInvHeaderExtension(EDIExportHandler_PT, SalesInvoiceHeader_PT, EDIMgt_PC);
    end;

    local procedure CheckEDIInfoOnSlsInvLine(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; SalesInvoiceLine_PT: Record "Sales Invoice Line"; EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        OUTINVOICLine_LT: Record "BET FN OUT INVOIC Line";
        RecRef_L: RecordRef;
        CannotBeEmptyErr: Label '%1 in %2 %3 cannot be empty', Comment = '%1 %2 %3';
        CannotBeFoundOrIsEmptyErr: Label '%1 in %2 %3 cannot be found or is empty.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        EDIErrorCodesSetup_LT.Get();

        //EAN
        IsHandled := false;
        OnCheckEDIInfoOnSlsInvLineOnBeforeCheckEANCode(EDIExportHandler_PT, SalesInvoiceHeader_PT, SalesInvoiceLine_PT, IsHandled);
        if not IsHandled then
            if SalesInvoiceLine_PT."BET FN GTIN Code" = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceLine_PT.FieldCaption("BET FN GTIN Code"), SalesInvoiceLine_PT.TableCaption(), SalesInvoiceLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption(EAN));
            end;

        //Berechnete Menge
        if SalesInvoiceLine_PT.Quantity = 0 then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceLine_PT.FieldCaption(Quantity), SalesInvoiceLine_PT.TableCaption(), SalesInvoiceLine_PT."Line No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Invoiced Quantity"));
        end;

        //Masseinheit
        IsHandled := false;
        OnCheckEDIInfoOnSlsInvLineOnBeforeCheckUnitOfMeasure(EDIExportHandler_PT, SalesInvoiceHeader_PT, SalesInvoiceLine_PT, IsHandled);
        if not IsHandled then
            if EDIMgt_PC.GetEDIUnitOfMeasure(SalesInvoiceLine_PT."Unit of Measure Code") = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceLine_PT.FieldCaption("Unit of Measure Code"), SalesInvoiceLine_PT.TableCaption(), SalesInvoiceLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Unit of Measure"));
            end;

        //Nettopreis
        IsHandled := false;
        OnCheckEDIInfoOnSlsInvLineOnBeforeCheckUnitPrice(EDIExportHandler_PT, SalesInvoiceHeader_PT, SalesInvoiceLine_PT, IsHandled);
        if not IsHandled then
            if SalesInvoiceLine_PT."Unit Price" = 0 then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceLine_PT.FieldCaption("Unit Price"), SalesInvoiceLine_PT.TableCaption(), SalesInvoiceLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Net Price"));
            end;

        //Positionsbetrag (exkl. Zu-/Abschläge)
        IsHandled := false;
        OnCheckEDIInfoOnSlsInvLineOnBeforeCheckAmountExclSurchageAndDiscount(EDIExportHandler_PT, SalesInvoiceHeader_PT, SalesInvoiceLine_PT, IsHandled);
        if not IsHandled then
            if SalesInvoiceLine_PT.Quantity * SalesInvoiceLine_PT."Unit Price" = 0 then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceLine_PT.FieldCaption(Quantity) + '*' + SalesInvoiceLine_PT.FieldCaption("Unit Price"), SalesInvoiceLine_PT.TableCaption(), SalesInvoiceLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Line Amount excl. Charge"));
            end;

        //Positionsbetrag (inkl. Zu-/Abschläge)
        IsHandled := false;
        OnCheckEDIInfoOnSlsInvLineOnBeforeCheckAmountInclSurchageAndDiscount(EDIExportHandler_PT, SalesInvoiceHeader_PT, SalesInvoiceLine_PT, IsHandled);
        if not IsHandled then
            if SalesInvoiceLine_PT."Line Amount" = 0 then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceLine_PT.FieldCaption("Line Amount"), SalesInvoiceLine_PT.TableCaption(), SalesInvoiceLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Line Amount incl. Charge"));
            end;

        //Lieferscheinnummer
        RecRef_L.GetTable(SalesInvoiceLine_PT);
        GetShipmentInformation(RecRef_L, OUTINVOICLine_LT."Delivery Receipt No.", OUTINVOICLine_LT."Shipment Date");
        IsHandled := false;
        OnCheckEDIInfoOnSlsInvLineOnBeforeCheckDeliveryReceiptNo(EDIExportHandler_PT, SalesInvoiceHeader_PT, SalesInvoiceLine_PT, OUTINVOICLine_LT, IsHandled);
        if not IsHandled then
            if OUTINVOICLine_LT."Delivery Receipt No." = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTINVOICLine_LT.FieldCaption("Delivery Receipt No."), SalesInvoiceLine_PT.TableCaption(), SalesInvoiceLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Delivery Receipt No."));
            end;

        //Lieferscheindatum
        if EDIMgt_PC.ConvertInternalDate(SalesInvoiceHeader_PT."Posting Date") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesInvoiceLine_PT.FieldCaption("BET FN GTIN Code"), SalesInvoiceLine_PT.TableCaption(), SalesInvoiceLine_PT."Line No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption(EAN));
        end;
        OnAfterCheckEDIInfoOnSlsInvLine(EDIExportHandler_PT, SalesInvoiceHeader_PT, SalesInvoiceLine_PT, EDIMgt_PC);
    end;

    procedure CheckEDIInfoOnSlsCrMemo(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        NoXInYErr: Label 'No %1 in %2 %3.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin
        //Check bevor das Dokument erstellt wird
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        CheckEDIInfoOnSlsCrMemoHeader(EDIExportHandler_PT, SalesCrMemoHeader_PT, EDIMgt_LC);

        //Zeilen überprüfen
        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetRange("Document No.", SalesCrMemoHeader_PT."No.");
        SalesCrMemoLine_LT.SetRange(Type, SalesCrMemoLine_LT.Type::Item);
        SalesCrMemoLine_LT.SetFilter(Quantity, '<>%1', 0);
        OnCheckEDIInfoOnSlsCrMemoAfterSalesCrMemoLineFilter(SalesCrMemoLine_LT);

        if SalesCrMemoLine_LT.FindSet() then
            repeat
                CheckEDIInfoOnSlsCrMemoLine(EDIExportHandler_PT, SalesCrMemoHeader_PT, SalesCrMemoLine_LT, EDIMgt_LC);
            until SalesCrMemoLine_LT.Next() = 0
        else begin
            //Keine Zeilen vorhanden
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoXInYErr, SalesCrMemoLine_LT.TableCaption(), SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    local procedure CheckEDIInfoOnSlsCrMemoHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; EDIMgt_PC: Codeunit "BET FN EDI Mgt"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        EDIPartnerCode_L: Code[10];
        CannotBeEarlierThanErr: Label '%1 (%2) cannot be earlier than %3 (%4).', Comment = '%1 %2 %3 %4';
        CannotBeEmptyErr: Label '%1 in %2 %3 cannot be empty', Comment = '%1 %2 %3';
        CannotBeFoundOrIsEmptyErr: Label '%1 cannot be found or is empty', Comment = '%1';
        ErrorText_L: Text;
        SkipCheckInvoiceRecipient: Boolean;
    begin
        EDIErrorCodesSetup_LT.Get();

        this.OnBeforeCheckEDIInfoOnSlsCrMemoHeader(EDIExportHandler_PT, SalesCrMemoHeader_PT);

        EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesCrMemoHeader_PT."Sell-to Customer No.", 0);
        EDIPartner_LT.Get(EDIPartnerCode_L);

        //Kopf Übertragung
        if GetINVOICReceiverFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L) = '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesCrMemoHeader_PT."Bill-to Customer No.", '', ErrorText_L);

        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("ID Receiver"));
        end;

        //Absender ID - Eigene GLN
        if EDIMgt_PC.GetSenderFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L) = '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("ID Sender"));
        end;

        //Kopfsatz
        //Belegnummer
        if SalesCrMemoHeader_PT."No." = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoHeader_PT.FieldCaption("No."), SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("No."));
        end;

        //Datum der Rechnung
        if EDIMgt_PC.ConvertInternalDate(SalesCrMemoHeader_PT."Posting Date") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoHeader_PT.FieldCaption("Posting Date"), SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("Invoice Date"));
        end;

        //GLN Käufer
        EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesCrMemoHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Customer"));
        end;

        //GLN Kreditor
        EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Vendor"));
        end;

        //GLN Warenempfänger
        if SalesCrMemoHeader_PT."Ship-to Code" <> '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesCrMemoHeader_PT."Sell-to Customer No.", SalesCrMemoHeader_PT."Ship-to Code", ErrorText_L)
        else
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesCrMemoHeader_PT."Sell-to Customer No.", '', ErrorText_L);

        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Consignee"));
        end;

        //GLN Rechnungsempfänger
        SkipCheckInvoiceRecipient := false;
        OnBeforeCheckInvoiceRecipientCrMemo(EDIPartner_LT, SalesCrMemoHeader_PT, SkipCheckInvoiceRecipient);
        if not SkipCheckInvoiceRecipient then begin
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesCrMemoHeader_PT."Bill-to Customer No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Invoice Recipient"));
            end;
        end;

        //GLN Rechnungssteller
        EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("GLN Invoicing Party"));
        end;

        //Währung, codiert
        if EDIMgt_PC.GetEDICurrency(SalesCrMemoHeader_PT."Currency Code") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTINVOICHeader_LT."Currency Code");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("Currency Code"));
        end;

        //Nettozahlungsziel, Datum
        if EDIMgt_PC.ConvertInternalDate(SalesCrMemoHeader_PT."Due Date") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoHeader_PT."Due Date", SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("Payment Target Date"));
        end else
            //Nettozahlungsziel in Tagen
            if (CalcDateDifference(SalesCrMemoHeader_PT."Due Date", SalesCrMemoHeader_PT."BET FN Value Date Date") < 0)
               and (EDIMgt_PC.ConvertInternalDate(SalesCrMemoHeader_PT."BET FN Value Date Date") = '')
            then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEarlierThanErr, OUTINVOICHeader_LT.FieldCaption("Valuta Date"), SalesCrMemoHeader_PT."BET FN Value Date Date", OUTINVOICHeader_LT.FieldCaption("Payment Target Date"), SalesCrMemoHeader_PT."Due Date");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeader_LT.FieldCaption("Payment Target Days"));
            end;

        //Extension
        CheckEDIInfoOnSlsCrMemoHeaderExtension(EDIExportHandler_PT, SalesCrMemoHeader_PT, EDIMgt_PC);

        //Prüfung Zu-/Abschlagsberechnung  - für Summensatz
        SalesCrMemoHeader_PT.CalcFields(Amount, "Amount Including VAT");
        GetResourcesFromSalesCrMemo(OUTINVOICHeader_LT, SalesCrMemoHeader_PT, ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        OnAfterCheckEDIInfoOnSlsCrMemoHeader(EDIExportHandler_PT, SalesCrMemoHeader_PT, EDIMgt_PC);
    end;

    local procedure CheckEDIInfoOnSlsCrMemoHeaderExtension(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        OUTINVOICHeaderExtension_LT: Record "BET FN OUT INVOIC Hdr Ext";
        CompanyInformation_LT: Record "Company Information";
        CannotBeEmptyErr: Label '%1 in %2 %3 cannot be empty', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin
        //Extension
        //Rechnungssteller Adresse
        CompanyInformation_LT.Get();
        if CompanyInformation_LT.Name = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT.Name, CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party Name 1"));
        end;

        if CompanyInformation_LT.Address = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT.Address, CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party Address"));
        end;

        if CompanyInformation_LT."Post Code" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT."Post Code", CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party Post Code"));
        end;

        if CompanyInformation_LT.City = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT.City, CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party City"));
        end;

        if CompanyInformation_LT."Country/Region Code" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, CompanyInformation_LT."Country/Region Code", CompanyInformation_LT.TableCaption(), '');
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoicing Party Country Code"));
        end;

        //Rechnungsempfänger Adresse
        if SalesCrMemoHeader_PT."Bill-to Name" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoHeader_PT."Bill-to Name", SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient Name 1"));
        end;

        if SalesCrMemoHeader_PT."Bill-to Address" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoHeader_PT."Bill-to Address", SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient Address"));
        end;

        if SalesCrMemoHeader_PT."Bill-to Post Code" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoHeader_PT."Bill-to Post Code", SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient Post Code"));
        end;

        if SalesCrMemoHeader_PT."Bill-to City" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoHeader_PT."Bill-to City", SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient City"));
        end;

        if SalesCrMemoHeader_PT."Bill-to Country/Region Code" = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoHeader_PT."Bill-to Country/Region Code", SalesCrMemoHeader_PT.TableCaption(), SalesCrMemoHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTINVOICHeaderExtension_LT.FieldCaption("Invoice Recipient Country Code"));
        end;
        OnAfterCheckEDIInfoOnSlsCrMemoHeaderExtension(EDIExportHandler_PT, SalesCrMemoHeader_PT, EDIMgt_PC);
    end;

    local procedure CheckEDIInfoOnSlsCrMemoLine(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; SalesCrMemoLine_PT: Record "Sales Cr.Memo Line"; EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        OUTINVOICLine_LT: Record "BET FN OUT INVOIC Line";
        RecRef_L: RecordRef;
        CannotBeEmptyErr: Label '%1 in %2 %3 cannot be empty', Comment = '%1 %2 %3';
        CannotBeFoundOrIsEmptyErr: Label '%1 in %2 %3 cannot be found or is empty.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        EDIErrorCodesSetup_LT.Get();

        //EAN
        IsHandled := false;
        OnCheckEDIInfoOnSlsCrLineOnBeforeCheckEANCode(EDIExportHandler_PT, SalesCrMemoHeader_PT, SalesCrMemoLine_PT, IsHandled);
        if not IsHandled then
            if SalesCrMemoLine_PT."BET FN GTIN Code" = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoLine_PT.FieldCaption("BET FN GTIN Code"), SalesCrMemoLine_PT.TableCaption(), SalesCrMemoLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption(EAN));
            end;

        //Berechnete Menge
        if SalesCrMemoLine_PT.Quantity = 0 then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoLine_PT.FieldCaption(Quantity), SalesCrMemoLine_PT.TableCaption(), SalesCrMemoLine_PT."Line No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Invoiced Quantity"));
        end;

        //Positionsbetrag (exkl. Zu-/Abschläge)
        IsHandled := false;
        OnCheckEDIInfoOnSlsCrLineOnBeforeCheckAmountExclSurchageAndDiscount(EDIExportHandler_PT, SalesCrMemoHeader_PT, SalesCrMemoLine_PT, IsHandled);
        if not IsHandled then
            if SalesCrMemoLine_PT.Quantity * SalesCrMemoLine_PT."Unit Price" = 0 then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoLine_PT.FieldCaption(Quantity) + '*' + SalesCrMemoLine_PT.FieldCaption("Unit Price"), SalesCrMemoLine_PT.TableCaption(), SalesCrMemoLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Line Amount excl. Charge"));
            end;

        //Masseinheit
        IsHandled := false;
        OnCheckEDIInfoOnSlsCrLineOnBeforeCheckUnitOfMeasure(EDIExportHandler_PT, SalesCrMemoHeader_PT, SalesCrMemoLine_PT, IsHandled);
        if not IsHandled then
            if EDIMgt_PC.GetEDIUnitOfMeasure(SalesCrMemoLine_PT."Unit of Measure Code") = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoLine_PT.FieldCaption("Unit of Measure Code"), SalesCrMemoLine_PT.TableCaption(), SalesCrMemoLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Unit of Measure"));
            end;

        //Nettopreis
        IsHandled := false;
        OnCheckEDIInfoOnSlsCrLineOnBeforeCheckUnitPrice(EDIExportHandler_PT, SalesCrMemoHeader_PT, SalesCrMemoLine_PT, IsHandled);
        if not IsHandled then
            if SalesCrMemoLine_PT."Unit Price" = 0 then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoLine_PT.FieldCaption("Unit Price"), SalesCrMemoLine_PT.TableCaption(), SalesCrMemoLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Net Price"));
            end;

        //Positionsbetrag (inkl. Zu-/Abschläge)
        IsHandled := false;
        OnCheckEDIInfoOnSlsCrLineOnBeforeCheckAmountInclSurchageAndDiscount(EDIExportHandler_PT, SalesCrMemoHeader_PT, SalesCrMemoLine_PT, IsHandled);
        if not IsHandled then
            if SalesCrMemoLine_PT."Line Amount" = 0 then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoLine_PT.FieldCaption("Line Amount"), SalesCrMemoLine_PT.TableCaption(), SalesCrMemoLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Line Amount incl. Charge"));
            end;

        //Lieferscheinnummer
        RecRef_L.GetTable(SalesCrMemoLine_PT);
        GetShipmentInformation(RecRef_L, OUTINVOICLine_LT."Delivery Receipt No.", OUTINVOICLine_LT."Shipment Date");
        IsHandled := false;
        OnCheckEDIInfoOnSlsCrLineOnBeforeCheckDeliveryReceiptNo(EDIExportHandler_PT, SalesCrMemoHeader_PT, SalesCrMemoLine_PT, OUTINVOICLine_LT, IsHandled);
        if not IsHandled then
            if OUTINVOICLine_LT."Delivery Receipt No." = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTINVOICLine_LT.FieldCaption("Delivery Receipt No."), SalesCrMemoLine_PT.TableCaption(), SalesCrMemoLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption("Delivery Receipt No."));
            end;

        //Lieferscheindatum
        if EDIMgt_PC.ConvertInternalDate(SalesCrMemoHeader_PT."Posting Date") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeEmptyErr, SalesCrMemoLine_PT.FieldCaption("BET FN GTIN Code"), SalesCrMemoLine_PT.TableCaption(), SalesCrMemoLine_PT."Line No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTINVOICLine_LT.FieldCaption(EAN));
        end;
        OnAfterCheckEDIInfoOnSlsCrMemoLine(EDIExportHandler_PT, SalesCrMemoHeader_PT, SalesCrMemoLine_PT, EDIMgt_PC);
    end;

    procedure CreateOUTINVOICFromSlsInvoice(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesInvoiceHeader_PT: Record "Sales Invoice Header")
    var
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        NextLineNo_L: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreateOUTINVOICFromSlsInvoice(EDIExportHandler_PT, SalesInvoiceHeader_PT, IsHandled);
        if IsHandled then
            exit;

        NextLineNo_L := 1;
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");
        SalesInvoiceLine_LT.SetFilter(Quantity, '<>%1', 0);
        SalesInvoiceLine_LT.SetRange(Type, SalesInvoiceLine_LT.Type::Item);
        OnCreateOUTINVOICFromSlsInvoiceAfterSalesInvoiceLineFilter(SalesInvoiceLine_LT);

        if SalesInvoiceLine_LT.FindSet(true) then begin
            CreateOUTINVOICHeaderFromSlsInvoiceHeader(OUTINVOICHeader_LT, SalesInvoiceHeader_PT, EDIExportHandler_PT);
            CreateOUTINVOICExtensionFromSlsInvoice(OUTINVOICHeader_LT, SalesInvoiceHeader_PT);
            repeat
                CreateOUTINVOICLineFromSlsInvoiceLine(OUTINVOICHeader_LT, NextLineNo_L, SalesInvoiceHeader_PT, SalesInvoiceLine_LT);
                NextLineNo_L += 1;
            until SalesInvoiceLine_LT.Next() = 0;
            OnCreateOUTINVOICFromSlsInvoiceAfterCreateOUTINVOICLineFromSlsInvoiceLine(OUTINVOICHeader_LT, SalesInvoiceHeader_PT);
        end;
    end;

    local procedure CreateOUTINVOICHeaderFromSlsInvoiceHeader(var OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ValutaDate_L: Date;
        ErrorText_L: Text;
        DueDate_L: Date;
    begin

        EDISetup_LT.Get();

        this.OnBeforeCreateOUTINVOICHeaderFromSlsInvoiceHeader(OUTINVOICHeader_PT, SalesInvoiceHeader_PT, EDIExportHandler_PT);

        //interne Felder
        OUTINVOICHeader_PT.Init();
        OUTINVOICHeader_PT."No." := '';
        OUTINVOICHeader_PT.Insert(true);

        OUTINVOICHeader_PT.Description := '';
        OUTINVOICHeader_PT."Creation Date" := WorkDate();
        OUTINVOICHeader_PT."Creation Time" := Time();

        OUTINVOICHeader_PT."Source Type" := Database::"Sales Invoice Header";
        OUTINVOICHeader_PT."Source No." := SalesInvoiceHeader_PT."No.";
        OUTINVOICHeader_PT."Source Subtype" := 0;
        OUTINVOICHeader_PT."Export Entry No." := EDIExportHandler_PT."Entry No.";
        OUTINVOICHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesInvoiceHeader_PT."Sell-to Customer No.", 0);

        //Kopfsatz Übertragung
        OUTINVOICHeader_PT."Record Key" := 'BTEINV';
        OUTINVOICHeader_PT."Message Name" := EDISetup_LT."INVOIC Message name";

        OUTINVOICHeader_PT."ID Receiver" := GetINVOICReceiverFromEdiPartnerCode(OUTINVOICHeader_PT."EDI Partner Code", ErrorText_L);
        if OUTINVOICHeader_PT."ID Receiver" = '' then
            OUTINVOICHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesInvoiceHeader_PT."Bill-to Customer No.", '', ErrorText_L);

        OUTINVOICHeader_PT."ID Sender" := EDIMgt_LC.GetSenderFromEdiPartnerCode(OUTINVOICHeader_PT."EDI Partner Code", ErrorText_L);
        if OUTINVOICHeader_PT."ID Sender" = '' then
            OUTINVOICHeader_PT."ID Sender" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        //Kopfsatz 1
        OUTINVOICHeader_PT."Record Key 2" := 'INVKOP';
        OUTINVOICHeader_PT."INVOIC Document Type" := '380';
        OUTINVOICHeader_PT."Invoice No." := SalesInvoiceHeader_PT."No.";
        OUTINVOICHeader_PT."Invoice Date" := EDIMgt_LC.ConvertInternalDate(SalesInvoiceHeader_PT."Posting Date");

        if SalesInvoiceHeader_PT."BET FN Value Date Date" = 0D then
            ValutaDate_L := SalesInvoiceHeader_PT."Posting Date"
        else
            ValutaDate_L := SalesInvoiceHeader_PT."BET FN Value Date Date";

        OUTINVOICHeader_PT."Valuta Date" := EDIMgt_LC.ConvertInternalDate(ValutaDate_L);

        OUTINVOICHeader_PT."Delivery Receipt No." := '';
        OUTINVOICHeader_PT."Customer Order No." := '';
        OUTINVOICHeader_PT."Invoice No. Ref. Credit Memo" := '';
        OUTINVOICHeader_PT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesInvoiceHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        OUTINVOICHeader_PT."VAT ID Customer" := EDIMgt_LC.GetVATID(1, SalesInvoiceHeader_PT."Sell-to Customer No.", false);
        OUTINVOICHeader_PT."GLN Vendor" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        OUTINVOICHeader_PT."VAT ID Vendor" := EDIMgt_LC.GetVATID(0, '', true);

        if SalesInvoiceHeader_PT."Ship-to Code" <> '' then
            OUTINVOICHeader_PT."GLN Consignee" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesInvoiceHeader_PT."Sell-to Customer No.", SalesInvoiceHeader_PT."Ship-to Code", ErrorText_L)
        else
            OUTINVOICHeader_PT."GLN Consignee" := OUTINVOICHeader_PT."GLN Customer";

        OUTINVOICHeader_PT."GLN Invoice Recipient" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesInvoiceHeader_PT."Bill-to Customer No.", '', ErrorText_L);
        OUTINVOICHeader_PT."VAT ID Invoice Recipient" := EDIMgt_LC.GetVATID(1, SalesInvoiceHeader_PT."Bill-to Customer No.", false);
        OUTINVOICHeader_PT."GLN Invoicing Party" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        OUTINVOICHeader_PT."VAT ID Invoicing Party" := EDIMgt_LC.GetVATID(0, '', true);
        OUTINVOICHeader_PT."VAT %" := '';
        OUTINVOICHeader_PT."Currency Code" := EDIMgt_LC.GetEDICurrency(SalesInvoiceHeader_PT."Currency Code");

        OUTINVOICHeader_PT."Transport Type Code" := '';
        OUTINVOICHeader_PT."Means of Transport Type Code" := '';
        OUTINVOICHeader_PT."Carrier Name" := '';
        OUTINVOICHeader_PT."Shipment Methods INCOTERMS" := '';

        //Zu-/Abschlagskennzeichen - Felder füllen
        GetResourcesFromSalesInvoice(OUTINVOICHeader_PT, SalesInvoiceHeader_PT, ErrorText_L);

        //Discount 1 - Felder nur füllen wenn Discount <> 0
        if SalesInvoiceHeader_PT."Payment Discount %" <> 0 then begin
            OUTINVOICHeader_PT."No. of Days for Discount 1" := Format(CalcDateDifference(SalesInvoiceHeader_PT."Pmt. Discount Date", ValutaDate_L));
            OUTINVOICHeader_PT."Discount % 1" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceHeader_PT."Payment Discount %"), 1, MaxStrLen(OUTINVOICHeader_PT."Discount % 1"));
            OUTINVOICHeader_PT."Discount Date 1" := EDIMgt_LC.ConvertInternalDate(SalesInvoiceHeader_PT."Pmt. Discount Date");
            OUTINVOICHeader_PT."Discount Amount 1" := '';
        end;

        OUTINVOICHeader_PT."No. of Days for Discount 2" := '';
        OUTINVOICHeader_PT."Discount % 2" := '';
        OUTINVOICHeader_PT."Discount Date 2" := '';
        OUTINVOICHeader_PT."Discount Amount 2" := '';

        DueDate_L := SalesInvoiceHeader_PT."Due Date";
        OnFindDueDateForSlsInv(SalesInvoiceHeader_PT, DueDate_L);
        OUTINVOICHeader_PT."Payment Target Days" := Format(CalcDateDifference(DueDate_L, ValutaDate_L));
        OUTINVOICHeader_PT."Payment Target Date" := EDIMgt_LC.ConvertInternalDate(DueDate_L);
        OUTINVOICHeader_PT."Valuta Days" := Format(CalcDateDifference(ValutaDate_L, SalesInvoiceHeader_PT."Document Date"));
        OUTINVOICHeader_PT."Bank Statement Number" := '';

        //Summensatz
        SalesInvoiceHeader_PT.CalcFields(Amount, "Amount Including VAT");
        OUTINVOICHeader_PT."Record Key 3" := 'INVSUM';
        OUTINVOICHeader_PT."Line Amount Sum" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceHeader_PT.Amount -
                                                                               OUTINVOICHeader_PT."Charge Amount 1 (internal)" -
                                                                               OUTINVOICHeader_PT."Charge Amount 2 (internal)" -
                                                                               OUTINVOICHeader_PT."Charge Amount 3 (internal)")
                                                        , 1, MaxStrLen(OUTINVOICHeader_PT."Line Amount Sum"));
        OUTINVOICHeader_PT."Charge Amount Sum" := CopyStr(EDIMgt_LC.ConvertInternalPrice(OUTINVOICHeader_PT."Charge Amount 1 (internal)" +
                                                                                 OUTINVOICHeader_PT."Charge Amount 2 (internal)" +
                                                                                 OUTINVOICHeader_PT."Charge Amount 3 (internal)")
                                                        , 1, MaxStrLen(OUTINVOICHeader_PT."Charge Amount Sum"));
        OUTINVOICHeader_PT."VAT Base Amount" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceHeader_PT.Amount), 1, MaxStrLen(OUTINVOICHeader_PT."VAT Base Amount"));
        OUTINVOICHeader_PT."VAT Amount Sum" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceHeader_PT."Amount Including VAT" - SalesInvoiceHeader_PT.Amount), 1, MaxStrLen(OUTINVOICHeader_PT."VAT Amount Sum"));
        OUTINVOICHeader_PT."Payable Amount" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceHeader_PT."Amount Including VAT"), 1, MaxStrLen(OUTINVOICHeader_PT."Payable Amount"));
        OUTINVOICHeader_PT."Discount Base Amount" := '';
        OUTINVOICHeader_PT."VAT % 1" := '';
        OUTINVOICHeader_PT."Line Amount Sum VAT % 1" := '';
        OUTINVOICHeader_PT."VAT Amount Sum VAT % 1" := '';
        OUTINVOICHeader_PT."Charge Amount Sum VAT % 1" := '';
        OUTINVOICHeader_PT."VAT % 2" := '';
        OUTINVOICHeader_PT."Line Amount Sum VAT % 2" := '';
        OUTINVOICHeader_PT."VAT Amount Sum VAT % 2" := '';
        OUTINVOICHeader_PT."Charge Amount Sum VAT % 2" := '';
        OUTINVOICHeader_PT."Electronic Signature" := '';
        OUTINVOICHeader_PT."Taxable Amount VAT % 1" := '';
        OUTINVOICHeader_PT."Taxable Amount VAT % 2" := '';
        OnAfterCreateOUTINVOICHeaderFromSlsInvoiceHeaderOnBeforeModifyHeader(OUTINVOICHeader_PT, SalesInvoiceHeader_PT);
        OUTINVOICHeader_PT.Modify();
    end;

    local procedure CreateOUTINVOICLineFromSlsInvoiceLine(OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; NextLineNo_P: Integer; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; SalesInvoiceLine_PT: Record "Sales Invoice Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EDIChargeSign_LT: Record "BET FN EDI Charge Sign";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTINVOICLine_LT: Record "BET FN OUT INVOIC Line";
        Item_LT: Record Item;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_L: RecordRef;
    begin
        OUTINVOICLine_LT.Init();
        OUTINVOICLine_LT."Document No." := OUTINVOICHeader_PT."No.";
        OUTINVOICLine_LT."Line No." := NextLineNo_P * 10000;
        OUTINVOICLine_LT.Insert();

        OUTINVOICLine_LT."Source No." := SalesInvoiceLine_PT."No.";
        OUTINVOICLine_LT."Source Subtype" := 0;
        OUTINVOICLine_LT."Source Type" := Database::"Sales Invoice Line";
        OUTINVOICLine_LT."Source Line No." := SalesInvoiceLine_PT."Line No.";

        if SalesInvoiceLine_PT.Type = SalesInvoiceLine_PT.Type::Item then begin
            Item_LT.Get(SalesInvoiceLine_PT."No.");
            if not ColoursAssigned_LT.Get(SalesInvoiceLine_PT."No.", SalesInvoiceLine_PT."BET FN Colour") then begin
                ColoursAssigned_LT.Init();
                ColoursAssigned_LT."Colour Description" := SalesInvoiceLine_PT."BET FN Colour Description";
            end;
        end;

        OUTINVOICLine_LT."Record Key" := 'INVPOS';
        OUTINVOICLine_LT."Position No." := Format(NextLineNo_P);
        OUTINVOICLine_LT."Flag Main-/Sub Item" := '';
        OUTINVOICLine_LT.EAN := CopyStr(SalesInvoiceLine_PT."BET FN GTIN Code", 1, MaxStrLen(OUTINVOICLine_LT.EAN));
        OUTINVOICLine_LT."Vendor Item No." := SalesInvoiceLine_PT."No.";
        OUTINVOICLine_LT."Customer Item No." := CopyStr(SalesInvoiceLine_PT."Item Reference No.", 1, MaxStrLen(OUTINVOICLine_LT."Customer Item No."));
        OUTINVOICLine_LT.Size := EDIMgt_LC.CreateSizeString(SalesInvoiceLine_PT."BET FN Size Run", SalesInvoiceLine_PT."BET FN Size");
        OUTINVOICLine_LT.Colour := SalesInvoiceLine_PT."BET FN Colour";
        OUTINVOICLine_LT."Colour Description" := CopyStr(ColoursAssigned_LT."Colour Description", 1, MaxStrLen(OUTINVOICLine_LT."Colour Description"));
        OUTINVOICLine_LT."Item Description" := CopyStr(Item_LT.Description, 1, MaxStrLen(OUTINVOICLine_LT."Item Description"));
        OUTINVOICLine_LT."Tariff No." := '';
        OUTINVOICLine_LT."Product Group Code" := SalesInvoiceLine_PT."Item Category Code";
        OUTINVOICLine_LT."Invoiced Quantity" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(SalesInvoiceLine_PT.Quantity), 1, MaxStrLen(OUTINVOICLine_LT."Invoiced Quantity"));
        if SalesInvoiceLine_PT.Type = SalesInvoiceLine_PT.Type::Item then
            OUTINVOICLine_LT."Unit of Measure" := EDIMgt_LC.GetEDIUnitOfMeasure(SalesInvoiceLine_PT."Unit of Measure Code");
        OUTINVOICLine_LT."Not Invoiced Quantity" := '';
        OUTINVOICLine_LT."Net Weight" := EDIMgt_LC.ConvertInternalWeight(SalesInvoiceLine_PT."Net Weight");
        OUTINVOICLine_LT."Origin Country Code" := EDIMgt_LC.GetEDICountry(Item_LT."Country/Region of Origin Code");
        OUTINVOICLine_LT."Tariff Regulation Type" := '';
        OUTINVOICLine_LT."Discount Code" := '';
        if not SalesInvoiceHeader_PT."Prices Including VAT" then
            OUTINVOICLine_LT."Net Price" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceLine_PT."Unit Price"), 1, MaxStrLen(OUTINVOICLine_LT."Net Price"))
        else
            OUTINVOICLine_LT."Gross Price" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceLine_PT."Unit Price"), 1, MaxStrLen(OUTINVOICLine_LT."Gross Price"));
        OUTINVOICLine_LT."Line Amount excl. Charge" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceLine_PT.Quantity * SalesInvoiceLine_PT."Unit Price"), 1, MaxStrLen(OUTINVOICLine_LT."Line Amount excl. Charge"));
        OUTINVOICLine_LT."Line Amount incl. Charge" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceLine_PT."Line Amount"), 1, MaxStrLen(OUTINVOICLine_LT."Line Amount incl. Charge"));

        RecRef_L.GetTable(SalesInvoiceLine_PT);
        GetShipmentInformation(RecRef_L, OUTINVOICLine_LT."Delivery Receipt No.", OUTINVOICLine_LT."Shipment Date");

        OUTINVOICLine_LT."Customer Order No." := SalesInvoiceHeader_PT."External Document No.";

        if SalesInvoiceLine_PT."Line Discount Amount" <> 0 then begin
            EDISetup_LT.Get();
            OUTINVOICLine_LT."Charge Sign 1" := EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign");
            OUTINVOICLine_LT."Calculation Sequence Index 1" := '';
            OUTINVOICLine_LT."Charge % 1" := '';
            OUTINVOICLine_LT."Charge Amount 1" := CopyStr(EDIMgt_LC.ConvertInternalPrice(-SalesInvoiceLine_PT."Line Discount Amount"), 1, MaxStrLen(OUTINVOICLine_LT."Charge Amount 1"));
            ;
        end else begin
            OUTINVOICLine_LT."Charge Sign 1" := '';
            OUTINVOICLine_LT."Calculation Sequence Index 1" := '';
            OUTINVOICLine_LT."Charge % 1" := '';
            OUTINVOICLine_LT."Charge Amount 1" := '';
        end;

        OUTINVOICLine_LT."Charge Sign 2" := '';
        OUTINVOICLine_LT."Calculation Sequence Index 2" := '';
        OUTINVOICLine_LT."Charge % 2" := '';
        OUTINVOICLine_LT."Charge Amount 2" := '';
        OUTINVOICLine_LT."Charge Sign 3" := '';
        OUTINVOICLine_LT."Calculation Sequence Index 3" := '';
        OUTINVOICLine_LT."Charge % 3" := '';
        OUTINVOICLine_LT."Charge Amount 3" := '';
        OUTINVOICLine_LT."Order Response No." := '';
        OUTINVOICLine_LT."Vendor Order No." := SalesInvoiceLine_PT."Order No.";
        OUTINVOICLine_LT."VAT %" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesInvoiceLine_PT."VAT %"), 1, MaxStrLen(OUTINVOICLine_LT."VAT %"));
        OUTINVOICLine_LT."Performance Date" := '';
        OUTINVOICLine_LT."Salesreport No." := '';
        OUTINVOICLine_LT."Posting Date" := EDIMgt_LC.ConvertInternalDate(SalesInvoiceLine_PT."BET FN Order Date");
        OUTINVOICLine_LT."Order Date" := EDIMgt_LC.ConvertInternalDate(SalesInvoiceLine_PT."BET FN Order Date");
        OUTINVOICLine_LT."Answer Date" := '';

        OUTINVOICLine_LT."RECADV No." := '';
        OUTINVOICLine_LT."RECADV Date" := '';
        OUTINVOICLine_LT."INVRPT No." := '';
        OUTINVOICLine_LT."INVRPT Date" := '';
        OUTINVOICLine_LT."DESADV No." := '';
        OUTINVOICLine_LT."DESADV Date" := '';
        OUTINVOICLine_LT."Serial No." := '';
        OUTINVOICLine_LT."Assortment Classification" := '';
        OUTINVOICLine_LT."Charge No." := '';
        OUTINVOICLine_LT."Campaign Item" := '';
        OUTINVOICLine_LT."Invoice Unit of Measure" := '';
        OUTINVOICLine_LT."Consumption Unit of Measure" := '';
        OUTINVOICLine_LT."Size Description" := '';
        OUTINVOICLine_LT."Quantity Shipped" := '';
        OUTINVOICLine_LT."Recommended Sales Price" := '';
        OUTINVOICLine_LT."Free Text" := '';
        OUTINVOICLine_LT."Order Position No." := '';
        OnAfterCreateOUTINVOICLineFromSlsInvoiceLineOnBeforeModifyLine(OUTINVOICHeader_PT, OUTINVOICLine_LT, SalesInvoiceHeader_PT, SalesInvoiceLine_PT);
        OUTINVOICLine_LT.Modify();
    end;

    local procedure CreateOUTINVOICExtensionFromSlsInvoice(OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; SalesInvoiceHeader_PT: Record "Sales Invoice Header")
    var
        OUTINVOICHeaderExtension_LT: Record "BET FN OUT INVOIC Hdr Ext";
        CompanyInformation_LT: Record "Company Information";
        BillToCustomer_LT: Record Customer;
        SellToCustomer_LT: Record Customer;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
    begin
        this.OnBeforeCreateOUTINVOICExtensionFromSlsInvoice(OUTINVOICHeader_PT, SalesInvoiceHeader_PT);

        BillToCustomer_LT.Get(SalesInvoiceHeader_PT."Bill-to Customer No.");
        SellToCustomer_LT.Get(SalesInvoiceHeader_PT."Sell-to Customer No.");
        CompanyInformation_LT.Get();

        OUTINVOICHeaderExtension_LT.Init();
        OUTINVOICHeaderExtension_LT."No." := OUTINVOICHeader_PT."No.";
        OUTINVOICHeaderExtension_LT.Insert(true);

        OUTINVOICHeaderExtension_LT."Source No." := OUTINVOICHeader_PT."Source No.";
        OUTINVOICHeaderExtension_LT."Source Subtype" := OUTINVOICHeader_PT."Source Subtype";
        OUTINVOICHeaderExtension_LT."SourceType" := Enum::"BET FN EDI OUT INVOIC SrcType".FromInteger(OUTINVOICHeader_PT."Source Type");

        //1 - 10
        OUTINVOICHeaderExtension_LT."Record Key" := 'INVKO2';
        OUTINVOICHeaderExtension_LT."Invoicing Party Name 1" := CopyStr(CompanyInformation_LT.Name, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Name 1"));
        OUTINVOICHeaderExtension_LT."Invoicing Party Name 2" := CopyStr(CompanyInformation_LT."Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Name 2"));
        OUTINVOICHeaderExtension_LT."Invoicing Party Name 3" := '';
        OUTINVOICHeaderExtension_LT."Invoicing Party Address" := CopyStr(CompanyInformation_LT.Address, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Address"));
        OUTINVOICHeaderExtension_LT."Invoicing Party Post Code" := CopyStr(CompanyInformation_LT."Post Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoicing Party Post Code"));
        OUTINVOICHeaderExtension_LT."Invoicing Party City" := CopyStr(CompanyInformation_LT.City, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient City"));
        OUTINVOICHeaderExtension_LT."Invoicing Party Country Code" := CopyStr(CompanyInformation_LT."Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoicing Party Country Code"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient Name 1" := CopyStr(SalesInvoiceHeader_PT."Bill-to Name", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Name 1"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient Name 2" := CopyStr(SalesInvoiceHeader_PT."Bill-to Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Name 2"));

        //11 - 20
        OUTINVOICHeaderExtension_LT."Invoice Recipient Name 3" := '';
        OUTINVOICHeaderExtension_LT."Invoice Recipient Address" := CopyStr(SalesInvoiceHeader_PT."Bill-to Address", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Address"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient Post Code" := CopyStr(SalesInvoiceHeader_PT."Bill-to Post Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Post Code"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient City" := CopyStr(SalesInvoiceHeader_PT."Bill-to City", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient City"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient Country Code" := CopyStr(SalesInvoiceHeader_PT."Bill-to Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Country Code"));
        OUTINVOICHeaderExtension_LT."Accounting Period" := '';
        OUTINVOICHeaderExtension_LT."Regulation Method" := '';
        OUTINVOICHeaderExtension_LT."Performing Party Code" := '';
        OUTINVOICHeaderExtension_LT."Charge Reduction Code" := '';
        OUTINVOICHeaderExtension_LT."Charge Reduction Free Text" := '';

        //21 - 30
        OUTINVOICHeaderExtension_LT."Sign Intra-Community Shipment" := '';
        OUTINVOICHeaderExtension_LT."Sign Inventory Correction" := '';
        OUTINVOICHeaderExtension_LT."Delivery Receipt Date" := '';
        OUTINVOICHeaderExtension_LT."Delivery Report No." := '';
        OUTINVOICHeaderExtension_LT."Delivery Report Date" := '';
        OUTINVOICHeaderExtension_LT."Invoice List No." := '';
        OUTINVOICHeaderExtension_LT."Invoice List Date" := '';
        OUTINVOICHeaderExtension_LT."Contract No." := '';
        OUTINVOICHeaderExtension_LT."Contract Date" := '';
        OUTINVOICHeaderExtension_LT."Credit Memo Date" := '';

        //31 - 40
        OUTINVOICHeaderExtension_LT."Return Order No." := '';
        OUTINVOICHeaderExtension_LT."Return Order Date" := '';
        OUTINVOICHeaderExtension_LT."Referring Document No." := '';
        OUTINVOICHeaderExtension_LT."Referring Document Date" := '';
        OUTINVOICHeaderExtension_LT."Return Shipment No." := '';
        OUTINVOICHeaderExtension_LT."Return Shipment Date" := '';
        OUTINVOICHeaderExtension_LT."Vendor Customer No." := SalesInvoiceHeader_PT."Sell-to Customer No.";
        OUTINVOICHeaderExtension_LT."Internal Customer No." := SellToCustomer_LT."Our Account No.";
        OUTINVOICHeaderExtension_LT."Vendor Invoice Recipient No." := SalesInvoiceHeader_PT."Bill-to Customer No.";
        OUTINVOICHeaderExtension_LT."Internal Invoice Recipient No." := BillToCustomer_LT."Our Account No.";

        //41 - 50
        OUTINVOICHeaderExtension_LT."Consignee Name 1" := CopyStr(SalesInvoiceHeader_PT."Ship-to Name", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Consignee Name 1"));
        OUTINVOICHeaderExtension_LT."Consignee Name 2" := CopyStr(SalesInvoiceHeader_PT."Ship-to Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Consignee Name 2"));
        OUTINVOICHeaderExtension_LT."Consignee Name 3" := '';
        OUTINVOICHeaderExtension_LT."Consignee Address" := CopyStr(SalesInvoiceHeader_PT."Ship-to Address", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Consignee Address"));
        OUTINVOICHeaderExtension_LT."Consignee Post Code" := CopyStr(SalesInvoiceHeader_PT."Ship-to Post Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Consignee Post Code"));
        OUTINVOICHeaderExtension_LT."Consignee City" := CopyStr(SalesInvoiceHeader_PT."Ship-to City", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Consignee City"));
        OUTINVOICHeaderExtension_LT."Consignee Country Code" := CopyStr(SalesInvoiceHeader_PT."Ship-to Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Consignee Country Code"));
        OUTINVOICHeaderExtension_LT."Ship-to Aux. ID" := '';
        OUTINVOICHeaderExtension_LT."Vendor System Customer No." := '';
        OUTINVOICHeaderExtension_LT."Purchase Department" := '';

        //51 - 60
        OUTINVOICHeaderExtension_LT."Ship-to Contact" := '';
        OUTINVOICHeaderExtension_LT."GLN End Recipient" := '';
        OUTINVOICHeaderExtension_LT."End Recipient Name 1" := CopyStr(SalesInvoiceHeader_PT."Sell-to Customer Name", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient Name 1"));
        OUTINVOICHeaderExtension_LT."End Recipient Name 2" := CopyStr(SalesInvoiceHeader_PT."Sell-to Customer Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient Name 2"));
        OUTINVOICHeaderExtension_LT."End Recipient Name 3" := '';
        OUTINVOICHeaderExtension_LT."End Recipient Address" := CopyStr(SalesInvoiceHeader_PT."Sell-to Address", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient Address"));
        OUTINVOICHeaderExtension_LT."End Recipient Post Code" := SalesInvoiceHeader_PT."Sell-to Post Code";
        OUTINVOICHeaderExtension_LT."End Recipient City" := CopyStr(SalesInvoiceHeader_PT."Sell-to City", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient City"));
        OUTINVOICHeaderExtension_LT."End Recipient Country Code" := CopyStr(SalesInvoiceHeader_PT."Sell-to Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient Country Code"));
        OUTINVOICHeaderExtension_LT."End Recipient Aux. ID" := '';

        //61 - 70
        OUTINVOICHeaderExtension_LT."Business Letter Details" := '';
        OUTINVOICHeaderExtension_LT."Customer Vendor No." := BillToCustomer_LT."Our Account No.";
        OUTINVOICHeaderExtension_LT."GLN Payment Recipient" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        OUTINVOICHeaderExtension_LT."Payment Recipient Name 1" := CopyStr(CompanyInformation_LT.Name, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Name 1"));
        OUTINVOICHeaderExtension_LT."Payment Recipient Name 2" := CopyStr(CompanyInformation_LT."Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Name 2"));
        OUTINVOICHeaderExtension_LT."Payment Recipient Name 3" := '';
        OUTINVOICHeaderExtension_LT."Payment Recipient Address" := CopyStr(CompanyInformation_LT.Address, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Address"));
        OUTINVOICHeaderExtension_LT."Payment Recipient Post Code" := CopyStr(CompanyInformation_LT."Post Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Post Code"));
        OUTINVOICHeaderExtension_LT."Payment Recipient City" := CopyStr(CompanyInformation_LT.City, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient City"));
        OUTINVOICHeaderExtension_LT."Payment Recipient Country Code" := CopyStr(CompanyInformation_LT."Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Country Code"));

        //71 - 77
        OUTINVOICHeaderExtension_LT."Payment Recipient Aux. ID" := '';
        OUTINVOICHeaderExtension_LT."VAT ID Payment Recipient" := CompanyInformation_LT."VAT Registration No.";
        OUTINVOICHeaderExtension_LT."GLN Shipment Point" := '';
        OUTINVOICHeaderExtension_LT."Base Amount Document Cond. 1" := '';
        OUTINVOICHeaderExtension_LT."Base Amount Document Cond. 2" := '';
        OUTINVOICHeaderExtension_LT."Base Amount Document Cond. 3" := '';
        OUTINVOICHeaderExtension_LT."Free Text" := '';
        OnAfterCreateOUTINVOICExtensionFromSlsInvoiceOnBeforeModifyExtension(OUTINVOICHeader_PT, SalesInvoiceHeader_PT, OUTINVOICHeaderExtension_LT);
        OUTINVOICHeaderExtension_LT.Modify();
    end;

    local procedure GetResourcesFromSalesInvoice(var OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var ErrorText_P: Text)
    var
        TempEDIChargeSign_LTT: Record "BET FN EDI Charge Sign" temporary;
        EDISetup_LT: Record "BET FN EDI Setup";
        Resource_LT: Record Resource;
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ChargeIndex_L: Integer;
        CannotBeEmptyErr: Label '%1 in %2 cannot be empty.', Comment = '%1 %2';
        NotDefinedForExportErr: Label '%1 %2 in %3 %4 %5 is not defined for export', Comment = '%1 %2 %3 %4 %5';
        NotMoreThanThreeChargeTypesAllowedErr: Label 'Not more then 3 Charge Types allowed';
        IsHandled: Boolean;
        ExitProcedure: Boolean;
    begin
        TempEDIChargeSign_LTT.Reset();
        TempEDIChargeSign_LTT.DeleteAll();

        //1. Kopfrabatt
        SalesInvoiceHeader_PT.CalcFields("Invoice Discount Amount");
        if SalesInvoiceHeader_PT."Invoice Discount Amount" <> 0 then begin
            EDISetup_LT.Get();
            if EDISetup_LT."Discount Charge Sign" = '' then begin
                ErrorText_P := StrSubstNo(CannotBeEmptyErr, EDISetup_LT.FieldCaption("Discount Charge Sign"), EDISetup_LT.TableCaption());
                exit;
            end;
            if not UpdateChargeSignBuffer(EDISetup_LT."Discount Charge Sign", -SalesInvoiceHeader_PT."Invoice Discount Amount", TempEDIChargeSign_LTT, ErrorText_P) then
                exit;
        end;

        //2. Ressourcen aus Zeilen
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");
        SalesInvoiceLine_LT.SetFilter(Type, '<>%1', SalesInvoiceLine_LT.Type::Item);
        IsHandled := false;
#pragma warning disable AL0432
        OnGetResourcesFromSalesInvoiceBeforeGetResourceFromLines(TempEDIChargeSign_LTT, SalesInvoiceLine_LT, ErrorText_P, IsHandled);
#pragma warning restore AL0432
        OnGetResFromSalesInvBeforeGetResFromLines(TempEDIChargeSign_LTT, SalesInvoiceLine_LT, ErrorText_P, IsHandled);
        if IsHandled and (ErrorText_P <> '') then
            exit;
        if not IsHandled then
            if SalesInvoiceLine_LT.FindSet() then
                repeat
                    if SalesInvoiceLine_LT.Type <> SalesInvoiceLine_LT.Type::" " then
                        if SalesInvoiceLine_LT.Type = SalesInvoiceLine_LT.Type::Resource then begin
                            Resource_LT.Get(SalesInvoiceLine_LT."No.");
                            ExitProcedure := false;
                            OnAfterGetResourceFromSalesInvoiceLine(SalesInvoiceLine_LT, Resource_LT, ErrorText_P, ExitProcedure);
                            if ExitProcedure then
                                exit;
                            if not UpdateChargeSignBuffer(Resource_LT."BET FN EDI Charge Sign Code", SalesInvoiceLine_LT."Line Amount", TempEDIChargeSign_LTT, ErrorText_P) then
                                exit;
                        end else
                            if (SalesInvoiceLine_LT.Quantity <> 0) or (SalesInvoiceLine_LT."Line Amount" <> 0) then begin
                                ErrorText_P := StrSubstNo(NotDefinedForExportErr, SalesInvoiceLine_LT.FieldCaption(Type), SalesInvoiceLine_LT.Type, SalesInvoiceLine_LT.TableCaption(), SalesInvoiceLine_LT."Document No.", SalesInvoiceLine_LT."Line No.");
                                exit;
                            end;
                until SalesInvoiceLine_LT.Next() = 0;

        TempEDIChargeSign_LTT.Reset();
        if TempEDIChargeSign_LTT.FindSet() then begin
            Clear(ChargeIndex_L);
            repeat
                ChargeIndex_L += 1;
                case ChargeIndex_L of
                    1:
                        begin
                            OUTINVOICHeader_PT."Charge Sign 1" := TempEDIChargeSign_LTT."Charge Sign";
                            OUTINVOICHeader_PT."Calculation Sequence Index 1" := '';
                            OUTINVOICHeader_PT."Charge % 1" := '';
                            OUTINVOICHeader_PT."Charge Amount 1" := CopyStr(EDIMgt_LC.ConvertInternalPrice(TempEDIChargeSign_LTT."Decimal Buffer"), 1, MaxStrLen(OUTINVOICHeader_PT."Charge Amount 1"));
                            OUTINVOICHeader_PT."Charge Amount 1 (internal)" := TempEDIChargeSign_LTT."Decimal Buffer";
                        end;
                    2:
                        begin
                            OUTINVOICHeader_PT."Charge Sign 2" := TempEDIChargeSign_LTT."Charge Sign";
                            OUTINVOICHeader_PT."Calculation Sequence Index 2" := '';
                            OUTINVOICHeader_PT."Charge % 2" := '';
                            OUTINVOICHeader_PT."Charge Amount 2" := CopyStr(EDIMgt_LC.ConvertInternalPrice(TempEDIChargeSign_LTT."Decimal Buffer"), 1, MaxStrLen(OUTINVOICHeader_PT."Charge Amount 2"));
                            ;
                            OUTINVOICHeader_PT."Charge Amount 2 (internal)" := TempEDIChargeSign_LTT."Decimal Buffer";
                        end;
                    3:
                        begin
                            OUTINVOICHeader_PT."Charge Sign 3" := TempEDIChargeSign_LTT."Charge Sign";
                            OUTINVOICHeader_PT."Calculation Sequence Index 3" := '';
                            OUTINVOICHeader_PT."Charge % 3" := '';
                            OUTINVOICHeader_PT."Charge Amount 3" := CopyStr(EDIMgt_LC.ConvertInternalPrice(TempEDIChargeSign_LTT."Decimal Buffer"), 1, MaxStrLen(OUTINVOICHeader_PT."Charge Amount 3"));
                            OUTINVOICHeader_PT."Charge Amount 3 (internal)" := TempEDIChargeSign_LTT."Decimal Buffer";
                        end;
                    else begin
                        ErrorText_P := NotMoreThanThreeChargeTypesAllowedErr;
                        exit;
                    end;
                end;
            until TempEDIChargeSign_LTT.Next() = 0;
        end;
    end;

    procedure CreateOUTINVOICFromSlsCrMemo(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    var
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        NextLineNo_L: Integer;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreateOUTINVOICFromSlsCrMemo(EDIExportHandler_PT, SalesCrMemoHeader_PT, IsHandled);
        if IsHandled then
            exit;

        NextLineNo_L := 1;
        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetRange("Document No.", SalesCrMemoHeader_PT."No.");
        SalesCrMemoLine_LT.SetFilter(Quantity, '<>%1', 0);
        SalesCrMemoLine_LT.SetRange(Type, SalesCrMemoLine_LT.Type::Item);
        OnCreateOUTINVOICFromSlsCrMemoAfterSalesCrMemoLineFilter(SalesCrMemoLine_LT);

        if SalesCrMemoLine_LT.FindSet(true) then begin
            CreateOUTINVOICHeaderFromSlsCrMemoHeader(OUTINVOICHeader_LT, SalesCrMemoHeader_PT, EDIExportHandler_PT);
            CreateOUTINVOICExtensionFromSlsCrMemo(OUTINVOICHeader_LT, SalesCrMemoHeader_PT);
            repeat
                CreateOUTINVOICLineFromSlsCrMemoLine(OUTINVOICHeader_LT, NextLineNo_L, SalesCrMemoHeader_PT, SalesCrMemoLine_LT);
                NextLineNo_L += 1;
            until SalesCrMemoLine_LT.Next() = 0;
            OnCreateOUTINVOICFromSlsCrMemoAfterCreateOUTINVOICLineFromSlsCrMemoLine(OUTINVOICHeader_LT, SalesCrMemoHeader_PT);
        end;
    end;

    local procedure CreateOUTINVOICHeaderFromSlsCrMemoHeader(var OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; var EDIExportHandler_LT: Record "BET FN EDI Export Handler")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ValutaDate_L: Date;
        ErrorText_L: Text;
        DueDate_L: Date;
    begin
        this.OnBeforeCreateOUTINVOICHeaderFromSlsCrMemoHeader(OUTINVOICHeader_PT, SalesCrMemoHeader_PT, EDIExportHandler_LT);

        EDISetup_LT.Get();

        //interne Felder
        OUTINVOICHeader_PT.Init();
        OUTINVOICHeader_PT."No." := '';
        OUTINVOICHeader_PT.Insert(true);

        OUTINVOICHeader_PT.Description := '';
        OUTINVOICHeader_PT."Creation Date" := WorkDate();
        OUTINVOICHeader_PT."Creation Time" := Time();

        OUTINVOICHeader_PT."Source Type" := Database::"Sales Cr.Memo Header";
        OUTINVOICHeader_PT."Source No." := SalesCrMemoHeader_PT."No.";
        OUTINVOICHeader_PT."Source Subtype" := 0;
        OUTINVOICHeader_PT."Export Entry No." := EDIExportHandler_LT."Entry No.";
        OUTINVOICHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesCrMemoHeader_PT."Sell-to Customer No.", 0);

        //Kopfsatz Übertragung
        OUTINVOICHeader_PT."Record Key" := 'BTEINV';
        OUTINVOICHeader_PT."Message Name" := EDISetup_LT."INVOIC Message name";

        OUTINVOICHeader_PT."ID Receiver" := GetINVOICReceiverFromEdiPartnerCode(OUTINVOICHeader_PT."EDI Partner Code", ErrorText_L);
        if OUTINVOICHeader_PT."ID Receiver" = '' then
            OUTINVOICHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesCrMemoHeader_PT."Bill-to Customer No.", '', ErrorText_L);

        OUTINVOICHeader_PT."ID Sender" := EDIMgt_LC.GetSenderFromEdiPartnerCode(OUTINVOICHeader_PT."EDI Partner Code", ErrorText_L);
        if OUTINVOICHeader_PT."ID Sender" = '' then
            OUTINVOICHeader_PT."ID Sender" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        //Kopfsatz 1
        OUTINVOICHeader_PT."Record Key 2" := 'INVKOP';
        OUTINVOICHeader_PT."INVOIC Document Type" := '381';
        OUTINVOICHeader_PT."Invoice No." := SalesCrMemoHeader_PT."No.";
        OUTINVOICHeader_PT."Invoice Date" := EDIMgt_LC.ConvertInternalDate(SalesCrMemoHeader_PT."Posting Date");

        if SalesCrMemoHeader_PT."BET FN Value Date Date" = 0D then
            ValutaDate_L := SalesCrMemoHeader_PT."Posting Date"
        else
            ValutaDate_L := SalesCrMemoHeader_PT."BET FN Value Date Date";

        OUTINVOICHeader_PT."Valuta Date" := EDIMgt_LC.ConvertInternalDate(ValutaDate_L);

        OUTINVOICHeader_PT."Delivery Receipt No." := '';
        OUTINVOICHeader_PT."Customer Order No." := '';
        OUTINVOICHeader_PT."Invoice No. Ref. Credit Memo" := '';
        OUTINVOICHeader_PT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesCrMemoHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        OUTINVOICHeader_PT."VAT ID Customer" := EDIMgt_LC.GetVATID(1, SalesCrMemoHeader_PT."Sell-to Customer No.", false);
        OUTINVOICHeader_PT."GLN Vendor" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        OUTINVOICHeader_PT."VAT ID Vendor" := EDIMgt_LC.GetVATID(0, '', true);

        if SalesCrMemoHeader_PT."Ship-to Code" <> '' then
            OUTINVOICHeader_PT."GLN Consignee" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesCrMemoHeader_PT."Sell-to Customer No.", SalesCrMemoHeader_PT."Ship-to Code", ErrorText_L)
        else
            OUTINVOICHeader_PT."GLN Consignee" := OUTINVOICHeader_PT."GLN Customer";

        OUTINVOICHeader_PT."GLN Invoice Recipient" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesCrMemoHeader_PT."Bill-to Customer No.", '', ErrorText_L);
        OUTINVOICHeader_PT."VAT ID Invoice Recipient" := EDIMgt_LC.GetVATID(1, SalesCrMemoHeader_PT."Bill-to Customer No.", false);
        OUTINVOICHeader_PT."GLN Invoicing Party" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        OUTINVOICHeader_PT."VAT ID Invoicing Party" := EDIMgt_LC.GetVATID(0, '', true);
        OUTINVOICHeader_PT."VAT %" := '';
        OUTINVOICHeader_PT."Currency Code" := EDIMgt_LC.GetEDICurrency(SalesCrMemoHeader_PT."Currency Code");
        OUTINVOICHeader_PT."No. of Days for Discount 1" := Format(CalcDateDifference(SalesCrMemoHeader_PT."Pmt. Discount Date", ValutaDate_L));
        OUTINVOICHeader_PT."Discount % 1" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCrMemoHeader_PT."Payment Discount %"), 1, MaxStrLen(OUTINVOICHeader_PT."Discount % 1"));
        OUTINVOICHeader_PT."Transport Type Code" := '';
        OUTINVOICHeader_PT."Means of Transport Type Code" := '';
        OUTINVOICHeader_PT."Carrier Name" := '';
        OUTINVOICHeader_PT."Shipment Methods INCOTERMS" := '';

        //Zu-/Abschlagskennzeichen - Felder füllen
        GetResourcesFromSalesCrMemo(OUTINVOICHeader_PT, SalesCrMemoHeader_PT, ErrorText_L);

        OUTINVOICHeader_PT."Discount Date 1" := EDIMgt_LC.ConvertInternalDate(SalesCrMemoHeader_PT."Pmt. Discount Date");
        OUTINVOICHeader_PT."Discount Amount 1" := '';
        OUTINVOICHeader_PT."No. of Days for Discount 2" := '';
        OUTINVOICHeader_PT."Discount % 2" := '';
        OUTINVOICHeader_PT."Discount Date 2" := '';
        OUTINVOICHeader_PT."Discount Amount 2" := '';

        DueDate_L := SalesCrMemoHeader_PT."Due Date";
        OnFindDueDateForCrMemo(SalesCrMemoHeader_PT, DueDate_L);
        OUTINVOICHeader_PT."Payment Target Days" := Format(CalcDateDifference(DueDate_L, ValutaDate_L));
        OUTINVOICHeader_PT."Payment Target Date" := EDIMgt_LC.ConvertInternalDate(DueDate_L);
        OUTINVOICHeader_PT."Valuta Days" := Format(CalcDateDifference(ValutaDate_L, SalesCrMemoHeader_PT."Document Date"));
        OUTINVOICHeader_PT."Bank Statement Number" := '';

        //Summensatz
        SalesCrMemoHeader_PT.CalcFields(Amount, "Amount Including VAT");
        OUTINVOICHeader_PT."Record Key 3" := 'INVSUM';
        OUTINVOICHeader_PT."Line Amount Sum" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCrMemoHeader_PT.Amount -
                                                                               OUTINVOICHeader_PT."Charge Amount 1 (internal)" -
                                                                               OUTINVOICHeader_PT."Charge Amount 2 (internal)" -
                                                                               OUTINVOICHeader_PT."Charge Amount 3 (internal)")
                                                            , 1, MaxStrLen(OUTINVOICHeader_PT."Line Amount Sum"));
        OUTINVOICHeader_PT."Charge Amount Sum" := CopyStr(EDIMgt_LC.ConvertInternalPrice(OUTINVOICHeader_PT."Charge Amount 1 (internal)" +
                                                                                 OUTINVOICHeader_PT."Charge Amount 2 (internal)" +
                                                                                 OUTINVOICHeader_PT."Charge Amount 3 (internal)")
                                                            , 1, MaxStrLen(OUTINVOICHeader_PT."Charge Amount Sum"));
        OUTINVOICHeader_PT."VAT Base Amount" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCrMemoHeader_PT.Amount), 1, MaxStrLen(OUTINVOICHeader_PT."VAT Base Amount"));
        OUTINVOICHeader_PT."VAT Amount Sum" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCrMemoHeader_PT."Amount Including VAT" - SalesCrMemoHeader_PT.Amount), 1, MaxStrLen(OUTINVOICHeader_PT."VAT Amount Sum"));
        OUTINVOICHeader_PT."Payable Amount" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCrMemoHeader_PT."Amount Including VAT"), 1, MaxStrLen(OUTINVOICHeader_PT."Payable Amount"));
        OUTINVOICHeader_PT."Discount Base Amount" := '';
        OUTINVOICHeader_PT."VAT % 1" := '';
        OUTINVOICHeader_PT."Line Amount Sum VAT % 1" := '';
        OUTINVOICHeader_PT."VAT Amount Sum VAT % 1" := '';
        OUTINVOICHeader_PT."Charge Amount Sum VAT % 1" := '';
        OUTINVOICHeader_PT."VAT % 2" := '';
        OUTINVOICHeader_PT."Line Amount Sum VAT % 2" := '';
        OUTINVOICHeader_PT."VAT Amount Sum VAT % 2" := '';
        OUTINVOICHeader_PT."Charge Amount Sum VAT % 2" := '';
        OUTINVOICHeader_PT."Electronic Signature" := '';
        OUTINVOICHeader_PT."Taxable Amount VAT % 1" := '';
        OUTINVOICHeader_PT."Taxable Amount VAT % 2" := '';
        OnAfterCreateOUTINVOICHeaderFromSlsCrMemoHeaderBeforeModifyHeader(OUTINVOICHeader_PT, SalesCrMemoHeader_PT);
        OUTINVOICHeader_PT.Modify();
    end;

    local procedure CreateOUTINVOICLineFromSlsCrMemoLine(OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; NextLineNo_P: Integer; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; SalesCreditMemoLine_PT: Record "Sales Cr.Memo Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EDIChargeSign_LT: Record "BET FN EDI Charge Sign";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTINVOICLine_LT: Record "BET FN OUT INVOIC Line";
        Item_LT: Record Item;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_L: RecordRef;
    begin
        OUTINVOICLine_LT.Init();
        OUTINVOICLine_LT."Document No." := OUTINVOICHeader_PT."No.";
        OUTINVOICLine_LT."Line No." := NextLineNo_P * 10000;
        OUTINVOICLine_LT.Insert();

        OUTINVOICLine_LT."Source No." := SalesCreditMemoLine_PT."No.";
        OUTINVOICLine_LT."Source Subtype" := 0;
        OUTINVOICLine_LT."Source Type" := OUTINVOICHeader_PT."Source Type";
        OUTINVOICLine_LT."Source Line No." := SalesCreditMemoLine_PT."Line No.";

        if SalesCreditMemoLine_PT.Type = SalesCreditMemoLine_PT.Type::Item then begin
            Item_LT.Get(SalesCreditMemoLine_PT."No.");
            if not ColoursAssigned_LT.Get(SalesCreditMemoLine_PT."No.", SalesCreditMemoLine_PT."BET FN Colour") then begin
                ColoursAssigned_LT.Init();
                ColoursAssigned_LT."Colour Description" := SalesCreditMemoLine_PT."BET FN Colour Description";
            end;
        end;

        OUTINVOICLine_LT."Record Key" := 'INVPOS';
        OUTINVOICLine_LT."Position No." := Format(NextLineNo_P);
        OUTINVOICLine_LT."Flag Main-/Sub Item" := '';
        OUTINVOICLine_LT.EAN := CopyStr(SalesCreditMemoLine_PT."BET FN GTIN Code", 1, MaxStrLen(OUTINVOICLine_LT.EAN));
        OUTINVOICLine_LT."Vendor Item No." := SalesCreditMemoLine_PT."No.";
        OUTINVOICLine_LT."Customer Item No." := CopyStr(SalesCreditMemoLine_PT."Item Reference No.", 1, MaxStrLen(OUTINVOICLine_LT."Customer Item No."));
        OUTINVOICLine_LT.Size := EDIMgt_LC.CreateSizeString(SalesCreditMemoLine_PT."BET FN Size Run", SalesCreditMemoLine_PT."BET FN Size");
        OUTINVOICLine_LT.Colour := SalesCreditMemoLine_PT."BET FN Colour";
        OUTINVOICLine_LT."Colour Description" := CopyStr(ColoursAssigned_LT."Colour Description", 1, MaxStrLen(OUTINVOICLine_LT."Colour Description"));
        OUTINVOICLine_LT."Item Description" := CopyStr(Item_LT.Description, 1, MaxStrLen(OUTINVOICLine_LT."Item Description"));
        OUTINVOICLine_LT."Tariff No." := '';
        OUTINVOICLine_LT."Product Group Code" := SalesCreditMemoLine_PT."Item Category Code";
        OUTINVOICLine_LT."Invoiced Quantity" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(SalesCreditMemoLine_PT.Quantity), 1, MaxStrLen(OUTINVOICLine_LT."Invoiced Quantity"));
        if SalesCreditMemoLine_PT.Type = SalesCreditMemoLine_PT.Type::Item then
            OUTINVOICLine_LT."Unit of Measure" := CopyStr(EDIMgt_LC.GetEDIUnitOfMeasure(SalesCreditMemoLine_PT."Unit of Measure Code"), 1, MaxStrLen(OUTINVOICLine_LT."Unit of Measure"));
        OUTINVOICLine_LT."Not Invoiced Quantity" := '';
        OUTINVOICLine_LT."Net Weight" := EDIMgt_LC.ConvertInternalWeight(SalesCreditMemoLine_PT."Net Weight");
        OUTINVOICLine_LT."Origin Country Code" := EDIMgt_LC.GetEDICountry(Item_LT."Country/Region of Origin Code");
        OUTINVOICLine_LT."Tariff Regulation Type" := '';
        OUTINVOICLine_LT."Discount Code" := '';
        if not SalesCrMemoHeader_PT."Prices Including VAT" then
            OUTINVOICLine_LT."Net Price" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCreditMemoLine_PT."Unit Price"), 1, MaxStrLen(OUTINVOICLine_LT."Net Price"))
        else
            OUTINVOICLine_LT."Gross Price" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCreditMemoLine_PT."Unit Price"), 1, MaxStrLen(OUTINVOICLine_LT."Gross Price"));
        OUTINVOICLine_LT."Line Amount excl. Charge" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCreditMemoLine_PT.Quantity * SalesCreditMemoLine_PT."Unit Price"), 1, MaxStrLen(OUTINVOICLine_LT."Line Amount excl. Charge"));
        OUTINVOICLine_LT."Line Amount incl. Charge" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCreditMemoLine_PT."Line Amount"), 1, MaxStrLen(OUTINVOICLine_LT."Line Amount incl. Charge"));

        RecRef_L.GetTable(SalesCreditMemoLine_PT);
        GetShipmentInformation(RecRef_L, OUTINVOICLine_LT."Delivery Receipt No.", OUTINVOICLine_LT."Shipment Date");

        OUTINVOICLine_LT."Customer Order No." := SalesCrMemoHeader_PT."External Document No.";

        if SalesCreditMemoLine_PT."Line Discount Amount" <> 0 then begin
            EDISetup_LT.Get();
            OUTINVOICLine_LT."Charge Sign 1" := EDIChargeSign_LT.GetEDIChargeSign(EDISetup_LT."Discount Charge Sign");
            OUTINVOICLine_LT."Calculation Sequence Index 1" := '';
            OUTINVOICLine_LT."Charge % 1" := '';
            OUTINVOICLine_LT."Charge Amount 1" := CopyStr(EDIMgt_LC.ConvertInternalPrice(-SalesCreditMemoLine_PT."Line Discount Amount"), 1, MaxStrLen(OUTINVOICLine_LT."Charge Amount 1"));
            ;
        end else begin
            OUTINVOICLine_LT."Charge Sign 1" := '';
            OUTINVOICLine_LT."Calculation Sequence Index 1" := '';
            OUTINVOICLine_LT."Charge % 1" := '';
            OUTINVOICLine_LT."Charge Amount 1" := '';
        end;

        OUTINVOICLine_LT."Charge Sign 2" := '';
        OUTINVOICLine_LT."Calculation Sequence Index 2" := '';
        OUTINVOICLine_LT."Charge % 2" := '';
        OUTINVOICLine_LT."Charge Amount 2" := '';
        OUTINVOICLine_LT."Charge Sign 3" := '';
        OUTINVOICLine_LT."Calculation Sequence Index 3" := '';
        OUTINVOICLine_LT."Charge % 3" := '';
        OUTINVOICLine_LT."Charge Amount 3" := '';
        OUTINVOICLine_LT."Order Response No." := '';
        OUTINVOICLine_LT."Vendor Order No." := SalesCreditMemoLine_PT."Order No.";
        OUTINVOICLine_LT."VAT %" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesCreditMemoLine_PT."VAT %"), 1, MaxStrLen(OUTINVOICLine_LT."VAT %"));
        OUTINVOICLine_LT."Performance Date" := '';
        OUTINVOICLine_LT."Salesreport No." := '';
        OUTINVOICLine_LT."Posting Date" := EDIMgt_LC.ConvertInternalDate(SalesCreditMemoLine_PT."BET FN Order Date");
        OUTINVOICLine_LT."Order Date" := EDIMgt_LC.ConvertInternalDate(SalesCreditMemoLine_PT."BET FN Order Date");
        OUTINVOICLine_LT."Answer Date" := '';
        OUTINVOICLine_LT."Shipment Date" := EDIMgt_LC.ConvertInternalDate(SalesCreditMemoLine_PT."Posting Date");
        OUTINVOICLine_LT."RECADV No." := '';
        OUTINVOICLine_LT."RECADV Date" := '';
        OUTINVOICLine_LT."INVRPT No." := '';
        OUTINVOICLine_LT."INVRPT Date" := '';
        OUTINVOICLine_LT."DESADV No." := '';
        OUTINVOICLine_LT."DESADV Date" := '';
        OUTINVOICLine_LT."Serial No." := '';
        OUTINVOICLine_LT."Assortment Classification" := '';
        OUTINVOICLine_LT."Charge No." := '';
        OUTINVOICLine_LT."Campaign Item" := '';
        OUTINVOICLine_LT."Invoice Unit of Measure" := '';
        OUTINVOICLine_LT."Consumption Unit of Measure" := '';
        OUTINVOICLine_LT."Size Description" := '';
        OUTINVOICLine_LT."Quantity Shipped" := '';
        OUTINVOICLine_LT."Recommended Sales Price" := '';
        OUTINVOICLine_LT."Free Text" := '';
        OUTINVOICLine_LT."Order Position No." := '';
        OnAfterCreateOUTINVOICLineFromSlsCrMemoLineBeforeModifyLine(OUTINVOICHeader_PT, OUTINVOICLine_LT, SalesCrMemoHeader_PT, SalesCreditMemoLine_PT);
        OUTINVOICLine_LT.Modify();
    end;

    local procedure CreateOUTINVOICExtensionFromSlsCrMemo(OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header")
    var
        OUTINVOICHeaderExtension_LT: Record "BET FN OUT INVOIC Hdr Ext";
        CompanyInformation_LT: Record "Company Information";
        BillToCustomer_LT: Record Customer;
        SellToCustomer_LT: Record Customer;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";

        ErrorText_L: Text;
    begin
        this.OnBeforeCreateOUTINVOICExtensionFromSlsCrMemo(OUTINVOICHeader_PT, SalesCrMemoHeader_PT);

        BillToCustomer_LT.Get(SalesCrMemoHeader_PT."Bill-to Customer No.");
        SellToCustomer_LT.Get(SalesCrMemoHeader_PT."Sell-to Customer No.");
        CompanyInformation_LT.Get();

        OUTINVOICHeaderExtension_LT.Init();
        OUTINVOICHeaderExtension_LT."No." := OUTINVOICHeader_PT."No.";
        OUTINVOICHeaderExtension_LT.Insert(true);

        OUTINVOICHeaderExtension_LT."Source No." := OUTINVOICHeader_PT."Source No.";
        OUTINVOICHeaderExtension_LT."Source Subtype" := OUTINVOICHeader_PT."Source Subtype";
        OUTINVOICHeaderExtension_LT."SourceType" := Enum::"BET FN EDI OUT INVOIC SrcType".FromInteger(OUTINVOICHeader_PT."Source Type");

        //1 - 10
        OUTINVOICHeaderExtension_LT."Record Key" := 'INVKO2';
        OUTINVOICHeaderExtension_LT."Invoicing Party Name 1" := CopyStr(CompanyInformation_LT.Name, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Name 1"));
        OUTINVOICHeaderExtension_LT."Invoicing Party Name 2" := CopyStr(CompanyInformation_LT."Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Name 2"));
        OUTINVOICHeaderExtension_LT."Invoicing Party Name 3" := '';
        OUTINVOICHeaderExtension_LT."Invoicing Party Address" := CopyStr(CompanyInformation_LT.Address, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Address"));
        OUTINVOICHeaderExtension_LT."Invoicing Party Post Code" := CopyStr(CompanyInformation_LT."Post Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoicing Party Post Code"));
        OUTINVOICHeaderExtension_LT."Invoicing Party City" := CopyStr(CompanyInformation_LT.City, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient City"));
        OUTINVOICHeaderExtension_LT."Invoicing Party Country Code" := CopyStr(CompanyInformation_LT."Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoicing Party Country Code"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient Name 1" := CopyStr(SalesCrMemoHeader_PT."Bill-to Name", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Name 1"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient Name 2" := CopyStr(SalesCrMemoHeader_PT."Bill-to Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Name 2"));

        //11 - 20
        OUTINVOICHeaderExtension_LT."Invoice Recipient Name 3" := '';
        OUTINVOICHeaderExtension_LT."Invoice Recipient Address" := CopyStr(SalesCrMemoHeader_PT."Bill-to Address", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Address"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient Post Code" := CopyStr(SalesCrMemoHeader_PT."Bill-to Post Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Post Code"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient City" := CopyStr(SalesCrMemoHeader_PT."Bill-to City", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient City"));
        OUTINVOICHeaderExtension_LT."Invoice Recipient Country Code" := CopyStr(SalesCrMemoHeader_PT."Bill-to Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Invoice Recipient Country Code"));
        OUTINVOICHeaderExtension_LT."Accounting Period" := '';
        OUTINVOICHeaderExtension_LT."Regulation Method" := '';
        OUTINVOICHeaderExtension_LT."Performing Party Code" := '';
        OUTINVOICHeaderExtension_LT."Charge Reduction Code" := '';
        OUTINVOICHeaderExtension_LT."Charge Reduction Free Text" := '';

        //21 - 30
        OUTINVOICHeaderExtension_LT."Sign Intra-Community Shipment" := '';
        OUTINVOICHeaderExtension_LT."Sign Inventory Correction" := '';
        OUTINVOICHeaderExtension_LT."Delivery Receipt Date" := '';
        OUTINVOICHeaderExtension_LT."Delivery Report No." := '';
        OUTINVOICHeaderExtension_LT."Delivery Report Date" := '';
        OUTINVOICHeaderExtension_LT."Invoice List No." := '';
        OUTINVOICHeaderExtension_LT."Invoice List Date" := '';
        OUTINVOICHeaderExtension_LT."Contract No." := '';
        OUTINVOICHeaderExtension_LT."Contract Date" := '';
        OUTINVOICHeaderExtension_LT."Credit Memo Date" := '';

        //31 - 40
        OUTINVOICHeaderExtension_LT."Return Order No." := '';
        OUTINVOICHeaderExtension_LT."Return Order Date" := '';
        OUTINVOICHeaderExtension_LT."Referring Document No." := '';
        OUTINVOICHeaderExtension_LT."Referring Document Date" := '';
        OUTINVOICHeaderExtension_LT."Return Shipment No." := '';
        OUTINVOICHeaderExtension_LT."Return Shipment Date" := '';
        OUTINVOICHeaderExtension_LT."Vendor Customer No." := SalesCrMemoHeader_PT."Sell-to Customer No.";
        OUTINVOICHeaderExtension_LT."Internal Customer No." := SellToCustomer_LT."Our Account No.";
        OUTINVOICHeaderExtension_LT."Vendor Invoice Recipient No." := SalesCrMemoHeader_PT."Bill-to Customer No.";
        OUTINVOICHeaderExtension_LT."Internal Invoice Recipient No." := BillToCustomer_LT."Our Account No.";

        //41 - 50
        OUTINVOICHeaderExtension_LT."Consignee Name 1" := '';
        OUTINVOICHeaderExtension_LT."Consignee Name 2" := '';
        OUTINVOICHeaderExtension_LT."Consignee Name 3" := '';
        OUTINVOICHeaderExtension_LT."Consignee Address" := '';
        OUTINVOICHeaderExtension_LT."Consignee Post Code" := '';
        OUTINVOICHeaderExtension_LT."Consignee City" := '';
        OUTINVOICHeaderExtension_LT."Consignee Country Code" := '';
        OUTINVOICHeaderExtension_LT."Ship-to Aux. ID" := '';
        OUTINVOICHeaderExtension_LT."Vendor System Customer No." := '';
        OUTINVOICHeaderExtension_LT."Purchase Department" := '';

        //51 - 60
        OUTINVOICHeaderExtension_LT."Ship-to Contact" := '';
        OUTINVOICHeaderExtension_LT."GLN End Recipient" := '';
        OUTINVOICHeaderExtension_LT."End Recipient Name 1" := CopyStr(SalesCrMemoHeader_PT."Sell-to Customer Name", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient Name 1"));
        OUTINVOICHeaderExtension_LT."End Recipient Name 2" := CopyStr(SalesCrMemoHeader_PT."Sell-to Customer Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient Name 2"));
        OUTINVOICHeaderExtension_LT."End Recipient Name 3" := '';
        OUTINVOICHeaderExtension_LT."End Recipient Address" := CopyStr(SalesCrMemoHeader_PT."Sell-to Address", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient Address"));
        OUTINVOICHeaderExtension_LT."End Recipient Post Code" := SalesCrMemoHeader_PT."Sell-to Post Code";
        OUTINVOICHeaderExtension_LT."End Recipient City" := CopyStr(SalesCrMemoHeader_PT."Sell-to City", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient City"));
        OUTINVOICHeaderExtension_LT."End Recipient Country Code" := CopyStr(SalesCrMemoHeader_PT."Sell-to Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."End Recipient Country Code"));
        OUTINVOICHeaderExtension_LT."End Recipient Aux. ID" := '';

        //61 - 70
        OUTINVOICHeaderExtension_LT."Business Letter Details" := '';
        OUTINVOICHeaderExtension_LT."Customer Vendor No." := BillToCustomer_LT."Our Account No.";
        OUTINVOICHeaderExtension_LT."GLN Payment Recipient" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        OUTINVOICHeaderExtension_LT."Payment Recipient Name 1" := CopyStr(CompanyInformation_LT.Name, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Name 1"));
        OUTINVOICHeaderExtension_LT."Payment Recipient Name 2" := CopyStr(CompanyInformation_LT."Name 2", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Name 2"));
        OUTINVOICHeaderExtension_LT."Payment Recipient Name 3" := '';
        OUTINVOICHeaderExtension_LT."Payment Recipient Address" := CopyStr(CompanyInformation_LT.Address, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Address"));
        OUTINVOICHeaderExtension_LT."Payment Recipient Post Code" := CopyStr(CompanyInformation_LT."Post Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Post Code"));
        OUTINVOICHeaderExtension_LT."Payment Recipient City" := CopyStr(CompanyInformation_LT.City, 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient City"));
        OUTINVOICHeaderExtension_LT."Payment Recipient Country Code" := CopyStr(CompanyInformation_LT."Country/Region Code", 1, MaxStrLen(OUTINVOICHeaderExtension_LT."Payment Recipient Country Code"));

        //71 - 77
        OUTINVOICHeaderExtension_LT."Payment Recipient Aux. ID" := '';
        OUTINVOICHeaderExtension_LT."VAT ID Payment Recipient" := CompanyInformation_LT."VAT Registration No.";
        OUTINVOICHeaderExtension_LT."GLN Shipment Point" := '';
        OUTINVOICHeaderExtension_LT."Base Amount Document Cond. 1" := '';
        OUTINVOICHeaderExtension_LT."Base Amount Document Cond. 2" := '';
        OUTINVOICHeaderExtension_LT."Base Amount Document Cond. 3" := '';
        OUTINVOICHeaderExtension_LT."Free Text" := '';
        OnAfterCreateOUTINVOICExtensionFromSlsCrMemoBeforeModifyHeader(OUTINVOICHeader_PT, SalesCrMemoHeader_PT, OUTINVOICHeaderExtension_LT);
        OUTINVOICHeaderExtension_LT.Modify();
    end;

    local procedure GetResourcesFromSalesCrMemo(var OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; var ErrorText_P: Text)
    var
        TempEDIChargeSign_LTT: Record "BET FN EDI Charge Sign" temporary;
        EDISetup_LT: Record "BET FN EDI Setup";
        Resource_LT: Record Resource;
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ChargeIndex_L: Integer;
        CannotBeEmptyErr: Label '%1 in %2 cannot be empty.', Comment = '%1 %2';
        NotDefinedForExportErr: Label '%1 %2 in %3 %4 %5 is not defined for export', Comment = '%1 %2 %3 %4 %5';
        NotMoreThanThreeChargeTypesAllowedErr: Label 'Not more then 3 Charge Types allowed.';
        IsHandled: Boolean;
    begin
        TempEDIChargeSign_LTT.Reset();
        TempEDIChargeSign_LTT.DeleteAll();

        //1. Kopfrabatt
        SalesCrMemoHeader_PT.CalcFields("Invoice Discount Amount");
        if SalesCrMemoHeader_PT."Invoice Discount Amount" <> 0 then begin
            EDISetup_LT.Get();
            if EDISetup_LT."Discount Charge Sign" = '' then begin
                ErrorText_P := StrSubstNo(CannotBeEmptyErr, EDISetup_LT.FieldCaption("Discount Charge Sign"), EDISetup_LT.TableCaption());
                exit;
            end;
            if not UpdateChargeSignBuffer(EDISetup_LT."Discount Charge Sign", -SalesCrMemoHeader_PT."Invoice Discount Amount", TempEDIChargeSign_LTT, ErrorText_P) then
                exit;
        end;

        //2. Ressourcen aus Zeilen
        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetRange("Document No.", SalesCrMemoHeader_PT."No.");
        SalesCrMemoLine_LT.SetFilter(Type, '<>%1', SalesCrMemoLine_LT.Type::Item);
        IsHandled := false;
#pragma warning disable AL0432
        OnGetResourcesFromSalesCrMemoBeforeGetResourceFromLines(TempEDIChargeSign_LTT, SalesCrMemoLine_LT, ErrorText_P, IsHandled);
#pragma warning restore AL0432
        OnGetResFromSalesCrMemoBeforeGetResFromLines(TempEDIChargeSign_LTT, SalesCrMemoLine_LT, ErrorText_P, IsHandled);
        if IsHandled and (ErrorText_P <> '') then
            exit;
        if not IsHandled then
            if SalesCrMemoLine_LT.FindSet() then
                repeat
                    if SalesCrMemoLine_LT.Type <> SalesCrMemoLine_LT.Type::" " then
                        if SalesCrMemoLine_LT.Type = SalesCrMemoLine_LT.Type::Resource then begin
                            Resource_LT.Get(SalesCrMemoLine_LT."No.");
                            if not UpdateChargeSignBuffer(Resource_LT."BET FN EDI Charge Sign Code", SalesCrMemoLine_LT."Line Amount", TempEDIChargeSign_LTT, ErrorText_P) then
                                exit;
                        end else
                            if (SalesCrMemoLine_LT.Quantity <> 0) or (SalesCrMemoLine_LT."Line Amount" <> 0) then begin
                                ErrorText_P := StrSubstNo(NotDefinedForExportErr, SalesCrMemoLine_LT.FieldCaption(Type), SalesCrMemoLine_LT.Type, SalesCrMemoLine_LT.TableCaption(), SalesCrMemoLine_LT."Document No.", SalesCrMemoLine_LT."Line No.");
                                exit;
                            end;
                until SalesCrMemoLine_LT.Next() = 0;

        TempEDIChargeSign_LTT.Reset();
        if TempEDIChargeSign_LTT.FindSet() then begin
            Clear(ChargeIndex_L);
            repeat
                ChargeIndex_L := ChargeIndex_L + 1;
                case ChargeIndex_L of
                    1:
                        begin
                            OUTINVOICHeader_PT."Charge Sign 1" := TempEDIChargeSign_LTT."Charge Sign";
                            OUTINVOICHeader_PT."Calculation Sequence Index 1" := '';
                            OUTINVOICHeader_PT."Charge % 1" := '';
                            OUTINVOICHeader_PT."Charge Amount 1" := CopyStr(EDIMgt_LC.ConvertInternalPrice(TempEDIChargeSign_LTT."Decimal Buffer"), 1, MaxStrLen(OUTINVOICHeader_PT."Charge Amount 1"));
                            OUTINVOICHeader_PT."Charge Amount 1 (internal)" := TempEDIChargeSign_LTT."Decimal Buffer";
                        end;
                    2:
                        begin
                            OUTINVOICHeader_PT."Charge Sign 2" := TempEDIChargeSign_LTT."Charge Sign";
                            OUTINVOICHeader_PT."Calculation Sequence Index 2" := '';
                            OUTINVOICHeader_PT."Charge % 2" := '';
                            OUTINVOICHeader_PT."Charge Amount 2" := CopyStr(EDIMgt_LC.ConvertInternalPrice(TempEDIChargeSign_LTT."Decimal Buffer"), 1, MaxStrLen(OUTINVOICHeader_PT."Charge Amount 2"));
                            ;
                            OUTINVOICHeader_PT."Charge Amount 2 (internal)" := TempEDIChargeSign_LTT."Decimal Buffer";
                        end;
                    3:
                        begin
                            OUTINVOICHeader_PT."Charge Sign 3" := TempEDIChargeSign_LTT."Charge Sign";
                            OUTINVOICHeader_PT."Calculation Sequence Index 3" := '';
                            OUTINVOICHeader_PT."Charge % 3" := '';
                            OUTINVOICHeader_PT."Charge Amount 3" := CopyStr(EDIMgt_LC.ConvertInternalPrice(TempEDIChargeSign_LTT."Decimal Buffer"), 1, MaxStrLen(OUTINVOICHeader_PT."Charge Amount 3"));
                            OUTINVOICHeader_PT."Charge Amount 3 (internal)" := TempEDIChargeSign_LTT."Decimal Buffer";
                        end;
                    else
                        ErrorText_P := NotMoreThanThreeChargeTypesAllowedErr;
                end;
            until TempEDIChargeSign_LTT.Next() = 0;
        end;
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure UpdateChargeSignBuffer(ChargeSignCode_P: Code[10]; ChargeAmount_P: Decimal; var TempEDIChargeSign_PTT: Record "BET FN EDI Charge Sign" temporary; var ErrorText_P: Text): Boolean
    var
        EDIChargeSign_LT: Record "BET FN EDI Charge Sign";
        IsEmptyOrCannotBeFoundErr: Label '%1 in %2 %3 ist empty or cannot be found.', Comment = '%1 %2 %3';
    begin
        if (not EDIChargeSign_LT.Get(ChargeSignCode_P)) or (EDIChargeSign_LT."Charge Sign" = '') then begin
            ErrorText_P := StrSubstNo(IsEmptyOrCannotBeFoundErr, EDIChargeSign_LT.FieldCaption("Charge Sign"), EDIChargeSign_LT.TableCaption(), ChargeSignCode_P);
            exit(false);
        end;

        if not TempEDIChargeSign_PTT.Get(EDIChargeSign_LT.Code) then begin
            TempEDIChargeSign_PTT.Init();
            TempEDIChargeSign_PTT.TransferFields(EDIChargeSign_LT);
            TempEDIChargeSign_PTT."Decimal Buffer" := ChargeAmount_P;
            TempEDIChargeSign_PTT.Insert();
        end else begin
            TempEDIChargeSign_PTT."Decimal Buffer" := TempEDIChargeSign_PTT."Decimal Buffer" + ChargeAmount_P;
            TempEDIChargeSign_PTT.Modify();
        end;

        exit(true);
    end;

    local procedure GetINVOICReceiverFromEdiPartnerCode(EdiPartnerCode_P: Code[10]; var ErrorText_P: Text) GLN_RP: Code[13]
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        GLN_RP := '';
        ErrorText_P := '';
        if EdiPartnerCode_P = '' then
            exit('');

        EDIPartner_LT.Get(EdiPartnerCode_P);

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        case EDIPartner_LT."Message Receiver Type INVOIC" of
            EDIPartner_LT."Message Receiver Type INVOIC"::Customer:
                GLN_RP := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, EDIPartner_LT."Message Receiver INVOIC", '', ErrorText_P);
            EDIPartner_LT."Message Receiver Type INVOIC"::Vendor:
                GLN_RP := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, EDIPartner_LT."Message Receiver INVOIC", '', ErrorText_P);
            else
                GLN_RP := '';
        end;

        exit(GLN_RP);
    end;

    local procedure GetShipmentInformation(RecRef_P: RecordRef; var ShipmentNo_P: Text[35]; var ShipmentDate_P: Text[8])
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        TempReturnReceiptLine: Record "Return Receipt Line" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetShipmentInformation(RecRef_P, ShipmentNo_P, ShipmentDate_P, IsHandled);
        if IsHandled then
            exit;

        ShipmentDate_P := '';
        ShipmentNo_P := '';

        case RecRef_P.Name() of
            SalesInvoiceLine_LT.TableName():
                begin
                    RecRef_P.SetTable(SalesInvoiceLine_LT);
                    EDISetup_LT.Get();
                    case EDISetup_LT."OUT DESADV SourceType" of
                        EDISetup_LT."OUT DESADV SourceType"::"Sales Shipment":
                            begin
                                ShipmentNo_P := SalesInvoiceLine_LT."Shipment No.";
                                if SalesShipmentLine_LT.Get(SalesInvoiceLine_LT."Shipment No.", SalesInvoiceLine_LT."Shipment Line No.") then
                                    ShipmentDate_P := EDIMgt_LC.ConvertInternalDate(SalesShipmentLine_LT."Posting Date");
                            end;
                        EDISetup_LT."OUT DESADV SourceType"::"Posted Warehouse Shipment":
                            if PostedWhseShipmentLine_LT.Get(SalesInvoiceLine_LT."BET FN Posted Whse Shpt No", SalesInvoiceLine_LT."BET FN Posted Whse Shpt Ln No") then begin
                                ShipmentNo_P := PostedWhseShipmentLine_LT."No.";
                                ShipmentDate_P := EDIMgt_LC.ConvertInternalDate(PostedWhseShipmentLine_LT."Posting Date");
                            end else begin
                                ShipmentNo_P := SalesInvoiceLine_LT."Shipment No.";
                                if SalesShipmentLine_LT.Get(SalesInvoiceLine_LT."Shipment No.", SalesInvoiceLine_LT."Shipment Line No.") then
                                    ShipmentDate_P := EDIMgt_LC.ConvertInternalDate(SalesShipmentLine_LT."Posting Date");
                            end;
                    /*statt:
                    PostedWhseShipmentLine_LT.Get(SalesInvoiceLine_LT."Posted Whs. Shipm. No.",SalesInvoiceLine_LT."Posted Whs. Shipm. Line No.");
                    ShipmentNo_P := PostedWhseShipmentLine_LT."No.";
                    ShipmentDate_P := EDIMgt_LC.ConvertInternalDate(PostedWhseShipmentLine_LT."Posting Date");
                    */
                    /*BEDAV BL 03.01.2017 auskomm.
                    else begin
                      ShipmentNo_P := SalesInvoiceLine_LT."Shipment No.";
                      ShipmentDate_P := EDIMgt_LC.ConvertInternalDate(SalesInvoiceLine_LT."Posting Date");
                    end;
                    */
                    end;
                end;
            SalesCrMemoLine_LT.TableName():
                begin
                    RecRef_P.SetTable(SalesCrMemoLine_LT);
                    ShipmentNo_P := SalesCrMemoLine_LT."Return Receipt No.";
                    if ReturnReceiptLine_LT.Get(SalesCrMemoLine_LT."Return Receipt No.", SalesCrMemoLine_LT."Return Receipt Line No.") then
                        ShipmentDate_P := EDIMgt_LC.ConvertInternalDate(ReturnReceiptLine_LT."Shipment Date");
                    if ShipmentNo_P = '' then begin
                        SalesCrMemoLine_LT.GetReturnRcptLines(TempReturnReceiptLine);
                        if TempReturnReceiptLine.FindFirst() then begin
                            ShipmentNo_P := TempReturnReceiptLine."Document No.";
                            ShipmentDate_P := EDIMgt_LC.ConvertInternalDate(TempReturnReceiptLine."Shipment Date");
                        end;
                    end;
                    /*statt:
                    ReturnReceiptLine_LT.Get(SalesCrMemoLine_LT."Return Receipt No.",SalesCrMemoLine_LT."Return Receipt Line No.");
                    ShipmentNo_P := ReturnReceiptLine_LT."Document No.";
                    ShipmentDate_P := EDIMgt_LC.ConvertInternalDate(ReturnReceiptLine_LT."Shipment Date");
                    */
                end;
            else
                exit;
        end;

        exit;

    end;

    procedure UpdateInvoiceDifference(var PurchaseHeader_PT: Record "Purchase Header")
    begin
        PurchaseHeader_PT."BET FN Invoice Amount Diff" := 0;
        PurchaseHeader_PT."BET FN Released User" := '';
        PurchaseHeader_PT."BET FN Released Date" := 0D;
        PurchaseHeader_PT."BET FN Released Time" := 0T;
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice) or
            (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Credit Memo")
        then begin
            CalcInvoiceDifference_FN(PurchaseHeader_PT);
            PurchaseHeader_PT."BET FN Released User" := BETFNHelpersGeneral.ReturnUserId();
            PurchaseHeader_PT."BET FN Released Date" := Today();
            PurchaseHeader_PT."BET FN Released Time" := Time();
        end;

    end;

    local procedure CalcInvoiceDifference_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
        ININVOICMgt_LC: Codeunit "BET FN IN INVOIC Mgt";
    begin
        // Rechnungsbetrag Differenz berechnen und EDI IN INVOIC aktualisieren
        if PurchaseHeader_PT."Document Type" in [PurchaseHeader_PT."Document Type"::Invoice, PurchaseHeader_PT."Document Type"::"Credit Memo"] then begin
            PurchaseHeader_PT.TestField(Status, PurchaseHeader_PT.Status::Released);
            PurchaseHeader_PT.CalcFields("Amount Including VAT");
            PurchaseHeader_PT."BET FN Invoice Amount Diff" := PurchaseHeader_PT."BET FN Check Total Document" - PurchaseHeader_PT."Amount Including VAT";

            if PurchaseHeader_PT."BET FN Source Type" in [Database::"BET FN IN INVOIC Header"] then begin
                ININVOICHeader_LT.ReadIsolation := ININVOICHeader_LT.ReadIsolation::UpdLock;

                if ININVOICHeader_LT.Get(PurchaseHeader_PT."BET FN Source No") then begin
                    Clear(ININVOICMgt_LC);
                    ININVOICMgt_LC.UpdateInInvoicAmount(PurchaseHeader_PT, ININVOICHeader_LT);
                    ININVOICHeader_LT.Modify();
                end;
            end;
        end;
    end;

    procedure CalcDateDifference(Date1_P: Date; Date2_P: Date): Integer
    begin
        if (Date1_P <> 0D) and (Date2_P <> 0D) then
            exit(Date1_P - Date2_P)
        else
            exit(0);
    end;

    [Obsolete('#38215 Pending removal - Use ResetForNewExport in BET FN EDI OUT EDI Message Mgt. instead. (will be removed on version 29.0)', '26.0')]
    procedure ReExportToFile(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header")
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        BETFNOUTINVOICHeader."File created" := false;
        BETFNOUTINVOICHeader."File Creation Date" := 0D;
        BETFNOUTINVOICHeader."File Creation Time" := 0T;
        BETFNOUTINVOICHeader."File Name" := '';
        BETFNOUTINVOICHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTINVOICHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoOnSlsInvHeaderExtension(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; BETFNEDIMgt: Codeunit "BET FN EDI Mgt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoOnSlsInvLine(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line"; BETFNEDIMgt: Codeunit "BET FN EDI Mgt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoOnSlsCrMemoHeaderExtension(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; BETFNEDIMgt: Codeunit "BET FN EDI Mgt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoOnSlsCrMemoLine(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; BETFNEDIMgt: Codeunit "BET FN EDI Mgt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOUTINVOICHeaderFromSlsInvoiceHeaderOnBeforeModifyHeader(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOUTINVOICLineFromSlsInvoiceLineOnBeforeModifyLine(BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header"; var BETFNOUTINVOICLine: Record "BET FN OUT INVOIC Line"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOUTINVOICExtensionFromSlsInvoiceOnBeforeModifyExtension(BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesInvoiceHeader: Record "Sales Invoice Header"; var BETFNOUTINVOICHdrExt: Record "BET FN OUT INVOIC Hdr Ext")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOUTINVOICHeaderFromSlsCrMemoHeaderBeforeModifyHeader(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOUTINVOICLineFromSlsCrMemoLineBeforeModifyLine(BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header"; var BETFNOUTINVOICLine: Record "BET FN OUT INVOIC Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOUTINVOICExtensionFromSlsCrMemoBeforeModifyHeader(BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var BETFNOUTINVOICHdrExt: Record "BET FN OUT INVOIC Hdr Ext")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateOUTINVOICFromSlsInvoice(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateOUTINVOICFromSlsInvoiceAfterSalesInvoiceLineFilter(var SalesInvoiceLine: Record "Sales Invoice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateOUTINVOICFromSlsCrMemo(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetShipmentInformation(RecRef: RecordRef; var ShipmentNo: Text[35]; var ShipmentDate: Text[8]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportGlobalTempRecToFileBeforeINVKOP(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header" temporary; ExportFileList: List of [Text]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportGlobalTempRecToFileBeforeINVKO2(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header" temporary; ExportFileList: List of [Text]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportGlobalTempRecToFileBeforePositionData(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header" temporary; ExportFileList: List of [Text]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportGlobalTempRecToFileBeforeINVSUM(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header" temporary; ExportFileList: List of [Text]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterExportGlobalTempRecToFile(BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateOUTINVOICFromSlsInvoiceAfterCreateOUTINVOICLineFromSlsInvoiceLine(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateOUTINVOICFromSlsCrMemoAfterSalesCrMemoLineFilter(var SalesCrMemoLine: Record "Sales Cr.Memo Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateOUTINVOICFromSlsCrMemoAfterCreateOUTINVOICLineFromSlsCrMemoLine(var BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsInvoiceAfterSalesInvoiceLineFilter(var SalesInvoiceLine: Record "Sales Invoice Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsCrMemoAfterSalesCrMemoLineFilter(var SalesCrMemoLine: Record "Sales Cr.Memo Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsInvLineOnBeforeCheckEANCode(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsInvLineOnBeforeCheckUnitOfMeasure(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsInvLineOnBeforeCheckUnitPrice(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsInvLineOnBeforeCheckAmountExclSurchageAndDiscount(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsInvLineOnBeforeCheckAmountInclSurchageAndDiscount(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsInvLineOnBeforeCheckDeliveryReceiptNo(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceLine: Record "Sales Invoice Line"; var BETFNOUTINVOICLine: Record "BET FN OUT INVOIC Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#35609 - Pending Removal - Use OnGetResFromSalesInvBeforeGetResFromLines instead', '25.2')]
    local procedure OnGetResourcesFromSalesInvoiceBeforeGetResourceFromLines(var TempEDIChargeSign: Record "BET FN EDI Charge Sign" temporary; SalesInvoiceLine: Record "Sales Invoice Line"; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetResFromSalesInvBeforeGetResFromLines(var TempEDIChargeSign: Record "BET FN EDI Charge Sign" temporary; var SalesInvoiceLine: Record "Sales Invoice Line"; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    [Obsolete('#35609 - Pending Removal - Use OnGetResFromSalesCrMemoBeforeGetResFromLines instead', '25.2')]
    local procedure OnGetResourcesFromSalesCrMemoBeforeGetResourceFromLines(var TempEDIChargeSign: Record "BET FN EDI Charge Sign" temporary; SalesCrMemoLine: Record "Sales Cr.Memo Line"; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetResFromSalesCrMemoBeforeGetResFromLines(var TempEDIChargeSign: Record "BET FN EDI Charge Sign" temporary; var SalesCrMemoLine: Record "Sales Cr.Memo Line"; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsCrLineOnBeforeCheckEANCode(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsCrLineOnBeforeCheckAmountExclSurchageAndDiscount(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsCrLineOnBeforeCheckUnitOfMeasure(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsCrLineOnBeforeCheckAmountInclSurchageAndDiscount(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsCrLineOnBeforeCheckDeliveryReceiptNo(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; OUTINVOICLine: Record "BET FN OUT INVOIC Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoOnSlsCrLineOnBeforeCheckUnitPrice(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportGlobalTempRecToFile_OnAfterExportRec_FN(OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAddINVOICToGlobalTempRec(OUTINVOICHeader_PT: Record "BET FN OUT INVOIC Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckInvoiceRecipientSlsInv(EDIPartner_LT: Record "BET FN EDI Partner"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var SkipCheckInvoiceRecipient: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckInvoiceRecipientCrMemo(EdiPartner_LT: Record "BET FN EDI Partner"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; var SkipCheckInvoiceRecipient: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoOnSlsCrMemoHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFindDueDateForSlsInv(SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var DueDate_L: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetResourceFromSalesInvoiceLine(SalesInvoiceLine_LT: Record "Sales Invoice Line"; Resource_LT: Record Resource; var ErrorText_P: Text; var ExitProcedure: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFindDueDateForCrMemo(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; var DueDate_L: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEDIInfoOnSlsInvHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckGoodsRecipientSlsInv(EDIPartner_LT: Record "BET FN EDI Partner"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; SkipCheckGoodsRecipient: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoOnSlsInvHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var EdiMgt_PC: Codeunit "BET FN EDI Mgt")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSummarizedExportGlobalTempRecToFile_OnAfterExportRec_FN(var TempOUTINVOICHeader: Record "BET FN OUT INVOIC Header" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateOUTINVOICHeaderFromSlsInvoiceHeader(var OUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesInvoiceHeader: Record "Sales Invoice Header"; var EDIExportHandler: Record "BET FN EDI Export Handler")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateOUTINVOICExtensionFromSlsInvoice(OUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateOUTINVOICHeaderFromSlsCrMemoHeader(var OUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var EDIExportHandler: Record "BET FN EDI Export Handler")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateOUTINVOICExtensionFromSlsCrMemo(OUTINVOICHeader: Record "BET FN OUT INVOIC Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckEDIInfoOnSlsCrMemoHeader(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportGlobalTempRecToFile_AfterWriteStatus(OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header")
    begin
    end;
}