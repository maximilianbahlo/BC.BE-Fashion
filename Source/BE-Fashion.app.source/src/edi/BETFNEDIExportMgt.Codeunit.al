/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407707 "BET FN EDI Export Mgt"
{
    // BEDAV BL 24.05.2016 : OpenSourceDocuments OUT DESADV/OUT INVOIC
    // BEDAV BL 13.07.2016 : fehlende Bedingung in CheckSendEDIDocuments für ORDRSP ergänzt
    // BEDAV BL 23.12.2016 : CheckSendEDIDocument - Prüfung für PRICAT angepasst (#761)
    //                       CreateExportDocumentForOutPricat - Variablenverwendung korrigiert (#761)
    // BEDAV BL 02.01.2017 : Filter für SalesHeaderArchive ergänzt (#804)
    // BEDAV BL 11.01.2017 : Anpassung Fkt. CheckSendEDIDocument, DESADV Prüfung (#816)
    // beterna TSC 22.08.2017 : Anp. Fkt. CheckSendEdiDocument, OUT INVRPT Prüfung auf Korrekturbuchungen
    // beterna BL 30.07.2018 : Anp. Fkt. CheckSendEdiDocument (#1017)- kein ORDRSP Versand für SLSRPT / INVRPT


    trigger OnRun()
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
    begin
        EDIExportHandler_LT.Reset();
        StartCalcEntriesForCreate(EDIExportHandler_LT);

        StartCalcEntriesForExport();
    end;

    var
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        HideDialog_G: Boolean;

    [Scope('OnPrem')]
    procedure SendPurchHeaderAsEDI(var PurchHeader_PT: Record "Purchase Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIPartnerOrderType_LT: Record "BET FN EDI Partner Order Type";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // beterna SKe 05.07.2019
        // Als EDI-Dokument versenden
        if PurchHeader_PT.Status <> PurchHeader_PT.Status::Released then
            // Event wird mehrfach aufgerufen in COD415 Release Purchase Document
            exit;

        if PurchHeader_PT."BET FN Send As EDI" then
            EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Purchase Header",
                                                        PurchHeader_PT."Document Type".AsInteger(),
                                                        PurchHeader_PT."No.",
                                                        EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS",
                                                        EDIExportHandler_LT,
                                                        EDIExportHandler_LT.Status::Create,
                                                        false,
                                                        // autom. Erstellung
                                                        EDIPartnerOrderType_LT."Create OUT ORDER"::"Purchase Order Release"); // OUT Order Erstellung bei Release
    end;

    [Scope('OnPrem')]
    procedure SendSalesHeaderAsEDI(SalesHeader_LT: Record "Sales Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // BEDAV BL 18.03.2016
        // EDI Exportposten erstellen (OUT PRICAT, OUT ORDRSP)
        // OUT PRICAT
        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Header",
                                                    SalesHeader_LT."Document Type".AsInteger(),
                                                    SalesHeader_LT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    0);

        // OUT ORDRSP
        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Header",
                                                    SalesHeader_LT."Document Type".AsInteger(),
                                                    SalesHeader_LT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    1);
    end;

    [Scope('OnPrem')]
    procedure SendWhseShipHeaderAsEDI(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // OUT ORDRSP Erstellung
        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Warehouse Shipment Header",
                                                    0,
                                                    WarehouseShipmentHeader_PT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    2);
    end;

    [Scope('OnPrem')]
    procedure CancelExportEntry(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        CancelExportEntriesQst: Label 'Do you really want to cancel %1 Export Entries?', Comment = '%1';
    begin
        // Fehlerhafte Einträge notfalls löschen...
        // !! EDIExportHandler_PT.SetRange("Has Error",TRUE);
        if not EDIExportHandler_PT.IsEmpty() then begin
            if not Confirm(StrSubstNo(CancelExportEntriesQst, EDIExportHandler_PT.Count()), false) then
                exit(false);

            EDIExportHandler_PT.FindSet();
            repeat
                EDIExportHandler_PT.Validate(Status, EDIExportHandler_PT.Status::Canceled);
                EDIExportHandler_PT.Validate("Cancel User", UserId());
                EDIExportHandler_PT.Modify();
            until EDIExportHandler_PT.Next() = 0;
        end;

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckIfExportEntryExist(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; EDIDocumentType_P: Integer; var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    begin
        //Prüfen, ob bereits ein Export Entry existiert....
        EDIExportHandler_PT.Reset();
        EDIExportHandler_PT.SetCurrentKey("Source No.", "Source Type", "Source Subtype");
        EDIExportHandler_PT.SetRange("Source Type", SourceType_P);
        EDIExportHandler_PT.SetRange("Source Subtype", SourceSubtype_P);
        EDIExportHandler_PT.SetRange("Source No.", SourceNo_P);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIDocumentType_P);
        EDIExportHandler_PT.SetFilter(Status, '<>%1', EDIExportHandler_PT.Status::Canceled);
        exit(EDIExportHandler_PT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure CheckSendEdiDocument(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; EDIDocumentType_P: Integer; IsManualCall_P: Boolean; CalledBy_P: Option " ",Release,"Whse. Shipment Creation","Whse. Shipment Post"; var ErrorText_P: Text): Boolean
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportHeader_LT: Record "BET FN EDI Export Header";
        EDIPartner_LT: Record "BET FN EDI Partner";
        EDIPartnerOrderTypes_LT: Record "BET FN EDI Partner Order Type";
        EDISetup_LT: Record "BET FN EDI Setup";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PurchaseHeader_LT: Record "Purchase Header";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        EDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
        OUTPRICATMgt_LT: Codeunit "BET FN OUT PRICAT Mgt";
        RecRef_L: RecordRef;
        EDIPartnerCode_L: Code[10];
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 %2';
        DoesNotExistForErr: Label '%1 does not exist for %2.', Comment = '%1 %2';
        DoesNotExist2Err: Label '%1 does not exist.', Comment = '%1';
        TableIsEmptyErr: Label 'Table %1, Field ''%2'' is empty. (%3)', Comment = '%1 %2 %3';
        ValueMustBeErr: Label 'Value for %1 is %2 (%3 %4). The value must be %5.', Comment = '%1 %2 %3 %4 %5';
    begin
        if not EDISetup_LT.Get() then begin
            ErrorText_P := StrSubstNo(DoesNotExist2Err, EDISetup_LT.TableCaption());
            exit(false);
        end;

        ErrorText_P := '';

        case EDIDocumentType_P of
            EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS":
                begin
                    if not (SourceType_P = Database::"Purchase Header") and
                       not (SourceSubtype_P = PurchaseHeader_LT."Document Type"::Order.AsInteger())
                    then
                        exit(false);

                    if not PurchaseHeader_LT.Get(SourceSubtype_P, SourceNo_P) then
                        exit(false);

                    if not (PurchaseHeader_LT.Status = PurchaseHeader_LT.Status::Released) then
                        exit(false);

                    if PurchaseHeader_LT."Document Type" <> PurchaseHeader_LT."Document Type"::Order then
                        exit(false);

                    if PurchaseHeader_LT."Buy-from Vendor No." = '' then
                        exit(false);

                    if PurchaseHeader_LT."BET FN Order Type Variable" = '' then
                        exit(false);

                    EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(PurchaseHeader_LT."Buy-from Vendor No.", 1);

                    if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                        ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                        exit(false);
                    end;

                    if not EDIPartner_LT."Create OUT ORDER" then begin
                        ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT ORDER"), EDIPartnerCode_L);
                        exit(false);
                    end;

                    if not EDIPartnerOrderTypes_LT.Get(EDIPartnerCode_L, EDIPartnerOrderTypes_LT."Order Type"::Purchase, PurchaseHeader_LT."BET FN Order Type Variable") then
                        exit(false);

                    if not IsManualCall_P then begin
                        if not (EDIPartnerOrderTypes_LT."Create OUT ORDER" = CalledBy_P) then
                            exit(false);
                    end;

                    exit(true);
                end;
            EDIExportHandler_LT."EDI Document Type"::"OUT SLSRPT":
                begin
                    if not (SourceType_P = Database::"BET FN EDI Export Header") then
                        exit(false);

                    if not EDIExportHeader_LT.Get(SourceNo_P) then
                        exit(false);

                    EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(EDIExportHeader_LT."Vendor No.", 1);

                    if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                        ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                        exit(false);
                    end;

                    if not EDIPartner_LT."Create OUT SLSRPT" then begin
                        ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT SLSRPT"), EDIPartnerCode_L);
                        exit(false);
                    end;

                    exit(true);
                end;
            EDIExportHandler_LT."EDI Document Type"::"OUT INVRPT":
                begin
                    if not (SourceType_P = Database::"BET FN EDI Export Header") then
                        exit(false);

                    if not EDIExportHeader_LT.Get(SourceNo_P) then
                        exit(false);

                    EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(EDIExportHeader_LT."Vendor No.", 1);

                    if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                        ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                        exit(false);
                    end;

                    case EDIExportHeader_LT."OUT INVRPT Type" of
                        EDIExportHeader_LT."OUT INVRPT Type"::Transfer:
                            if not EDIPartner_LT."Create OUT INVRPT Transfer" then begin
                                ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT INVRPT Transfer"), EDIPartnerCode_L);
                                exit(false);
                            end;
                        EDIExportHeader_LT."OUT INVRPT Type"::Inventory:
                            if not EDIPartner_LT."Create OUT INVRPT Inventory" then begin
                                ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT INVRPT Inventory"), EDIPartnerCode_L);
                                exit(false);
                            end;
                        //beterna TSC 22.08.2017...
                        EDIExportHeader_LT."OUT INVRPT Type"::Adjustment:
                            if not EDIPartner_LT."Create OUT INVRPT Adjustment" then begin
                                ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT INVRPT Adjustment"), EDIPartnerCode_L);
                                exit(false);
                            end;
                        //...beterna TSC 22.08.2017
                        else
                            exit(false);
                    end;

                    exit(true);

                end;
            EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT":
                begin
                case SourceType_P of
                    Database::"Sales Header":
                        begin
                            if not SalesHeader_LT.Get(SourceSubtype_P, SourceNo_P) then
                                exit(false);

                            if (SalesHeader_LT."Document Type" <> SalesHeader_LT."Document Type"::Quote) and
                                (SalesHeader_LT."Document Type" <> SalesHeader_LT."Document Type"::Order) then
                                exit(false);

                            if (SalesHeader_LT."Document Type" <> SalesHeader_LT."Document Type"::Quote) and
                                (SalesHeader_LT.Status <> SalesHeader_LT.Status::Released) then
                                exit(false);

                            if SalesHeader_LT."Sell-to Customer No." = '' then
                                exit(false);

                            EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesHeader_LT."Sell-to Customer No.", 0);

                            if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                exit(false);
                            end;

                            if not EDIPartner_LT."Create OUT PRICAT" then begin
                                ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT PRICAT"), EDIPartnerCode_L);
                                exit(false);
                            end;

                            RecRef_L.GetTable(SalesHeader_LT);
                            if not OUTPRICATMgt_LT.CheckCreateOUTPRICATOnOrderType(RecRef_L) and not IsManualCall_P then begin
                                ErrorText_P := StrSubstNo(DoesNotExistForErr, EDIPartnerOrderTypes_LT.TableCaption(), EDIPartnerCode_L);
                                exit(false);
                            end;

                            exit(true);
                        end;
                    Database::"Sales Header Archive":
                        begin
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetCurrentKey("Document Type", "No.", "Version No.");
                            SalesHeaderArchive_LT.SetRange("Document Type", SourceSubtype_P);
                            SalesHeaderArchive_LT.SetRange("No.", SourceNo_P);
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true); //BEDAV BL 02.01.2017
                            if not SalesHeaderArchive_LT.FindLast() then
                                exit(false);

                            if SalesHeaderArchive_LT."Sell-to Customer No." = '' then
                                exit(false);

                            EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesHeaderArchive_LT."Sell-to Customer No.", 0);

                            if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                exit(false);
                            end;

                            if not EDIPartner_LT."Create OUT PRICAT" then begin
                                ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT PRICAT"), EDIPartnerCode_L);
                                exit(false);
                            end;

                            exit(true);
                        end;
                    Database::"Posted Whse. Shipment Header":
                        begin
                            if not PostedWhseShipmentHeader_LT.Get(SourceNo_P) then //BEDAV BL 23.12.2016 statt PostedWhseReceiptHeader_LT
                                exit(false);

                            if not (PostedWhseShipmentHeader_LT."BET FN Source Type" = Database::"Sales Line") then //BEDAV BL 23.12.2016 statt PostedWhseReceiptHeader_LT
                                exit(false);

                            if PostedWhseShipmentHeader_LT."BET FN Destination No" = '' then //BEDAV BL 23.12.2016 statt PostedWhseReceiptHeader_LT
                                exit(false);

                            EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(PostedWhseShipmentHeader_LT."BET FN Destination No", 0); //BEDAV BL 23.12.2016 statt PostedWhseReceiptHeader_LT

                            if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                exit(false);
                            end;

                            if not EDIPartner_LT."Create OUT PRICAT" then begin
                                ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT PRICAT"), EDIPartnerCode_L);
                                exit(false);
                            end;

                            RecRef_L.GetTable(PostedWhseShipmentHeader_LT); //BEDAV BL 23.12.2016 statt PostedWhseReceiptHeader_LT
                            if not OUTPRICATMgt_LT.CheckCreateOUTPRICATOnOrderType(RecRef_L) and not IsManualCall_P then begin
                                ErrorText_P := StrSubstNo(DoesNotExistForErr, EDIPartnerOrderTypes_LT.TableCaption(), EDIPartnerCode_L);
                                exit(false);
                            end;

                            exit(true);
                        end;
                    Database::"Sales Shipment Header":
                        begin
                            if not SalesShipmentHeader_LT.Get(SourceNo_P) then
                                exit(false);

                            if SalesShipmentHeader_LT."Sell-to Customer No." = '' then
                                exit(false);

                            EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesShipmentHeader_LT."Sell-to Customer No.", 0);

                            if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                exit(false);
                            end;

                            if not EDIPartner_LT."Create OUT PRICAT" then begin
                                ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT PRICAT"), EDIPartnerCode_L);
                                exit(false);
                            end;

                            exit(true);
                        end;
                    else
                        exit(false);
                end;
                end;
            EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP":
                begin
                    case SourceType_P of
                        Database::"Sales Header":
                            begin
                                if not SalesHeader_LT.Get(SourceSubtype_P, SourceNo_P) then
                                    exit(false);

                                if (SalesHeader_LT."Document Type" <> SalesHeader_LT."Document Type"::Order) then
                                    exit(false);

                                if (SalesHeader_LT.Status <> SalesHeader_LT.Status::Released) then
                                    exit(false);

                                if SalesHeader_LT."Sell-to Customer No." = '' then
                                    exit(false);

                                // beterna BL 30.07.2018 ... #1017
                                if SalesHeader_LT."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
                                    exit(false);
                                // ... beterna BL 30.07.2018

                                EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesHeader_LT."Sell-to Customer No.", 0);

                                if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                    ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                if not EDIPartner_LT."Create OUT ORDRSP" then begin
                                    ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT ORDRSP"), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                //BEDAV BL 13.07.2016
                                if EDIPartnerOrderTypes_LT.Get(EDIPartner_LT.Code, EDIPartnerOrderTypes_LT."Order Type"::Sale, SalesHeader_LT."BET FN Order Type Variable") and
                                    not (EDIPartnerOrderTypes_LT."Create OUT ORDRSP" = CalledBy_P) and
                                    not IsManualCall_P
                                then
                                    exit(false);

                                exit(true);
                            end;
                        Database::"Warehouse Shipment Header":
                            begin
                                TempSalesHeader_LTT.Reset();
                                TempSalesHeader_LTT.DeleteAll();

                                WarehouseShipmentLine_LT.Reset();
                                WarehouseShipmentLine_LT.SetRange("No.", SourceNo_P);
                                WarehouseShipmentLine_LT.SetRange("Source Type", Database::"Sales Line");
                                WarehouseShipmentLine_LT.SetRange("Source Subtype", TempSalesHeader_LTT."Document Type"::Order);
                                WarehouseShipmentLine_LT.SetFilter("Source No.", '<>%1', '');
                                if WarehouseShipmentLine_LT.FindSet() then begin
                                    repeat
                                        // Achtung: Rekursiver Aufruf, jedoch mit verschiedenen Ausgangsparametern !!
                                        if not TempSalesHeader_LTT.Get(WarehouseShipmentLine_LT."Source Subtype", WarehouseShipmentLine_LT."Source No.") then begin
                                            if SalesHeader_LT.Get(WarehouseShipmentLine_LT."Source Subtype", WarehouseShipmentLine_LT."Source No.") then
                                                EDIExportMgt.CreateEdiExportHandlerEntry(Database::"Sales Header", SalesHeader_LT."Document Type".AsInteger(), SalesHeader_LT."No.", EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP", EDIExportHandler_LT, 1, IsManualCall_P, CalledBy_P);
                                            TempSalesHeader_LTT.Init();
                                            TempSalesHeader_LTT := SalesHeader_LT;
                                            TempSalesHeader_LTT.Insert();
                                        end;
                                    until WarehouseShipmentLine_LT.Next() = 0;
                                end;

                                exit(false);
                            end;
                        else
                            exit(false);
                    end;
                end;
            EDIExportHandler_LT."EDI Document Type"::"OUT DESADV":
                begin
                    case SourceType_P of
                        Database::"Posted Whse. Shipment Header":
                            begin
                                if not (EDISetup_LT."OUT DESADV Source Type" = EDISetup_LT."OUT DESADV Source Type"::"Posted Warehouse Shipment") then begin
                                    ErrorText_P := StrSubstNo(ValueMustBeErr, EDISetup_LT.FieldCaption("OUT DESADV Source Type"), EDISetup_LT."OUT DESADV Source Type", EDISetup_LT.TableCaption(), '', EDISetup_LT."OUT DESADV Source Type"::"Posted Warehouse Shipment");
                                    exit(false);
                                end;

                                if not PostedWhseShipmentHeader_LT.Get(SourceNo_P) then
                                    exit(false);

                                if PostedWhseShipmentHeader_LT."BET FN Destination No" = '' then
                                    exit(false);

                                /*BEDAV BL 11.01.2017 auskomm. Prüfung hier nicht notwendig
                                if not SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order,PostedWhseShipmentHeader_LT."Source No.") THEN
                                    exit(false);

                                IF SalesHeader_LT."Source Type" IN [Database::"IN SLSRPT Header"] THEN
                                    exit(false);
                                */

                                EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(PostedWhseShipmentHeader_LT."BET FN Destination No", 0);

                                if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                    ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                if not EDIPartner_LT."Create OUT DESADV" then begin
                                    ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT DESADV"), EDIPartnerCode_L);
                                    exit(false);
                                end;


                                exit(true);
                            end;
                        Database::"Sales Shipment Header":
                            begin
                                if not (EDISetup_LT."OUT DESADV Source Type" = EDISetup_LT."OUT DESADV Source Type"::"Sales Shipment") then begin
                                    ErrorText_P := StrSubstNo(ValueMustBeErr, EDISetup_LT.FieldCaption("OUT DESADV Source Type"), EDISetup_LT."OUT DESADV Source Type", EDISetup_LT.TableCaption(), '', EDISetup_LT."OUT DESADV Source Type"::"Sales Shipment");
                                    exit(false);
                                end;

                                if not SalesShipmentHeader_LT.Get(SourceNo_P) then
                                    exit(false);

                                if SalesShipmentHeader_LT."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
                                    exit(false);

                                EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesShipmentHeader_LT."Sell-to Customer No.", 0);

                                if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                    ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                if not EDIPartner_LT."Create OUT DESADV" then begin
                                    ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT DESADV"), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                exit(true);
                            end;
                        Database::"Return Shipment Header":
                            begin
                                if not (EDISetup_LT."OUT DESADV Source Type" = EDISetup_LT."OUT DESADV Source Type"::"Purchase Return Shipment") then begin
                                    ErrorText_P := StrSubstNo(ValueMustBeErr, EDISetup_LT.FieldCaption("OUT DESADV Source Type"), EDISetup_LT."OUT DESADV Source Type", EDISetup_LT.TableCaption(), '', EDISetup_LT."OUT DESADV Source Type"::"Purchase Return Shipment");
                                    exit(false);
                                end;

                                if not ReturnShipmentHeader_LT.Get(SourceNo_P) then
                                    exit(false);

                                EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(ReturnShipmentHeader_LT."Buy-from Vendor No.", 1);

                                if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                    ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                if not EDIPartner_LT."Create OUT DESADV" then begin
                                    ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT DESADV"), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                exit(true);
                            end;
                    end;
                end;
            EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC":
                begin
                    case SourceType_P of
                        Database::"Sales Cr.Memo Header":
                            begin
                                if not SalesCrMemoHeader_LT.Get(SourceNo_P) then begin
                                    ErrorText_P := StrSubstNo(DoesNotExistErr, SalesCrMemoHeader_LT.TableCaption(), SourceNo_P);
                                    exit(false);
                                end;

                                EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesCrMemoHeader_LT."Sell-to Customer No.", 0);
                                if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                    ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                if not EDIPartner_LT."Create OUT INVOIC for Cr. Memo" then begin
                                    ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT INVOIC for Cr. Memo"), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                // beterna BL 30.07.2018 ... #1017
                                if SalesCrMemoHeader_LT."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
                                    exit(false);
                                // ... beterna BL 30.07.2018
                            end;
                        Database::"Sales Invoice Header":
                            begin
                                if not SalesInvoiceHeader_LT.Get(SourceNo_P) then begin
                                    ErrorText_P := StrSubstNo(DoesNotExistErr, SalesInvoiceHeader_LT.TableCaption(), SourceNo_P);
                                end;

                                EDIPartnerCode_L := EDIPartnerMgt_LC.GetEdiPartnerCode(SalesInvoiceHeader_LT."Sell-to Customer No.", 0);
                                if not EDIPartner_LT.Get(EDIPartnerCode_L) then begin
                                    ErrorText_P := StrSubstNo(DoesNotExistErr, EDIPartner_LT.TableCaption(), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                if not EDIPartner_LT."Create OUT INVOIC for Sls Inv" then begin
                                    ErrorText_P := StrSubstNo(TableIsEmptyErr, EDIPartner_LT.TableCaption(), EDIPartner_LT.FieldCaption("Create OUT INVOIC for Sls Inv"), EDIPartnerCode_L);
                                    exit(false);
                                end;

                                // beterna BL 30.07.2018 ... #1017
                                if SalesCrMemoHeader_LT."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
                                    exit(false);
                                // ... beterna BL 30.07.2018
                            end;
                        else
                            exit(false);
                    end;
                    exit(true);
                end;
        end;

        exit(false);

    end;

    [Scope('OnPrem')]
    procedure CreateEdiExportHandlerEntry(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; EDIDocumentType_P: Integer; var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; Status_P: Integer; IsManualCall_P: Boolean; CalledBy_P: Option " ","Sales Release","Whse. Shipment Creation","Whse. Shipment Post"): Boolean
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        NoExportEntryCreatedErr: Label 'No Export Entry created. \ %1', Comment = '%1';
        ErrorText_L: Text;
    begin
        //Erstellt Entry für Export Handler ...
        if not CheckSendEdiDocument(SourceType_P, SourceSubtype_P, SourceNo_P, EDIDocumentType_P, IsManualCall_P, CalledBy_P, ErrorText_L) then begin
            if IsManualCall_P then
                Error(NoExportEntryCreatedErr, ErrorText_L);

            exit(false);
        end;

        if not CheckIfExportEntryExist(SourceType_P, SourceSubtype_P, SourceNo_P, EDIDocumentType_P, EDIExportHandler_LT) then begin
            if not IsManualCall_P then
                exit(false);

            if not CancelExportEntry(EDIExportHandler_LT) then
                Error('');
        end;

        EDIExportHandler_PT.Init();
        EDIExportHandler_PT.Status := Status_P;
        EDIExportHandler_PT."EDI Document Type" := EDIDocumentType_P;
        EDIExportHandler_PT."Source Type" := SourceType_P;
        EDIExportHandler_PT."Source Subtype" := SourceSubtype_P;
        EDIExportHandler_PT."Source No." := SourceNo_P;
        EDIExportHandler_PT.Insert(true);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CreateExportDocumentForOutDesadv(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTDESADVMgt_LC: Codeunit "BET FN OUT DESADV Mgt";
        PurchaseOrderDoesNotExistErr: Label 'Purchase Order %1 does not exist.', Comment = '%1';
    begin
        case EDIExportHandler_PT."Source Type" of
            Database::"Posted Whse. Shipment Header":
                begin
                    if PostedWhseShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        if OUTDESADVMgt_LC.CheckEdiInformationForPostWhseShip(EDIExportHandler_PT, PostedWhseShipmentHeader_LT) then begin
                            OUTDESADVMgt_LC.CreateDESADVFromPstdWhseShpmt(PostedWhseShipmentHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(PurchaseOrderDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
            Database::"Sales Shipment Header":
                begin
                    if SalesShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        if OUTDESADVMgt_LC.CheckEdiInformationForSalesShipment(EDIExportHandler_PT, SalesShipmentHeader_LT) then begin
                            OUTDESADVMgt_LC.CreateDESADVFromSalesShipment(SalesShipmentHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(PurchaseOrderDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
            Database::"Return Shipment Header":
                begin
                    if ReturnShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        if OUTDESADVMgt_LC.CheckEdiInformationForReturnShipment(EDIExportHandler_PT, ReturnShipmentHeader_LT) then begin
                            OUTDESADVMgt_LC.CreateDESADVFromReturnShipment(ReturnShipmentHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(PurchaseOrderDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateExportDocumentForOutInvoic(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTINVOICMgt_LC: Codeunit "BET FN OUT INVOIC Mgt";
        DoesNotExistErr: Label '%1 ''%2'' does not exist.', Comment = '%1 %2';
    begin
        // BL 09.05.16
        case EDIExportHandler_PT."Source Type" of
            Database::"Sales Invoice Header":
                begin
                    if SalesInvoiceHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        if OUTINVOICMgt_LC.CheckEDIInfoOnSlsInvoice(EDIExportHandler_PT, SalesInvoiceHeader_LT) then begin
                            OUTINVOICMgt_LC.CreateOUTINVOICFromSlsInvoice(EDIExportHandler_PT, SalesInvoiceHeader_LT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(DoesNotExistErr, SalesInvoiceHeader_LT.TableCaption(), EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    if SalesCrMemoHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        if OUTINVOICMgt_LC.CheckEDIInfoOnSlsCrMemo(EDIExportHandler_PT, SalesCrMemoHeader_LT) then begin
                            OUTINVOICMgt_LC.CreateOUTINVOICFromSlsCrMemo(EDIExportHandler_PT, SalesCrMemoHeader_LT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(DoesNotExistErr, SalesInvoiceHeader_LT.TableCaption(), EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateExportDocumentForOutOrders(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        PurchaseHeader_LT: Record "Purchase Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTORDERSMgt_LC: Codeunit "BET FN OUT ORDERS Mgt";
        PurchaseOrderDoesNotExistErr: Label 'Purchase Order %1 does not exist.', Comment = '%1';
    begin
        //Erstellt die Export-Container für T 38 (OUT ORDERS)

        case EDIExportHandler_PT."Source Type" of
            Database::"Purchase Header":
                begin
                    if EDIExportHandler_PT."Source Subtype" = PurchaseHeader_LT."Document Type"::Order.AsInteger() then begin
                        //Errichtung Beleg für EK-Bestellung....
                        //nur wenn dieser in Status "Freigegeben" ist, wird auch OUT ORDERS Beleg erstellt....
                        if PurchaseHeader_LT.Get(EDIExportHandler_PT."Source Subtype", EDIExportHandler_PT."Source No.") then begin
                            if OUTORDERSMgt_LC.CheckEDIInformation(EDIExportHandler_PT, PurchaseHeader_LT) then begin
                                OUTORDERSMgt_LC.CreateORDERSFromPurchaseOrder(PurchaseHeader_LT, EDIExportHandler_PT);
                                UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                            end;
                        end else begin
                            Clear(EDIMgt_LC);
                            EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                            EDIErrorCodesSetup_LT.Get();
                            EDIExportHandler_PT."Has Error" := true;
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(PurchaseOrderDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                            EDIExportHandler_PT.Modify();
                        end;
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateExportDocumentForOutOrdrsp(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        SalesHeader_LT: Record "Sales Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTORDRSPMgt_LC: Codeunit "BET FN OUT ORDRSP Mgt";
        PurchaseOrderDoesNotExistErr: Label 'Purchase Order %1 does not exist.', Comment = '%1';
    begin

        case EDIExportHandler_PT."Source Type" of
            Database::"Sales Header":
                begin
                    if EDIExportHandler_PT."Source Subtype" = SalesHeader_LT."Document Type"::Order.AsInteger() then begin
                        // Errichtung Beleg für VK-Auftrag....
                        // nur wenn dieser in Status "Freigegeben" ist, wird auch OUT ORDRSP Beleg erstellt....
                        if SalesHeader_LT.Get(EDIExportHandler_PT."Source Subtype", EDIExportHandler_PT."Source No.") then begin
                            if OUTORDRSPMgt_LC.CheckEDIInfoInSalesOrder(EDIExportHandler_PT, SalesHeader_LT) then begin
                                OUTORDRSPMgt_LC.CreateORDRSPFromSalesOrder(SalesHeader_LT, EDIExportHandler_PT);
                                UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                            end;
                        end else begin
                            Clear(EDIMgt_LC);
                            EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                            EDIErrorCodesSetup_LT.Get();
                            EDIExportHandler_PT."Has Error" := true;
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(PurchaseOrderDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                            EDIExportHandler_PT.Modify();
                        end;
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateExportDocumentForOutPricat(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTPRICATMgt_LC: Codeunit "BET FN OUT PRICAT Mgt";
        ArchivedSalesQuoteDoesNotExistErr: Label 'Archived Sales Quote %1 does not exist.', Comment = '%1';
        SalesQuoteDoesNotExistErr: Label 'Sales Quote %1 does not exist.', Comment = '%1';
    begin
        // BL 09.03.16
        case EDIExportHandler_PT."Source Type" of
            Database::"Sales Header":
                begin
                    if EDIExportHandler_PT."Source Subtype" in [SalesHeader_LT."Document Type"::Quote.AsInteger(), SalesHeader_LT."Document Type"::Order.AsInteger()] then begin
                        //Errichtung Beleg für Verkaufsangebot oder Verkaufsauftrag
                        if SalesHeader_LT.Get(EDIExportHandler_PT."Source Subtype", EDIExportHandler_PT."Source No.") then begin
                            if OUTPRICATMgt_LC.CheckEDIInformationOnSalesQuoteOrOrder(EDIExportHandler_PT, SalesHeader_LT) then begin
                                OUTPRICATMgt_LC.CreatePRICATFromSalesQuoteOrOrder(SalesHeader_LT, EDIExportHandler_PT);
                                UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                            end;
                        end else begin
                            Clear(EDIMgt_LC);
                            EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                            EDIErrorCodesSetup_LT.Get();
                            EDIExportHandler_PT."Has Error" := true;
                            EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                                EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(SalesQuoteDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                            EDIExportHandler_PT.Modify();
                        end;
                    end;
                end;
            Database::"Sales Header Archive":
                begin
                    //Verkaufsarchiv
                    SalesHeaderArchive_LT.Reset();
                    SalesHeaderArchive_LT.SetCurrentKey("Document Type", "No.", "Version No.");
                    SalesHeaderArchive_LT.SetRange("No.", EDIExportHandler_PT."Source No."); //BEDAV BL 23.12.2016 statt: PostedWhseShipmentHeader_LT
                    SalesHeaderArchive_LT.SetRange("Document Type", EDIExportHandler_PT."Source Subtype"); //BEDAV BL 23.12.2016 statt: PostedWhseShipmentHeader_LT
                    SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true); //BEDAV BL 02.01.2017
                    if SalesHeaderArchive_LT.FindLast() then begin
                        if OUTPRICATMgt_LC.CheckEDIInformationOnSalesArchive(EDIExportHandler_PT, SalesHeaderArchive_LT) then begin
                            OUTPRICATMgt_LC.CreatePRICATFromArchSalesOrder(SalesHeaderArchive_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(ArchivedSalesQuoteDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
            Database::"Posted Whse. Shipment Header":
                begin
                    //Geb. Warenausgang
                    if PostedWhseShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        if OUTPRICATMgt_LC.CheckEDIInformationOnPstdWhseShipment(EDIExportHandler_PT, PostedWhseShipmentHeader_LT) then begin
                            OUTPRICATMgt_LC.CreatePRICATFromPostedWhseShip(PostedWhseShipmentHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(ArchivedSalesQuoteDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
            Database::"Sales Shipment Header":
                begin
                    //Verkaufslieferung
                    if SalesShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        if OUTPRICATMgt_LC.CheckEDIInformationOnSalesShipment(EDIExportHandler_PT, SalesShipmentHeader_LT) then begin
                            OUTPRICATMgt_LC.CreatePRICATFromSalesShipment(SalesShipmentHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(ArchivedSalesQuoteDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateExportDocumentForOutSlsrpt(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIExportHeader_LT: Record "BET FN EDI Export Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
        EDIExportDocDoesNotExistErr: Label 'EDI Export-Doc. %1 does not exist.', Comment = '%1';
    begin
        // Erstellt die Export-Container für T EDI Export Entry (OUT SLSRPT)

        case EDIExportHandler_PT."Source Type" of
            Database::"BET FN EDI Export Header":
                begin
                    if EDIExportHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        Clear(OUTSLSRPTMgt_LC);
                        if OUTSLSRPTMgt_LC.CheckEDIInformation(EDIExportHandler_PT, EDIExportHeader_LT) then begin
                            OUTSLSRPTMgt_LC.CreateSLSRPTFromEDISlsrptExport(EDIExportHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(EDIExportDocDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteEntriesStatusCreate(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; EDIDocumentType_P: Integer)
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
    begin
        // Alle Export Einträge vom Status erstellen löschen lassen für input parameter...

        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetCurrentKey("Source No.", "Source Type", "Source Subtype");
        EDIExportHandler_LT.SetRange("EDI Document Type", EDIDocumentType_P);
        EDIExportHandler_LT.SetRange("Source Type", SourceType_P);
        EDIExportHandler_LT.SetRange("Source Subtype", SourceSubtype_P);
        EDIExportHandler_LT.SetRange("Source No.", SourceNo_P);
        EDIExportHandler_LT.SetRange(Status, EDIExportHandler_LT.Status::Create);
        if not EDIExportHandler_LT.IsEmpty() then
            EDIExportHandler_LT.DeleteAll();
    end;


    procedure EDIExportAfterSalesPost_FN(var SalesHeader_PT: Record "Sales Header"; SalesShptHdrNo_P: Code[20]; SalesInvHdrNo_P: Code[20]; SalesCrMemoHdrNo_P: Code[20])
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LT: Codeunit "BET FN EDI Export Mgt";
    begin
        // beterna SKe 07.05.2019
        // EDI-Belege (OUT INVOIC) nach Sales Post exportieren.
        // BEDAV CZ 20.04.16 ...
        if (SalesShptHdrNo_P <> '') and not SalesHeader_PT.Invoice then    // Nicht bei Buchung VK-Rechnung/VK-Gutschrift
            EDIExportMgt_LT.CreateEdiExportHandlerEntry(Database::"Sales Shipment Header", 0, SalesShptHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 0);
        // ... BEDAV CZ 20.04.16

        // BEDAV BL 20.05.2016 ...
        if not SalesHeader_PT."BET FN Transfer Customer" then begin
            if SalesHeader_PT.Invoice and (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::Invoice]) then
                EDIExportMgt_LT.CreateEdiExportHandlerEntry(Database::"Sales Invoice Header", 0, SalesInvHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 0);
            if SalesHeader_PT.Invoice and (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::"Return Order", SalesHeader_PT."Document Type"::"Credit Memo"]) then
                EDIExportMgt_LT.CreateEdiExportHandlerEntry(Database::"Sales Cr.Memo Header", 0, SalesCrMemoHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 0);
        end;
        // ...BEDAV BL 20.05.2016
    end;

    [Scope('OnPrem')]
    procedure EDIExportReturnShipment(PurchaseHeader_PT: Record "Purchase Header"; RetShptHdrNo_P: Code[20])
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // EDI Export OUT DESADV
        if (RetShptHdrNo_P <> '') and
           not PurchaseHeader_PT.Invoice
        then
            EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Return Shipment Header", 0, RetShptHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, 0);
    end;

    [Scope('OnPrem')]
    procedure ExportOutDesadv(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTDESADVMgt_LC: Codeunit "BET FN OUT DESADV Mgt";
        ExportOutDesadvLbl: Label 'Export OUT DESADV: ';
    begin
        //Exportiert alle Out DESADV die zum Export Posten gehören...
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT DESADV");
        if EDIExportHandler_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutDesadvLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTDESADVHeader_LT.Reset();
                OUTDESADVHeader_LT.SetCurrentKey("Export Entry No.");
                OUTDESADVHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTDESADVHeader_LT.SetRange("File created", false);
                if OUTDESADVHeader_LT.FindSet() then begin
                    repeat
                        OUTDESADVMgt_LC.AddDESADVToGlobalTempRec(OUTDESADVHeader_LT);
                    until OUTDESADVHeader_LT.Next() = 0;
                end;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTDESADVMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT DESADV Header"));

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ExportOutInvoic(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTINVOICMgt_LC: Codeunit "BET FN OUT INVOIC Mgt";
        ExportOutInvoicLbl: Label 'Export OUT INVOIC: ';
    begin
        //Exportiert alle Out Invoic die zum Export Posten gehören...
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC");
        if EDIExportHandler_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutInvoicLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTINVOICHeader_LT.Reset();
                OUTINVOICHeader_LT.SetCurrentKey("Export Entry No.");
                OUTINVOICHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTINVOICHeader_LT.SetRange("File created", false);
                if OUTINVOICHeader_LT.FindSet() then begin
                    repeat
                        OUTINVOICMgt_LC.AddINVOICToGlobalTempRec(OUTINVOICHeader_LT);
                    until OUTINVOICHeader_LT.Next() = 0;
                end;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTINVOICMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT INVOIC Header"));

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ExportOutInvrpt(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTINVRPTMgt_LC: Codeunit "BET FN OUT INVRPT Mgt";
        ExportOutInvrptLbl: Label 'Export OUT INVRPT: ';
    begin
        // Exportiert alle Out Invrpts, die zum Export Posten gehören...
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT INVRPT");
        if EDIExportHandler_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutInvrptLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTINVRPTHeader_LT.Reset();
                OUTINVRPTHeader_LT.SetCurrentKey("Export Entry No.");
                OUTINVRPTHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTINVRPTHeader_LT.SetRange("File created", false);
                if OUTINVRPTHeader_LT.FindSet() then
                    repeat
                        OUTINVRPTMgt_LC.AddINVRPTToGlobalTempRec(OUTINVRPTHeader_LT);
                    until OUTINVRPTHeader_LT.Next() = 0;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTINVRPTMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT INVRPT Header"));

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ExportOutOrders(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTORDERSMgt_LC: Codeunit "BET FN OUT ORDERS Mgt";
        ExportOutOrdersLbl: Label 'Export OUT ORDERS: ';
    begin
        //Exportiert alle Out Orders die zum Export Posten gehören...
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT ORDERS");
        if EDIExportHandler_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutOrdersLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTORDERSHeader_LT.Reset();
                OUTORDERSHeader_LT.SetCurrentKey("Export Entry No.");
                OUTORDERSHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTORDERSHeader_LT.SetRange("File created", false);
                if OUTORDERSHeader_LT.FindSet() then begin
                    repeat
                        OUTORDERSMgt_LC.AddORDERSToGlobalTempRec(OUTORDERSHeader_LT);
                    until OUTORDERSHeader_LT.Next() = 0;
                end;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTORDERSMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT ORDERS Header"));

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ExportOutOrdrsp(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTORDRSPMgt_LC: Codeunit "BET FN OUT ORDRSP Mgt";
        ExportOutOrdrspLbl: Label 'Export OUT ORDRSP: ';
    begin
        //Exportiert alle Out ORDRSP die zum Export Posten gehören...
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT ORDRSP");
        if EDIExportHandler_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutOrdrspLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTORDRSPHeader_LT.Reset();
                OUTORDRSPHeader_LT.SetCurrentKey("Export Entry No.");
                OUTORDRSPHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTORDRSPHeader_LT.SetRange("File created", false);
                if OUTORDRSPHeader_LT.FindSet() then begin
                    repeat
                        OUTORDRSPMgt_LC.AddORDRSPToGlobalTempRec(OUTORDRSPHeader_LT);
                    until OUTORDRSPHeader_LT.Next() = 0;
                end;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTORDRSPMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT ORDRSP Header"));

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ExportOutPricat(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTPRICATMgt_LC: Codeunit "BET FN OUT PRICAT Mgt";
        ExportOutPricatLbl: Label 'Export OUT PRICAT: ';
    begin
        //Exportiert alle Out Pricat die zum Export Posten gehören...
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT");
        if EDIExportHandler_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutPricatLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTPRICATHeader_LT.Reset();
                OUTPRICATHeader_LT.SetCurrentKey("Export Entry No.");
                OUTPRICATHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTPRICATHeader_LT.SetRange("File created", false);
                if OUTPRICATHeader_LT.FindSet() then begin
                    repeat
                        OUTPRICATMgt_LC.AddPRICATToGlobalTempRec(OUTPRICATHeader_LT);
                    until OUTPRICATHeader_LT.Next() = 0;
                end;

            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTPRICATMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT PRICAT Header"));

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure ExportOutSlsrpt(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
        ExportOutSlsrptLbl: Label 'Export OUT SLSRPT: ';
    begin
        // Exportiert alle Out Slsrpts, die zum Export Posten gehören...
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT SLSRPT");
        if EDIExportHandler_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutSlsrptLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTSLSRPTHeader_LT.Reset();
                OUTSLSRPTHeader_LT.SetCurrentKey("Export Entry No.");
                OUTSLSRPTHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTSLSRPTHeader_LT.SetRange("File created", false);
                if OUTSLSRPTHeader_LT.FindSet() then begin
                    repeat
                        OUTSLSRPTMgt_LC.AddSLSRPTToGlobalTempRec(OUTSLSRPTHeader_LT);
                    until OUTSLSRPTHeader_LT.Next() = 0;
                end;
            until EDIExportHandler_PT.Next() = 0;
        end;

        OUTSLSRPTMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT SLSRPT Header"));

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure OpenDocuments(EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
        OUTPRICATHeader_LT: Record "BET FN OUT PRICAT Header";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        NoDocumentsMsg: Label 'No Documents.';
    begin
        if EDIExportHandler_PT.Status = EDIExportHandler_PT.Status::Create then
            Message(NoDocumentsMsg);

        case EDIExportHandler_PT."EDI Document Type" of
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDERS":
                begin
                    OUTORDERSHeader_LT.Reset();
                    OUTORDERSHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTORDERSHeader_LT.IsEmpty() then
                        Page.Run(0, OUTORDERSHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT SLSRPT":
                begin
                    OUTSLSRPTHeader_LT.Reset();
                    OUTSLSRPTHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTSLSRPTHeader_LT.IsEmpty() then
                        Page.Run(0, OUTSLSRPTHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT INVRPT":
                begin
                    OUTINVRPTHeader_LT.Reset();
                    OUTINVRPTHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTINVRPTHeader_LT.IsEmpty() then
                        Page.Run(0, OUTINVRPTHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT":
                begin
                    OUTPRICATHeader_LT.Reset();
                    OUTPRICATHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTPRICATHeader_LT.IsEmpty() then
                        Page.Run(0, OUTPRICATHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDRSP":
                begin
                    OUTORDRSPHeader_LT.Reset();
                    OUTORDRSPHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTORDRSPHeader_LT.IsEmpty() then
                        Page.Run(0, OUTORDRSPHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT DESADV":
                begin
                    OUTDESADVHeader_LT.Reset();
                    OUTDESADVHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTDESADVHeader_LT.IsEmpty() then
                        Page.Run(0, OUTDESADVHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC":
                begin
                    OUTINVOICHeader_LT.Reset();
                    OUTINVOICHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTINVOICHeader_LT.IsEmpty() then
                        Page.Run(0, OUTINVOICHeader_LT);
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure OpenSourceDocument(EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIExportHeader_LT: Record "BET FN EDI Export Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PurchaseHeader_LT: Record "Purchase Header";
        ReturnShipmentHeader_LT: Record "Return Shipment Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        EDIExport_LP: Page "BET FN EDI Export";
        FashionPurchaseOrder_LP: Page "Purchase Order";
    begin
        case EDIExportHandler_PT."EDI Document Type" of
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDERS":
                begin
                    case EDIExportHandler_PT."Source Type" of
                        Database::"Purchase Header":
                            begin
                                PurchaseHeader_LT.Reset();
                                PurchaseHeader_LT.SetRange("Document Type", EDIExportHandler_PT."Source Subtype");
                                PurchaseHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not PurchaseHeader_LT.IsEmpty() then begin
                                    FashionPurchaseOrder_LP.SetTableView(PurchaseHeader_LT);
                                    FashionPurchaseOrder_LP.Run();
                                end;
                            end;
                    end;
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT SLSRPT", EDIExportHandler_PT."EDI Document Type"::"OUT INVRPT":
                begin
                    case EDIExportHandler_PT."Source Type" of
                        Database::"BET FN EDI Export Header":
                            begin
                                EDIExportHeader_LT.Reset();
                                EDIExportHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not EDIExportHeader_LT.IsEmpty() then begin
                                    EDIExport_LP.SetTableView(EDIExportHeader_LT);
                                    EDIExport_LP.Run();
                                end;
                            end;
                    end;
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT", EDIExportHandler_PT."EDI Document Type"::"OUT ORDRSP":
                begin
                    case EDIExportHandler_PT."Source Type" of
                        Database::"Sales Header":
                            begin
                                SalesHeader_LT.Reset();
                                SalesHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                SalesHeader_LT.SetRange("Document Type", EDIExportHandler_PT."Source Subtype");
                                if not SalesHeader_LT.IsEmpty() then begin
                                    Page.Run(0, SalesHeader_LT);
                                end;
                            end;
                        Database::"Sales Header Archive":
                            begin
                                SalesHeaderArchive_LT.Reset();
                                SalesHeaderArchive_LT.SetCurrentKey("Document Type", "No.", "Version No.");
                                SalesHeaderArchive_LT.SetRange("No.", PostedWhseShipmentHeader_LT."BET FN Source No");
                                SalesHeaderArchive_LT.SetRange("Document Type", PostedWhseShipmentHeader_LT."BET FN Source Subtype");
                                SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true); //BEDAV BL 02.01.2017
                                if SalesHeaderArchive_LT.FindLast() then begin
                                    Page.Run(0, SalesHeaderArchive_LT);
                                end;
                            end;
                        Database::"Posted Whse. Shipment Header":
                            begin
                                PostedWhseShipmentHeader_LT.Reset();
                                PostedWhseShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not PostedWhseShipmentHeader_LT.IsEmpty() then begin
                                    Page.Run(0, PostedWhseShipmentHeader_LT);
                                end;
                            end;
                        Database::"Sales Shipment Header":
                            begin
                                SalesShipmentHeader_LT.Reset();
                                SalesShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not SalesShipmentHeader_LT.IsEmpty() then begin
                                    Page.Run(0, SalesShipmentHeader_LT);
                                end;
                            end;
                    end;
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT DESADV":
                begin
                    case EDIExportHandler_PT."Source Type" of
                        Database::"Posted Whse. Shipment Header":
                            begin
                                PostedWhseShipmentHeader_LT.Reset();
                                PostedWhseShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not PostedWhseShipmentHeader_LT.IsEmpty() then begin
                                    Page.Run(0, PostedWhseShipmentHeader_LT);
                                end;
                            end;
                        Database::"Sales Shipment Header":
                            begin
                                SalesShipmentHeader_LT.Reset();
                                SalesShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not SalesShipmentHeader_LT.IsEmpty() then begin
                                    Page.Run(0, SalesShipmentHeader_LT);
                                end;
                            end;
                        Database::"Return Shipment Header":
                            begin
                                ReturnShipmentHeader_LT.Reset();
                                ReturnShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not ReturnShipmentHeader_LT.IsEmpty() then begin
                                    Page.Run(0, ReturnShipmentHeader_LT);
                                end;
                            end;
                    end;
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC":
                begin
                    case EDIExportHandler_PT."Source Type" of
                        Database::"Sales Invoice Header":
                            begin
                                SalesInvoiceHeader_LT.Reset();
                                SalesInvoiceHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not SalesInvoiceHeader_LT.IsEmpty() then begin
                                    Page.Run(0, SalesInvoiceHeader_LT);
                                end;
                            end;
                        Database::"Sales Cr.Memo Header":
                            begin
                                SalesCrMemoHeader_LT.Reset();
                                SalesCrMemoHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                                if not SalesCrMemoHeader_LT.IsEmpty() then begin
                                    Page.Run(0, SalesCrMemoHeader_LT);
                                end;
                            end;
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure ProcessEntryForCreation(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    begin
        case EDIExportHandler_PT."EDI Document Type" of
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDERS":
                CreateExportDocumentForOutOrders(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT SLSRPT":
                CreateExportDocumentForOutSlsrpt(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT INVRPT":
                CreateExportDocumentForOutInvrpt(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT":
                CreateExportDocumentForOutPricat(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDRSP":
                CreateExportDocumentForOutOrdrsp(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT DESADV":
                CreateExportDocumentForOutDesadv(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC":
                CreateExportDocumentForOutInvoic(EDIExportHandler_PT);
        end;
    end;

    [Scope('OnPrem')]
    procedure ProcessEntryForExport(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    begin
        // Exportiert für alle Datensätze, die Status = Status::Export haben die Export-Container....
        // Manueller Aufruf aus der Liste heraus

        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        // 0. OUT ORDERS
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT ORDERS");
        if not EDIExportHandler_PT.IsEmpty() then
            ExportOutOrders(EDIExportHandler_PT);

        // 1. OUT SLSRPT
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT SLSRPT");
        if not EDIExportHandler_PT.IsEmpty() then
            ExportOutSlsrpt(EDIExportHandler_PT);

        // 2. OUT INVRPT
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT INVRPT");
        if not EDIExportHandler_PT.IsEmpty() then
            ExportOutInvrpt(EDIExportHandler_PT);

        // 3. OUT PRICAT
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT");
        if not EDIExportHandler_PT.IsEmpty() then
            ExportOutPricat(EDIExportHandler_PT);

        // 4. OUT ORDRSP
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT ORDRSP");
        if not EDIExportHandler_PT.IsEmpty() then
            ExportOutOrdrsp(EDIExportHandler_PT);

        // 5. OUT DESADV
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT DESADV");
        if not EDIExportHandler_PT.IsEmpty() then
            ExportOutDesadv(EDIExportHandler_PT);

        // 6. OUT INVOIC
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC");
        if not EDIExportHandler_PT.IsEmpty() then
            ExportOutInvoic(EDIExportHandler_PT);

        EDIExportHandler_PT.Reset();
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type");
    end;

    [Scope('OnPrem')]
    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    [Scope('OnPrem')]
    procedure StartCalcEntries(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Erstellt für alle Datensätze, die Status = Status::Create haben, die Export-Container....

        if EDIExportHandler_PT.FindSet(true, false) then begin
            repeat
                // Verarbeitung enthält ein Commit!
                Clear(EDIMgt_LC);
                if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.", false, true) then begin
                    EDIErrorCodesSetup_LT.Get();


                    EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                    EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                      EDIErrorCodesSetup_LT."Default Error Code", GetLastErrorText(), '');

                    EDIExportHandler_LT.Get(EDIExportHandler_PT."Entry No.");
                    EDIExportHandler_LT."Has Error" := true;
                    EDIExportHandler_LT.Modify();
                end;
            until EDIExportHandler_PT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure StartCalcEntriesForCreate(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
    begin
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_LT.Status::Create);
        StartCalcEntries(EDIExportHandler_PT);
    end;

    [Scope('OnPrem')]
    procedure StartCalcEntriesForExport()
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        // Funktion für NAS-Aufruf CU

        EDISetup_LT.Get();

        // 0. OUT ORDERS
        if EDISetup_LT."OUT ORDERS Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT ORDERS Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), EDIEventJournal_LT."Document Type"::"OUT ORDERS");
            end;
        end;

        // 1. OUT SLSRPT
        if EDISetup_LT."OUT SLSRPT Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT SLSRPT Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), EDIEventJournal_LT."Document Type"::"OUT SLSRPT");
            end;
        end;

        // 2. OUT INVRPT
        if EDISetup_LT."OUT INVRPT Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT INVRPT Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), EDIEventJournal_LT."Document Type"::"OUT INVRPT");
            end;
        end;

        // 3. OUT PRICAT
        if EDISetup_LT."OUT PRICAT Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT PRICAT Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), EDIEventJournal_LT."Document Type"::"OUT PRICAT");
            end;
        end;

        // 4. OUT ORDRSP
        if EDISetup_LT."OUT ORDRSP Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT ORDRSP Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), EDIEventJournal_LT."Document Type"::"OUT ORDRSP");
            end;
        end;

        // 5. OUT DESADV
        if EDISetup_LT."OUT DESADV Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT DESADV Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), EDIEventJournal_LT."Document Type"::"OUT DESADV");
            end;
        end;

        // 6. OUT INVOIC
        if EDISetup_LT."OUT INVOIC Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT INVOIC Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), EDIEventJournal_LT."Document Type"::"OUT INVOIC");
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateEDIExportEntryForCrMemo(var PurchCrMemoLine_PT: Record "Purch. Cr. Memo Line")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
    begin
        // beterna SKe 08.05.2019
        // EDI Exportposten aktualisieren bei Buchung der Einkaufsgutschrift
        if PurchCrMemoLine_PT."BET FN Source Type" = Database::"BET FN EDI Export Entry" then begin
            EDIExportEntry_LT.LockTable();
            if EDIExportEntry_LT.Get(PurchCrMemoLine_PT."BET FN Source Entry No") then begin
                EDIExportEntry_LT.Invoiced := true;
                // beterna CLI 12.05.2020 #1254...
                // statt: EDIExportEntry_LT."Cost Amount (Actual)" := EDIExportEntry_LT.Quantity * PurchCrMemoLine_PT."Line Amount";
                EDIExportEntry_LT."Cost Amount (Actual)" := PurchCrMemoLine_PT."Line Amount";
                // ...beterna CLI 12.05.2020
                ConsignmentMgt_LC.UpdateCostAmountActual(EDIExportEntry_LT);
                EDIExportEntry_LT.Modify();
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateStatusEdiExportHandler(EntryNo_P: Integer; Status_P: Option " ",Create,Export,Processed)
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
    begin
        if EDIExportHandler_LT.Get(EntryNo_P) then begin
            EDIExportHandler_LT.Status := Status_P;
            EDIExportHandler_LT.Modify();
        end;
    end;

    local procedure CreateExportDocumentForOutInvrpt(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIExportHeader_LT: Record "BET FN EDI Export Header";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        OUTINVRPTMgt_LC: Codeunit "BET FN OUT INVRPT Mgt";
        EdiExportDocDoesNotExistErr: Label 'EDI Export-Doc. %1 does not exist.', Comment = '%1';
    begin
        // Erstellt die Export-Container für T 71574

        case EDIExportHandler_PT."Source Type" of
            Database::"BET FN EDI Export Header":
                begin
                    if EDIExportHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                        Clear(OUTINVRPTMgt_LC);
                        if OUTINVRPTMgt_LC.CheckEDIInformation(EDIExportHandler_PT, EDIExportHeader_LT) then begin
                            OUTINVRPTMgt_LC.CreateINVRPTFromEDIExport(EDIExportHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandler(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                        end;
                    end else begin
                        Clear(EDIMgt_LC);
                        EDIMgt_LC.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                        EDIErrorCodesSetup_LT.Get();
                        EDIExportHandler_PT."Has Error" := true;
                        EDIMgt_LC.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                            EDIErrorCodesSetup_LT."Default Error Code", StrSubstNo(EdiExportDocDoesNotExistErr, EDIExportHandler_PT."Source No."), '');
                        EDIExportHandler_PT.Modify();
                    end;
                end;
        end;
    end;

    local procedure CreateLine(var RecRef_PTR: RecordRef; var Line_P: Text; StartFieldNo_P: Integer; EndFieldNo_P: Integer; ConstSeparator_P: Code[10]): Boolean
    var
        FieldRef_LFR: FieldRef;
        ColIndex_L: Integer;
    begin
        Line_P := '';

        if StartFieldNo_P = 0 then
            exit(false);

        for ColIndex_L := StartFieldNo_P to EndFieldNo_P do begin
            if RecRef_PTR.FieldExist(ColIndex_L) then begin
                FieldRef_LFR := RecRef_PTR.Field(ColIndex_L);
                if ColIndex_L < EndFieldNo_P then
                    Line_P := Line_P + Format(FieldRef_LFR.Value()) + ConstSeparator_P
                else
                    Line_P := Line_P + Format(FieldRef_LFR.Value());
            end;
        end;

        exit(true);
    end;
}

