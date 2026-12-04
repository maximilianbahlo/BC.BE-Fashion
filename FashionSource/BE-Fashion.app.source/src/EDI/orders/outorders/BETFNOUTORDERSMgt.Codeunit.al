/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5079465 "BET FN OUT ORDERS Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
        tabledata "BET FN EDI Export Handler" = rm,
        tabledata "BET FN EDI Partner Order Type" = r,
        tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN OUT ORDERS Header" = rim,
        tabledata "BET FN OUT ORDERS Line" = rim,
        tabledata "Purchase Line" = r;

    trigger OnRun()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT ORDERS Header", '', 0, false, HideDialog_G);
    end;

    var
        TempOUTORDERSHeaderTemp_GTT: Record "BET FN OUT ORDERS Header" temporary;
        HideDialog_G: Boolean;

    procedure ExportGlobalTempRecToFile(SummarizedExport_P: Boolean)
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDISetup_LT: Record "BET FN EDI Setup";
        OUTORDERSHeader2_LT: Record "BET FN OUT ORDERS Header";
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
        TempOUTORDERSHeaderTemp_LTT: Record "BET FN OUT ORDERS Header" temporary;
        OUTORDERSLine_LT: Record "BET FN OUT ORDERS Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
        IsHandled: Boolean;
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
        ConvertChars: Boolean;
    begin
        IsHandled := false;
        OnBeforeExportGlobalTempRecToFile(SummarizedExport_P, TempOUTORDERSHeaderTemp_GTT, HideDialog_G, IsHandled);
        if not IsHandled then begin

            if TempOUTORDERSHeaderTemp_GTT.IsEmpty() then
                exit;

            EDISetup_LT.Get();
            EDISetup_LT.TestField(Separator);
            ConstSeparator_L := EDISetup_LT.Separator;
            StartTime := Time();
            ConvertChars := EDIMgt_LC.IsConvertCharacters(EDISetup_LT.ExportFileEncoding);

            TempOUTORDERSHeaderTemp_GTT.Reset();
            TempOUTORDERSHeaderTemp_GTT.SetCurrentKey("ID Receiver");
            if TempOUTORDERSHeaderTemp_GTT.FindSet(true) then
                repeat
                    if SummarizedExport_P then begin
                        if (LastReceiverID <> '') and (LastReceiverID <> TempOUTORDERSHeaderTemp_GTT."ID Receiver") then begin
                            TempOUTORDERSHeaderTemp_LTT.Reset();

                            if TempOUTORDERSHeaderTemp_LTT.FindSet() then begin
                                FileName_L := EDIMgt_LC.GetFileName(TempOUTORDERSHeaderTemp_LTT."Message Name", TempOUTORDERSHeaderTemp_LTT."No.");
                                BETFNEDIStorage := EDISetup_LT."Storage Provider";
                                WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, CopyStr(FileName_L, 1, 2048), TempOUTORDERSHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                                EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, CopyStr(FullFileName, 1, 2048), not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT ORDERS".AsInteger(), StartTime);

                                repeat
                                    OUTORDERSHeader_LT.ReadIsolation(OUTORDERSHeader_LT.ReadIsolation::UpdLock);
                                    OUTORDERSHeader_LT.Get(TempOUTORDERSHeaderTemp_LTT."No.");

                                    if WriteStatus then begin
                                        OUTORDERSHeader_LT."File created" := true;
                                        OUTORDERSHeader_LT."File Creation Date" := Today();
                                        OUTORDERSHeader_LT."File Creation Time" := System.Time();
                                        OUTORDERSHeader_LT."File Name" := CopyStr(FullFileName, 1, MaxStrLen(OUTORDERSHeader_LT."File Name"));
                                    end;
                                    OUTORDERSHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                                    OUTORDERSHeader_LT.Modify();

                                    if WriteStatus then begin
                                        //Aktualisieren des Status bei zugehörigem Export Handler
                                        OUTORDERSHeader2_LT.Reset();
                                        OUTORDERSHeader2_LT.SetFilter("No.", '<>%1', OUTORDERSHeader_LT."No.");
                                        OUTORDERSHeader2_LT.SetRange("Export Entry No.", OUTORDERSHeader_LT."Export Entry No.");
                                        OUTORDERSHeader2_LT.SetRange("File created", false);

                                        if OUTORDERSHeader2_LT.IsEmpty() then
                                            EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTORDERSHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                                    end;
                                until TempOUTORDERSHeaderTemp_LTT.Next() = 0;

                                Commit();   // make sure that the created file is not rolled back
                            end;

                            Clear(ExportFileList);
                            TempOUTORDERSHeaderTemp_LTT.Reset();
                            TempOUTORDERSHeaderTemp_LTT.DeleteAll();
                        end;

                        if not TempOUTORDERSHeaderTemp_LTT.Get(TempOUTORDERSHeaderTemp_GTT."No.") then begin
                            TempOUTORDERSHeaderTemp_LTT.Init();
                            TempOUTORDERSHeaderTemp_LTT."No." := TempOUTORDERSHeaderTemp_GTT."No.";
                            TempOUTORDERSHeaderTemp_LTT."ID Receiver" := TempOUTORDERSHeaderTemp_GTT."ID Receiver";
                            TempOUTORDERSHeaderTemp_LTT."Message Name" := TempOUTORDERSHeaderTemp_GTT."Message Name";
                            TempOUTORDERSHeaderTemp_LTT.Insert();
                        end;
                        LastReceiverID := TempOUTORDERSHeaderTemp_GTT."ID Receiver";
                    end;
                    // Datei Kopfsatz
                    RecRef_LTR.GetTable(TempOUTORDERSHeaderTemp_GTT);
                    LastFieldNo_L := TempOUTORDERSHeaderTemp_GTT.FieldNo("ID Sender");
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTORDERSHeaderTemp_GTT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, EDISetup_LT."Export File Add BOM", ConvertChars) then
                        ExportFileList.Add(Line_L);

                    // Kopfsatz des Beleges
                    RecRef_LTR.GetTable(TempOUTORDERSHeaderTemp_GTT);
                    LastFieldNo_L := OUTORDERSHeader_LT.FieldNo("Remain Correction Indicator");
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTORDERSHeaderTemp_GTT.FieldNo("Record Key 2"), LastFieldNo_L, ConstSeparator_L, false, ConvertChars) then
                        ExportFileList.Add(Line_L);

                    // Positionsdaten
                    OUTORDERSLine_LT.Reset();
                    OUTORDERSLine_LT.SetRange("Document No.", TempOUTORDERSHeaderTemp_GTT."No.");
                    if OUTORDERSLine_LT.FindSet() then begin
                        LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(OUTORDERSLine_LT);
                        if not HideDialog_G then
                            DialogMgt_LC.OpenDialog(OUTORDERSLine_LT.Count(), ExportingToFileTxt);
                        repeat
                            RecRef_LTR.GetTable(OUTORDERSLine_LT);
                            if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, OUTORDERSLine_LT.FieldNo("Record Key"), LastFieldNo_L, ConstSeparator_L, false, ConvertChars) then
                                ExportFileList.Add(Line_L);
                            if not HideDialog_G then
                                DialogMgt_LC.UpdateDialog(0);
                        until OUTORDERSLine_LT.Next() = 0;
                        if not HideDialog_G then
                            DialogMgt_LC.CloseDialog();
                    end;

                    // Summensatz
                    Line_L := '';
                    RecRef_LTR.GetTable(TempOUTORDERSHeaderTemp_GTT);
                    LastFieldNo_L := EDIMgt_LC.GetLastFieldNo(TempOUTORDERSHeaderTemp_GTT);
                    if EDIMgt_LC.CreateLine(RecRef_LTR, Line_L, TempOUTORDERSHeaderTemp_GTT.FieldNo("Record Key 3"), LastFieldNo_L, ConstSeparator_L, false, ConvertChars) then
                        ExportFileList.Add(Line_L);

                    if not SummarizedExport_P then begin
                        FileName_L := EDIMgt_LC.GetFileName(TempOUTORDERSHeaderTemp_GTT."Message Name", TempOUTORDERSHeaderTemp_GTT."No.");
                        BETFNEDIStorage := EDISetup_LT."Storage Provider";
                        WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTORDERSHeaderTemp_GTT."ID Receiver", ErrorResponse, FullFileName);
                        EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT ORDERS".AsInteger(), StartTime);

                        OUTORDERSHeader_LT.ReadIsolation(OUTORDERSHeader_LT.ReadIsolation::UpdLock);
                        OUTORDERSHeader_LT.Get(TempOUTORDERSHeaderTemp_GTT."No.");

                        if WriteStatus then begin
                            OUTORDERSHeader_LT."File created" := true;
                            OUTORDERSHeader_LT."File Creation Date" := Today();
                            OUTORDERSHeader_LT."File Creation Time" := System.Time();
                            OUTORDERSHeader_LT."File Name" := FullFileName;
                        end;
                        OUTORDERSHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                        OUTORDERSHeader_LT.Modify();

                        if WriteStatus then begin
                            //Aktualisieren des Status bei zugehörigem Export Handler
                            OUTORDERSHeader2_LT.Reset();
                            OUTORDERSHeader2_LT.SetFilter("No.", '<>%1', OUTORDERSHeader_LT."No.");
                            OUTORDERSHeader2_LT.SetRange("Export Entry No.", OUTORDERSHeader_LT."Export Entry No.");
                            OUTORDERSHeader2_LT.SetRange("File created", false);
                            if OUTORDERSHeader2_LT.IsEmpty() then
                                EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTORDERSHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                        end;

                        Commit();   // make sure that the created file is not rolled back

                        Clear(ExportFileList);
                    end;
                until TempOUTORDERSHeaderTemp_GTT.Next() = 0;

            if SummarizedExport_P then begin
                TempOUTORDERSHeaderTemp_LTT.Reset();

                if TempOUTORDERSHeaderTemp_LTT.FindSet() then begin
                    FileName_L := EDIMgt_LC.GetFileName(TempOUTORDERSHeaderTemp_LTT."Message Name", TempOUTORDERSHeaderTemp_LTT."No.");
                    BETFNEDIStorage := EDISetup_LT."Storage Provider";
                    WriteStatus := BETFNEDIStorage.WriteFile(ExportFileList, FileName_L, TempOUTORDERSHeaderTemp_LTT."ID Receiver", ErrorResponse, FullFileName);
                    EDIMgt_LC.CreateEventJournalEntry2(EDIEventJournal_LT, FullFileName, not WriteStatus, ErrorResponse, EDIEventJournal_LT."Document Type"::"OUT ORDERS".AsInteger(), StartTime);

                    repeat
                        OUTORDERSHeader_LT.ReadIsolation(OUTORDERSHeader_LT.ReadIsolation::UpdLock);
                        OUTORDERSHeader_LT.Get(TempOUTORDERSHeaderTemp_LTT."No.");

                        if WriteStatus then begin
                            OUTORDERSHeader_LT."File created" := true;
                            OUTORDERSHeader_LT."File Creation Date" := Today();
                            OUTORDERSHeader_LT."File Creation Time" := System.Time();
                            OUTORDERSHeader_LT."File Name" := FullFileName;
                        end;
                        OUTORDERSHeader_LT."Event No." := EDIEventJournal_LT."Event No.";
                        OUTORDERSHeader_LT.Modify();

                        if WriteStatus then begin
                            //Aktualisieren des Status bei zugehörigem Export Handler
                            OUTORDERSHeader2_LT.Reset();
                            OUTORDERSHeader2_LT.SetFilter("No.", '<>%1', OUTORDERSHeader_LT."No.");
                            OUTORDERSHeader2_LT.SetRange("Export Entry No.", OUTORDERSHeader_LT."Export Entry No.");
                            OUTORDERSHeader2_LT.SetRange("File created", false);

                            if OUTORDERSHeader2_LT.IsEmpty() then
                                EDIExportMgt_LC.UpdateStatusEdiExportHandlerEx(OUTORDERSHeader_LT."Export Entry No.", EDIExportHandler_LT.Status::Processed);
                        end;
                    until TempOUTORDERSHeaderTemp_LTT.Next() = 0;

                    Commit();   // make sure that the created file is not rolled back
                end;

                Clear(ExportFileList);
            end;
        end;
    end;

    procedure AddORDERSToGlobalTempRec(OUTORDERSHeader_PT: Record "BET FN OUT ORDERS Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
    begin
        if not OUTORDERSHeader_LT.Get(OUTORDERSHeader_PT."No.") then
            exit;

        OUTORDERSHeader_LT.TestField("File created", false);

        if EDIExportHandler_LT.Get(OUTORDERSHeader_LT."Export Entry No.") then
            EDIExportHandler_LT.TestField(Status, EDIExportHandler_LT.Status::Export);

        TempOUTORDERSHeaderTemp_GTT.Init();
        TempOUTORDERSHeaderTemp_GTT.TransferFields(OUTORDERSHeader_LT);
        TempOUTORDERSHeaderTemp_GTT.Insert();
    end;

    procedure ClearGlobalTempRec()
    begin
        TempOUTORDERSHeaderTemp_GTT.Reset();
        TempOUTORDERSHeaderTemp_GTT.DeleteAll();
    end;

    procedure CreateORDERSFromPurchaseOrder(var PurchaseHeader_PT: Record "Purchase Header"; EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
        TempOUTORDERSHeader_LTT: Record "BET FN OUT ORDERS Header" temporary;
        PurchaseLine_LT: Record "Purchase Line";
        xLocationCode_L: Code[10];
        NextLineNo_L: Integer;
    begin
        //Neue Funktion zu Erstellung von OUT ORDERS
        PurchaseHeader_PT.TestField(Status, PurchaseHeader_PT.Status::Released);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Location Code", "No.", "Variant Code");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange("Quantity Received", 0);
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        xLocationCode_L := '';
        if PurchaseLine_LT.FindSet(true) then
            repeat
                //Erstellung eines OUT ORDERS Kopfes....
                if (xLocationCode_L = '') or
                   (xLocationCode_L <> PurchaseLine_LT."Location Code")
                then begin
                    CreateORDERSHeader(OUTORDERSHeader_LT, PurchaseHeader_PT, PurchaseLine_LT, EDIExportHandler_PT);

                    //xLocationCode_L auf akt. Referenz setzen
                    xLocationCode_L := PurchaseLine_LT."Location Code";
                    NextLineNo_L := 1;

                    //Für Überprüfung am Ende merken...
                    if not TempOUTORDERSHeader_LTT.Get(OUTORDERSHeader_LT."No.") then begin
                        TempOUTORDERSHeader_LTT.Init();
                        TempOUTORDERSHeader_LTT.TransferFields(OUTORDERSHeader_LT);
                        TempOUTORDERSHeader_LTT.Insert();
                    end;
                end;

                CreateORDERSLineFromPurchLine2(OUTORDERSHeader_LT, NextLineNo_L, PurchaseLine_LT, PurchaseHeader_PT);
                NextLineNo_L := NextLineNo_L + 1;
            until PurchaseLine_LT.Next() = 0;
    end;

    procedure CreateORDERSHeader(var OUTORDERSHeader_PT: Record "BET FN OUT ORDERS Header"; var PurchaseHeader_PT: Record "Purchase Header"; var PurchaseLine_PT: Record "Purchase Line"; EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIPartnerOUTORDERTypes_LT: Record "BET FN EDI Partner Order Type";
        EDISetup_LT: Record "BET FN EDI Setup";
        PurchaseLine_LT: Record "Purchase Line";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        IsHandled: Boolean;
        ErrorText_L: Text;
        ConstKeyHeader_L: Text[6];
        ConstKeyInformation_L: Text[6];
        ConstKeySum_L: Text[6];
        ConstMessageName_L: Text[6];
    begin
        IsHandled := false;
        OnBeforeCreateORDERSHeader(OUTORDERSHeader_PT, PurchaseHeader_PT, PurchaseLine_PT, EDIExportHandler_PT, IsHandled);
        if IsHandled then
            exit;

        //Neue Funktion zu Erstellung von OUT ORDERS

        EDISetup_LT.Get();
        EDISetup_LT.TestField(EDISetup_LT."ORDERS Message name");

        ConstMessageName_L := EDISetup_LT."ORDERS Message name";
        ConstKeyInformation_L := 'BTEEDI';
        ConstKeyHeader_L := 'KOPORD';
        ConstKeySum_L := 'ENDORD';

        OUTORDERSHeader_PT.Init();
        OUTORDERSHeader_PT."No." := '';
        OUTORDERSHeader_PT.Insert(true);

        OUTORDERSHeader_PT."Creation Date" := WorkDate();
        OUTORDERSHeader_PT."Creation Time" := Time();

        //Informationen für Kopfsatz...
        OUTORDERSHeader_PT."Record Key" := ConstKeyInformation_L;
        OUTORDERSHeader_PT."Message Name" := ConstMessageName_L;
        OUTORDERSHeader_PT."Message Version" := 'D';
        OUTORDERSHeader_PT."Message Release" := '96A';
        OUTORDERSHeader_PT."Record Key 2" := ConstKeyHeader_L;
        OUTORDERSHeader_PT."Record Key 3" := ConstKeySum_L;
        OUTORDERSHeader_PT."EDI Partner Code" := EDIPartnerMgt_LC.GetEdiPartnerCode(PurchaseHeader_PT."Buy-from Vendor No.", 1);

        OUTORDERSHeader_PT."ID Receiver" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, PurchaseHeader_PT."Buy-from Vendor No.", '', ErrorText_L);

        //ID des Senders....
        OUTORDERSHeader_PT."ID Sender" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        //Schreiben der Schnittstellenfelder....

        if EDIPartnerOUTORDERTypes_LT.Get(OUTORDERSHeader_PT."EDI Partner Code", EDIPartnerOUTORDERTypes_LT."Order Type"::Purchase, PurchaseHeader_PT."BET FN Order Type Variable") then
            if EDIPartnerOUTORDERTypes_LT."OUT ORDERS Code" = '' then
                OUTORDERSHeader_PT."Order Type Code" := '220'
            else
                OUTORDERSHeader_PT."Order Type Code" := EDIPartnerOUTORDERTypes_LT."OUT ORDERS Code";

        OUTORDERSHeader_PT."Order No." := PurchaseHeader_PT."No.";
        OUTORDERSHeader_PT."Order Date" := EDIMgt_LC.ConvertInternalDate(PurchaseHeader_PT."Order Date");
        OUTORDERSHeader_PT."First Delivery Date" := EDIMgt_LC.ConvertInternalDate(PurchaseHeader_PT."Expected Receipt Date");
        OUTORDERSHeader_PT."Last Delivery Date" := EDIMgt_LC.ConvertInternalDate(PurchaseHeader_PT."Expected Receipt Date");
        ;
        OUTORDERSHeader_PT."GLN Vendor" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, PurchaseHeader_PT."Buy-from Vendor No.", '', ErrorText_L);

        //GLN Customer (wird an Hand des EDI Partner Codes bestimmt...)......
        OUTORDERSHeader_PT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);

        if OUTORDERSHeader_PT."GLN Customer" = '' then
            OUTORDERSHeader_PT."GLN Customer" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, PurchaseLine_PT."Location Code", '', ErrorText_L);

        OUTORDERSHeader_PT."GLN Consignee" := EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, PurchaseLine_PT."Location Code", '', ErrorText_L);
        OUTORDERSHeader_PT."Currency Code" := EDIMgt_LC.GetEDICurrency(PurchaseHeader_PT."Currency Code");


        //Berechnung des ENDORD-Satzes
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("BET FN GTIN Code", "Quantity Received", "Outstanding Quantity");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange("Quantity Received", 0);
        PurchaseLine_LT.SetRange("Location Code", PurchaseLine_PT."Location Code");
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        PurchaseLine_LT.SetFilter("BET FN GTIN Code", '<>%1', '');
        OUTORDERSHeader_PT."Number of Lines" := Format(PurchaseLine_LT.Count());
        PurchaseLine_LT.CalcSums("Outstanding Quantity");
        OUTORDERSHeader_PT."Total Order Quantity" := Format(Round(PurchaseLine_LT."Outstanding Quantity", 1), 0, 1);


        //Speichern der Referenz...
        OUTORDERSHeader_PT."Source Type" := Database::"Purchase Header";
        OUTORDERSHeader_PT."Source Subtype" := PurchaseHeader_PT."Document Type";
        OUTORDERSHeader_PT."Source No." := PurchaseHeader_PT."No.";
        OUTORDERSHeader_PT."Export Entry No." := EDIExportHandler_PT."Entry No.";

        OnBeforeModifyOUTORDERSHeaderOnCreateORDERSHeader(OUTORDERSHeader_PT, PurchaseHeader_PT);
        OUTORDERSHeader_PT.Modify();
        OnAfterCreateOUTORDERSHeader(OUTORDERSHeader_PT, PurchaseHeader_PT);
    end;

    procedure CreateORDERSLineFromPurchLine2(OUTORDERSHeader: Record "BET FN OUT ORDERS Header"; NextLineNo: Integer; PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header")
    var
        OUTORDERSLine: Record "BET FN OUT ORDERS Line";
        EDIMgt: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
        ErrorText: Text;
        ConstKeyLine: Text[6];
    begin
        IsHandled := false;
        OnBeforeCreateORDERSLineFromPurchLine2(OUTORDERSHeader, NextLineNo, PurchaseLine, PurchaseHeader, OUTORDERSLine, IsHandled);
        if IsHandled then
            exit;

        //Neue Funktion zu Erstellung von OUT ORDERS
        ConstKeyLine := 'POSORD';

        OUTORDERSLine.Init();
        OUTORDERSLine."Document No." := OUTORDERSHeader."No.";
        OUTORDERSLine."Line No." := NextLineNo * 10000;
        OUTORDERSLine.Insert();

        //Schreiben der Information auf die OUT ORDERS Zeile...
        OUTORDERSLine."Record Key" := ConstKeyLine;
        OUTORDERSLine."Position No." := Format(NextLineNo);
        OUTORDERSLine.EAN := CopyStr(PurchaseLine."BET FN GTIN Code", 1, MaxStrLen(OUTORDERSLine.EAN));
        OUTORDERSLine."Order Quantity" := CopyStr(EDIMgt.ConvertInternalQuantity(PurchaseLine."Outstanding Quantity"), 1, MaxStrLen(OUTORDERSLine."Order Quantity"));
        OUTORDERSLine."Unit of Measure" := EDIMgt.GetEDIUnitOfMeasure(PurchaseLine."Unit of Measure Code");
        OUTORDERSLine."Net Price" := CopyStr(EDIMgt.ConvertInternalPrice(PurchaseLine."Direct Unit Cost"), 1, MaxStrLen(OUTORDERSLine."Net Price"));
        OUTORDERSLine."Suggested Retail Price" := CopyStr(EDIMgt.ConvertInternalPrice(PurchaseLine."BET FN Gross Sales Price LCY"), 1, MaxStrLen(OUTORDERSLine."Suggested Retail Price"));
        OUTORDERSLine."GLN Branch" := EDIMgt.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, PurchaseLine."Location Code", '', ErrorText);

        //Referenz speichern...
        OUTORDERSLine."Source Type" := Database::"Purchase Line";
        OUTORDERSLine."Source Subtype" := PurchaseLine."Document Type";
        OUTORDERSLine."Source No." := PurchaseLine."Document No.";
        OUTORDERSLine."Source Line No." := PurchaseLine."Line No.";

        OnBeforeModifyOUTORDERSLine(OUTORDERSLine, PurchaseLine);

        OUTORDERSLine.Modify();
    end;

    procedure CheckEDIInformation(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; PurchaseHeader_PT: Record "Purchase Header"): Boolean
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
        PurchaseLine_LT: Record "Purchase Line";
        ItemReference: Record "Item Reference";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        IsHandled: Boolean;
        Result: Boolean;
        xLocationCode_L: Code[10];
        PurchaseOrderStatusErr: Label 'Puchase Order %1 status is not %2.', Comment = '%1 %2';
        PurchaseLinesNotFoundErr: Label 'Purchase Lines could not be found';
        GTINCodeMissingErr: Label 'GTIN Code is missing for Purchase Line';
        ErrorText_L: Text;
    begin
        IsHandled := false;
        OnBeforeCheckEDIInformation(EDIExportHandler_PT, PurchaseHeader_PT, Result, IsHandled);
        if IsHandled then
            exit(Result);

        // Prüft den Export Entry auf Fehler
        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
        EDIErrorCodesSetup_LT.Get();

        Clear(EDIMgt_LC);
        EDIMgt_LC.SetSkipError(true);
        EDIExportHandler_PT."Has Error" := false;

        if PurchaseHeader_PT.Status <> PurchaseHeader_PT.Status::Released then begin
            EDIExportHandler_PT."Has Error" := true;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(PurchaseOrderStatusErr, PurchaseHeader_PT."No.", PurchaseHeader_PT.Status::Released), '');
        end;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Location Code", "No.", "Variant Code");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange("Quantity Received", 0);
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        if PurchaseLine_LT.FindSet(true) then begin

            // Prüfen, ob es für ID Receiver und GLN Vendor eine GLN gibt, sonst Fehler
            //ID des Lieferanten....

            // Prüfen, ob eine GLN für die Empfänger ID ermittelt werden kann ...
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, PurchaseHeader_PT."Buy-from Vendor No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDERSHeader_LT.FieldCaption("ID Receiver"));
            end;

            // Prüfen, ob eine GLN für die Kreditoren GLN ermittelt werden kann ...
            EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Vendor, PurchaseHeader_PT."Buy-from Vendor No.", '', ErrorText_L);
            if ErrorText_L <> '' then begin
                EDIExportHandler_PT."Has Error" := true;
                EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                    EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDERSHeader_LT.FieldCaption("GLN Vendor"));
            end;

            xLocationCode_L := '';
            repeat
                if PurchaseLine_LT."BET FN GTIN Code" = '' then
                    if not ItemReference.BETFNGetGTIN(PurchaseLine_LT."No.", PurchaseLine_LT."Variant Code", ItemReference) then begin
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", GTINCodeMissingErr, PurchaseLine_LT.FieldCaption("BET FN GTIN Code"));
                    end;
                if (xLocationCode_L = '') or
                   (xLocationCode_L <> PurchaseLine_LT."Location Code")
                then begin

                    // Prüfen, ob eine GLN für ID des Senders ermittelt werden kann.... (an Hand des EDI Partner Codes ermitteln...)
                    EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::"Own ILN", '', '', ErrorText_L);
                    if ErrorText_L <> '' then begin
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDERSHeader_LT.FieldCaption("ID Sender"));
                    end;

                    // Prüfen, ob eine GLN für GLN Customer ermittelt werden kann... (sonst an Hand des Lagerortes)......
                    EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, PurchaseLine_LT."Location Code", '', ErrorText_L);
                    if ErrorText_L <> '' then begin
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDERSHeader_LT.FieldCaption("GLN Customer"));
                    end;

                    // Prüfen, ob eine GLN für den Warenempfänger gefunden werden kann ...
                    EDIMgt_LC.GetGLN(Enum::"BET FN EDI Source Part. Type"::Location, PurchaseLine_LT."Location Code", '', ErrorText_L);
                    if ErrorText_L <> '' then begin
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, OUTORDERSHeader_LT.FieldCaption("GLN Consignee"));
                    end;

                    //xLocationCode_L auf akt. Referenz setzen
                    xLocationCode_L := PurchaseLine_LT."Location Code";

                end;
            until PurchaseLine_LT.Next() = 0;
        end else begin
            EDIExportHandler_PT."Has Error" := true;
            ErrorText_L := PurchaseLinesNotFoundErr;
            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", EDIErrorCodesSetup_LT."Default Error Code", ErrorText_L, '');

        end;

        EDIExportHandler_PT.Modify();
        exit(not EDIExportHandler_PT."Has Error");
    end;

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEDIInformation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; PurchaseHeader: Record "Purchase Header"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateORDERSLineFromPurchLine2(BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header"; NextLineNo: Integer; PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; var BETFNOUTORDERSLine: Record "BET FN OUT ORDERS Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateOUTORDERSHeader(var OUTORDERSHeader: Record "BET FN OUT ORDERS Header"; var PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyOUTORDERSLine(var BETFNOUTORDERSLine: Record "BET FN OUT ORDERS Line"; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportGlobalTempRecToFile(SummarizedExport: Boolean; var TempOUTORDERSHeader: Record "BET FN OUT ORDERS Header" temporary; HideDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyOUTORDERSHeaderOnCreateORDERSHeader(var OUTORDERSHeader: Record "BET FN OUT ORDERS Header"; var PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateORDERSHeader(var OUTORDERSHeader_PT: Record "BET FN OUT ORDERS Header"; var PurchaseHeader_PT: Record "Purchase Header"; var PurchaseLine_PT: Record "Purchase Line"; EDIExportHandler_PT: Record "BET FN EDI Export Handler"; var IsHandled: Boolean)
    begin
    end;
}