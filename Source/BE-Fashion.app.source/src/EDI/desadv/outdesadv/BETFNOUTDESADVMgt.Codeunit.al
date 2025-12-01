/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079460 "BET FN OUT DESADV Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                              tabledata "BET FN EDI Error Codes Setup" = r,
                              tabledata "BET FN EDI Event Journal" = r,
                              tabledata "BET FN EDI Export Handler" = rm,
                              tabledata "BET FN EDI Partner" = r,
                              tabledata "BET FN EDI Setup" = r,
                              tabledata "BET FN OUT DESADV Header" = rmi,
                              tabledata "BET FN OUT DESADV Line" = rmi,
                              tabledata "BET FN Package Header Archive" = ri,
                              tabledata "BET FN Package Line Archive" = r,
                              tabledata "BET FN VERPAC Line" = rmi,
                              tabledata "Customer" = r,
                              tabledata "Item" = r,
                              tabledata "Posted Whse. Shipment Header" = rm,
                              tabledata "Posted Whse. Shipment Line" = r,
                              tabledata "Return Shipment Line" = r,
                              tabledata "Sales Shipment Header" = r,
                              tabledata "Sales Shipment Line" = r,
                              tabledata "Ship-to Address" = r,
                              tabledata "Vendor" = r;

    trigger OnRun()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT DESADV Header", '', 0, false, HideDialog_G);
    end;

    var
        TempOUTDESADVHeader_GTT: Record "BET FN OUT DESADV Header" temporary;
        HideDialog_G: Boolean;

    procedure ExportGlobalTempRecToFile(SummarizedExport_P: Boolean)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTDESADVHeader2_LT: Record "BET FN OUT DESADV Header";
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        TempOUTDESADVHeaderTemp_LTT: Record "BET FN OUT DESADV Header" temporary;
        OUTDESADVLine_LT: Record "BET FN OUT DESADV Line";
        VERPACLine_LT: Record "BET FN VERPAC Line";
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
        FileName_L: Text;
        FullFileName: Text[2048];
        LastReceiverID: Text;
        Line_L: Text;
        ErrorResponse: Text[250];
        StartTime: Time;
    begin
        if TempOUTDESADVHeader_GTT.IsEmpty() then
            exit;

        EDISetup_LT.Get();
        if EDISetup_LT.Separator = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo(Separator));
        ConstSeparator_L := EDISetup_LT.Separator;
        StartTime := Time();

        TempOUTDESADVHeader_GTT.Reset();
        TempOUTDESADVHeader_GTT.SetCurrentKey("ID Receiver");
        if TempOUTDESADVHeader_GTT.FindSet(true) then
            repeat
                if SummarizedExport_P then begin
                    if (LastReceiverID <> '') and (LastReceiverID <> TempOUTDESADVHeader_GTT."ID Receiver") then begin
                        TempOUTDESADVHeaderTemp_LTT.Reset();
                        if TempOUTDESADVHeaderTemp_LTT.FindSet() then begin
                            FileName_L := EDIMgt_LC.GetFileName(TempOUTDESADVHeaderTemp_LTT."Message Name", TempOUTDESADVHeaderTemp_LTT."No.");
                            BETFNEDIStorage := EDISetup_LT."Storage Provider";
                            WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, CopyStr(FileName_L, 1, 2048), TempOUTDESADVHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                            EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT DESADV".AsInteger(), StartTime);

                            repeat
                                OUTDESADVHeader_LT.ReadIsolation := OUTDESADVHeader_LT.ReadIsolation::UpdLock;
                                OUTDESADVHeader_LT.Get(TempOUTDESADVHeaderTemp_LTT."No.");
                                if WriteStatus then begin
                                    OUTDESADVHeader_LT."File created" := true;
                                    OUTDESADVHeader_LT."File Creation Date" := Today();
                                    OUTDESADVHeader_LT."File Creation Time" := System.Time();
                                    OUTDESADVHeader_LT."File Name" := FullFileName;
                                end;
                                OUTDESADVHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                                OUTDESADVHeader_LT.Modify();

                                if WriteStatus then begin
                                    //Aktualisieren des Status bei zugehörigem Export Handler
                                    OUTDESADVHeader2_LT.Reset();
                                    OUTDESADVHeader2_LT.SetFilter("No.", '<>%1', OUTDESADVHeader_LT."No.");
                                    OUTDESADVHeader2_LT.SetRange("Export Entry No.", OUTDESADVHeader_LT."Export Entry No.");
                                    OUTDESADVHeader2_LT.SetRange("File created", false);

                                    if OUTDESADVHeader2_LT.IsEmpty() then
                                        EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTDESADVHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                                end;
                            until TempOUTDESADVHeaderTemp_LTT.Next() = 0;

                            Commit();   // make sure that the created file is not rolled back
                        end;

                        Clear(ExportFileList);
                        TempOUTDESADVHeaderTemp_LTT.Reset();
                        TempOUTDESADVHeaderTemp_LTT.DeleteAll();
                    end;

                    if not TempOUTDESADVHeaderTemp_LTT.Get(TempOUTDESADVHeader_GTT."No.") then begin
                        TempOUTDESADVHeaderTemp_LTT.Init();
                        TempOUTDESADVHeaderTemp_LTT."No." := TempOUTDESADVHeader_GTT."No.";
                        TempOUTDESADVHeaderTemp_LTT."ID Receiver" := TempOUTDESADVHeader_GTT."ID Receiver";
                        TempOUTDESADVHeaderTemp_LTT."Message Name" := TempOUTDESADVHeader_GTT."Message Name";
                        TempOUTDESADVHeaderTemp_LTT.Insert();
                    end;
                    LastReceiverID := TempOUTDESADVHeader_GTT."ID Receiver";
                end;
                // Datei Kopfsatz
                RecRef_LTR.GetTable(TempOUTDESADVHeader_GTT);
                LastFieldNo_L := TempOUTDESADVHeader_GTT.FieldNo("ID Sender");
                if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTDESADVHeader_GTT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, EDISetup_LT."Export File Add BOM", false) then
                    ExportFileList.Add(Line_L);

                // OUT VERPAC
                VERPACLine_LT.Reset();
                VERPACLine_LT.SetRange("Document No.", TempOUTDESADVHeader_GTT."No.");
                if VERPACLine_LT.FindSet() then begin
                    LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(VERPACLine_LT);
                    if not HideDialog_G then
                        DialogMgt_LC.OpenDialog(OUTDESADVLine_LT.Count(), ExportingToFileTxt);
                    repeat
                        RecRef_LTR.GetTable(VERPACLine_LT);
                        if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, VERPACLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, true) then
                            ExportFileList.Add(Line_L);
                        if not HideDialog_G then
                            DialogMgt_LC.UpdateDialog(0);

                        if TempOUTDESADVHeader_GTT."SendPackageData" = TempOUTDESADVHeader_GTT."SendPackageData"::Detail then begin
                            // OUT DESADV Zeilen
                            SetHideDialog(true);

                            // Positionsdaten
                            OUTDESADVLine_LT.Reset();
                            OUTDESADVLine_LT.SetRange("Document No.", TempOUTDESADVHeader_GTT."No.");
                            OUTDESADVLine_LT.SetFilter("Source No.", VERPACLine_LT."Source No.");
                            if OUTDESADVLine_LT.FindSet() then begin
                                LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTDESADVLine_LT);
                                if not HideDialog_G then
                                    DialogMgt_LC.OpenDialog(OUTDESADVLine_LT.Count(), ExportingToFileTxt);
                                repeat
                                    RecRef_LTR.GetTable(OUTDESADVLine_LT);
                                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTDESADVLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, true) then
                                        ExportFileList.Add(Line_L);
                                    if not HideDialog_G then
                                        DialogMgt_LC.UpdateDialog(0);
                                until OUTDESADVLine_LT.Next() = 0;
                                if not HideDialog_G then
                                    DialogMgt_LC.CloseDialog();
                            end;
                            SetHideDialog(false);
                        end;

                    until VERPACLine_LT.Next() = 0;
                    if not HideDialog_G then
                        DialogMgt_LC.CloseDialog();
                end;

                // OUT DESADV Zeilen exportieren, wenn wenn keine Paketdetails gesendet werden sollen
                if not (TempOUTDESADVHeader_GTT."SendPackageData" = TempOUTDESADVHeader_GTT."SendPackageData"::Detail) then begin
                    SetHideDialog(true);

                    // Positionsdaten
                    OUTDESADVLine_LT.Reset();
                    OUTDESADVLine_LT.SetRange("Document No.", TempOUTDESADVHeader_GTT."No.");
                    OUTDESADVLine_LT.SetFilter("Source No.", VERPACLine_LT."Source No.");
                    if OUTDESADVLine_LT.FindSet() then begin
                        LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTDESADVLine_LT);
                        if not HideDialog_G then
                            DialogMgt_LC.OpenDialog(OUTDESADVLine_LT.Count(), ExportingToFileTxt);
                        repeat
                            RecRef_LTR.GetTable(OUTDESADVLine_LT);
                            if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTDESADVLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, true) then
                                ExportFileList.Add(Line_L);
                            if not HideDialog_G then
                                DialogMgt_LC.UpdateDialog(0);
                        until OUTDESADVLine_LT.Next() = 0;
                        if not HideDialog_G then
                            DialogMgt_LC.CloseDialog();
                    end;
                    SetHideDialog(false);
                end;

                if not SummarizedExport_P then begin
                    FileName_L := EDIMgt_LC.GetFileName(TempOUTDESADVHeader_GTT."Message Name", TempOUTDESADVHeader_GTT."No.");
                    BETFNEDIStorage := EDISetup_LT."Storage Provider";
                    WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, CopyStr(FileName_L, 1, 2048), TempOUTDESADVHeader_GTT."ID Receiver", ErrorResponse, FullFileName);
                    EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT DESADV".AsInteger(), StartTime);

                    OUTDESADVHeader_LT.ReadIsolation := OUTDESADVHeader_LT.ReadIsolation::UpdLock;
                    OUTDESADVHeader_LT.Get(TempOUTDESADVHeader_GTT."No.");

                    if WriteStatus then begin
                        OUTDESADVHeader_LT."File created" := true;
                        OUTDESADVHeader_LT."File Creation Date" := Today();
                        OUTDESADVHeader_LT."File Creation Time" := System.Time();
                        OUTDESADVHeader_LT."File Name" := FullFileName;
                    end;
                    OUTDESADVHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                    OUTDESADVHeader_LT.Modify();

                    if WriteStatus then begin
                        //Aktualisieren des Status bei zugehörigem Export Handler
                        OUTDESADVHeader2_LT.Reset();
                        OUTDESADVHeader2_LT.SetFilter("No.", '<>%1', OUTDESADVHeader_LT."No.");
                        OUTDESADVHeader2_LT.SetRange("Export Entry No.", OUTDESADVHeader_LT."Export Entry No.");
                        OUTDESADVHeader2_LT.SetRange("File created", false);

                        if OUTDESADVHeader2_LT.IsEmpty() then
                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTDESADVHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);

                    end;

                    Commit();   // make sure that the created file is not rolled back

                    Clear(ExportFileList);
                end;
            until TempOUTDESADVHeader_GTT.Next() = 0;

        if SummarizedExport_P then begin
            TempOUTDESADVHeaderTemp_LTT.Reset();

            if TempOUTDESADVHeaderTemp_LTT.FindSet() then begin
                FileName_L := EDIMgt_LC.GetFileName(TempOUTDESADVHeaderTemp_LTT."Message Name", TempOUTDESADVHeaderTemp_LTT."No.");
                BETFNEDIStorage := EDISetup_LT."Storage Provider";
                WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, CopyStr(FileName_L, 1, 2048), TempOUTDESADVHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT DESADV".AsInteger(), StartTime);
                repeat
                    OUTDESADVHeader_LT.ReadIsolation := OUTDESADVHeader_LT.ReadIsolation::UpdLock;
                    OUTDESADVHeader_LT.Get(TempOUTDESADVHeaderTemp_LTT."No.");
                    if WriteStatus then begin
                        OUTDESADVHeader_LT."File created" := true;
                        OUTDESADVHeader_LT."File Creation Date" := Today();
                        OUTDESADVHeader_LT."File Creation Time" := System.Time();
                        OUTDESADVHeader_LT."File Name" := FullFileName;
                    end;
                    OUTDESADVHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                    OUTDESADVHeader_LT.Modify();

                    if WriteStatus then begin
                        //Aktualisieren des Status bei zugehörigem Export Handler
                        OUTDESADVHeader2_LT.Reset();
                        OUTDESADVHeader2_LT.SetFilter("No.", '<>%1', OUTDESADVHeader_LT."No.");
                        OUTDESADVHeader2_LT.SetRange("Export Entry No.", OUTDESADVHeader_LT."Export Entry No.");
                        OUTDESADVHeader2_LT.SetRange("File created", false);

                        if OUTDESADVHeader2_LT.IsEmpty() then
                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTDESADVHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                    end;
                until TempOUTDESADVHeaderTemp_LTT.Next() = 0;

                Commit();   // make sure that the created file is not rolled back
            end;
            Clear(ExportFileList);
        end;
    end;

    procedure AddDESADVToGlobalTempRec(OUTDESADVHeader_PT: Record "BET FN OUT DESADV Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
    begin
        if not OUTDESADVHeader_LT.Get(OUTDESADVHeader_PT."No.") then
            exit;

        OUTDESADVHeader_LT.TestField("File created", false);

        EDIExportHandler_LT.Get(OUTDESADVHeader_PT."Export Entry No.");
        EDIExportHandler_LT.TestField(Status, EDIExportHandler_LT.Status::Export);

        TempOUTDESADVHeader_GTT.Init();
        TempOUTDESADVHeader_GTT.TransferFields(OUTDESADVHeader_LT);
        TempOUTDESADVHeader_GTT.Insert();
    end;

    procedure CheckEdiInformationForPostWhseShip(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        OUTDESADVLine_LT: Record "BET FN OUT DESADV Line";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        NoPackageDataErr: Label 'There is no package information for posted whse. shipment %1. According to EDI Partner %2, package information is required.', Comment = '%1 %2';
        PostedSalesShipmentLinesWithoutEanExistErr: Label 'There are posted sales shipment lines without an EAN.';
        SalesShipmentsForMultipleCustomersExistErr: Label 'Posted whse. shipment %1 contains sales orders for different customers.', Comment = '%1';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        // Prüft den Export Entry auf Fehler
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        this.OnBeforeCheckEdiInformationForPostWhseShip(EDIExportHandler_PT, PostedWhseShipmentHeader_PT);

        PostedWhseShipmentLine_LT.Reset();
        PostedWhseShipmentLine_LT.SetRange("No.", PostedWhseShipmentHeader_PT."No.");
        PostedWhseShipmentLine_LT.SetRange("Source Type", Database::"Sales Line");
        if PostedWhseShipmentLine_LT.FindSet() then begin
            SalesShipmentHeader_LT.Get(PostedWhseShipmentLine_LT."Posted Source No.");
            EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(PostedWhseShipmentHeader_PT."BET FN Destination No", 0));

            // Prüfen, ob eine GLN für die Empfänger ID ermittelt werden kann ...
            if EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIPartner_LT.Code, ErrorText_L) = '' then
                EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesShipmentHeader_LT."Sell-to Customer No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVHeader_LT.FieldCaption("ID Receiver"));
            end;

            // Prüfen, ob eine GLN für ID des Senders ermittelt werden kann....
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVHeader_LT.FieldCaption("ID Sender"));
            end;

            // Prüfen, ob eine GLN für die Debitor GLN ermittelt werden kann ...
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesShipmentHeader_LT."Sell-to Customer No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVLine_LT.FieldCaption("GLN Customer"));
            end;

            // Prüfen, ob eine GLN für den Warenempfänger gefunden werden kann ...
            if EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesShipmentHeader_LT."Sell-to Customer No.", SalesShipmentHeader_LT."Ship-to Code", ErrorText_L) = '' then
                EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesShipmentHeader_LT."Sell-to Customer No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVLine_LT.FieldCaption("GLN Consignee"));
            end;

            // Prüfen, ob Paketdaten vorhanden sind je nach Einrichtung am EDI Partner
            if EDIPartner_LT."SendPackageData" in [EDIPartner_LT."SendPackageData"::Detail] then begin
                PackageHeaderArchive_LT.Reset();
                PackageHeaderArchive_LT.SetRange("Posted Ship. No.", PostedWhseShipmentHeader_PT."No.");
                if PackageHeaderArchive_LT.IsEmpty() then begin
                    EDIExportHandler_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(NoPackageDataErr, PostedWhseShipmentHeader_PT."No.", EDIPartner_LT.Code);
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                        EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;
            end;

            repeat
                if SalesShipmentLine_LT.Get(PostedWhseShipmentLine_LT."Posted Source No.", PostedWhseShipmentLine_LT."Source Line No.") then begin
                    IsHandled := false;
                    OnBeforeCheckEANCodeForPostWhseShip(SalesShipmentLine_LT, EDIExportHandler_PT, IsHandled);

                    if not IsHandled then
                        if SalesShipmentLine_LT."BET FN GTIN Code" = '' then begin
                            EDIExportHandler_PT."Has Error" := true;
                            ErrorText_L := PostedSalesShipmentLinesWithoutEanExistErr;
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                                EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, SalesShipmentLine_LT.FieldCaption("BET FN GTIN Code"));
                        end;
                end;

                if SalesShipmentLine_LT."Sell-to Customer No." <> SalesShipmentHeader_LT."Sell-to Customer No." then begin
                    EDIExportHandler_PT."Has Error" := true;
                    ErrorText_L := StrSubstNo(SalesShipmentsForMultipleCustomersExistErr, PostedWhseShipmentHeader_PT."No.");
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                        EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');
                end;


            until PostedWhseShipmentLine_LT.Next() = 0;
        end;

        this.OnAfterCheckEdiInformationForPostWhseShipOnBeforeModify(EDIExportHandler_PT, PostedWhseShipmentHeader_PT);

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    procedure CheckEdiInformationForSalesShipment(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; SalesShipmentHeader_PT: Record "Sales Shipment Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        OUTDESADVLine_LT: Record "BET FN OUT DESADV Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        PostedSalesLinesWithoutEanExistErr: Label 'There are posted sales shipment lines without an EAN.';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        // Prüft den Export Entry auf Fehler
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        this.OnBeforeCheckEdiInformationForSalesShipment(EDIExportHandler_PT, SalesShipmentHeader_PT);

        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_PT."No.");
        SalesShipmentLine_LT.SetRange(Type, SalesShipmentLine_LT.Type::Item);
        if SalesShipmentLine_LT.FindSet() then begin
            EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(SalesShipmentHeader_PT."Sell-to Customer No.", 0));

            // Prüfen, ob eine GLN für die Empfänger ID ermittelt werden kann ...
            if EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIPartner_LT.Code, ErrorText_L) = '' then
                EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesShipmentHeader_PT."Sell-to Customer No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVHeader_LT.FieldCaption("ID Receiver"));
            end;

            // Prüfen, ob eine GLN für ID des Senders ermittelt werden kann....
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVHeader_LT.FieldCaption("ID Sender"));
            end;

            // Prüfen, ob eine GLN für die Debitor GLN ermittelt werden kann ...
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesShipmentHeader_PT."Sell-to Customer No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVLine_LT.FieldCaption("GLN Customer"));
            end;

            // Prüfen, ob eine GLN für den Warenempfänger gefunden werden kann ...
            if EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesShipmentHeader_PT."Sell-to Customer No.", SalesShipmentHeader_PT."Ship-to Code", ErrorText_L) = '' then
                EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesShipmentHeader_PT."Sell-to Customer No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVLine_LT.FieldCaption("GLN Consignee"));
            end;

            repeat
                IsHandled := false;
                OnBeforeCheckEANCodeForSalesShipment(SalesShipmentLine_LT, EDIExportHandler_PT, IsHandled);

                if not IsHandled then
                    if SalesShipmentLine_LT."BET FN GTIN Code" = '' then begin
                        EDIExportHandler_PT."Has Error" := true;
                        ErrorText_L := PostedSalesLinesWithoutEanExistErr;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, SalesShipmentLine_LT.FieldCaption("BET FN GTIN Code"));
                    end;
            until SalesShipmentLine_LT.Next() = 0;
        end;

        this.OnAfterCheckEdiInformationForSalesShipmentOnBeforeModify(EDIExportHandler_PT, SalesShipmentHeader_PT);

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    procedure CheckEdiInformationForReturnShipment(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; ReturnShipmentHeader_PT: Record "Return Shipment Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIPartner_LT: Record "BET FN EDI Partner";
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        OUTDESADVLine_LT: Record "BET FN OUT DESADV Line";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        PostedSalesShipmentLinesWithoutEanExistErr: Label 'There are posted sales shipment lines without an EAN.';
        ErrorText_L: Text;
        IsHandled: Boolean;
    begin
        // Prüft den Export Entry auf Fehler
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        this.OnBeforeCheckEdiInformationForReturnShipment(EDIExportHandler_PT, ReturnShipmentHeader_PT);

        ReturnShipmentLine_LT.Reset();
        ReturnShipmentLine_LT.SetRange("Document No.", ReturnShipmentHeader_PT."No.");
        ReturnShipmentLine_LT.SetRange(Type, ReturnShipmentLine_LT.Type::Item);
        if ReturnShipmentLine_LT.FindSet() then begin
            EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(ReturnShipmentHeader_PT."Buy-from Vendor No.", 1));

            // Prüfen, ob eine GLN für die Empfänger ID ermittelt werden kann ...
            if EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIPartner_LT.Code, ErrorText_L) = '' then
                EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, ReturnShipmentHeader_PT."Buy-from Vendor No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVHeader_LT.FieldCaption("ID Receiver"));
            end;

            // Prüfen, ob eine GLN für ID des Senders ermittelt werden kann....
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVHeader_LT.FieldCaption("ID Sender"));
            end;

            // Prüfen, ob eine GLN für die Kreditor GLN ermittelt werden kann ...
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, ReturnShipmentHeader_PT."Buy-from Vendor No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVLine_LT.FieldCaption("GLN Vendor"));
            end;

            // Prüfen, ob eine GLN für den Warenempfänger gefunden werden kann ...
            if EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", ReturnShipmentHeader_PT."Buy-from Vendor No.", ReturnShipmentHeader_PT."Ship-to Code", ErrorText_L) = '' then
                EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, ReturnShipmentHeader_PT."Buy-from Vendor No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTDESADVLine_LT.FieldCaption("GLN Consignee"));
            end;

            repeat
                IsHandled := false;
                OnBeforeCheckEANCodeForReturnShipment(ReturnShipmentLine_LT, EDIExportHandler_PT, IsHandled);

                if not IsHandled then
                    if ReturnShipmentLine_LT."BET FN GTIN Code" = '' then begin
                        EDIExportHandler_PT."Has Error" := true;
                        ErrorText_L := PostedSalesShipmentLinesWithoutEanExistErr;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, ReturnShipmentLine_LT.FieldCaption("BET FN GTIN Code"));
                    end;
            until ReturnShipmentLine_LT.Next() = 0;
        end;
        OnAfterCheckEdiInformationForReturnShipmentOnBeforeModify(EDIExportHandler_PT, ReturnShipmentHeader_PT);

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    procedure CreateDESADVFromPstdWhseShpmt(var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        PackageHeaderArchive_LT: Record "BET FN Package Header Archive";
        TempPackageHeaderArchive_LTT: Record "BET FN Package Header Archive" temporary;
        PackageLineArchive_LT: Record "BET FN Package Line Archive";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        SalesShipmentHeader2_LT: Record "Sales Shipment Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        TempSalesShipmentHeader_LTT: Record "Sales Shipment Header" temporary;
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        NextLineNo_L: Integer;
    begin
        EDISetup_LT.Get();

        PostedWhseShipmentLine_LT.Reset();
        PostedWhseShipmentLine_LT.SetRange("No.", PostedWhseShipmentHeader_PT."No.");
        PostedWhseShipmentLine_LT.SetRange("Posted Source Document", PostedWhseShipmentLine_LT."Posted Source Document"::"Posted Shipment");
        if PostedWhseShipmentLine_LT.Find('-') then begin
            SalesShipmentHeader_LT.Get(PostedWhseShipmentLine_LT."Posted Source No.");

            EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(SalesShipmentHeader_LT."Sell-to Customer No.", 0));

            repeat
                PostedWhseShipmentLine_LT.TestField("Destination No.", SalesShipmentHeader_LT."Sell-to Customer No.");
                if SalesShipmentHeader2_LT.Get(PostedWhseShipmentLine_LT."Posted Source No.") and
                   not TempSalesShipmentHeader_LTT.Get(PostedWhseShipmentLine_LT."Posted Source No.")
                then begin
                    TempSalesShipmentHeader_LTT.Init();
                    TempSalesShipmentHeader_LTT.TransferFields(SalesShipmentHeader2_LT);
                    TempSalesShipmentHeader_LTT.Insert();
                end;

                if EDIPartner_LT."SendPackageData" in [EDIPartner_LT."SendPackageData"::Detail, EDIPartner_LT."SendPackageData"::Basic] then begin
                    PackageHeaderArchive_LT.Reset();
                    PackageHeaderArchive_LT.SetCurrentKey("Shipment No.");
                    PackageHeaderArchive_LT.SetRange("Shipment No.", PostedWhseShipmentLine_LT."Whse. Shipment No.");
                    if PackageHeaderArchive_LT.FindFirst() and
                       not TempPackageHeaderArchive_LTT.Get(PackageHeaderArchive_LT."No.")
                    then
                        repeat
                            TempPackageHeaderArchive_LTT.Init();
                            TempPackageHeaderArchive_LTT.TransferFields(PackageHeaderArchive_LT);
                            TempPackageHeaderArchive_LTT.Insert();
                        until PackageHeaderArchive_LT.Next() = 0;
                end;

            until PostedWhseShipmentLine_LT.Next() = 0;
        end;

        case EDIPartner_LT."SendPackageData" of
            EDIPartner_LT."SendPackageData"::"No Package", EDIPartner_LT."SendPackageData"::Basic:
                begin
                    TempSalesShipmentHeader_LTT.Reset();
                    if TempSalesShipmentHeader_LTT.FindSet() then begin
                        CreateDESADVHeader(OUTDESADVHeader_LT, EDIExportHandler_PT, TempSalesShipmentHeader_LTT, Database::"Posted Whse. Shipment Header", PostedWhseShipmentHeader_PT."No.");
                        CreateVERPAC(OUTDESADVHeader_LT, PostedWhseShipmentHeader_PT, TempPackageHeaderArchive_LTT, EDIPartner_LT);
                        repeat
                            SalesShipmentLine_LT.Reset();
                            SalesShipmentLine_LT.SetRange("Document No.", TempSalesShipmentHeader_LTT."No.");
                            SalesShipmentLine_LT.SetRange(Type, SalesShipmentLine_LT.Type::Item);
                            SalesShipmentLine_LT.SetFilter(Quantity, '>%1', 0);
                            if SalesShipmentLine_LT.FindSet() then
                                repeat
                                    NextLineNo_L := NextLineNo_L + 1;
                                    CreateDESADVLineFromSShpmtLine(OUTDESADVHeader_LT, NextLineNo_L, SalesShipmentLine_LT, TempSalesShipmentHeader_LTT, SalesShipmentLine_LT.Quantity,
                                                                   Database::"Posted Whse. Shipment Line", 0, PostedWhseShipmentLine_LT."No.", PostedWhseShipmentLine_LT."Line No.");
                                until SalesShipmentLine_LT.Next() = 0;
                        until TempSalesShipmentHeader_LTT.Next() = 0;
                    end;
                end;
            EDIPartner_LT."SendPackageData"::Detail:
                begin
                    // --> DESADV kann pro WA-Zeile mehrere DESADV-Zeilen enthalten, da eine WA-Zeile in mehreren Paketen vorkommen kann
                    TempSalesShipmentHeader_LTT.Reset();
                    if TempSalesShipmentHeader_LTT.FindSet() then begin
                        CreateDESADVHeader(OUTDESADVHeader_LT, EDIExportHandler_PT, TempSalesShipmentHeader_LTT, Database::"Posted Whse. Shipment Header", PostedWhseShipmentHeader_PT."No.");
                        CreateVERPAC(OUTDESADVHeader_LT, PostedWhseShipmentHeader_PT, TempPackageHeaderArchive_LTT, EDIPartner_LT);
                    end;

                    TempPackageHeaderArchive_LTT.Reset();
                    if TempPackageHeaderArchive_LTT.FindSet() then
                        repeat

                            PackageLineArchive_LT.Reset();
                            PackageLineArchive_LT.SetRange("Document No.", TempPackageHeaderArchive_LTT."No.");
                            if PackageLineArchive_LT.FindSet() then
                                repeat

                                    // 1. Geb. WA-Zeile holen
                                    PostedWhseShipmentLine_LT.Reset();
                                    PostedWhseShipmentLine_LT.SetCurrentKey("Whse. Shipment No.", "Whse Shipment Line No.");
                                    PostedWhseShipmentLine_LT.SetRange("Whse. Shipment No.", PackageLineArchive_LT."Shipment No.");
                                    PostedWhseShipmentLine_LT.SetRange("Whse Shipment Line No.", PackageLineArchive_LT."Shipment Line No.");
                                    PostedWhseShipmentLine_LT.FindFirst();

                                    // 2. Geb. VK-Lieferzeilen holen
                                    SalesShipmentLine_LT.Reset();
                                    SalesShipmentLine_LT.SetRange("Document No.", PostedWhseShipmentLine_LT."Posted Source No.");
                                    SalesShipmentLine_LT.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentLine_LT."No.");
                                    SalesShipmentLine_LT.SetRange("BET FN Posted Whse Shpt Ln No", PostedWhseShipmentLine_LT."Line No.");
                                    SalesShipmentLine_LT.FindFirst();

                                    // Enum::"BET FN EDI Source Part. Type"::"Ship-to Address". OUT DESADV Zeile schreiben
                                    NextLineNo_L := NextLineNo_L + 1;
                                    CreateDESADVLineFromSShpmtLine(OUTDESADVHeader_LT, NextLineNo_L, SalesShipmentLine_LT, TempSalesShipmentHeader_LTT, PackageLineArchive_LT.Quantity,
                                                                   Database::"BET FN Package Line Archive", 0, PackageLineArchive_LT."Document No.", PackageLineArchive_LT."Line No.");

                                until PackageLineArchive_LT.Next() = 0;

                        until TempPackageHeaderArchive_LTT.Next() = 0;
                end;
        end;
    end;

    procedure CreateDESADVFromSalesShipment(var SalesShipmentHeader_PT: Record "Sales Shipment Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        Customer_LT: Record Customer;
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextLineNo_L: Integer;
        CreatingOUTDESADVTxt: Label 'Creating OUT DESADV';
    begin

        Customer_LT.Get(SalesShipmentHeader_PT."Sell-to Customer No.");

        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_PT."No.");
        SalesShipmentLine_LT.SetRange(Type, SalesShipmentLine_LT.Type::Item);
        SalesShipmentLine_LT.SetFilter(Quantity, '>%1', 0);

        if SalesShipmentLine_LT.Find('-') then begin
            CreateDESADVHeader(OUTDESADVHeader_LT, EDIExportHandler_PT, SalesShipmentHeader_PT, Database::"Sales Shipment Header", SalesShipmentHeader_PT."No.");
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(SalesShipmentLine_LT.Count(), CreatingOUTDESADVTxt);
            repeat
                NextLineNo_L := NextLineNo_L + 1;
                CreateDESADVLineFromSShpmtLine(OUTDESADVHeader_LT, NextLineNo_L, SalesShipmentLine_LT, SalesShipmentHeader_PT, SalesShipmentLine_LT.Quantity,
                                               Database::"Sales Shipment Line", 0, SalesShipmentLine_LT."Document No.", SalesShipmentLine_LT."Line No.");
            until SalesShipmentLine_LT.Next() = 0;
        end;
    end;

    procedure CreateDESADVHeader(var OUTDESADVHeader_PT: Record "BET FN OUT DESADV Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; var SalesShipmentHeader_PT: Record "Sales Shipment Header"; SourceType_P: Integer; SourceNo_P: Code[20])
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        ErrorText_L: Text;
        ConstKeyInformation_L: Text[6];
        ConstMessageName_L: Text[6];
    begin
        EDISetup_LT.Get();
        if EDISetup_LT."DESADV Message name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("DESADV Message name"));
        ConstMessageName_L := EDISetup_LT."DESADV Message name";
        ConstKeyInformation_L := 'BTEDES';

        this.OnBeforeCreateDESADVHeader(OUTDESADVHeader_PT, EDIExportHandler_PT, SalesShipmentHeader_PT, SourceType_P, SourceNo_P);

        EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(SalesShipmentHeader_PT."Sell-to Customer No.", 0));

        OUTDESADVHeader_PT.Init();
        OUTDESADVHeader_PT."No." := '';
        OUTDESADVHeader_PT.Insert(true);

        OUTDESADVHeader_PT.Description := '';
        OUTDESADVHeader_PT."Creation Date" := WorkDate();
        OUTDESADVHeader_PT."Creation Time" := Time();

        OUTDESADVHeader_PT."Record Key" := ConstKeyInformation_L;
        OUTDESADVHeader_PT."Message Name" := ConstMessageName_L;

        OUTDESADVHeader_PT."ID Receiver" := EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIPartner_LT.Code, ErrorText_L);
        if OUTDESADVHeader_PT."ID Receiver" = '' then
            OUTDESADVHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesShipmentHeader_PT."Sell-to Customer No.", '', ErrorText_L);

        OUTDESADVHeader_PT."ID Sender" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        OUTDESADVHeader_PT."EDI Partner Code" := EDIPartner_LT.Code;
        OUTDESADVHeader_PT."Export Entry No." := EDIExportHandler_PT."Entry No.";
        if SourceType_P = Database::"Posted Whse. Shipment Header" then
            OUTDESADVHeader_PT."SendPackageData" := EDIPartner_LT."SendPackageData";
        OUTDESADVHeader_PT."Source Type" := SourceType_P;
        OUTDESADVHeader_PT."Source Subtype" := 0;
        OUTDESADVHeader_PT."Source No." := SourceNo_P;

        this.OnAfterCreateDESADVHeaderOnBeforeModify(OUTDESADVHeader_PT, EDIExportHandler_PT, SalesShipmentHeader_PT, SourceType_P, SourceNo_P);

        OUTDESADVHeader_PT.Modify();
    end;

    procedure CreateDESADVLineFromSShpmtLine(OUTDESADVHeader_PT: Record "BET FN OUT DESADV Header"; NextLineNo_P: Integer; SalesShipmentLine_PT: Record "Sales Shipment Line"; var SalesShipmentHeader_PT: Record "Sales Shipment Header"; ShippingQty_P: Decimal; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTDESADVLine_LT: Record "BET FN OUT DESADV Line";
        Customer_LT: Record Customer;
        Item_LT: Record Item;
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        ShipToCode_LT: Record "Ship-to Address";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ErrorText_L: Text;
        ConstMessageName_L: Text[6];
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(EDISetup_LT."DESADV Message name");
        ConstMessageName_L := EDISetup_LT."DESADV Message name";

        this.OnBeforeCreateDESADVLineFromSShpmtLine(OUTDESADVHeader_PT, SalesShipmentLine_PT, SalesShipmentHeader_PT, ShippingQty_P, SourceType_P, SourceSubtype_P, SourceNo_P, SourceLineNo_P);

        OUTDESADVLine_LT.Init();
        OUTDESADVLine_LT."Document No." := OUTDESADVHeader_PT."No.";
        OUTDESADVLine_LT."Line No." := NextLineNo_P * 10000;
        OUTDESADVLine_LT.Insert();

        OUTDESADVLine_LT."Source Type" := SourceType_P;
        OUTDESADVLine_LT."Source Subtype" := SourceSubtype_P;
        if OUTDESADVLine_LT."Source Type" = Database::"Posted Whse. Shipment Line" then begin
            OUTDESADVLine_LT."Source No." := SalesShipmentLine_PT."BET FN Posted Whse Shpt No";
            OUTDESADVLine_LT."Source Line No." := SalesShipmentLine_PT."BET FN Posted Whse Shpt Ln No";
        end else begin
            OUTDESADVLine_LT."Source No." := SourceNo_P;
            OUTDESADVLine_LT."Source Line No." := SourceLineNo_P;
        end;

        Item_LT.Get(SalesShipmentLine_PT."No.");

        SalesShipmentHeader_LT.Get(SalesShipmentLine_PT."Document No.");

        OUTDESADVLine_LT."Record Key" := ConstMessageName_L;
        OUTDESADVLine_LT."Position No." := Format(NextLineNo_P);
        OUTDESADVLine_LT."Vendor Order No." := SalesShipmentLine_PT."Order No.";
        OUTDESADVLine_LT."Delivery Receipt No." := OUTDESADVHeader_PT."Source No.";
        OUTDESADVLine_LT."Delivery Receipt Date" := EDIMgt_LC.ConvertInternalDate(SalesShipmentLine_PT."Posting Date");
        OUTDESADVLine_LT."Shipping Date" := EDIMgt_LC.ConvertInternalDate(SalesShipmentLine_PT."Shipment Date");
        OUTDESADVLine_LT."Customer Order No." := SalesShipmentHeader_LT."External Document No.";
        OUTDESADVLine_LT."Order Position No." := '';
        OUTDESADVLine_LT."Order Date" := EDIMgt_LC.ConvertInternalDate(SalesShipmentLine_PT."BET FN Order Date");
        OUTDESADVLine_LT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Customer, SalesShipmentHeader_PT."Sell-to Customer No.", '', ErrorText_L);
        OUTDESADVLine_LT."GLN Vendor" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        Customer_LT.Get(SalesShipmentLine_PT."Sell-to Customer No.");

        if SalesShipmentHeader_PT."Ship-to Code" <> '' then begin
            ShipToCode_LT.Get(SalesShipmentHeader_PT."Sell-to Customer No.", SalesShipmentHeader_PT."Ship-to Code");
            OUTDESADVLine_LT."GLN Consignee" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Ship-to Address", SalesShipmentHeader_PT."Sell-to Customer No.", SalesShipmentHeader_PT."Ship-to Code", ErrorText_L)
        end;

        if OUTDESADVLine_LT."GLN Consignee" = '' then
            OUTDESADVLine_LT."GLN Consignee" := OUTDESADVLine_LT."GLN Customer";

        OUTDESADVLine_LT.EAN := CopyStr(SalesShipmentLine_PT."BET FN GTIN Code", 1, MaxStrLen(OUTDESADVLine_LT.EAN));
        OUTDESADVLine_LT."Vendor Item No." := SalesShipmentLine_PT."No.";
        OUTDESADVLine_LT.Size := EDIMgt_LC.CreateSizeString(SalesShipmentLine_PT."BET FN Size Run", SalesShipmentLine_PT."BET FN Size");
        OUTDESADVLine_LT.Colour := SalesShipmentLine_PT."BET FN Colour";

        if ColoursAssigned_LT.Get(SalesShipmentLine_PT."No.", SalesShipmentLine_PT."BET FN Colour") then
            OUTDESADVLine_LT."Colour Descr." := ColoursAssigned_LT."Colour Description"
        else
            OUTDESADVLine_LT."Colour Descr." := SalesShipmentLine_PT."BET FN Colour Description";

        OUTDESADVLine_LT."Item Descr." := CopyStr(Item_LT.Description, 1, MaxStrLen(OUTDESADVLine_LT."Item Descr."));
        OUTDESADVLine_LT."Delivery Qty" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(ShippingQty_P), 1, MaxStrLen(OUTDESADVLine_LT."Delivery Qty"));
        OUTDESADVLine_LT."Measuring Unit" := EDIMgt_LC.GetEDIUnitOfMeasure(SalesShipmentLine_PT."Unit of Measure Code");
        OUTDESADVLine_LT."Order Response No." := '';
        OUTDESADVLine_LT."Customer Item No." := '';
        OUTDESADVLine_LT."GLN Distributive Channel" := '';
        OUTDESADVLine_LT."Additional Partner ID Vendor" := '';
        OUTDESADVLine_LT."GLN Branch" := '';
        OUTDESADVLine_LT."GLN Carrier" := '';
        OUTDESADVLine_LT."Purchasing Dept. Code" := '';
        OUTDESADVLine_LT.EPC := '';

        OnCreateDESADVLineFromShipBeforeModify(OUTDESADVHeader_PT, OUTDESADVLine_LT, SalesShipmentLine_PT);

        OUTDESADVLine_LT.Modify();
    end;

    procedure CreateVERPAC(var OUTDESADVHeader_PT: Record "BET FN OUT DESADV Header"; var PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var PackageHeaderArchive_PT: Record "BET FN Package Header Archive"; EDIPartner_PT: Record "BET FN EDI Partner")
    var
        VERPACLine_LT: Record "BET FN VERPAC Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        Weight_L: Decimal;
        NextLineNo_L: Integer;
        NextVERPACLineNo_L: Integer;
        NoOfVerpac_L: Integer;
    begin
        PackageHeaderArchive_PT.SetCurrentKey("Posted Ship. No.");
        PackageHeaderArchive_PT.SetRange("Posted Ship. No.", PostedWhseShipmentHeader_PT."No.");
        if PackageHeaderArchive_PT.IsEmpty() then
            exit;

        PackageHeaderArchive_PT.CalcSums(Weight);
        Weight_L := PackageHeaderArchive_PT.Weight;

        PackageHeaderArchive_PT.FindSet();

        //VERPAC Summensatz schreiben
        NextLineNo_L := 10000;
        NoOfVerpac_L := PackageHeaderArchive_PT.Count();

        if EDIPartner_PT."SendPackageData" = EDIPartner_PT."SendPackageData"::Basic then begin
            VERPACLine_LT.Init();
            VERPACLine_LT."Document No." := OUTDESADVHeader_PT."No.";
            VERPACLine_LT."Line No." := NextLineNo_L;
            VERPACLine_LT."Record Key" := 'VERPAC';
            VERPACLine_LT."Hierarchical ID No." := Format(NoOfVerpac_L);
            VERPACLine_LT."No. of packages per hierarchy" := Format(NoOfVerpac_L);
            VERPACLine_LT."Packing Type" := 'PK';
            VERPACLine_LT."Total Net Weight" := CopyStr(EDIMgt_LC.ConvertInternalPrice(Weight_L), 1, MaxStrLen(VERPACLine_LT."Total Net Weight"));
            VERPACLine_LT."Total Gross Weight" := CopyStr(EDIMgt_LC.ConvertInternalPrice(Weight_L), 1, MaxStrLen(VERPACLine_LT."Total Gross Weight"));
            VERPACLine_LT."Measuring Unit Weight" := 'KGM';
            VERPACLine_LT.Length := '';
            VERPACLine_LT.Width := '';
            VERPACLine_LT.Height := '';
            VERPACLine_LT."Measuring Unit of Dimensions" := '';
            VERPACLine_LT."Label Indicator Code" := '';
            VERPACLine_LT."First ID NVE" := PackageHeaderArchive_PT."No.";
            PackageHeaderArchive_PT.FindLast();
            VERPACLine_LT."Last ID NVE" := PackageHeaderArchive_PT."No.";
            VERPACLine_LT.Insert();
            exit;
        end;

        NextVERPACLineNo_L := 1;
        repeat

            //VERPAC Satz schreiben
            NextLineNo_L := NextLineNo_L + 10000;

            VERPACLine_LT.Init();
            VERPACLine_LT."Document No." := OUTDESADVHeader_PT."No.";
            VERPACLine_LT."Line No." := NextLineNo_L;
            VERPACLine_LT."Record Key" := 'VERPAC';
            VERPACLine_LT."Hierarchical ID No." := Format(NoOfVerpac_L);
            VERPACLine_LT."No. of packages per hierarchy" := Format(NextVERPACLineNo_L);
            NextVERPACLineNo_L += 1;
            VERPACLine_LT."Packing Type" := 'PK';
            VERPACLine_LT."Total Net Weight" := CopyStr(EDIMgt_LC.ConvertInternalPrice(Weight_L), 1, MaxStrLen(VERPACLine_LT."Total Net Weight"));
            VERPACLine_LT."Total Gross Weight" := CopyStr(EDIMgt_LC.ConvertInternalPrice(Weight_L), 1, MaxStrLen(VERPACLine_LT."Total Gross Weight"));
            VERPACLine_LT."Measuring Unit Weight" := 'KGM';
            VERPACLine_LT.Length := '';
            VERPACLine_LT.Width := '';
            VERPACLine_LT.Height := '';
            VERPACLine_LT."Measuring Unit of Dimensions" := 'CMT';
            VERPACLine_LT."Label Indicator Code" := '';

            VERPACLine_LT."First ID NVE" := PackageHeaderArchive_PT."No.";
            VERPACLine_LT."Last ID NVE" := PackageHeaderArchive_PT."No.";

            VERPACLine_LT."Source Type" := Database::"BET FN Package Header Archive";
            VERPACLine_LT."Source Subtype" := 0;
            VERPACLine_LT."Source No." := PackageHeaderArchive_PT."No.";

            OnCreateVERPACOnBeforeDtlVPackLnInsert(VERPACLine_LT, PackageHeaderArchive_PT);
            VERPACLine_LT.Insert();

        until PackageHeaderArchive_PT.Next() = 0;
    end;

    procedure CreateDESADVFromReturnShipment(var ReturnShipmentHeader_PT: Record "Return Shipment Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        Vendor_LT: Record Vendor;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        NextLineNo_L: Integer;
        CreatingOutDesadvLbl: Label 'Creating OUT DESADV';
    begin

        Vendor_LT.Get(ReturnShipmentHeader_PT."Buy-from Vendor No.");

        ReturnShipmentLine_LT.Reset();
        ReturnShipmentLine_LT.SetRange("Document No.", ReturnShipmentHeader_PT."No.");
        ReturnShipmentLine_LT.SetRange(Type, ReturnShipmentLine_LT.Type::Item);
        ReturnShipmentLine_LT.SetFilter(Quantity, '>%1', 0);

        if ReturnShipmentLine_LT.FindSet() then begin
            CreateDESADVHeaderRetShpt(OUTDESADVHeader_LT, EDIExportHandler_PT, ReturnShipmentHeader_PT, Database::"Return Shipment Header", ReturnShipmentHeader_PT."No.");
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(ReturnShipmentLine_LT.Count(), CreatingOutDesadvLbl);
            repeat
                NextLineNo_L := NextLineNo_L + 1;
                CreateDESADVLineFromRetShptLine(OUTDESADVHeader_LT, NextLineNo_L, ReturnShipmentLine_LT, ReturnShipmentHeader_PT, ReturnShipmentLine_LT.Quantity,
                                               Database::"Return Shipment Line", 0, ReturnShipmentLine_LT."Document No.", ReturnShipmentLine_LT."Line No.");
            until ReturnShipmentLine_LT.Next() = 0;
        end;
        OnAfterCreateDESADVFromReturnShipment(ReturnShipmentHeader_PT, EDIExportHandler_PT, ReturnShipmentLine_LT, OUTDESADVHeader_LT);
    end;

    procedure CreateDESADVHeaderRetShpt(var OUTDESADVHeader_PT: Record "BET FN OUT DESADV Header"; var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; var ReturnShipmentHeader_PT: Record "Return Shipment Header"; SourceType_P: Integer; SourceNo_P: Code[20])
    var
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        ErrorText_L: Text;
        ConstKeyInformation_L: Text[6];
        ConstMessageName_L: Text[6];
    begin
        EDISetup_LT.Get();
        if EDISetup_LT."DESADV Message name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", EDISetup_LT.FieldNo("DESADV Message name"));
        ConstMessageName_L := EDISetup_LT."DESADV Message name";
        ConstKeyInformation_L := 'BTEDES';

        this.OnBeforeCreateDESADVHeaderRetShpt(OUTDESADVHeader_PT, EDIExportHandler_PT, ReturnShipmentHeader_PT, SourceType_P, SourceNo_P);

        EDIPartner_LT.Get(EDIPartnerMgt_LC.GetEdiPartnerCode(ReturnShipmentHeader_PT."Buy-from Vendor No.", 1));

        OUTDESADVHeader_PT.Init();
        OUTDESADVHeader_PT."No." := '';
        OUTDESADVHeader_PT.Insert(true);

        OUTDESADVHeader_PT.Description := '';
        OUTDESADVHeader_PT."Creation Date" := WorkDate();
        OUTDESADVHeader_PT."Creation Time" := Time();

        OUTDESADVHeader_PT."Record Key" := ConstKeyInformation_L;
        OUTDESADVHeader_PT."Message Name" := ConstMessageName_L;

        OUTDESADVHeader_PT."ID Receiver" := EDIMgt_LC.GetReceiverFromEdiPartnerCode(EDIPartner_LT.Code, ErrorText_L);
        if OUTDESADVHeader_PT."ID Receiver" = '' then
            OUTDESADVHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, ReturnShipmentHeader_PT."Buy-from Vendor No.", '', ErrorText_L);

        OUTDESADVHeader_PT."ID Sender" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        OUTDESADVHeader_PT."EDI Partner Code" := EDIPartner_LT.Code;
        OUTDESADVHeader_PT."Export Entry No." := EDIExportHandler_PT."Entry No.";
        OUTDESADVHeader_PT."Source Type" := SourceType_P;
        OUTDESADVHeader_PT."Source Subtype" := 0;
        OUTDESADVHeader_PT."Source No." := SourceNo_P;

        this.OnAfterCreateDESADVHeaderRetShptOnBeforeModify(OUTDESADVHeader_PT, EDIExportHandler_PT, ReturnShipmentHeader_PT);

        OUTDESADVHeader_PT.Modify();
    end;

    procedure CreateDESADVLineFromRetShptLine(OUTDESADVHeader_PT: Record "BET FN OUT DESADV Header"; NextLineNo_P: Integer; ReturnShipmentLine_PT: Record "Return Shipment Line"; var ReturnShipmentHeader_PT: Record "Return Shipment Header"; ShippingQty_P: Decimal; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTDESADVLine_LT: Record "BET FN OUT DESADV Line";
        Item_LT: Record Item;
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        ConstMessageName_L: Text[6];
        ErrorText_L: Text;
    begin
        EDISetup_LT.Get();
        EDISetup_LT.TestField(EDISetup_LT."DESADV Message name");
        ConstMessageName_L := EDISetup_LT."DESADV Message name";

        this.OnBeforeCreateDESADVLineFromRetShptLine(OUTDESADVHeader_PT, ReturnShipmentLine_PT, ReturnShipmentHeader_PT, ShippingQty_P, SourceType_P, SourceSubtype_P, SourceNo_P, SourceLineNo_P);

        OUTDESADVLine_LT.Init();
        OUTDESADVLine_LT."Document No." := OUTDESADVHeader_PT."No.";
        OUTDESADVLine_LT."Line No." := NextLineNo_P * 10000;
        OUTDESADVLine_LT.Insert();

        OUTDESADVLine_LT."Source Type" := SourceType_P;
        OUTDESADVLine_LT."Source Subtype" := SourceSubtype_P;
        OUTDESADVLine_LT."Source No." := SourceNo_P;
        OUTDESADVLine_LT."Source Line No." := SourceLineNo_P;

        Item_LT.Get(ReturnShipmentLine_PT."No.");

        OUTDESADVLine_LT."Record Key" := ConstMessageName_L;
        OUTDESADVLine_LT."Position No." := Format(NextLineNo_P);
        OUTDESADVLine_LT."Vendor Order No." := '';
        OUTDESADVLine_LT."Delivery Receipt No." := OUTDESADVHeader_PT."Source No.";
        OUTDESADVLine_LT."Delivery Receipt Date" := EDIMgt_LC.ConvertInternalDate(ReturnShipmentLine_PT."Posting Date");
        OUTDESADVLine_LT."Shipping Date" := EDIMgt_LC.ConvertInternalDate(ReturnShipmentLine_PT."Posting Date");
        OUTDESADVLine_LT."Customer Order No." := '';
        OUTDESADVLine_LT."Order Position No." := '';
        OUTDESADVLine_LT."Order Date" := '';

        OUTDESADVLine_LT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
        OUTDESADVLine_LT."GLN Vendor" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, ReturnShipmentHeader_PT."Buy-from Vendor No.", '', ErrorText_L);

        if OUTDESADVLine_LT."GLN Consignee" = '' then
            OUTDESADVLine_LT."GLN Consignee" := OUTDESADVLine_LT."GLN Vendor";

        OUTDESADVLine_LT.EAN := CopyStr(ReturnShipmentLine_PT."BET FN GTIN Code", 1, MaxStrLen(OUTDESADVLine_LT.EAN));
        OUTDESADVLine_LT."Vendor Item No." := ReturnShipmentLine_PT."No.";
        OUTDESADVLine_LT.Size := EDIMgt_LC.CreateSizeString(ReturnShipmentLine_PT."BET FN Size Run", ReturnShipmentLine_PT."BET FN Size");
        OUTDESADVLine_LT.Colour := ReturnShipmentLine_PT."BET FN Colour";
        OUTDESADVLine_LT."Colour Descr." := ReturnShipmentLine_PT."BET FN Colour Description";
        OUTDESADVLine_LT."Item Descr." := ReturnShipmentLine_PT.Description;
        OUTDESADVLine_LT."Delivery Qty" := CopyStr(EDIMgt_LC.ConvertInternalQuantity(ShippingQty_P), 1, MaxStrLen(OUTDESADVLine_LT."Delivery Qty"));
        OUTDESADVLine_LT."Measuring Unit" := EDIMgt_LC.GetEDIUnitOfMeasure(ReturnShipmentLine_PT."Unit of Measure Code");
        OUTDESADVLine_LT."Order Response No." := '';
        OUTDESADVLine_LT."Customer Item No." := '';
        OUTDESADVLine_LT."GLN Distributive Channel" := '';
        OUTDESADVLine_LT."Additional Partner ID Vendor" := '';
        OUTDESADVLine_LT."GLN Branch" := '';
        OUTDESADVLine_LT."GLN Carrier" := '';
        OUTDESADVLine_LT."Purchasing Dept. Code" := '';
        OUTDESADVLine_LT.EPC := '';
        OnBeforeModifyOUTDESADVLineOnCreateDESADVLineFromRetShptLine(OUTDESADVLine_LT, OUTDESADVHeader_PT, NextLineNo_P, ReturnShipmentLine_PT, ReturnShipmentHeader_PT, ShippingQty_P, SourceType_P, SourceSubtype_P, SourceNo_P, SourceLineNo_P);
        OUTDESADVLine_LT.Modify();
    end;

    [Obsolete('#38284 Pending removal - Use ResetForNewExport in "BET FN OUT EDI Message Mgt." instead. (will be removed on version 29.0)', '26.1')]
    procedure ReExportToFile(var BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header")
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        BETFNOUTDESADVHeader."File created" := false;
        BETFNOUTDESADVHeader."File Creation Date" := 0D;
        BETFNOUTDESADVHeader."File Creation Time" := 0T;
        BETFNOUTDESADVHeader."File Name" := '';
        BETFNOUTDESADVHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTDESADVHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateVERPACOnBeforeDtlVPackLnInsert(var BETFNVERPACLine: Record "BET FN VERPAC Line"; var BETFNPackageHeaderArchive: Record "BET FN Package Header Archive")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateDESADVLineFromShipBeforeModify(OUTDESADVHeader: Record "BET FN OUT DESADV Header"; var BETFNOUTDESADVLine: Record "BET FN OUT DESADV Line"; SalesShipmentLine: Record "Sales Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyOUTDESADVLineOnCreateDESADVLineFromRetShptLine(var BETFNOUTDESADVLine: Record "BET FN OUT DESADV Line"; OUTDESADVHeader_PT: Record "BET FN OUT DESADV Header"; NextLineNo_P: Integer; ReturnShipmentLine_PT: Record "Return Shipment Line"; var ReturnShipmentHeader_PT: Record "Return Shipment Header"; ShippingQty_P: Decimal; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateDESADVFromReturnShipment(var ReturnShipmentHeader: Record "Return Shipment Header"; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ReturnShipmentLine: Record "Return Shipment Line"; BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckEdiInformationForReturnShipmentOnBeforeModify(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ReturnShipmentHeader: Record "Return Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckEdiInformationForPostWhseShip(var EDIExportHandler: Record "BET FN EDI Export Handler"; PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckEdiInformationForPostWhseShipOnBeforeModify(var EDIExportHandler: Record "BET FN EDI Export Handler"; PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckEdiInformationForSalesShipment(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesShipmentHeader: Record "Sales Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCheckEdiInformationForSalesShipmentOnBeforeModify(var EDIExportHandler: Record "BET FN EDI Export Handler"; SalesShipmentHeader: Record "Sales Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCheckEdiInformationForReturnShipment(var EDIExportHandler: Record "BET FN EDI Export Handler"; ReturnShipmentHeader: Record "Return Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateDESADVHeader(var OUTDESADVHeader: Record "BET FN OUT DESADV Header"; var EDIExportHandler: Record "BET FN EDI Export Handler"; var SalesShipmentHeader: Record "Sales Shipment Header"; SourceType: Integer; SourceNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCreateDESADVHeaderOnBeforeModify(var OUTDESADVHeader: Record "BET FN OUT DESADV Header"; var EDIExportHandler: Record "BET FN EDI Export Handler"; var SalesShipmentHeader: Record "Sales Shipment Header"; SourceType: Integer; SourceNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateDESADVLineFromSShpmtLine(OUTDESADVHeader: Record "BET FN OUT DESADV Header"; SalesShipmentLine: Record "Sales Shipment Line"; var SalesShipmentHeader: Record "Sales Shipment Header"; ShippingQty: Decimal; SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; SourceLineNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateDESADVHeaderRetShpt(var OUTDESADVHeader: Record "BET FN OUT DESADV Header"; var EDIExportHandler: Record "BET FN EDI Export Handler"; var ReturnShipmentHeader: Record "Return Shipment Header"; SourceType: Integer; SourceNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterCreateDESADVHeaderRetShptOnBeforeModify(var OUTDESADVHeader: Record "BET FN OUT DESADV Header"; var EDIExportHandler: Record "BET FN EDI Export Handler"; var ReturnShipmentHeader: Record "Return Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCreateDESADVLineFromRetShptLine(OUTDESADVHeader: Record "BET FN OUT DESADV Header"; ReturnShipmentLine: Record "Return Shipment Line"; var ReturnShipmentHeader: Record "Return Shipment Header"; ShippingQty: Decimal; SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; SourceLineNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEANCodeForPostWhseShip(SalesShipmentLine: Record "Sales Shipment Line"; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEANCodeForSalesShipment(SalesShipmentLine: Record "Sales Shipment Line"; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEANCodeForReturnShipment(ReturnShipmentLine: Record "Return Shipment Line"; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; var IsHandled: Boolean)
    begin
    end;

}