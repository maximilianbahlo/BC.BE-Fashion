/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079456 "BET FN OUT PRICAT Mgt"
{
    //                       "Consignment" über "Umlagerungsdebitor" statt über Artikel füllen (#747)
    //                       "Colour Description" mit CopyStr zuschneiden (#747)
    //                       Filter für SalesHeaderArchive/SalesLineArchive ergänzt (#804)
    Access = Public;
    Permissions = tabledata "BET FN Brand" = r,
                              tabledata "BET FN Colours Assigned" = r,
                              tabledata "BET FN EDI Error Codes Setup" = r,
                              tabledata "BET FN EDI Event Journal" = r,
                              tabledata "BET FN EDI Export Handler" = rm,
                              tabledata "BET FN EDI Partner" = r,
                              tabledata "BET FN EDI Partner Order Type" = r,
                              tabledata "BET FN EDI Setup" = r,
                              tabledata "BET FN OUT PRICAT Header" = rmid,
                              tabledata "BET FN OUT PRICAT Line" = rmid,
                              tabledata "BET FN Sales Zone" = r,
                              tabledata "BET FN Season" = r,
                              tabledata "Customer" = r,
                              tabledata "Item" = r,
                              tabledata "Item Reference" = r,
                              tabledata "Posted Whse. Shipment Header" = r,
                              tabledata "Posted Whse. Shipment Line" = r,
                              tabledata "Sales Header" = ri,
                              tabledata "Sales Header Archive" = r,
                              tabledata "Sales Line" = r,
                              tabledata "Sales Line Archive" = r,
                              tabledata "Sales Shipment Line" = r;

    trigger OnRun()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT PRICAT Header", '', 0, false, HideDialog_G);
    end;

    var
        TempOUTPRICATHeaderTemp_GTT: Record "BET FN OUT PRICAT Header" temporary;
        HideDialog_G: Boolean;

    procedure ExportGlobalTempRecToFile(SummarizedExport_P: Boolean)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTPRICATHeader2_LT: Record "BET FN OUT PRICAT Header";
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        TempOUTPRICATHeaderTemp_LTT: Record "BET FN OUT PRICAT Header" temporary;
        OUTPRICATLine_LT: Record "BET FN OUT PRICAT Line";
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
        IsHandled: Boolean;
    begin
        if TempOUTPRICATHeaderTemp_GTT.IsEmpty() then
            exit;

        EDISetup_LT.Get();

        if EDISetup_LT.Separator = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo(Separator));

        ConstSeparator_L := EDISetup_LT.Separator;
        StartTime := Time();

        TempOUTPRICATHeaderTemp_GTT.Reset();
        TempOUTPRICATHeaderTemp_GTT.SetCurrentKey("ID Receiver");

        if TempOUTPRICATHeaderTemp_GTT.FindSet(true) then
            repeat
                if SummarizedExport_P then begin
                    if (LastReceiverID <> '') and (LastReceiverID <> TempOUTPRICATHeaderTemp_GTT."ID Receiver") then begin
                        TempOUTPRICATHeaderTemp_LTT.Reset();

                        if TempOUTPRICATHeaderTemp_LTT.FindSet() then begin
                            FileName_L := EDIMgt_LC.GetFileName(TempOUTPRICATHeaderTemp_LTT."Message Name", TempOUTPRICATHeaderTemp_LTT."No.");
                            BETFNEDIStorage := EDISetup_LT."Storage Provider";
                            WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTPRICATHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                            EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT PRICAT".AsInteger(), StartTime);

                            repeat
                                OUTPRICATHeader_LT.ReadIsolation := OUTPRICATHeader_LT.ReadIsolation::UpdLock;
                                OUTPRICATHeader_LT.Get(TempOUTPRICATHeaderTemp_LTT."No.");

                                if WriteStatus then begin
                                    OUTPRICATHeader_LT."File created" := true;
                                    OUTPRICATHeader_LT."File Creation Date" := Today();
                                    OUTPRICATHeader_LT."File Creation Time" := System.Time();
                                    OUTPRICATHeader_LT."File Name" := FullFileName;
                                end;
                                OUTPRICATHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                                OUTPRICATHeader_LT.Modify();

                                if WriteStatus then begin
                                    //Aktualisieren des Status bei zugehörigem Export Handler
                                    OUTPRICATHeader2_LT.Reset();
                                    OUTPRICATHeader2_LT.SetFilter("No.", '<>%1', OUTPRICATHeader_LT."No.");
                                    OUTPRICATHeader2_LT.SetRange("Export Entry No.", OUTPRICATHeader_LT."Export Entry No.");
                                    OUTPRICATHeader2_LT.SetRange("File created", false);

                                    if OUTPRICATHeader2_LT.IsEmpty() then
                                        EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTPRICATHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                                end;
                            until TempOUTPRICATHeaderTemp_LTT.Next() = 0;

                            Commit();   // make sure that the created file is not rolled back
                        end;

                        Clear(ExportFileList);
                        TempOUTPRICATHeaderTemp_LTT.Reset();
                        TempOUTPRICATHeaderTemp_LTT.DeleteAll();
                    end;

                    if not TempOUTPRICATHeaderTemp_LTT.Get(TempOUTPRICATHeaderTemp_GTT."No.") then begin
                        TempOUTPRICATHeaderTemp_LTT.Init();
                        TempOUTPRICATHeaderTemp_LTT."No." := TempOUTPRICATHeaderTemp_GTT."No.";
                        TempOUTPRICATHeaderTemp_LTT."ID Receiver" := TempOUTPRICATHeaderTemp_GTT."ID Receiver";
                        TempOUTPRICATHeaderTemp_LTT."Message Name" := TempOUTPRICATHeaderTemp_GTT."Message Name";
                        TempOUTPRICATHeaderTemp_LTT.Insert();
                    end;
                    LastReceiverID := TempOUTPRICATHeaderTemp_GTT."ID Receiver";
                end;

                // Datei Kopfsatz
                IsHandled := false;
                OnExportGlobalTempRecToFileBeforeHeaderData(TempOUTPRICATHeaderTemp_GTT, ExportFileList, IsHandled);
                if not IsHandled then begin
                    RecRef_LTR.GetTable(TempOUTPRICATHeaderTemp_GTT);
                    LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(TempOUTPRICATHeaderTemp_GTT); //statt: OUTPRICATHeaderTemp_GT.FieldNo("ID Sender");
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTPRICATHeaderTemp_GTT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, EDISetup_LT."Export File Add BOM", false) then
                        ExportFileList.Add(Line_L);
                end;

                // Positionsdaten
                IsHandled := false;
                OnExportGlobalTempRecToFileBeforePositionData(TempOUTPRICATHeaderTemp_GTT, ExportFileList, IsHandled);
                if not IsHandled then begin
                    OUTPRICATLine_LT.Reset();
                    OUTPRICATLine_LT.SetRange("Document No.", TempOUTPRICATHeaderTemp_GTT."No.");
                    if OUTPRICATLine_LT.FindSet() then begin
                        LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTPRICATLine_LT);
                        if not HideDialog_G then
                            DialogMgt_LC.OpenDialog(OUTPRICATLine_LT.Count(), ExportingToFileTxt);
                        repeat
                            RecRef_LTR.GetTable(OUTPRICATLine_LT);
                            if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTPRICATLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, true) then
                                ExportFileList.Add(Line_L);
                            if not HideDialog_G then
                                DialogMgt_LC.UpdateDialog(0);
                        until OUTPRICATLine_LT.Next() = 0;
                        if not HideDialog_G then
                            DialogMgt_LC.CloseDialog();
                    end;
                end;

                if not SummarizedExport_P then begin
                    FileName_L := EDIMgt_LC.GetFileName(TempOUTPRICATHeaderTemp_GTT."Message Name", TempOUTPRICATHeaderTemp_GTT."No.");
                    BETFNEDIStorage := EDISetup_LT."Storage Provider";
                    WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTPRICATHeaderTemp_GTT."ID Receiver", ErrorResponse, FullFileName);
                    EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT PRICAT".AsInteger(), StartTime);

                    OUTPRICATHeader_LT.ReadIsolation := OUTPRICATHeader_LT.ReadIsolation::UpdLock;
                    OUTPRICATHeader_LT.Get(TempOUTPRICATHeaderTemp_GTT."No.");

                    if WriteStatus then begin
                        OUTPRICATHeader_LT."File created" := true;
                        OUTPRICATHeader_LT."File Creation Date" := Today();
                        OUTPRICATHeader_LT."File Creation Time" := System.Time();
                        OUTPRICATHeader_LT."File Name" := FullFileName;
                    end;
                    OUTPRICATHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                    OUTPRICATHeader_LT.Modify();

                    if WriteStatus then begin
                        //Aktualisieren des Status bei zugehörigem Export Handler
                        OUTPRICATHeader2_LT.Reset();
                        OUTPRICATHeader2_LT.SetFilter("No.", '<>%1', OUTPRICATHeader_LT."No.");
                        OUTPRICATHeader2_LT.SetRange("Export Entry No.", OUTPRICATHeader_LT."Export Entry No.");
                        OUTPRICATHeader2_LT.SetRange("File created", false);

                        if OUTPRICATHeader2_LT.IsEmpty() then
                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTPRICATHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                    end;

                    Commit();   // make sure that the created file is not rolled back

                    Clear(ExportFileList);
                end;
            until TempOUTPRICATHeaderTemp_GTT.Next() = 0;

        if SummarizedExport_P then begin
            TempOUTPRICATHeaderTemp_LTT.Reset();

            if TempOUTPRICATHeaderTemp_LTT.FindSet() then begin
                FileName_L := EDIMgt_LC.GetFileName(TempOUTPRICATHeaderTemp_LTT."Message Name", TempOUTPRICATHeaderTemp_LTT."No.");
                BETFNEDIStorage := EDISetup_LT."Storage Provider";
                WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTPRICATHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT PRICAT".AsInteger(), StartTime);

                repeat
                    OUTPRICATHeader_LT.ReadIsolation := OUTPRICATHeader_LT.ReadIsolation::UpdLock;
                    OUTPRICATHeader_LT.Get(TempOUTPRICATHeaderTemp_LTT."No.");

                    if WriteStatus then begin
                        OUTPRICATHeader_LT."File created" := true;
                        OUTPRICATHeader_LT."File Creation Date" := Today();
                        OUTPRICATHeader_LT."File Creation Time" := System.Time();
                        OUTPRICATHeader_LT."File Name" := FullFileName;
                    end;
                    OUTPRICATHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                    OUTPRICATHeader_LT.Modify();

                    if WriteStatus then begin
                        //Aktualisieren des Status bei zugehörigem Export Handler
                        OUTPRICATHeader2_LT.Reset();
                        OUTPRICATHeader2_LT.SetFilter("No.", '<>%1', OUTPRICATHeader_LT."No.");
                        OUTPRICATHeader2_LT.SetRange("Export Entry No.", OUTPRICATHeader_LT."Export Entry No.");
                        OUTPRICATHeader2_LT.SetRange("File created", false);

                        if OUTPRICATHeader2_LT.IsEmpty() then
                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTPRICATHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                    end;
                until TempOUTPRICATHeaderTemp_LTT.Next() = 0;

                Commit();   // make sure that the created file is not rolled back
            end;

            Clear(ExportFileList);
        end;
    end;


    procedure AddPRICATToGlobalTempRec(OUTPRICATHeader_PT: Record "BET FN OUT PRICAT Header")
    var
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
    begin
        if not OUTPRICATHeader_LT.Get(OUTPRICATHeader_PT."No.") then
            exit;

        OUTPRICATHeader_LT.TestField("File created", false);

        TempOUTPRICATHeaderTemp_GTT.Init();
        TempOUTPRICATHeaderTemp_GTT.TransferFields(OUTPRICATHeader_LT);
        TempOUTPRICATHeaderTemp_GTT.Insert();
    end;

    procedure CheckEDIInformationOnSalesQuoteOrOrder(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeader_PT: Record "Sales Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        SalesLine_LT: Record "Sales Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        NoLinesInErr: Label 'No %1-Lines in %2 %3.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin

        //Überprüfung des Export Eintrags, ob alle Daten vorhanden sind, die zum Erstellen eines OUT PRICATS benötigt werden
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        CheckEDIInfoInSalesHeader(EDIExportHandler_PT, SalesHeader_PT, EDIMgt_LC);

        //Zeilen überprüfen
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "No.", "Variant Code");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);

        if SalesLine_LT.FindSet() then
            repeat
                CheckEDIInfoInSalesLine(EDIExportHandler_PT, SalesLine_LT, SalesHeader_PT, EDIMgt_LC);
            until SalesLine_LT.Next() = 0
        else begin
            //Keine Zeilen für Erstellung des OUT PRICATs vorhanden
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoLinesInErr, SalesHeader_PT."Document Type", SalesHeader_PT.TableCaption(), SalesHeader_PT."No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    procedure CheckEDIInformationOnPstdWhseShipment(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        TempTempSalesHeader_LTT: Record "Sales Header" temporary;
        TempTempSalesLine_LTT: Record "Sales Line" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        NoLinesInErr: Label 'No %1-Lines in %2 %3.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin

        GetSalesDocFromPstdWhseShipment(PostedWhseShipmentHeader_PT, TempTempSalesHeader_LTT, TempTempSalesLine_LTT);

        //Überprüfung des Export Eintrags, ob alle Daten vorhanden sind, die zum Erstellen eines OUT PRICATS benötigt werden
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        CheckEDIInfoInSalesHeader(EDIExportHandler_PT, TempTempSalesHeader_LTT, EDIMgt_LC);

        //Zeilen überprüfen
        if TempTempSalesLine_LTT.FindSet() then
            repeat
                CheckEDIInfoInSalesLine(EDIExportHandler_PT, TempTempSalesLine_LTT, TempTempSalesHeader_LTT, EDIMgt_LC);
            until TempTempSalesLine_LTT.Next() = 0
        else begin
            //Keine Zeilen für Erstellung des OUT PRICATs vorhanden
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoLinesInErr, TempTempSalesHeader_LTT."Document Type", TempTempSalesHeader_LTT.TableCaption(), TempTempSalesHeader_LTT."No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    procedure CheckEDIInformationOnSalesShipment(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesShipmentHeader_PT: Record "Sales Shipment Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        TempTempSalesHeader_LTT: Record "Sales Header" temporary;
        TempTempSalesLine_LTT: Record "Sales Line" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        NoLinesInErr: Label 'No %1-Lines in %2 %3.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin

        GetSalesDocFromSalesShipment(SalesShipmentHeader_PT, TempTempSalesHeader_LTT, TempTempSalesLine_LTT);

        //Überprüfung des Export Eintrags, ob alle Daten vorhanden sind, die zum Erstellen eines OUT PRICATS benötigt werden
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        CheckEDIInfoInSalesHeader(EDIExportHandler_PT, TempTempSalesHeader_LTT, EDIMgt_LC);

        //Zeilen überprüfen
        if TempTempSalesLine_LTT.FindSet() then
            repeat
                CheckEDIInfoInSalesLine(EDIExportHandler_PT, TempTempSalesLine_LTT, TempTempSalesHeader_LTT, EDIMgt_LC);
            until TempTempSalesLine_LTT.Next() = 0
        else begin
            //Keine Zeilen für Erstellung des OUT PRICATs vorhanden
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoLinesInErr, TempTempSalesHeader_LTT."Document Type", TempTempSalesHeader_LTT.TableCaption(), TempTempSalesHeader_LTT."No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    procedure CheckEDIInformationOnSalesArchive(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeaderArchive_PT: Record "Sales Header Archive"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        TempTempSalesHeader_LTT: Record "Sales Header" temporary;
        TempTempSalesLine_LTT: Record "Sales Line" temporary;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        NoLinesInErr: Label 'No %1-Lines in %2 %3.', Comment = '%1 %2 %3';
        ErrorText_L: Text;
    begin

        GetSalesDocFromArchSalesOrder(SalesHeaderArchive_PT, TempTempSalesHeader_LTT, TempTempSalesLine_LTT);

        //Überprüfung des Export Eintrags, ob alle Daten vorhanden sind, die zum Erstellen eines OUT PRICATS benötigt werden
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        CheckEDIInfoInSalesHeader(EDIExportHandler_PT, TempTempSalesHeader_LTT, EDIMgt_LC);

        //Zeilen überprüfen
        if TempTempSalesLine_LTT.FindSet() then
            repeat
                CheckEDIInfoInSalesLine(EDIExportHandler_PT, TempTempSalesLine_LTT, TempTempSalesHeader_LTT, EDIMgt_LC);
            until TempTempSalesLine_LTT.Next() = 0
        else begin
            //Keine Zeilen für Erstellung des OUT PRICATs vorhanden
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(NoLinesInErr, TempTempSalesHeader_LTT."Document Type", TempTempSalesHeader_LTT.TableCaption(), TempTempSalesHeader_LTT."No.");
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    local procedure CheckEDIInfoInSalesHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeader_PT: Record "Sales Header"; var EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        EDIPartnerCode_L: Code[10];
        HasToBeInErr: Label '%1 has to be %2 in %3 %4.', Comment = '%1 %2 %3 %4';
        ErrorText_L: Text;
    begin
        EDIErrorCodesSetup_LT.Get();

        this.OnBeforeCheckEDIInfoInSalesHeader(EDIExportHandler_PT, SalesHeader_PT);

        EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesHeader_PT."Sell-to Customer No.", 0);
        EDIPartner_LT.Get(EDIPartnerCode_L);

        //Kopf überprüfen
        //Aufträge müssen freigegeben sein
        if (SalesHeader_PT.Status <> SalesHeader_PT.Status::Released) and (SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order) then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(HasToBeInErr, SalesHeader_PT.FieldCaption(Status), SalesHeader_PT.Status::Released, SalesHeader_PT.TableCaption(), SalesHeader_PT."No.");
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
        end;

        //Absender ID - Eigene GLN
        EDIMgt_PC.GetSenderFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTPRICATHeader_LT.FieldCaption("ID Sender"));
        end;

        //Empfänger ID - Kein Nachrichtenempfänger am EDI Partner des Debitors hinterlegt, direkt mit Verk. an Deb. in GLN Tabelle suchen
        if EDIMgt_PC.GetReceiverFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L) = '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesHeader_PT."Sell-to Customer No.", '', ErrorText_L);

        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTPRICATHeader_LT.FieldCaption("ID Receiver"));
        end;
        OnAfterCheckEDIInfoInSalesHeader(EDIExportHandler_PT, SalesHeader_PT, EDIMgt_PC);
        OnAfterCheckEDIInfoInSalesHeader2(EDIExportHandler_PT, SalesHeader_PT, EDIMgt_PC, EDIPartner_LT, EDIErrorCodesSetup_LT, OUTPRICATHeader_LT);
    end;

    local procedure CheckEDIInfoInSalesLine(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesLine_PT: Record "Sales Line"; SalesHeader_PT: Record "Sales Header"; EDIMgt_PC: Codeunit "BET FN EDI Mgt")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ItemReference: Record "Item Reference";
#pragma warning disable AL0432
        BETFNEAN: Record "BET FN EAN";
#pragma warning restore AL0432
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTPRICATLine_LT: Record "BET FN OUT PRICAT Line";
        Season_LT: Record "BET FN Season";
        Item_LT: Record Item;
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        EDIPartnerCode_L: Code[10];
        CannotBeFoundOrIsEmptyErr: Label '%1 cannot be found or is empty', Comment = '%1';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        EDIErrorCodesSetup_LT.Get();

        this.OneBeforeCheckEDIInfoInSalesLine(EDIExportHandler_PT, SalesLine_PT, SalesHeader_PT, EDIMgt_PC);

        EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesLine_PT."Sell-to Customer No.", 0);
        EDIPartner_LT.Get(EDIPartnerCode_L);

        //GLN Kreditor
        EDIMgt_PC.GetSenderFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L);
        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT."GLN Vendor");
        end;

        //Prüfen on GLN Käufer gefunden wird
        //Der Verk. An Debitor wird nur verwendet, wenn der OUT PRICAT Debitor im EDI Partner leer ist
        if EDIPartner_LT."OUT PRICAT Customer No." <> '' then
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, EDIPartner_LT."OUT PRICAT Customer No.", '', ErrorText_L)
        else
            EDIMgt_PC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesLine_PT."Sell-to Customer No.", '', ErrorText_L);

        if ErrorText_L <> '' then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                            EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT."GLN Customer");
        end;

        //Produktgruppe - wenn Konvertierung aktiviert aber keine Konvertierung gefunden wird dann Fehler
        if EDIPartner_LT."Use Product Group Conversion" and (EDIPartnerMgt_LC.GetEDIPartnerProductGroup(EDIPartnerCode_L, SalesLine_PT."No.") = '') then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Product Group Text"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Product Group Text"));
        end;

        //EAN
        IsHandled := false;
#pragma warning disable AL0432
        Clear(BETFNEAN);
        OnCheckEDIInfoInSalesLineBeforeCheckEAN(SalesLine_PT, BETFNEAN, IsHandled);
#pragma warning restore AL0432

        OnCheckEDIInfoInSalesLineBeforeCheckGTIN(SalesLine_PT, ItemReference, IsHandled);

        if not IsHandled then
            if not ItemReference.BETFNGetGTIN(SalesLine_PT."No.", SalesLine_PT."Variant Code", ItemReference) then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption(EAN));
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption(EAN));
            end;

        //Lieferant-Artikelnummer
        if SalesLine_PT."No." = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Vendor Item No."));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Vendor Item No."));
        end;

        //Größengnag
        IsHandled := false;
        OnCheckEDIInfoInSalesLineBeforeCheckSizeRun(SalesLine_PT, IsHandled);
        if not IsHandled then
            if SalesLine_PT."BET FN Size Run" = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Size 1"));
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                  EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Size 1"));
            end;

        //Größe
        IsHandled := false;
        OnCheckEDIInfoInSalesLineBeforeCheckSize(SalesLine_PT, IsHandled);
        if not IsHandled then
            if SalesLine_PT."BET FN Size" = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Size 2"));
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                  EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Size 2"));
            end;

        //Farbe Beschreibung
        IsHandled := false;
        OnCheckEDIInfoInSalesLineBeforeCheckColourDescription(SalesLine_PT, ColoursAssigned_LT, IsHandled);
        if not IsHandled then
            if (not ColoursAssigned_LT.Get(SalesLine_PT."No.", SalesLine_PT."BET FN Colour")) or (ColoursAssigned_LT."Colour Description" = '') then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Colour Description"));
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                  EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Colour Description"));
            end;

        //Lieferanten Artikelbezeichnung
        if (not Item_LT.Get(SalesLine_PT."No.")) or (Item_LT.Description = '') then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Vendor Item Description"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Vendor Item Description"));
        end;

        //Listenpreis EK
        IsHandled := false;
        OnCheckEDIInfoInSalesLineBeforeCatalogPricePurchase(SalesLine_PT, IsHandled);
        if not IsHandled then
            if SalesLine_PT."Unit Price" = 0 then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Catalog Price Purchase"));
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                  EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Catalog Price Purchase"));
            end;

        //Währung, codiert (EK)
        if EDIMgt_PC.GetEDICurrency(SalesLine_PT."Currency Code") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Currency Code (Purch.)"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Currency Code (Purch.)"));
        end;

        //Empf. VK-Preis
        IsHandled := false;
        OnCheckEDIInfoInSalesLineBeforeSuggestedRetailPrice(SalesLine_PT, IsHandled);
        if not IsHandled then
            if EDIPartner_LT."Sugg. Retail Price Mandatory" and (SalesLine_PT."BET FN Suggested Retail Price" = 0) then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Suggested Retail Price"));
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                  EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Suggested Retail Price"));
            end;

        //Währung, codiert (VK)
        if EDIMgt_PC.GetEDICurrency(SalesLine_PT."Currency Code") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Currency Code (Sales)"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Currency Code (Sales)"));
        end;

        //Währung, codiert (Label)
        if EDIMgt_PC.GetEDICurrency(SalesLine_PT."Currency Code") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Currency Code (Label)"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Currency Code (Label)"));
        end;

        //Masseinheit der Bestellmenge/Verbrauchereinheit
        if EDIMgt_PC.GetEDIUnitOfMeasure(SalesLine_PT."Unit of Measure Code") = '' then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Measuring Unit of Order Qty."));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Measuring Unit of Order Qty."));
        end;

        //Farbcode
        IsHandled := false;
        OnCheckEDIInfoInSalesLineBeforeColour(SalesLine_PT, IsHandled);
        if not IsHandled then
            if SalesLine_PT."BET FN Colour" = '' then begin
                EDIExportHandler_PT."Has Error" := true;
                ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption(Colour));
                EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                    EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption(Colour));
            end;

        //Produktgruppe des Lieferanten
        if (not Item_LT.Get(SalesLine_PT."No.")) or (Item_LT."Item Category Code" = '') then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Product Group Code Vendor"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Product Group Code Vendor"));
        end;

        //Warengruppenschlüssel des Kunden - wenn Konvertierung aktiviert aber keine Konvertierung gefunden wird dann Fehler
        if EDIPartner_LT."Use Item Hierarchy Conversion" and (EDIPartnerMgt_LC.GetEDIPartnerItemHierarchy(EDIPartnerCode_L, SalesLine_PT."No.") = '') then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption("Product Group Code Customer"));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption("Product Group Code Customer"));
        end;

        //Saison - wenn Konvertierung aktiviert aber keine Konvertierung gefunden wird dann Fehler
        if EDIPartner_LT."Use Season Conversion" and ((not Season_LT.Get(SalesLine_PT."BET FN Season")) or (EDIPartnerMgt_LC.GetEDIPartnerSeason(EDIPartner_LT.Code, Season_LT.Code) = '')) then begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := StrSubstNo(CannotBeFoundOrIsEmptyErr, OUTPRICATLine_LT.FieldCaption(Season));
            EDIMgt_PC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                              EDIErrorCodesSetup_LT."Error in Lines", ErrorText_L, OUTPRICATLine_LT.FieldCaption(Season));
        end;
        OnAfterCheckEDIInfoInSalesLine(EDIExportHandler_PT, SalesLine_PT, SalesHeader_PT, EDIMgt_PC, EDIPartner_LT);
    end;

    procedure CreatePRICATFromSalesQuoteOrOrder(SalesHeader_PT: Record "Sales Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        SalesLine_LT: Record "Sales Line";
        LineNo_L: Integer;
    begin
        CreatePRICATHeaderFromSalesHeader(OUTPRICATHeader_LT, SalesHeader_PT, EDIExportHandler_PT);
        LineNo_L := 1;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "No.", "Variant Code");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);

        if SalesLine_LT.FindSet(true) then begin
            repeat
                CreatePRICATLineFromSalesLine(OUTPRICATHeader_LT, LineNo_L, SalesLine_LT);
                LineNo_L += 1;
            until SalesLine_LT.Next() = 0;
            OnCreatePRICATFromSalesQuoteOrOrderAfterCreatePRICATLineFromSalesLine(OUTPRICATHeader_LT, SalesHeader_PT);
        end;
    end;

    procedure CreatePRICATFromArchSalesOrder(SalesHeaderArchive_PT: Record "Sales Header Archive"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        TempSalesLine_LTT: Record "Sales Line" temporary;
        LineNo_L: Integer;
    begin
        GetSalesDocFromArchSalesOrder(SalesHeaderArchive_PT, TempSalesHeader_LTT, TempSalesLine_LTT);

        CreatePRICATHeaderFromSalesHeader(OUTPRICATHeader_LT, TempSalesHeader_LTT, EDIExportHandler_PT);

        LineNo_L := 1;
        if TempSalesLine_LTT.FindSet() then
            repeat
                CreatePRICATLineFromSalesLine(OUTPRICATHeader_LT, LineNo_L, TempSalesLine_LTT);
                LineNo_L += 1;
            until TempSalesLine_LTT.Next() = 0;
    end;

    procedure CreatePRICATFromPostedWhseShip(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        TempTempSalesHeader_LTT: Record "Sales Header" temporary;
        TempTempSalesLine_LTT: Record "Sales Line" temporary;
        NextLineNo_L: Integer;
    begin
        //Suchen der (archivierten) Auftragszeilen anhand der gebuchten WA Zeilen
        GetSalesDocFromPstdWhseShipment(PostedWhseShipmentHeader_PT, TempTempSalesHeader_LTT, TempTempSalesLine_LTT);

        //Erstellen des PRICAT anhand der ermittelten Daten
        CreatePRICATHeaderFromSalesHeader(OUTPRICATHeader_LT, TempTempSalesHeader_LTT, EDIExportHandler_PT);
        NextLineNo_L := 1;

        if TempTempSalesLine_LTT.FindSet() then
            repeat
                CreatePRICATLineFromSalesLine(OUTPRICATHeader_LT, NextLineNo_L, TempTempSalesLine_LTT);
                NextLineNo_L += 1;
            until TempTempSalesLine_LTT.Next() = 0;
    end;

    procedure CreatePRICATFromSalesShipment(SalesShipmentHeader_PT: Record "Sales Shipment Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        TempTempSalesHeader_LTT: Record "Sales Header" temporary;
        TempTempSalesLine_LTT: Record "Sales Line" temporary;
        NextLineNo_L: Integer;
    begin
        //Suchen der (archivierten) Auftragszeilen anhand der Sales Shipment lines
        GetSalesDocFromSalesShipment(SalesShipmentHeader_PT, TempTempSalesHeader_LTT, TempTempSalesLine_LTT);

        //Erstellen des PRICAT anhand der ermittelten Daten
        CreatePRICATHeaderFromSalesHeader(OUTPRICATHeader_LT, TempTempSalesHeader_LTT, EDIExportHandler_PT);
        NextLineNo_L := 1;

        if TempTempSalesLine_LTT.FindSet() then
            repeat
                CreatePRICATLineFromSalesLine(OUTPRICATHeader_LT, NextLineNo_L, TempTempSalesLine_LTT);
                NextLineNo_L += 1;
            until TempTempSalesLine_LTT.Next() = 0;
    end;

    local procedure CreatePRICATHeaderFromSalesHeader(var OUTPRICATHeader_PT: Record "BET FN OUT PRICAT Header"; SalesHeader_PT: Record "Sales Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        EDIPartnerCode_L: Code[10];
        ErrorText_L: Text;
        ConstKeyInformation_L: Text[6];
        ConstMessageName_L: Text[6];
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(EDISetup_LT."PRICAT Message Name");
        ConstMessageName_L := EDISetup_LT."PRICAT Message Name";
        ConstKeyInformation_L := 'BTEPRI';

        this.OnBeforeCreatePRICATHeaderFromSalesHeader(OUTPRICATHeader_PT, SalesHeader_PT, EDIExportHandler_PT);

        OUTPRICATHeader_PT.Init();
        OUTPRICATHeader_PT."No." := '';
        OUTPRICATHeader_PT.Insert(true);

        OUTPRICATHeader_PT.Description := '';
        OUTPRICATHeader_PT."Creation Date" := WorkDate();
        OUTPRICATHeader_PT."Creation Time" := Time();

        OUTPRICATHeader_PT."Record Key" := ConstKeyInformation_L;
        OUTPRICATHeader_PT."Message Name" := ConstMessageName_L;

        OUTPRICATHeader_PT."Source Type" := Database::"Sales Header";
        OUTPRICATHeader_PT."Source Subtype" := SalesHeader_PT."Document Type";
        OUTPRICATHeader_PT."Source No." := SalesHeader_PT."No.";
        OUTPRICATHeader_PT."Export Entry No." := EDIExportHandler_PT."Entry No.";

        EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesHeader_PT."Sell-to Customer No.", 0);
        EDIPartner_LT.Get(EDIPartnerCode_L);

        //Sender ID
        OUTPRICATHeader_PT."ID Sender" := EDIMgt_LC.GetSenderFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L);

        //Empfänger ID - Kein Nachrichtenempfänger am EDI Partner des Debitors hinterlegt, direkt mit Verk. an Deb. in GLN Tabelle suchen
        if (EDIPartner_LT."Message Receiver" <> '') and (EDIPartner_LT.MessageReceiverType <> EDIPartner_LT.MessageReceiverType::"Own GLN") then
            OUTPRICATHeader_PT."ID Receiver" := EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIPartnerCode_L, ErrorText_L)
        else
            OUTPRICATHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesHeader_PT."Sell-to Customer No.", '', ErrorText_L);

        this.OnAfterCreatePRICATHeaderFromSalesHeaderOnBeforeModify(OUTPRICATHeader_PT, SalesHeader_PT, EDIExportHandler_PT);

        OUTPRICATHeader_PT.Modify();
    end;

    procedure CreatePRICATLineFromSalesLine(OUTPRICATHeader_PT: Record "BET FN OUT PRICAT Header"; NextLineNo_P: Integer; SalesLine_PT: Record "Sales Line")
    var
        Brands_LT: Record "BET FN Brand";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
#pragma warning disable AL0432        
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
        ItemReference: Record "Item Reference";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTPRICATLine_LT: Record "BET FN OUT PRICAT Line";
        SalesZone_LT: Record "BET FN Sales Zone";
        Season_LT: Record "BET FN Season";
        Customer_LT: Record Customer;
        Item_LT: Record Item;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        ErrorText_L: Text;
        ConstMessageName_L: Text[6];
        IsHandled: Boolean;
    begin
        EDISetup_LT.Get();
        ConstMessageName_L := EDISetup_LT."PRICAT Message Name";

        EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(SalesLine_PT."Sell-to Customer No.", 0));

        IsHandled := false;

#pragma warning disable AL0432
        Clear(EAN_LT);  // only dummy
        OnBeforeCreatePRICATLineFromSalesLine(SalesLine_PT, OUTPRICATLine_LT, EDIPartner_LT, Item_LT, ColoursAssigned_LT, EAN_LT, Season_LT, Customer_LT, IsHandled);
#pragma warning restore AL0432

        OnBeforeCreatePRICATLineFromSalesLineGTIN(SalesLine_PT, OUTPRICATLine_LT, EDIPartner_LT, Item_LT, ColoursAssigned_LT, ItemReference, Season_LT, Customer_LT, IsHandled);

        if not IsHandled then begin
            OUTPRICATLine_LT.Init();
            OUTPRICATLine_LT."Document No." := OUTPRICATHeader_PT."No.";
            OUTPRICATLine_LT."Line No." := NextLineNo_P * 10000;
            OUTPRICATLine_LT.Insert();

            //Artikel-Infos holen
            Item_LT.Get(SalesLine_PT."No.");
            ColoursAssigned_LT.Get(SalesLine_PT."No.", SalesLine_PT."BET FN Colour");
            IsHandled := false;

#pragma warning disable AL0432
            Clear(EAN_LT);  // only dummy
            OnCreatePRICATLineFromSalesLineBeforeGetEAN(SalesLine_PT, EAN_LT, IsHandled);
#pragma warning restore AL0432            

            OnCreatePRICATLineFromSalesLineBeforeGetGTIN(SalesLine_PT, ItemReference, IsHandled);

            if not IsHandled then
                //EAN_LT.GetEAN_FN(SalesLine_PT."No.", SalesLine_PT."Variant Code", EAN_LT);
                ItemReference.BETFNGetGTIN(SalesLine_PT."No.", SalesLine_PT."Variant Code", ItemReference);

            Season_LT.Get(SalesLine_PT."BET FN Season");
            Customer_LT.Get(SalesLine_PT."Sell-to Customer No.");
        end;

        //Zeile befüllen
        OUTPRICATLine_LT."Record Key" := ConstMessageName_L;
        OUTPRICATLine_LT."Catalog Document No." := SalesLine_PT."Document No.";
        OUTPRICATLine_LT."Message Function Code" := '09';
        OUTPRICATLine_LT."Document Date" := EDIMgt_LC.ConvertInternalDate(WorkDate());
        OUTPRICATLine_LT."GLN Vendor" := EDIMgt_LC.GetSenderFromEdiPartnerCode(EDIPartner_LT.Code, ErrorText_L);
        OUTPRICATLine_LT."Additional Partner ID Vendor" := '';

        if EDIPartner_LT."OUT PRICAT Customer No." <> '' then
            OUTPRICATLine_LT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, EDIPartner_LT."OUT PRICAT Customer No.", '', ErrorText_L)
        else
            OUTPRICATLine_LT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesLine_PT."Sell-to Customer No.", '', ErrorText_L);

        OUTPRICATLine_LT."Additional Partner ID Customer" := EDIPartner_LT."Additional Partner ID Customer";
        OUTPRICATLine_LT."Product Group Type Code" := '';
        OUTPRICATLine_LT."Product Group Code" := '';

        if EDIPartner_LT."Use Product Group Conversion" then
            OUTPRICATLine_LT."Product Group Text" := EDIPartnerMgt_LC.GetEDIPartnerProductGroup(EDIPartner_LT.Code, Item_LT."No.")
        else
            OUTPRICATLine_LT."Product Group Text" := '';

        OUTPRICATLine_LT."Position No." := Format(NextLineNo_P);
        OUTPRICATLine_LT."Action Request Code" := '001';
        OUTPRICATLine_LT."Availability Advice Code" := '';
        OUTPRICATLine_LT.EAN := CopyStr(ItemReference."Reference No.", 1, MaxStrLen(OUTPRICATLine_LT.EAN));
        OUTPRICATLine_LT."Vendor Item No." := SalesLine_PT."No.";

        OUTPRICATLine_LT."Customer Item No." := StrSubstNo(EDIMgt_LC.GetItemReferenceNo(SalesLine_PT."No.", SalesLine_PT."Variant Code",
                                                                  SalesLine_PT."Unit of Measure Code", SalesLine_PT."Sell-to Customer No."), 1, MaxStrLen(OUTPRICATLine_LT."Customer Item No."));
        OUTPRICATLine_LT."Size 1" := SalesLine_PT."BET FN Size Run";
        OUTPRICATLine_LT."Size 2" := SalesLine_PT."BET FN Size";
        OUTPRICATLine_LT."Colour Description" := CopyStr(ColoursAssigned_LT."Colour Description", 1, MaxStrLen(OUTPRICATLine_LT."Colour Description"));
        OUTPRICATLine_LT."Form-/Model Code" := '';
        OUTPRICATLine_LT."Tariff No." := CopyStr(Item_LT."Tariff No.", 1, MaxStrLen(OUTPRICATLine_LT."Tariff No."));
        OUTPRICATLine_LT."Serial No." := '';
        OUTPRICATLine_LT."Vendor Item Description" := CopyStr(Item_LT.Description, 1, MaxStrLen(OUTPRICATLine_LT."Vendor Item Description"));
        OUTPRICATLine_LT."Origin Country Code" := EDIMgt_LC.GetEDICountry(Item_LT."Country/Region of Origin Code");
        OUTPRICATLine_LT."Catalog Price Purchase" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesLine_PT."Unit Price"), 1, MaxStrLen(OUTPRICATLine_LT."Catalog Price Purchase"));
        OUTPRICATLine_LT."Currency Code (Purch.)" := EDIMgt_LC.GetEDICurrency(SalesLine_PT."Currency Code");
        OUTPRICATLine_LT."Suggested Retail Price" := CopyStr(EDIMgt_LC.ConvertInternalPrice(SalesLine_PT."BET FN Suggested Retail Price"), 1, MaxStrLen(OUTPRICATLine_LT."Suggested Retail Price"));
        OUTPRICATLine_LT."Currency Code (Sales)" := EDIMgt_LC.GetEDICurrency(SalesLine_PT."Currency Code");
        OUTPRICATLine_LT."Label Price (LCY)" := '';
        OUTPRICATLine_LT."Currency Code (Label)" := EDIMgt_LC.GetEDICurrency(SalesLine_PT."Currency Code");
        OUTPRICATLine_LT."Minimum Order Quantity" := '1';
        OUTPRICATLine_LT."Maximum Order Quantity" := '';
        OUTPRICATLine_LT."Measuring Unit of Order Qty." := EDIMgt_LC.GetEDIUnitOfMeasure(SalesLine_PT."Unit of Measure Code");
        OUTPRICATLine_LT."No. of Consumer Units" := '1';
        OUTPRICATLine_LT."Packing Type" := '';
        OUTPRICATLine_LT."EAN of Substitutes" := '';
        OUTPRICATLine_LT.Colour := SalesLine_PT."BET FN Colour";
        OUTPRICATLine_LT."Form-/Model Description" := '';
        OUTPRICATLine_LT."Product Group Code Vendor" := Item_LT."Item Category Code";

        if EDIPartner_LT."Use Item Hierarchy Conversion" then
            OUTPRICATLine_LT."Product Group Code Customer" := EDIPartnerMgt_LC.GetEDIPartnerItemHierarchy(EDIPartner_LT.Code, Item_LT."No.")
        else
            OUTPRICATLine_LT."Product Group Code Customer" := '';

        OUTPRICATLine_LT."Product Group Code DTB" := '';
        OUTPRICATLine_LT."Purchasing Dept. Code" := Customer_LT."BET FN Division No";
        OUTPRICATLine_LT."PLU Text" := '';
        OUTPRICATLine_LT."Sales Campaign Code" := '';
        OUTPRICATLine_LT."Sales Campaign Price" := '';
        OUTPRICATLine_LT."First Validity Date (Cmp. Pr.)" := '';
        OUTPRICATLine_LT."Last Validity Date (Cmp. Pr.)" := '';

        if EDIPartner_LT."Use Season Conversion" then
            OUTPRICATLine_LT.Season := EDIPartnerMgt_LC.GetEDIPartnerSeason(EDIPartner_LT.Code, Season_LT.Code)
        else
            OUTPRICATLine_LT.Season := Season_LT.Code;

        OUTPRICATLine_LT."Collection Code" := Item_LT."BET FN Collection";
        OUTPRICATLine_LT."Brand/Division" := Item_LT."BET FN Brand";
        OUTPRICATLine_LT.Gender := '';
        OUTPRICATLine_LT."Special Item" := '';

        OUTPRICATLine_LT."Area Item" := EDIMgt_LC.ConvertInternalBoolean(SalesZone_LT.Get(Item_LT."BET FN Sales Zone") and (SalesZone_LT."Area Type" = SalesZone_LT."Area Type"::Area));
        OUTPRICATLine_LT.NOS := EDIMgt_LC.ConvertInternalBoolean(Item_LT."BET FN NOS");
        OUTPRICATLine_LT.Consignment := EDIMgt_LC.ConvertInternalBoolean(Customer_LT."BET FN Transfer Customer");
        //statt: OUTPRICATLine_LT.Consignment := EDIMgt_LC.ConvertInternalBoolean(Item_LT."Purchase Type" = Item_LT."Purchase Type"::"Consigned Goods");
        OUTPRICATLine_LT."Private Brand" := EDIMgt_LC.ConvertInternalBoolean(Brands_LT.Get(Item_LT."BET FN Brand") and Brands_LT."Own Brand");

        OUTPRICATLine_LT.Present := '';
        OUTPRICATLine_LT.Length := '';
        OUTPRICATLine_LT.Width := '';
        OUTPRICATLine_LT.Height := '';
        OUTPRICATLine_LT."Measuring Unit of Dimensions" := '';
        OUTPRICATLine_LT."Gross Weight" := EDIMgt_LC.ConvertInternalWeight(SalesLine_PT."Gross Weight");
        OUTPRICATLine_LT."Net Weight" := EDIMgt_LC.ConvertInternalWeight(SalesLine_PT."Net Weight");
        OUTPRICATLine_LT."Measuring Unit of Weights" := 'KG';
        OUTPRICATLine_LT."Handling Instruction Code" := '';
        OUTPRICATLine_LT."Handling Instruction Descr." := '';
        OUTPRICATLine_LT."Image No." := '';
        OUTPRICATLine_LT.Material := '';
        OUTPRICATLine_LT."Function" := '';
        OUTPRICATLine_LT."Care Instruction Code" := '';
        OUTPRICATLine_LT.Design := '';
        OUTPRICATLine_LT."Product Group Code BTE" := '';
        OUTPRICATLine_LT."GLN Manufacturer" := '';
        OUTPRICATLine_LT."Manufacturer Item No." := '';
        OUTPRICATLine_LT."Manufacturer Colour" := '';
        OUTPRICATLine_LT."Manufacturer Size" := '';
        OUTPRICATLine_LT."Manufacturer Purch. Price" := '';
        OUTPRICATLine_LT."Base Price Group" := '';
        OUTPRICATLine_LT."Base Price Group, Descr." := '';
        OUTPRICATLine_LT."Rounding rule" := '';
        OUTPRICATLine_LT.Area := Item_LT."BET FN Sales Zone";
        OUTPRICATLine_LT.Responsibility := '';
        OUTPRICATLine_LT.VAT := '';
        OUTPRICATLine_LT."Product Group Fedas" := '';
        OUTPRICATLine_LT."Image No. 2" := '';
        OUTPRICATLine_LT."Image No. 3" := '';
        OUTPRICATLine_LT."Image No. 4" := '';
        OUTPRICATLine_LT."Season Code BTE" := '';
        //Herkunft speichern
        OUTPRICATLine_LT."Source Type" := Database::"Sales Line";
        OUTPRICATLine_LT."Source Subtype" := SalesLine_PT."Document Type";
        OUTPRICATLine_LT."Source No." := SalesLine_PT."Document No.";
        OUTPRICATLine_LT."Source Line No." := SalesLine_PT."Line No.";

        OnCreatePRICATLineSlsLnBeforePRICATModify(OUTPRICATHeader_PT, OUTPRICATLine_LT, SalesLine_PT);
        OUTPRICATLine_LT.Modify();
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure CheckCreateOUTPRICATOnOrderType(RecRef_P: RecordRef): Boolean
    var
        EDIPartnerOrderTypes_LT: Record "BET FN EDI Partner Order Type";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        FieldRefDocType_L: FieldRef;
        FieldRefNo_L: FieldRef;
        EDIPartnerCode_L: Code[10];
        PostedWhseShipmentCode: Code[20];
        SalesHeaderDocumentType: Enum "Sales Document Type";
        SalesHeaderNo: Code[20];
    begin
        case RecRef_P.Name() of
            PostedWhseShipmentHeader_LT.TableName():
                begin
                    Clear(TempSalesHeader_LTT);
                    FieldRefNo_L := RecRef_P.Field(PostedWhseShipmentHeader_LT.FieldNo("No."));
                    Evaluate(PostedWhseShipmentCode, FieldRefNo_L.Value());
                    if PostedWhseShipmentHeader_LT.Get(PostedWhseShipmentCode) then
                        if PostedWhseShipmentHeader_LT."BET FN Source Type" = Database::"Sales Line" then begin
#pragma warning disable PC0013
                            if SalesHeader_LT.Get(PostedWhseShipmentHeader_LT."BET FN Source Subtype", PostedWhseShipmentHeader_LT."BET FN Source No") then begin
#pragma warning restore PC0013
                                TempSalesHeader_LTT.TransferFields(SalesHeader_LT);
                                TempSalesHeader_LTT.Insert();
                            end else begin
                                //statt: if not TempSalesHeader_LTT.Get(PostedWhseShipmentHeader_LT."Source Subtype",PostedWhseShipmentHeader_LT."Source No.") then begin
                                SalesHeaderArchive_LT.Reset();
                                SalesHeaderArchive_LT.SetCurrentKey("Document Type", "No.", "Version No.");
                                SalesHeaderArchive_LT.SetRange("No.", PostedWhseShipmentHeader_LT."BET FN Source No");
                                SalesHeaderArchive_LT.SetRange("Document Type", PostedWhseShipmentHeader_LT."BET FN Source Subtype");
                                SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                                if SalesHeaderArchive_LT.FindLast() then begin
                                    TempSalesHeader_LTT.TransferFields(SalesHeaderArchive_LT);
                                    TempSalesHeader_LTT.Insert();
                                end;
                            end;

                            EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(TempSalesHeader_LTT."Sell-to Customer No.", 0);
                            if (EDIPartnerOrderTypes_LT.Get(EDIPartnerCode_L, EDIPartnerOrderTypes_LT."Order Type"::Sale, TempSalesHeader_LTT."BET FN Order Type Variable")) and
                               (EDIPartnerOrderTypes_LT."CreateOUTPRICAT" = EDIPartnerOrderTypes_LT."CreateOUTPRICAT"::"Whse. Shipment Post")
                            then
                                exit(true);
                        end;
                end;
            SalesHeader_LT.TableName():
                begin
                    FieldRefNo_L := RecRef_P.Field(SalesHeader_LT.FieldNo("No."));
                    FieldRefDocType_L := RecRef_P.Field(SalesHeader_LT.FieldNo("Document Type"));
                    SalesHeaderDocumentType := FieldRefDocType_L.Value();
                    Evaluate(SalesHeaderNo, FieldRefNo_L.Value());
                    if SalesHeader_LT.Get(SalesHeaderDocumentType, SalesHeaderNo) then begin
                        if SalesHeader_LT."Document Type" = SalesHeader_LT."Document Type"::Quote then //PRICAT kann bei Angebot unabhängig von EDI Partner Order Types erstellt werden
                            exit(true);
                        EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesHeader_LT."Sell-to Customer No.", 0);
                        if (EDIPartnerOrderTypes_LT.Get(EDIPartnerCode_L, EDIPartnerOrderTypes_LT."Order Type"::Sale, SalesHeader_LT."BET FN Order Type Variable")) and
                           (EDIPartnerOrderTypes_LT."CreateOUTPRICAT" = EDIPartnerOrderTypes_LT."CreateOUTPRICAT"::"Sales Order Release")
                        then
                            exit(true);
                    end;
                end;
            else
                exit(false);
        end;
        exit(false);
    end;

    local procedure GetSalesDocFromPstdWhseShipment(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var SalesHeaderTemp_PTT: Record "Sales Header" temporary; var SalesLineTemp_PTT: Record "Sales Line" temporary)
    var
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesLine_LT: Record "Sales Line";
        SalesLineArchive_LT: Record "Sales Line Archive";
    begin

        Clear(SalesLineTemp_PTT);
        Clear(SalesHeaderTemp_PTT);

#pragma warning disable PC0013
        if SalesHeader_LT.Get(PostedWhseShipmentHeader_PT."BET FN Source Subtype", PostedWhseShipmentHeader_PT."BET FN Source No") then
#pragma warning restore PC0013
            SalesHeaderTemp_PTT.TransferFields(SalesHeader_LT)
        else begin
            SalesHeaderArchive_LT.SetCurrentKey("Document Type", "No.", "Version No.");
            SalesHeaderArchive_LT.SetRange("Document Type", PostedWhseShipmentHeader_PT."BET FN Source Subtype");
            SalesHeaderArchive_LT.SetRange("No.", PostedWhseShipmentHeader_PT."BET FN Source No");
            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
            SalesHeaderArchive_LT.FindLast();
            SalesHeaderTemp_PTT.TransferFields(SalesHeaderArchive_LT);
        end;
        SalesHeaderTemp_PTT.Insert();

        PostedWhseShipmentLine_LT.SetRange("No.", PostedWhseShipmentHeader_PT."No.");
        if PostedWhseShipmentLine_LT.FindSet(true) then
            repeat
                //Sammeln aller Zeilen für die OUT PRICAT
                if PostedWhseShipmentLine_LT."Source Type" = Database::"Sales Line" then begin
                    if SalesLine_LT.Get(PostedWhseShipmentLine_LT."Source Subtype", PostedWhseShipmentLine_LT."Source No.", PostedWhseShipmentLine_LT."Source Line No.") then
                        SalesLineTemp_PTT.TransferFields(SalesLine_LT)
                    else begin
                        SalesLineArchive_LT.SetCurrentKey("Document Type", "Document No.", "Line No.", "Version No.");
                        SalesLineArchive_LT.SetRange("Document No.", PostedWhseShipmentLine_LT."Source No.");
                        SalesLineArchive_LT.SetRange("Document Type", PostedWhseShipmentLine_LT."Source Subtype");
                        SalesLineArchive_LT.SetRange("Line No.", PostedWhseShipmentLine_LT."Source Line No.");
                        SalesLineArchive_LT.SetRange("BET FN Last Archived Version", true);
                        SalesLineArchive_LT.FindLast();
                        SalesLineTemp_PTT.TransferFields(SalesLineArchive_LT);
                    end;
                    SalesLineTemp_PTT.Insert();
                end;
            until PostedWhseShipmentLine_LT.Next() = 0;
    end;

    local procedure GetSalesDocFromArchSalesOrder(SalesHeaderArchive_PT: Record "Sales Header Archive"; var SalesHeaderTemp_PTT: Record "Sales Header" temporary; var SalesLineTemp_PTT: Record "Sales Line" temporary)
    var
        SalesLineArchive_LT: Record "Sales Line Archive";
    begin

        SalesHeaderTemp_PTT.TransferFields(SalesHeaderArchive_PT);
        SalesHeaderTemp_PTT.Insert();

        SalesLineArchive_LT.Reset();
        SalesLineArchive_LT.SetRange("Document Type", SalesHeaderArchive_PT."Document Type");
        SalesLineArchive_LT.SetRange("Document No.", SalesHeaderArchive_PT."No.");
        SalesLineArchive_LT.SetRange("Doc. No. Occurrence", SalesHeaderArchive_PT."Doc. No. Occurrence");
        SalesLineArchive_LT.SetRange("Version No.", SalesHeaderArchive_PT."Version No.");
        SalesLineArchive_LT.SetRange(Type, SalesLineArchive_LT.Type::Item);
        if SalesLineArchive_LT.FindSet(true) then
            repeat
                SalesLineTemp_PTT.TransferFields(SalesLineArchive_LT);
                SalesLineTemp_PTT.Insert();
            until SalesLineArchive_LT.Next() = 0;
    end;

    local procedure GetSalesDocFromSalesShipment(SalesShipmentHeader_PT: Record "Sales Shipment Header"; var SalesHeaderTemp_PTT: Record "Sales Header" temporary; var SalesLineTemp_PTT: Record "Sales Line" temporary)
    var
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesLine_LT: Record "Sales Line";
        SalesLineArchive_LT: Record "Sales Line Archive";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin

        Clear(SalesLineTemp_PTT);
        Clear(SalesHeaderTemp_PTT);

        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesShipmentHeader_PT."Order No.") then
            SalesHeaderTemp_PTT.TransferFields(SalesHeader_LT)
        else begin
            SalesHeaderArchive_LT.SetCurrentKey("Document Type", "No.", "Version No.");
            SalesHeaderArchive_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
            SalesHeaderArchive_LT.SetRange("No.", SalesShipmentHeader_PT."Order No.");
            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
            SalesHeaderArchive_LT.FindLast();
            SalesHeaderTemp_PTT.TransferFields(SalesHeaderArchive_LT);
        end;
        SalesHeaderTemp_PTT.Insert();

        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_PT."No.");
        SalesShipmentLine_LT.SetRange(Type, SalesShipmentLine_LT.Type::Item);
        if SalesShipmentLine_LT.FindSet(true) then
            repeat
                //Sammeln aller Zeilen für die OUT PRICAT
                if SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, SalesShipmentLine_LT."Order No.", SalesShipmentLine_LT."Order Line No.") then
                    SalesLineTemp_PTT.TransferFields(SalesLine_LT)
                else begin
                    SalesLineArchive_LT.SetCurrentKey("Document Type", "Document No.", "Line No.", "Version No.");
                    SalesLineArchive_LT.SetRange("Document No.", SalesShipmentLine_LT."Order No.");
                    SalesLineArchive_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
                    SalesLineArchive_LT.SetRange("Line No.", SalesShipmentLine_LT."Order Line No.");
                    SalesLineArchive_LT.SetRange("BET FN Last Archived Version", true);
                    SalesLineArchive_LT.FindLast();
                    SalesLineTemp_PTT.TransferFields(SalesLineArchive_LT);
                end;
                SalesLineTemp_PTT.Insert();
            until SalesShipmentLine_LT.Next() = 0;
    end;

    [Obsolete('#36315: Use ResetForNewExport in BET FN EDI OUT EDI Message Mgt. instead.', '25.5')]
    procedure ReExportToFile(var BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header")
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        BETFNOUTPRICATHeader."File created" := false;
        BETFNOUTPRICATHeader."File Creation Date" := 0D;
        BETFNOUTPRICATHeader."File Creation Time" := 0T;
        BETFNOUTPRICATHeader."File Name" := '';
        BETFNOUTPRICATHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTPRICATHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePRICATLineSlsLnBeforePRICATModify(BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header"; var BETFNOUTPRICATLine: Record "BET FN OUT PRICAT Line"; SalesLine: Record "Sales Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoInSalesLine(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesLine_PT: Record "Sales Line"; SalesHeader_PT: Record "Sales Header"; var EDIMgt_PC: Codeunit "BET FN EDI Mgt"; var EDIPartner_LT: Record "BET FN EDI Partner");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoInSalesHeader(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesHeader_PT: Record "Sales Header"; var EDIMgt_PC: Codeunit "BET FN EDI Mgt");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEDIInfoInSalesHeader2(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesHeader: Record "Sales Header"; var EDIMgt: Codeunit "BET FN EDI Mgt"; EDIPartner: Record "BET FN EDI Partner"; EDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup"; OUTPRICATHeader: Record "BET FN OUT PRICAT Header")
    begin
    end;

#pragma warning disable AL0432
    [Obsolete('Replaced by OnCheckEDIInfoInSalesLineBeforeCheckGTIN, switch to the new event immediately', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesLineBeforeCheckEAN(var SalesLine: Record "Sales Line"; var EAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;
#pragma warning restore AL0432

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesLineBeforeCheckGTIN(var SalesLine: Record "Sales Line"; var ItemReference: Record "Item Reference"; var IsHandled: Boolean)
    begin
    end;

#pragma warning disable AL0432
    [Obsolete('Replaced by OnCreatePRICATLineFromSalesLineBeforeGetGTIN, switch to the new event immediately', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnCreatePRICATLineFromSalesLineBeforeGetEAN(var SalesLine: Record "Sales Line"; var EAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;
#pragma warning restore AL0432

    [IntegrationEvent(false, false)]
    local procedure OnCreatePRICATLineFromSalesLineBeforeGetGTIN(var SalesLine: Record "Sales Line"; var ItemReference: Record "Item Reference"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportGlobalTempRecToFileBeforeHeaderData(var TempOUTPRICATHeader: Record "BET FN OUT PRICAT Header" temporary; var ExportFileList: List of [Text]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportGlobalTempRecToFileBeforePositionData(var TempOUTPRICATHeader: Record "BET FN OUT PRICAT Header" temporary; var ExportFileList: List of [Text]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePRICATFromSalesQuoteOrOrderAfterCreatePRICATLineFromSalesLine(var OUTPRICATHeader: Record "BET FN OUT PRICAT Header"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesLineBeforeCheckSizeRun(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesLineBeforeCheckSize(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesLineBeforeCheckColourDescription(var SalesLine: Record "Sales Line"; var ColoursAssigned: Record "BET FN Colours Assigned"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesLineBeforeCatalogPricePurchase(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesLineBeforeSuggestedRetailPrice(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckEDIInfoInSalesLineBeforeColour(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

#pragma warning disable AL0432
    [Obsolete('Replaced by OnBeforeCreatePRICATLineFromSalesLineGTIN, switch to the new event immediately', '26.3')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePRICATLineFromSalesLine(var SalesLine: Record "Sales Line"; var OUTPRICATLine: Record "BET FN OUT PRICAT Line"; EDIPartner: Record "BET FN EDI Partner"; var Item: Record Item; var ColoursAssigned: Record "BET FN Colours Assigned"; var EAN: Record "BET FN EAN"; var Season: Record "BET FN Season"; var Customer: Record Customer; var IsHandled: Boolean)
    begin
    end;
#pragma warning restore AL0432

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePRICATLineFromSalesLineGTIN(var SalesLine: Record "Sales Line"; var BETFNOUTPRICATLine: Record "BET FN OUT PRICAT Line"; BETFNEDIPartner: Record "BET FN EDI Partner"; var Item: Record Item; var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var ItemReference: Record "Item Reference"; var BETFNSeason: Record "BET FN Season"; var Customer: Record Customer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckEDIInfoInSalesHeader(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OneBeforeCheckEDIInfoInSalesLine(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; EDIMgt: Codeunit "BET FN EDI Mgt")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreatePRICATHeaderFromSalesHeader(var OUTPRICATHeader: Record "BET FN OUT PRICAT Header"; SalesHeader: Record "Sales Header"; var EDIExportHandler: Record "BET FN EDI Export Handler")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCreatePRICATHeaderFromSalesHeaderOnBeforeModify(var OUTPRICATHeader: Record "BET FN OUT PRICAT Header"; SalesHeader: Record "Sales Header"; var EDIExportHandler: Record "BET FN EDI Export Handler")
    begin
    end;
}