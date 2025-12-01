/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079457 "BET FN OUT ORDRSP Mgt"
{
    //                   GetFileName um Parameter erweitert
    //                   AddBom hinzugefügt
    //                   Use UTF-8 Files ergänzt

    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Event Journal" = r,
                      tabledata "BET FN EDI Export Handler" = rm,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT ORDRSP Header" = rmid,
                      tabledata "BET FN OUT ORDRSP Line" = rmi,
                      tabledata "BET FN Sales Cancel Entry" = r,
                      tabledata "Item" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Ship-to Address" = r;

    trigger OnRun()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT ORDRSP Header", '', 0, false, HideDialog_G);
    end;

    var
        TempOUTORDRSPHeader_GTT: Record "BET FN OUT ORDRSP Header" temporary;
        HideDialog_G: Boolean;

    procedure ExportGlobalTempRecToFile(SummarizedExport_P: Boolean)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTORDRSPHeader2_LT: Record "BET FN OUT ORDRSP Header";
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
        TempOUTORDRSPHeaderTemp_LTT: Record "BET FN OUT ORDRSP Header" temporary;
        OUTORDRSPLine_LT: Record "BET FN OUT ORDRSP Line";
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
        ConstSeparator_L: Text[10];
        FileName_L: Text[2048];
        FullFileName: Text[2048];
        LastReceiverID: Text;
        Line_L: Text;
        ErrorResponse: Text[250];
        StartTime: Time;
    begin
        if TempOUTORDRSPHeader_GTT.IsEmpty() then
            exit;

        EDISetup_LT.Get();
        if EDISetup_LT.Separator = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo(Separator));
        ConstSeparator_L := EDISetup_LT.Separator;
        StartTime := Time();

        TempOUTORDRSPHeader_GTT.Reset();
        TempOUTORDRSPHeader_GTT.SetCurrentKey("ID Receiver");

        if TempOUTORDRSPHeader_GTT.FindSet(true) then
            repeat
                if SummarizedExport_P then begin
                    if (LastReceiverID <> '') and (LastReceiverID <> TempOUTORDRSPHeader_GTT."ID Receiver") then begin
                        TempOUTORDRSPHeaderTemp_LTT.Reset();

                        if TempOUTORDRSPHeaderTemp_LTT.FindSet() then begin
                            FileName_L := EDIMgt_LC.GetFileName(TempOUTORDRSPHeaderTemp_LTT."Message Name", TempOUTORDRSPHeaderTemp_LTT."No.");
                            BETFNEDIStorage := EDISetup_LT."Storage Provider";
                            WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTORDRSPHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                            EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT ORDRSP".AsInteger(), StartTime);

                            repeat
                                OUTORDRSPHeader_LT.ReadIsolation := OUTORDRSPHeader_LT.ReadIsolation::UpdLock;
                                OUTORDRSPHeader_LT.Get(TempOUTORDRSPHeaderTemp_LTT."No.");

                                if WriteStatus then begin
                                    OUTORDRSPHeader_LT."File created" := true;
                                    OUTORDRSPHeader_LT."File Creation Date" := Today();
                                    OUTORDRSPHeader_LT."File Creation Time" := System.Time();
                                    OUTORDRSPHeader_LT."File Name" := CopyStr(FullFileName, 1, MaxStrLen(OUTORDRSPHeader_LT."File Name"));
                                end;
                                OUTORDRSPHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                                OUTORDRSPHeader_LT.Modify();

                                if WriteStatus then begin
                                    //Aktualisieren des Status bei zugehörigem Export Handler
                                    OUTORDRSPHeader2_LT.Reset();
                                    OUTORDRSPHeader2_LT.SetFilter("No.", '<>%1', OUTORDRSPHeader_LT."No.");
                                    OUTORDRSPHeader2_LT.SetRange("Export Entry No.", OUTORDRSPHeader_LT."Export Entry No.");
                                    OUTORDRSPHeader2_LT.SetRange("File created", false);

                                    if OUTORDRSPHeader2_LT.IsEmpty() then
                                        EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTORDRSPHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                                end;
                            until TempOUTORDRSPHeaderTemp_LTT.Next() = 0;

                            Commit();   // make sure that the created file is not rolled back
                        end;

                        Clear(ExportFileList);
                        TempOUTORDRSPHeaderTemp_LTT.Reset();
                        TempOUTORDRSPHeaderTemp_LTT.DeleteAll();
                    end;

                    if not TempOUTORDRSPHeaderTemp_LTT.Get(TempOUTORDRSPHeader_GTT."No.") then begin
                        TempOUTORDRSPHeaderTemp_LTT.Init();
                        TempOUTORDRSPHeaderTemp_LTT."No." := TempOUTORDRSPHeader_GTT."No.";
                        TempOUTORDRSPHeaderTemp_LTT."ID Receiver" := TempOUTORDRSPHeader_GTT."ID Receiver";
                        TempOUTORDRSPHeaderTemp_LTT."Message Name" := TempOUTORDRSPHeader_GTT."Message Name";
                        TempOUTORDRSPHeaderTemp_LTT.Insert();
                    end;
                    LastReceiverID := TempOUTORDRSPHeader_GTT."ID Receiver";
                end;
                // Datei Kopfsatz
                RecRef_LTR.GetTable(TempOUTORDRSPHeader_GTT);
                LastFieldNo_L := TempOUTORDRSPHeader_GTT.FieldNo("ID Sender");
                if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTORDRSPHeader_GTT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, EDISetup_LT."Export File Add BOM", false) then
                    ExportFileList.Add(Line_L);

                // Positionsdaten
                OUTORDRSPLine_LT.Reset();
                OUTORDRSPLine_LT.SetRange("Document No.", TempOUTORDRSPHeader_GTT."No.");
                if OUTORDRSPLine_LT.FindSet() then begin
                    LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTORDRSPLine_LT);
                    if not HideDialog_G then
                        DialogMgt_LC.OpenDialog(OUTORDRSPLine_LT.Count(), ExportingToFileTxt);
                    repeat
                        RecRef_LTR.GetTable(OUTORDRSPLine_LT);
                        if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTORDRSPLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, true) then
                            ExportFileList.Add(Line_L);
                        if not HideDialog_G then
                            DialogMgt_LC.UpdateDialog(0);
                    until OUTORDRSPLine_LT.Next() = 0;
                    if not HideDialog_G then
                        DialogMgt_LC.CloseDialog();
                end;
                if not SummarizedExport_P then begin
                    FileName_L := EDIMgt_LC.GetFileName(TempOUTORDRSPHeader_GTT."Message Name", TempOUTORDRSPHeader_GTT."No.");
                    BETFNEDIStorage := EDISetup_LT."Storage Provider";
                    WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTORDRSPHeader_GTT."ID Receiver", ErrorResponse, FullFileName);
                    EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT ORDRSP".AsInteger(), StartTime);

                    OUTORDRSPHeader_LT.ReadIsolation := OUTORDRSPHeader_LT.ReadIsolation::UpdLock;
                    OUTORDRSPHeader_LT.Get(TempOUTORDRSPHeader_GTT."No.");
                    if WriteStatus then begin
                        OUTORDRSPHeader_LT."File created" := true;
                        OUTORDRSPHeader_LT."File Creation Date" := Today();
                        OUTORDRSPHeader_LT."File Creation Time" := System.Time();
                        OUTORDRSPHeader_LT."File Name" := FullFileName;
                    end;
                    OUTORDRSPHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                    OUTORDRSPHeader_LT.Modify();

                    if WriteStatus then begin
                        //Aktualisieren des Status bei zugehörigem Export Handler
                        OUTORDRSPHeader2_LT.Reset();
                        OUTORDRSPHeader2_LT.SetFilter("No.", '<>%1', OUTORDRSPHeader_LT."No.");
                        OUTORDRSPHeader2_LT.SetRange("Export Entry No.", OUTORDRSPHeader_LT."Export Entry No.");
                        OUTORDRSPHeader2_LT.SetRange("File created", false);

                        if OUTORDRSPHeader2_LT.IsEmpty() then
                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTORDRSPHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                    end;

                    Commit();   // make sure that the created file is not rolled back

                    Clear(ExportFileList);
                end;
            until TempOUTORDRSPHeader_GTT.Next() = 0;

        if SummarizedExport_P then begin
            TempOUTORDRSPHeaderTemp_LTT.Reset();
            if TempOUTORDRSPHeaderTemp_LTT.FindSet() then begin
                FileName_L := EDIMgt_LC.GetFileName(TempOUTORDRSPHeaderTemp_LTT."Message Name", TempOUTORDRSPHeaderTemp_LTT."No.");
                BETFNEDIStorage := EDISetup_LT."Storage Provider";
                WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTORDRSPHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT ORDRSP".AsInteger(), StartTime);

                repeat
                    OUTORDRSPHeader_LT.ReadIsolation := OUTORDRSPHeader_LT.ReadIsolation::UpdLock;
                    OUTORDRSPHeader_LT.Get(TempOUTORDRSPHeaderTemp_LTT."No.");
                    if WriteStatus then begin
                        OUTORDRSPHeader_LT."File created" := true;
                        OUTORDRSPHeader_LT."File Creation Date" := Today();
                        OUTORDRSPHeader_LT."File Creation Time" := System.Time();
                        OUTORDRSPHeader_LT."File Name" := FullFileName;
                    end;
                    OUTORDRSPHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                    OUTORDRSPHeader_LT.Modify();

                    if WriteStatus then begin
                        //Aktualisieren des Status bei zugehörigem Export Handler
                        OUTORDRSPHeader2_LT.Reset();
                        OUTORDRSPHeader2_LT.SetFilter("No.", '<>%1', OUTORDRSPHeader_LT."No.");
                        OUTORDRSPHeader2_LT.SetRange("Export Entry No.", OUTORDRSPHeader_LT."Export Entry No.");
                        OUTORDRSPHeader2_LT.SetRange("File created", false);

                        if OUTORDRSPHeader2_LT.IsEmpty() then
                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTORDRSPHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                    end;
                until TempOUTORDRSPHeaderTemp_LTT.Next() = 0;

                Commit();   // make sure that the created file is not rolled back
            end;

            Clear(ExportFileList);
        end;
    end;

    procedure AddORDRSPToGlobalTempRec(OUTORDRSPHeader_PT: Record "BET FN OUT ORDRSP Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
    begin
        if not OUTORDRSPHeader_LT.Get(OUTORDRSPHeader_PT."No.") then
            exit;

        OUTORDRSPHeader_LT.TestField("File created", false);

        EDIExportHandler_LT.Get(OUTORDRSPHeader_LT."Export Entry No.");
        EDIExportHandler_LT.TestField(Status, EDIExportHandler_LT.Status::Export);

        TempOUTORDRSPHeader_GTT.Init();
        TempOUTORDRSPHeader_GTT.TransferFields(OUTORDRSPHeader_LT);
        TempOUTORDRSPHeader_GTT.Insert();
    end;

    procedure CheckEDIInfoInSalesOrder(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        SalesLine_LT: Record "Sales Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        NoOrderLineWithOutstandingQtyExistingErr: Label 'No Order Line with outstanding quantity existing.';
        StatusErr: Label '%1 %2 status is not %3.', Comment = '%1 Tablecaption SalesHeader %2 Doc.No. %3 Status=Released';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        //Prüfung ob freigegeben
        IsHandled := false;
        OnCheckEDIInfoInSalesOrderBeforeCheckRelease(EDIExportHandler_PT, SalesHeader_PT, EDIErrorCodesSetup_LT, IsHandled);
        if not IsHandled then
            if SalesHeader_PT.Status <> SalesHeader_PT.Status::Released then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(StatusErr, SalesHeader_PT.TableCaption(), SalesHeader_PT."No.", SalesHeader_PT.Status::Released), '');
            end;

        //Zeilen überprüfen
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Location Code", "No.", "Variant Code");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        // !! SalesLine_LT.SetRange("Quantity Received",0);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);

        if SalesLine_LT.FindSet() then begin
            //Header Prüfen, wenn Zeilen vorhanden
            CheckEDIInfoInSalesHeader(EDIExportHandler_PT, SalesHeader_PT, EDIMgt_LC);
            repeat
                CheckEDIInfoInSalesLine(EDIExportHandler_PT, SalesHeader_PT, SalesLine_LT, EDIMgt_LC);
            until SalesLine_LT.Next() = 0;
        end else begin
            //Keine Zeilen für Erstellung der OUT ORDRSP vorhanden
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := NoOrderLineWithOutstandingQtyExistingErr;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    local procedure CheckEDIInfoInSalesHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeader_PT: Record "Sales Header"; var EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorText_L: Text;
    begin
        EDIErrorCodesSetup_LT.Get();

        this.OnBeforeCheckEDIInfoInSalesHeader(EDIExportHandler_PT, SalesHeader_PT);

        EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(SalesHeader_PT."Sell-to Customer No.", 0));

        // Prüfen, ob eine GLN für ID des Senders ermittelt werden kann.... (an Hand des EDI Partner Codes ermitteln...)
        EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDRSPHeader_LT.FieldCaption("ID Sender"));
        end;

        // Prüfen, ob eine GLN für die Empfänger ID ermittelt werden kann ...
        if EDIMgt_PC.GetReceiverFromEdiPartnerCode(EDIPartner_LT.Code, ErrorText_L) = '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDRSPHeader_LT.FieldCaption("ID Receiver"));
        end;
        OnAfterCheckEDIInfoInSalesHeader(EDIExportHandler_PT, SalesHeader_PT, EDIMgt_PC);
    end;

    local procedure CheckEDIInfoInSalesLine(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; var EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        OUTORDRSPLine_LT: Record "BET FN OUT ORDRSP Line";
        IsHandled: Boolean;
        CannotBeFoundOrIsEmptyErr: Label '%1 cannot be found or is empty', Comment = '%1';
        NotFoundErr: Label '%1 in %2 %3 not found.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin
        EDIErrorCodesSetup_LT.Get();

        this.OnBeforeCheckEDIInfoInSalesLine(EDIExportHandler_PT, SalesHeader_PT, SalesLine_PT);

        // Prüfen, ob eine GLN für die Debitor GLN ermittelt werden kann ...
        EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDRSPLine_LT.FieldCaption("GLN Customer"));
        end;

        // Prüfen, ob eine GLN für den Warenempfänger gefunden werden kann ...
        if EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Ship-to Code", ErrorText_L) = '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesHeader_PT."Sell-to Customer No.", '', ErrorText_L);

        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDRSPLine_LT.FieldCaption("GLN Consignee"));
        end;

        //Währung, codiert
        if EDIMgt_PC.GetEDICurrency(SalesLine_PT."Currency Code") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTORDRSPLine_LT.FieldCaption("Currency Code"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDRSPLine_LT.FieldCaption("Currency Code"));
        end;

        IsHandled := false;
        this.OnBeforeCheckGTINCode(SalesLine_PT, EDIExportHandler_PT, IsHandled);

        if not IsHandled then
            //EAN
            if SalesLine_PT."BET FN GTIN Code" = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(NotFoundErr, SalesLine_PT.FieldCaption("BET FN GTIN Code"), SalesLine_PT.TableCaption(), SalesLine_PT."Line No.");
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                  EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDRSPLine_LT.FieldCaption(EAN));
            end;

        //Masseinheit
        if EDIMgt_PC.GetEDIUnitOfMeasure(SalesLine_PT."Unit of Measure Code") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTORDRSPLine_LT.FieldCaption("Unit of Measure"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDRSPLine_LT.FieldCaption("Unit of Measure"));
        end;
        OnAfterCheckEDIInfoInSalesLine(EDIExportHandler_PT, SalesLine_PT, SalesHeader_PT, EDIMgt_PC);
    end;

    procedure CreateORDRSPFromSalesOrder(var SalesHeader_PT: Record "Sales Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
        SalesLine_LT: Record "Sales Line";
        NextLineNo_L: Integer;
    begin
        SalesHeader_PT.TestField("Document Type", SalesHeader_PT."Document Type"::Order);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if SalesLine_LT.Find('-') then begin
            CreateORDRSPHeaderFromSalesHeader(OUTORDRSPHeader_LT, EDIExportHandler_PT, SalesHeader_PT);
            NextLineNo_L := 1;
            repeat
                CreateORDRSPLineFromSalesLine(OUTORDRSPHeader_LT, NextLineNo_L, SalesLine_LT, SalesHeader_PT);
                NextLineNo_L += 1;
            until SalesLine_LT.Next() = 0;
        end;
    end;

    local procedure CreateORDRSPHeaderFromSalesHeader(var OUTORDRSPHeader_PT: Record "BET FN OUT ORDRSP Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; var SalesHeader_PT: Record "Sales Header")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorText_L: Text;
        ConstKeyInformation_L: Text[6];
        ConstMessageName_L: Text[6];
    begin
        this.OnBeforeCreateORDRSPHeaderFromSalesHeader(OUTORDRSPHeader_PT, EDIExportHandler_PT, SalesHeader_PT);

        EDISetup_LT.Get();
        EDISetup_LT.TestField(EDISetup_LT."ORDRSP Message name");
        ConstMessageName_L := EDISetup_LT."ORDRSP Message name";
        ConstKeyInformation_L := 'BTERSP';

        OUTORDRSPHeader_PT.Init();
        OUTORDRSPHeader_PT."No." := '';
        OUTORDRSPHeader_PT.Insert(true);

        OUTORDRSPHeader_PT.Description := '';
        OUTORDRSPHeader_PT."Creation Date" := WorkDate();
        OUTORDRSPHeader_PT."Creation Time" := Time();

        OUTORDRSPHeader_PT."Record Key" := ConstKeyInformation_L;
        OUTORDRSPHeader_PT."Message Name" := ConstMessageName_L;

        OUTORDRSPHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesHeader_PT."Sell-to Customer No.", 0);

        // Empfänger ID
        OUTORDRSPHeader_PT."ID Receiver" := EDIMgt_LC.GetReceiverFromEdiPartnerCode(OUTORDRSPHeader_PT."EDI Partner Code", ErrorText_L);
        if OUTORDRSPHeader_PT."ID Receiver" = '' then
            OUTORDRSPHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        // Sender ID
        OUTORDRSPHeader_PT."ID Sender" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        OUTORDRSPHeader_PT."Source Type" := Database::"Sales Header";
        OUTORDRSPHeader_PT."Source Subtype" := SalesHeader_PT."Document Type";
        OUTORDRSPHeader_PT."Source No." := SalesHeader_PT."No.";

        OUTORDRSPHeader_PT."Export Entry No." := EDIExportHandler_PT."Entry No.";

        this.OnAfterCreateORDRSPHeaderFromSalesHeaderOnBeforeModify(OUTORDRSPHeader_PT, EDIExportHandler_PT, SalesHeader_PT);

        OUTORDRSPHeader_PT.Modify();
    end;

    local procedure CreateORDRSPLineFromSalesLine(OUTORDRSPHeader_PT: Record "BET FN OUT ORDRSP Header"; NextLineNo_P: Integer; SalesLine_PT: Record "Sales Line"; var SalesHeader_PT: Record "Sales Header")
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTORDRSPLine_LT: Record "BET FN OUT ORDRSP Line";
        Item_LT: Record Item;
        ShipToCode_LT: Record "Ship-to Address";
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        ErrorText_L: Text;
        ConstMessageName_L: Text[6];
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(EDISetup_LT."ORDRSP Message name");
        ConstMessageName_L := EDISetup_LT."ORDRSP Message name";

        this.OnBeforeCreateORDRSPLineFromSalesLine(OUTORDRSPHeader_PT, SalesLine_PT, SalesHeader_PT);

        Item_LT.Get(SalesLine_PT."No.");

        OUTORDRSPLine_LT.Init();
        OUTORDRSPLine_LT."Document No." := OUTORDRSPHeader_PT."No.";
        OUTORDRSPLine_LT."Line No." := NextLineNo_P * 10000;
        OUTORDRSPLine_LT.Insert();

        OUTORDRSPLine_LT."Source Line No." := SalesLine_PT."Line No.";

        OUTORDRSPLine_LT."Record Key" := ConstMessageName_L;
        OUTORDRSPLine_LT."Order Response No." := OUTORDRSPHeader_PT."No.";
        OUTORDRSPLine_LT."Message Function Code" := '';
        OUTORDRSPLine_LT."Order Response Date" := EDIMgt_LC.ConvertInternalDate(WorkDate());
        OUTORDRSPLine_LT."Vendor Order No." := SalesHeader_PT."No.";
        OUTORDRSPLine_LT."Mobi Order No." := '';
        OUTORDRSPLine_LT."Customer Order No." := SalesHeader_PT."External Document No.";
        OUTORDRSPLine_LT."Shipment Date from" := EDIMgt_LC.ConvertInternalDate(SalesLine_PT."Shipment Date");
        OUTORDRSPLine_LT."Shipment Date to" := EDIMgt_LC.ConvertInternalDate(SalesLine_PT."Shipment Date");

        OUTORDRSPLine_LT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        OUTORDRSPLine_LT."GLN Vendor" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        if SalesHeader_PT."Ship-to Code" <> '' then begin
            ShipToCode_LT.Get(SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Ship-to Code");
            OUTORDRSPLine_LT."GLN Consignee" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Ship-to Code", ErrorText_L)
        end;

        if OUTORDRSPLine_LT."GLN Consignee" = '' then
            OUTORDRSPLine_LT."GLN Consignee" := OUTORDRSPLine_LT."GLN Customer";

        OUTORDRSPLine_LT."GLN Invoice Recipient" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesHeader_PT."Bill-to Customer No.", '', ErrorText_L);
        OUTORDRSPLine_LT."GLN Invoicing Party" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        OUTORDRSPLine_LT."Currency Code" := EDIMgt_LC.GetEDICurrency(SalesLine_PT."Currency Code");
        OUTORDRSPLine_LT."Sales Campaign Code" := '';
        OUTORDRSPLine_LT."Price Catalog Code" := '';
        OUTORDRSPLine_LT."Position No." := Format(NextLineNo_P);
        OUTORDRSPLine_LT."Flag Main-/Sub Item" := '';
        OUTORDRSPLine_LT."Activity Type" := '';
        OUTORDRSPLine_LT.EAN := CopyStr(SalesLine_PT."BET FN GTIN Code", 1, MaxStrLen(OUTORDRSPLine_LT.EAN));
        OUTORDRSPLine_LT."Vendor Item No." := SalesLine_PT."No.";
        OUTORDRSPLine_LT."Customer Item No." := CopyStr(EDIMgt_LC.GetItemReferenceNo(SalesLine_PT."No.", SalesLine_PT."Variant Code", SalesLine_PT."Unit of Measure Code", SalesLine_PT."Sell-to Customer No."), 1, MaxStrLen(OUTORDRSPLine_LT."Customer Item No."));
        OUTORDRSPLine_LT.Size := EDIMgt_LC.CreateSizeString(SalesLine_PT."BET FN Size Run", SalesLine_PT."BET FN Size");
        OUTORDRSPLine_LT.Colour := SalesLine_PT."BET FN Colour";
        OUTORDRSPLine_LT."Colour Descr." := SalesLine_PT."BET FN Colour Description";
        OUTORDRSPLine_LT."Item Descr." := Item_LT.Description;
        OUTORDRSPLine_LT."Order Quantity" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(SalesLine_PT.Quantity), 1, MaxStrLen(OUTORDRSPLine_LT."Order Quantity"));
        OUTORDRSPLine_LT."Unit of Measure" := EDIMgt_LC.GetEDIUnitOfMeasure(SalesLine_PT."Unit of Measure Code");
        if BETFNFeatureKeyMgt.IsCancelEntryEnabled() then begin
            OUTORDRSPLine_LT."Quantity Difference" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(SalesLine_PT."BET FN Quantity Canceled"), 1, MaxStrLen(OUTORDRSPLine_LT."Quantity Difference"));

            BETFNSalesCancelEntry.Reset();
            BETFNSalesCancelEntry.SetRange("Document Type", SalesLine_PT."Document Type");
            BETFNSalesCancelEntry.SetRange("Document No.", SalesLine_PT."Document No.");
            BETFNSalesCancelEntry.SetRange("Document Line No.", SalesLine_PT."Line No.");
            if BETFNSalesCancelEntry.FindLast() then
                OUTORDRSPLine_LT."Qty. Difference Reason Code" := CopyStr(BETFNSalesCancelEntry."Cancel Reason Code", 1, MaxStrLen(OUTORDRSPLine_LT."Qty. Difference Reason Code"));
        end else begin
            OUTORDRSPLine_LT."Quantity Difference" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(SalesLine_PT."BET FN Canceled Quantity"), 1, MaxStrLen(OUTORDRSPLine_LT."Quantity Difference"));
            OUTORDRSPLine_LT."Qty. Difference Reason Code" := CopyStr(SalesLine_PT."BET FN Cancel Reason Code", 1, MaxStrLen(OUTORDRSPLine_LT."Qty. Difference Reason Code"));
        end;
        OUTORDRSPLine_LT."Changing Reason Code" := '';
        OUTORDRSPLine_LT."Net Price" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesLine_PT."Unit Price"), 1, MaxStrLen(OUTORDRSPLine_LT."Net Price"));
        OUTORDRSPLine_LT."Suggested Retail Price" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesLine_PT."BET FN Suggested Retail Price"), 1, MaxStrLen(OUTORDRSPLine_LT."Suggested Retail Price"));
        OUTORDRSPLine_LT."Cancelling Reason Code" := '';
        OUTORDRSPLine_LT."GLN Branch" := '';
        OUTORDRSPLine_LT."Miscellaneous Text" := '';
        OUTORDRSPLine_LT."Price Base" := '';
        OnCreateORDRSPLineFromSalesLineBeforeModifeORDRSPLine(OUTORDRSPLine_LT, OUTORDRSPHeader_PT, SalesHeader_PT, SalesLine_PT);

        OUTORDRSPLine_LT.Modify();
    end;

    [Obsolete('#37720 Pending removal - Use ProcessEntryForCreation in BET FN EDI OUT EDI Message Mgt. instead.', '25.5')]
    procedure ReExportToFile(var BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header")
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        BETFNOUTORDRSPHeader."File created" := false;
        BETFNOUTORDRSPHeader."File Creation Date" := 0D;
        BETFNOUTORDRSPHeader."File Creation Time" := 0T;
        BETFNOUTORDRSPHeader."File Name" := '';
        BETFNOUTORDRSPHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTORDRSPHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateORDRSPLineFromSalesLineBeforeModifeORDRSPLine(var OUTORDRSPLine: Record "BET FN OUT ORDRSP Line"; var BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoInSalesLine(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesLine_PT: Record "Sales Line"; SalesHeader_PT: Record "Sales Header"; var EDIMgt_PC: Codeunit "BET FN EDI Mgt");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoInSalesHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeader_PT: Record "Sales Header"; var EDIMgt_PC: Codeunit "BET FN EDI Mgt");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesOrderBeforeCheckRelease(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeader_PT: Record "Sales Header"; EDIErrorCodesSetup_PT: Record "BET FN EDI Error Codes Setup"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckEDIInfoInSalesLine(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckEDIInfoInSalesHeader(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateORDRSPHeaderFromSalesHeader(var OUTORDRSPHeader: Record "BET FN OUT ORDRSP Header"; var EDIExportHandler: Record "BET FN EDI Export Handler"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCreateORDRSPHeaderFromSalesHeaderOnBeforeModify(var OUTORDRSPHeader: Record "BET FN OUT ORDRSP Header"; var EDIExportHandler: Record "BET FN EDI Export Handler"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateORDRSPLineFromSalesLine(OUTORDRSPHeader: Record "BET FN OUT ORDRSP Header"; SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckGTINCode(SalesLine: Record "Sales Line"; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; var IsHandled: Boolean)
    begin
    end;

}