/// <summary>
/// [edi]
/// Modules: 
/// </summary>
codeunit 5407707 "BET FN EDI Export Mgt"
{
    //                       CreateExportDocumentForOutPricat - Variablenverwendung korrigiert (#761)
    Access = Public;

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
        NoMessageNameForEDIDocumentTypeErr: Label 'There is no message name configured for the EDI document type %1.', Comment = '%1 EDI document type';

    procedure SendPurchHeaderAsEDI(var PurchHeader_PT: Record "Purchase Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIPartnerOrderType_LT: Record "BET FN EDI Partner Order Type";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // Als EDI-Dokument versenden
        if PurchHeader_PT.Status <> PurchHeader_PT.Status::Released then
            // Event wird mehrfach aufgerufen in COD415 Release Purchase Document
            exit;

        if PurchHeader_PT."BET FN Send As EDI" then
            EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Purchase Header",
                                                        PurchHeader_PT."Document Type".AsInteger(),
                                                        PurchHeader_PT."No.",
                                                        EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS",
                                                        EDIExportHandler_LT,
                                                        EDIExportHandler_LT.Status::Create,
                                                        false,
                                                        // autom. Erstellung
                                                        // must be done this way, since the option values do not match the enum values
                                                        Enum::"BET FN EDI OUT Processing Type".FromInteger(EDIPartnerOrderType_LT."Create OUT ORDER"::"Purchase Order Release")); // OUT Order Erstellung bei Release
    end;

    procedure SendSalesHeaderAsEDI(SalesHeader_LT: Record "Sales Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeSendSalesHeaderAsEDI(SalesHeader_LT, IsHandled);
        if IsHandled then
            exit;
        // EDI Exportposten erstellen (OUT PRICAT, OUT ORDRSP)
        // OUT PRICAT
        EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Sales Header",
                                                    SalesHeader_LT."Document Type".AsInteger(),
                                                    SalesHeader_LT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT PRICAT",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    Enum::"BET FN EDI OUT Processing Type"::" ");

        // OUT ORDRSP
        EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Sales Header",
                                                    SalesHeader_LT."Document Type".AsInteger(),
                                                    SalesHeader_LT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    Enum::"BET FN EDI OUT Processing Type"::"Sales Order Release");
    end;

    procedure SendWhseShipHeaderAsEDI(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // OUT ORDRSP Erstellung
        EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Warehouse Shipment Header",
                                                    0,
                                                    WarehouseShipmentHeader_PT."No.",
                                                    EDIExportHandler_LT."EDI Document Type"::"OUT ORDRSP",
                                                    EDIExportHandler_LT,
                                                    EDIExportHandler_LT.Status::Create,
                                                    false,
                                                    Enum::"BET FN EDI OUT Processing Type"::"Whse. Shipment Creation");
    end;

    procedure CancelExportEntry(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CancelExportEntriesQst: Label 'Do you really want to cancel %1 Export Entries?', Comment = '%1';
    begin
        // Fehlerhafte Einträge notfalls löschen...
        // !! EDIExportHandler_PT.SetRange("Has Error",true);
        if not EDIExportHandler_PT.IsEmpty() then begin
            if not ConfirmManagement.GetResponse(StrSubstNo(CancelExportEntriesQst, EDIExportHandler_PT.Count()), false) then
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

    [Obsolete('#36315: Use CheckIfExportEntryExistEx instead', '25.5')]
    procedure CheckIfExportEntryExist(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; EDIDocumentType_P: Integer; var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    begin
        exit(CheckIfExportEntryExistEx(SourceType_P, SourceSubtype_P, SourceNo_P, Enum::"BET FN EDI OUT Document Type".FromInteger(EDIDocumentType_P), EDIExportHandler_PT));
    end;

    procedure CheckIfExportEntryExistEx(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"): Boolean
    begin
        //Prüfen, ob bereits ein Export Entry existiert...
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetCurrentKey("Source No.", "Source Type", "Source Subtype");
        BETFNEDIExportHandler.SetRange("Source Type", SourceType);
        BETFNEDIExportHandler.SetRange("Source Subtype", SourceSubtype);
        BETFNEDIExportHandler.SetRange("Source No.", SourceNo);
        BETFNEDIExportHandler.SetRange("EDI Document Type", EDIDocumentType);
        BETFNEDIExportHandler.SetFilter(Status, '<>%1', BETFNEDIExportHandler.Status::Canceled);

        exit(BETFNEDIExportHandler.IsEmpty());
    end;

    [Obsolete('#36315: Use CreateEdiExportHandlerEntry instead', '25.5')]
    procedure CheckSendEdiDocument(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; EDIDocumentType_P: Integer; IsManualCall_P: Boolean; CalledBy_P: Option " ",Release,"Whse. Shipment Creation","Whse. Shipment Post"; var ErrorText_P: Text): Boolean
    begin
        exit(CheckSendEdiDocumentEx(SourceType_P, SourceSubtype_P, SourceNo_P, Enum::"BET FN EDI OUT Document Type".FromInteger(EDIDocumentType_P), IsManualCall_P, Enum::"BET FN EDI OUT Processing Type".FromInteger(CalledBy_P), ErrorText_P));
    end;

    procedure CheckSendEdiDocumentEx(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDISetup: Record "BET FN EDI Setup";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        PurchaseHeader: Record "Purchase Header";
        ReturnShipmentHeader: Record "Return Shipment Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesHeader: Record "Sales Header";
        TempSalesHeader: Record "Sales Header" temporary;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        IsHandled, Result : Boolean;
        EDIPartnerCode: Code[10];
        MessageName: Text[6];
        DoesNotExist2Err: Label '%1 does not exist.', Comment = '%1';
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 %2';
        //DoesNotExistForErr: Label '%1 does not exist for %2.', Comment = '%1 %2';
        TableIsEmptyErr: Label 'Table %1, Field ''%2'' is empty. (%3)', Comment = '%1 %2 %3';
        ValueMustBeErr: Label 'Value for %1 is %2 (%3 %4). The value must be %5.', Comment = '%1 %2 %3 %4 %5';
        DoesNotExist3Err: Label '%1 does not exist for %2.', Comment = '%1 %2';
    begin
        IsHandled := false;

#pragma warning disable AL0432
        OnBeforeCheckSendEdiDocument(SourceType, SourceSubtype, SourceNo, EDIDocumentType.AsInteger(), IsManualCall, CalledBy.AsInteger(), ErrorText, IsHandled);
#pragma warning restore AL0432

        if IsHandled then
            exit;

#pragma warning disable AL0432
        OnBeforeCheckSendEdiDocument2(SourceType, SourceSubtype, SourceNo, EDIDocumentType.AsInteger(), IsManualCall, CalledBy.AsInteger(), ErrorText, Result, IsHandled);
#pragma warning restore AL0432

        if IsHandled then
            exit(Result);

        OnBeforeCheckSendEdiDocumentEx(SourceType, SourceSubtype, SourceNo, EDIDocumentType, IsManualCall, CalledBy, ErrorText, Result, IsHandled);

        if IsHandled then
            exit(Result);

        if not BETFNEDISetup.Get() then begin
            ErrorText := StrSubstNo(DoesNotExist2Err, BETFNEDISetup.TableCaption());
            exit(false);
        end;

        ErrorText := '';
        MessageName := GetMessageNameFromOUTDocumentType(EDIDocumentType);

        if MessageName = '' then begin
            ErrorText := StrSubstNo(NoMessageNameForEDIDocumentTypeErr, EDIDocumentType);
            exit(false);
        end;

        case EDIDocumentType of
            BETFNEDIExportHandler."EDI Document Type"::"OUT ORDERS":
                begin
                    if not (SourceType = Database::"Purchase Header") and not (SourceSubtype = PurchaseHeader."Document Type"::Order.AsInteger()) then
                        exit(false);

                    if not PurchaseHeader.Get(Enum::"Purchase Document Type".FromInteger(SourceSubtype), SourceNo) then
                        exit(false);

                    if not (PurchaseHeader.Status = PurchaseHeader.Status::Released) then
                        exit(false);

                    if PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Order then
                        exit(false);

                    if PurchaseHeader."Buy-from Vendor No." = '' then
                        exit(false);

                    if PurchaseHeader."BET FN Order Type Variable" = '' then
                        exit(false);

                    EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(PurchaseHeader."Buy-from Vendor No.", 1);

                    if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                        ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                        exit(false);
                    end;

                    if not BETFNEDIPartner."Create OUT ORDER" then begin
                        ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT ORDER"), EDIPartnerCode);
                        exit(false);
                    end;

                    if not BETFNEDIPartnerOrderType.Get(EDIPartnerCode, BETFNEDIPartnerOrderType."Order Type"::Purchase, PurchaseHeader."BET FN Order Type Variable") then
                        exit(false);

                    if not IsManualCall then
                        // must be done this way since the option values do not match the enum values
                        if not (BETFNEDIPartnerOrderType."Create OUT ORDER" = CalledBy.AsInteger()) then
                            exit(false);

                    exit(true);
                end;

            BETFNEDIExportHandler."EDI Document Type"::"OUT SLSRPT":
                begin
                    if not (SourceType = Database::"BET FN EDI Export Header") then
                        exit(false);

                    if not BETFNEDIExportHeader.Get(SourceNo) then
                        exit(false);

                    EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(BETFNEDIExportHeader."Vendor No.", 1);

                    if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                        ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                        exit(false);
                    end;

                    if not BETFNEDIPartner."Create OUT SLSRPT" then begin
                        ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT SLSRPT"), EDIPartnerCode);
                        exit(false);
                    end;

                    exit(true);
                end;

            BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT":
                begin
                    if not (SourceType = Database::"BET FN EDI Export Header") then
                        exit(false);

                    if not BETFNEDIExportHeader.Get(SourceNo) then
                        exit(false);

                    EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(BETFNEDIExportHeader."Vendor No.", 1);

                    if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                        ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                        exit(false);
                    end;

                    case BETFNEDIExportHeader."OUT INVRPT Type" of
                        BETFNEDIExportHeader."OUT INVRPT Type"::Transfer:
                            if not BETFNEDIPartner."Create OUT INVRPT Transfer" then begin
                                ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT INVRPT Transfer"), EDIPartnerCode);
                                exit(false);
                            end;

                        BETFNEDIExportHeader."OUT INVRPT Type"::Inventory:
                            if not BETFNEDIPartner."Create OUT INVRPT Inventory" then begin
                                ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT INVRPT Inventory"), EDIPartnerCode);
                                exit(false);
                            end;

                        BETFNEDIExportHeader."OUT INVRPT Type"::Adjustment:
                            if not BETFNEDIPartner."Create OUT INVRPT Adjustment" then begin
                                ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT INVRPT Adjustment"), EDIPartnerCode);
                                exit(false);
                            end;
                        else
                            exit(false);
                    end;

                    exit(true);
                end;

            BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT":
                exit(BETFNOUTEDIMessageMgt.CheckSendEdiDocument(MessageName, SourceType, SourceSubtype, SourceNo, EDIDocumentType, IsManualCall, CalledBy, ErrorText));

            BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP":
                case SourceType of
                    Database::"Sales Header":
                        begin
                            if not SalesHeader.Get(Enum::"Sales Document Type".FromInteger(SourceSubtype), SourceNo) then
                                exit(false);

                            if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) then
                                exit(false);

                            if (SalesHeader.Status <> SalesHeader.Status::Released) then
                                exit(false);

                            if SalesHeader."Sell-to Customer No." = '' then
                                exit(false);
                            if SalesHeader."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
                                exit(false);

                            EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(SalesHeader."Sell-to Customer No.", 0);

                            if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                                ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                                exit(false);
                            end;

                            if not BETFNEDIPartner."Create OUT ORDRSP" then begin
                                ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT ORDRSP"), EDIPartnerCode);
                                exit(false);
                            end;

                            if not BETFNEDIPartnerOrderType.Get(EDIPartnerCode, BETFNEDIPartnerOrderType."Order Type"::Sale, SalesHeader."BET FN Order Type Variable") then begin
                                ErrorText := StrSubstNo(DoesNotExist3Err, BETFNEDIPartnerOrderType.TableCaption(), EDIPartnerCode);
                                exit(false);
                            end;

                            if not (BETFNEDIPartnerOrderType."Create OUT ORDRSP" = CalledBy) and not IsManualCall then
                                exit(false);

                            exit(true);
                        end;

                    Database::"Warehouse Shipment Header":
                        begin
                            TempSalesHeader.Reset();
                            TempSalesHeader.DeleteAll();

                            WarehouseShipmentLine.Reset();
                            WarehouseShipmentLine.SetRange("No.", SourceNo);
                            WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
                            WarehouseShipmentLine.SetRange("Source Subtype", TempSalesHeader."Document Type"::Order);
                            WarehouseShipmentLine.SetFilter("Source No.", '<>%1', '');

                            if WarehouseShipmentLine.FindSet() then
                                repeat
                                    // Achtung: Rekursiver Aufruf, jedoch mit verschiedenen Ausgangsparametern !!
                                    if not TempSalesHeader.Get(WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No.") then begin
                                        if SalesHeader.Get(WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No.") then
                                            BETFNEDIExportMgt.CreateEdiExportHandlerEntryEx(Database::"Sales Header", SalesHeader."Document Type".AsInteger(), SalesHeader."No.", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP", BETFNEDIExportHandler, BETFNEDIExportHandler.Status::Create, IsManualCall, CalledBy);

                                        TempSalesHeader.Init();
                                        TempSalesHeader := SalesHeader;
                                        TempSalesHeader.Insert();
                                    end;
                                until WarehouseShipmentLine.Next() = 0;

                            exit(false);
                        end;
                    else
                        exit(false);
                end;

            BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV":
                case SourceType of
                    Database::"Posted Whse. Shipment Header":
                        begin
                            if BETFNEDISetup."OUT DESADV Source Type" <> BETFNEDISetup."OUT DESADV Source Type"::"Posted Warehouse Shipment" then begin
                                ErrorText := StrSubstNo(ValueMustBeErr, BETFNEDISetup.FieldCaption("OUT DESADV Source Type"), BETFNEDISetup."OUT DESADV Source Type", BETFNEDISetup.TableCaption(), '', BETFNEDISetup."OUT DESADV Source Type"::"Posted Warehouse Shipment");
                                exit(false);
                            end;

                            if not PostedWhseShipmentHeader.Get(SourceNo) then
                                exit(false);

                            if PostedWhseShipmentHeader."BET FN Destination No" = '' then
                                exit(false);

                            EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(PostedWhseShipmentHeader."BET FN Destination No", 0);

                            if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                                ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                                exit(false);
                            end;

                            if not BETFNEDIPartner."Create OUT DESADV" then begin
                                ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT DESADV"), EDIPartnerCode);
                                exit(false);
                            end;

                            exit(true);
                        end;

                    Database::"Sales Shipment Header":
                        begin
                            if BETFNEDISetup."OUT DESADV Source Type" <> BETFNEDISetup."OUT DESADV Source Type"::"Sales Shipment" then begin
                                ErrorText := StrSubstNo(ValueMustBeErr, BETFNEDISetup.FieldCaption("OUT DESADV Source Type"), BETFNEDISetup."OUT DESADV Source Type", BETFNEDISetup.TableCaption(), '', BETFNEDISetup."OUT DESADV Source Type"::"Sales Shipment");
                                exit(false);
                            end;

                            if not SalesShipmentHeader.Get(SourceNo) then
                                exit(false);

                            if SalesShipmentHeader."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
                                exit(false);

                            EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(SalesShipmentHeader."Sell-to Customer No.", 0);

                            if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                                ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                                exit(false);
                            end;

                            if not BETFNEDIPartner."Create OUT DESADV" then begin
                                ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT DESADV"), EDIPartnerCode);
                                exit(false);
                            end;

                            exit(true);
                        end;

                    Database::"Return Shipment Header":
                        begin
                            if not (BETFNEDISetup."OUT DESADV Source Type" = BETFNEDISetup."OUT DESADV Source Type"::"Purchase Return Shipment") then begin
                                ErrorText := StrSubstNo(ValueMustBeErr, BETFNEDISetup.FieldCaption("OUT DESADV Source Type"), BETFNEDISetup."OUT DESADV Source Type", BETFNEDISetup.TableCaption(), '', BETFNEDISetup."OUT DESADV Source Type"::"Purchase Return Shipment");
                                exit(false);
                            end;

                            if not ReturnShipmentHeader.Get(SourceNo) then
                                exit(false);

                            EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(ReturnShipmentHeader."Buy-from Vendor No.", 1);

                            if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                                ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                                exit(false);
                            end;

                            if not BETFNEDIPartner."Create OUT DESADV" then begin
                                ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT DESADV"), EDIPartnerCode);
                                exit(false);
                            end;

                            IsHandled := false;
                            OnAfterCheckCreateOUTDESADVForReturnShipment(BETFNEDIPartner, ReturnShipmentHeader, Result, IsHandled);

                            if IsHandled then
                                exit(Result);

                            exit(true);
                        end;
                end;

            BETFNEDIExportHandler."EDI Document Type"::"OUT INVOIC":
                begin
                    case SourceType of
                        Database::"Sales Cr.Memo Header":
                            begin
                                if not SalesCrMemoHeader.Get(SourceNo) then begin
                                    ErrorText := StrSubstNo(DoesNotExistErr, SalesCrMemoHeader.TableCaption(), SourceNo);
                                    exit(false);
                                end;

                                EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(SalesCrMemoHeader."Sell-to Customer No.", 0);

                                if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                                    ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                                    exit(false);
                                end;

                                if not BETFNEDIPartner."Create OUT INVOIC for Cr. Memo" then begin
                                    ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT INVOIC for Cr. Memo"), EDIPartnerCode);
                                    exit(false);
                                end;
                                if SalesCrMemoHeader."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
                                    exit(false);
                            end;

                        Database::"Sales Invoice Header":
                            begin
                                if not SalesInvoiceHeader.Get(SourceNo) then
                                    ErrorText := StrSubstNo(DoesNotExistErr, SalesInvoiceHeader.TableCaption(), SourceNo);

                                EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(SalesInvoiceHeader."Sell-to Customer No.", 0);

                                if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
                                    ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
                                    exit(false);
                                end;

                                if not BETFNEDIPartner."Create OUT INVOIC for Sls Inv" then begin
                                    ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT INVOIC for Sls Inv"), EDIPartnerCode);
                                    exit(false);
                                end;

                                if SalesInvoiceHeader."BET FN Source Type" in [Database::"BET FN IN SLSRPT Header", Database::"BET FN IN INVRPT Header"] then
                                    exit(false);
                            end;

                        else
                            exit(false);
                    end;

                    exit(true);
                end;
        end;

        exit(false);
    end;


    [Obsolete('#36315: Use CreateEdiExportHandlerEntryEx instead', '25.5')]
    procedure CreateEdiExportHandlerEntry(SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; EDIDocumentType_P: Integer; var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; Status_P: Integer; IsManualCall_P: Boolean; CalledBy_P: Option " ","Sales Release","Whse. Shipment Creation","Whse. Shipment Post"): Boolean
    begin
        exit(CreateEdiExportHandlerEntryEx(SourceType_P, SourceSubtype_P, SourceNo_P, Enum::"BET FN EDI OUT Document Type".FromInteger(EDIDocumentType_P), EDIExportHandler_PT, Enum::"BET FN EDI Ex. Handler Status".FromInteger(Status_P), IsManualCall_P, Enum::"BET FN EDI OUT Processing Type".FromInteger(CalledBy_P)));
    end;

    procedure CreateEdiExportHandlerEntryEx(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; Status: Enum "BET FN EDI Ex. Handler Status"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"): Boolean
    var
        BETFNEDIExportHandler2: Record "BET FN EDI Export Handler";
        NoExportEntryCreatedErr: Label 'No Export Entry created. \%1', Comment = '%1';
        ErrorText: Text;
    begin
        //Erstellt Entry für Export Handler ...
        if not CheckSendEdiDocumentEx(SourceType, SourceSubtype, SourceNo, EDIDocumentType, IsManualCall, CalledBy, ErrorText) then begin
            if IsManualCall then
                Error(NoExportEntryCreatedErr, ErrorText);

            exit(false);
        end;

        if not CheckIfExportEntryExistEx(SourceType, SourceSubtype, SourceNo, EDIDocumentType, BETFNEDIExportHandler2) then begin
            if not IsManualCall then
                exit(false);

            if not CancelExportEntry(BETFNEDIExportHandler2) then
                Error('');
        end;

        BETFNEDIExportHandler.Init();
        BETFNEDIExportHandler.Status := Status;
        BETFNEDIExportHandler."EDI Document Type" := EDIDocumentType;
        BETFNEDIExportHandler."Source Type" := SourceType;
        BETFNEDIExportHandler."Source Subtype" := SourceSubtype;
        BETFNEDIExportHandler."Source No." := SourceNo;
        BETFNEDIExportHandler.Insert(true);

        exit(true);
    end;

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
                if PostedWhseShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    if OUTDESADVMgt_LC.CheckEdiInformationForPostWhseShip(EDIExportHandler_PT, PostedWhseShipmentHeader_LT) then begin
                        OUTDESADVMgt_LC.CreateDESADVFromPstdWhseShpmt(PostedWhseShipmentHeader_LT, EDIExportHandler_PT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
            Database::"Sales Shipment Header":
                if SalesShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    if OUTDESADVMgt_LC.CheckEdiInformationForSalesShipment(EDIExportHandler_PT, SalesShipmentHeader_LT) then begin
                        OUTDESADVMgt_LC.CreateDESADVFromSalesShipment(SalesShipmentHeader_LT, EDIExportHandler_PT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
            Database::"Return Shipment Header":
                if ReturnShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    if OUTDESADVMgt_LC.CheckEdiInformationForReturnShipment(EDIExportHandler_PT, ReturnShipmentHeader_LT) then begin
                        OUTDESADVMgt_LC.CreateDESADVFromReturnShipment(ReturnShipmentHeader_LT, EDIExportHandler_PT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
                if SalesInvoiceHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    if OUTINVOICMgt_LC.CheckEDIInfoOnSlsInvoice(EDIExportHandler_PT, SalesInvoiceHeader_LT) then begin
                        OUTINVOICMgt_LC.CreateOUTINVOICFromSlsInvoice(EDIExportHandler_PT, SalesInvoiceHeader_LT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
            Database::"Sales Cr.Memo Header":
                if SalesCrMemoHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    if OUTINVOICMgt_LC.CheckEDIInfoOnSlsCrMemo(EDIExportHandler_PT, SalesCrMemoHeader_LT) then begin
                        OUTINVOICMgt_LC.CreateOUTINVOICFromSlsCrMemo(EDIExportHandler_PT, SalesCrMemoHeader_LT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
                if EDIExportHandler_PT."Source Subtype" = PurchaseHeader_LT."Document Type"::Order.AsInteger() then
                    //Errichtung Beleg für EK-Bestellung....
                    //nur wenn dieser in Status "Freigegeben" ist, wird auch OUT ORDERS Beleg erstellt....
                    if PurchaseHeader_LT.Get(EDIExportHandler_PT."Source Subtype", EDIExportHandler_PT."Source No.") then begin
                        if OUTORDERSMgt_LC.CheckEDIInformation(EDIExportHandler_PT, PurchaseHeader_LT) then begin
                            OUTORDERSMgt_LC.CreateORDERSFromPurchaseOrder(PurchaseHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
                if EDIExportHandler_PT."Source Subtype" = SalesHeader_LT."Document Type"::Order.AsInteger() then
                    // Errichtung Beleg für VK-Auftrag....
                    // nur wenn dieser in Status "Freigegeben" ist, wird auch OUT ORDRSP Beleg erstellt....
                    if SalesHeader_LT.Get(EDIExportHandler_PT."Source Subtype", EDIExportHandler_PT."Source No.") then begin
                        if OUTORDRSPMgt_LC.CheckEDIInfoInSalesOrder(EDIExportHandler_PT, SalesHeader_LT) then begin
                            OUTORDRSPMgt_LC.CreateORDRSPFromSalesOrder(SalesHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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

    [Obsolete('#36315: Use ProcessEntryForCreation in BET FN EDI OUT EDI Message Mgt. instead.', '25.5')]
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
                if EDIExportHandler_PT."Source Subtype" in [SalesHeader_LT."Document Type"::Quote.AsInteger(), SalesHeader_LT."Document Type"::Order.AsInteger()] then
                    //Errichtung Beleg für Verkaufsangebot oder Verkaufsauftrag
                    if SalesHeader_LT.Get(EDIExportHandler_PT."Source Subtype", EDIExportHandler_PT."Source No.") then begin
                        if OUTPRICATMgt_LC.CheckEDIInformationOnSalesQuoteOrOrder(EDIExportHandler_PT, SalesHeader_LT) then begin
                            OUTPRICATMgt_LC.CreatePRICATFromSalesQuoteOrOrder(SalesHeader_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
            Database::"Sales Header Archive":
                begin
                    //Verkaufsarchiv
                    SalesHeaderArchive_LT.Reset();
                    SalesHeaderArchive_LT.SetCurrentKey("Document Type", "No.", "Version No.");
                    SalesHeaderArchive_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                    SalesHeaderArchive_LT.SetRange("Document Type", EDIExportHandler_PT."Source Subtype");
                    SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                    if SalesHeaderArchive_LT.FindLast() then begin
                        if OUTPRICATMgt_LC.CheckEDIInformationOnSalesArchive(EDIExportHandler_PT, SalesHeaderArchive_LT) then begin
                            OUTPRICATMgt_LC.CreatePRICATFromArchSalesOrder(SalesHeaderArchive_LT, EDIExportHandler_PT);
                            UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
                //Geb. Warenausgang
                if PostedWhseShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    if OUTPRICATMgt_LC.CheckEDIInformationOnPstdWhseShipment(EDIExportHandler_PT, PostedWhseShipmentHeader_LT) then begin
                        OUTPRICATMgt_LC.CreatePRICATFromPostedWhseShip(PostedWhseShipmentHeader_LT, EDIExportHandler_PT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
            Database::"Sales Shipment Header":
                //Verkaufslieferung
                if SalesShipmentHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    if OUTPRICATMgt_LC.CheckEDIInformationOnSalesShipment(EDIExportHandler_PT, SalesShipmentHeader_LT) then begin
                        OUTPRICATMgt_LC.CreatePRICATFromSalesShipment(SalesShipmentHeader_LT, EDIExportHandler_PT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
                if EDIExportHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    Clear(OUTSLSRPTMgt_LC);
                    if OUTSLSRPTMgt_LC.CheckEDIInformation(EDIExportHandler_PT, EDIExportHeader_LT) then begin
                        OUTSLSRPTMgt_LC.CreateSLSRPTFromEDISlsrptExport(EDIExportHeader_LT, EDIExportHandler_PT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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
        // EDI-Belege (OUT INVOIC) nach Sales Post exportieren.
        if (SalesShptHdrNo_P <> '') and not SalesHeader_PT.Invoice then    // Nicht bei Buchung VK-Rechnung/VK-Gutschrift
            EDIExportMgt_LT.CreateEdiExportHandlerEntryEx(Database::"Sales Shipment Header", 0, SalesShptHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, Enum::"BET FN EDI OUT Processing Type"::" ");
        if not SalesHeader_PT."BET FN Transfer Customer" then begin
            if SalesHeader_PT.Invoice and (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Order, SalesHeader_PT."Document Type"::Invoice]) then
                EDIExportMgt_LT.CreateEdiExportHandlerEntryEx(Database::"Sales Invoice Header", 0, SalesInvHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, Enum::"BET FN EDI OUT Processing Type"::" ");
            if SalesHeader_PT.Invoice and (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::"Return Order", SalesHeader_PT."Document Type"::"Credit Memo"]) then
                EDIExportMgt_LT.CreateEdiExportHandlerEntryEx(Database::"Sales Cr.Memo Header", 0, SalesCrMemoHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, Enum::"BET FN EDI OUT Processing Type"::" ");
        end;
    end;

    procedure EDIExportReturnShipment(PurchaseHeader_PT: Record "Purchase Header"; RetShptHdrNo_P: Code[20])
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeEDIExportReturnShipment(PurchaseHeader_PT, RetShptHdrNo_P, EDIExportHandler_LT, IsHandled);
        if IsHandled then
            exit;

        // EDI Export OUT DESADV
        if (RetShptHdrNo_P <> '') and
           not PurchaseHeader_PT.Invoice
        then
            EDIExportMgt_LC.CreateEdiExportHandlerEntryEx(Database::"Return Shipment Header", 0, RetShptHdrNo_P, EDIExportHandler_LT."EDI Document Type"::"OUT DESADV", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, false, Enum::"BET FN EDI OUT Processing Type"::" ");
    end;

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
        if EDIExportHandler_PT.FindSet(true) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutDesadvLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTDESADVHeader_LT.Reset();
                OUTDESADVHeader_LT.SetCurrentKey("Export Entry No.");
                OUTDESADVHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTDESADVHeader_LT.SetRange("File created", false);
                if OUTDESADVHeader_LT.FindSet() then
                    repeat
                        OUTDESADVMgt_LC.AddDESADVToGlobalTempRec(OUTDESADVHeader_LT);
                    until OUTDESADVHeader_LT.Next() = 0;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTDESADVMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT DESADV Header"));

        exit(true);
    end;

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
        if EDIExportHandler_PT.FindSet(true) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutInvoicLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTINVOICHeader_LT.Reset();
                OUTINVOICHeader_LT.SetCurrentKey("Export Entry No.");
                OUTINVOICHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTINVOICHeader_LT.SetRange("File created", false);
                if OUTINVOICHeader_LT.FindSet() then
                    repeat
                        OUTINVOICMgt_LC.AddINVOICToGlobalTempRec(OUTINVOICHeader_LT);
                    until OUTINVOICHeader_LT.Next() = 0;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTINVOICMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT INVOIC Header"));

        exit(true);
    end;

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
        if EDIExportHandler_PT.FindSet(true) then begin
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
        if EDIExportHandler_PT.FindSet(true) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutOrdersLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTORDERSHeader_LT.Reset();
                OUTORDERSHeader_LT.SetCurrentKey("Export Entry No.");
                OUTORDERSHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTORDERSHeader_LT.SetRange("File created", false);
                if OUTORDERSHeader_LT.FindSet() then
                    repeat
                        OUTORDERSMgt_LC.AddORDERSToGlobalTempRec(OUTORDERSHeader_LT);
                    until OUTORDERSHeader_LT.Next() = 0;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTORDERSMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT ORDERS Header"));

        exit(true);
    end;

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
        if EDIExportHandler_PT.FindSet(true) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutOrdrspLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTORDRSPHeader_LT.Reset();
                OUTORDRSPHeader_LT.SetCurrentKey("Export Entry No.");
                OUTORDRSPHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTORDRSPHeader_LT.SetRange("File created", false);
                if OUTORDRSPHeader_LT.FindSet() then
                    repeat
                        OUTORDRSPMgt_LC.AddORDRSPToGlobalTempRec(OUTORDRSPHeader_LT);
                    until OUTORDRSPHeader_LT.Next() = 0;
            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTORDRSPMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT ORDRSP Header"));

        exit(true);
    end;

    [Obsolete('#36315: Use ProcessEntryForExport in BET FN EDI OUT EDI Message Mgt. instead.', '25.5')]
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
        if EDIExportHandler_PT.FindSet(true) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutPricatLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTPRICATHeader_LT.Reset();
                OUTPRICATHeader_LT.SetCurrentKey("Export Entry No.");
                OUTPRICATHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTPRICATHeader_LT.SetRange("File created", false);
                if OUTPRICATHeader_LT.FindSet() then
                    repeat
                        OUTPRICATMgt_LC.AddPRICATToGlobalTempRec(OUTPRICATHeader_LT);
                    until OUTPRICATHeader_LT.Next() = 0;

            until EDIExportHandler_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        OUTPRICATMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT PRICAT Header"));

        exit(true);
    end;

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
        if EDIExportHandler_PT.FindSet(true) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(EDIExportHandler_PT.Count(), ExportOutSlsrptLbl);
            repeat
                DialogMgt_GC.UpdateDialog(0);
                OUTSLSRPTHeader_LT.Reset();
                OUTSLSRPTHeader_LT.SetCurrentKey("Export Entry No.");
                OUTSLSRPTHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                OUTSLSRPTHeader_LT.SetRange("File created", false);
                if OUTSLSRPTHeader_LT.FindSet() then
                    repeat
                        OUTSLSRPTMgt_LC.AddSLSRPTToGlobalTempRec(OUTSLSRPTHeader_LT);
                    until OUTSLSRPTHeader_LT.Next() = 0;
            until EDIExportHandler_PT.Next() = 0;
        end;

        OUTSLSRPTMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT SLSRPT Header"));

        exit(true);
    end;

    procedure OpenDocuments(EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        OUTDESADVHeader_LT: Record "BET FN OUT DESADV Header";
        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
        OUTINVRPTHeader_LT: Record "BET FN OUT INVRPT Header";
        OUTORDERSHeader_LT: Record "BET FN OUT ORDERS Header";
        OUTORDRSPHeader_LT: Record "BET FN OUT ORDRSP Header";
        OUTSLSRPTHeader_LT: Record "BET FN OUT SLSRPT Header";
        PageManagement: Codeunit "Page Management";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        NoDocumentsMsg: Label 'No Documents.';
    begin
        if EDIExportHandler_PT.Status = EDIExportHandler_PT.Status::Create then
            Message(NoDocumentsMsg);

        MessageName := GetMessageNameFromOUTDocumentType(EDIExportHandler_PT."EDI Document Type");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, EDIExportHandler_PT."EDI Document Type");

        case EDIExportHandler_PT."EDI Document Type" of
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDERS":
                begin
                    OUTORDERSHeader_LT.Reset();
                    OUTORDERSHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTORDERSHeader_LT.IsEmpty() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(OUTORDERSHeader_LT), OUTORDERSHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT SLSRPT":
                begin
                    OUTSLSRPTHeader_LT.Reset();
                    OUTSLSRPTHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTSLSRPTHeader_LT.IsEmpty() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(OUTSLSRPTHeader_LT), OUTSLSRPTHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT INVRPT":
                begin
                    OUTINVRPTHeader_LT.Reset();
                    OUTINVRPTHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTINVRPTHeader_LT.IsEmpty() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(OUTINVRPTHeader_LT), OUTINVRPTHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT":
                BETFNOUTEDIMessageMgt.OpenDocuments(MessageName, EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDRSP":
                begin
                    OUTORDRSPHeader_LT.Reset();
                    OUTORDRSPHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTORDRSPHeader_LT.IsEmpty() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(OUTORDRSPHeader_LT), OUTORDRSPHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT DESADV":
                begin
                    OUTDESADVHeader_LT.Reset();
                    OUTDESADVHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTDESADVHeader_LT.IsEmpty() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(OUTDESADVHeader_LT), OUTDESADVHeader_LT);
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC":
                begin
                    OUTINVOICHeader_LT.Reset();
                    OUTINVOICHeader_LT.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                    if not OUTINVOICHeader_LT.IsEmpty() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(OUTINVOICHeader_LT), OUTINVOICHeader_LT);
                end;
        end;
    end;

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
        PageManagement: Codeunit "Page Management";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        EDIExport_LP: Page "BET FN EDI Export";
        FashionPurchaseOrder_LP: Page "Purchase Order";
        MessageName: Text[6];
    begin
        MessageName := GetMessageNameFromOUTDocumentType(EDIExportHandler_PT."EDI Document Type");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, EDIExportHandler_PT."EDI Document Type");

        case EDIExportHandler_PT."EDI Document Type" of
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDERS":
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
            EDIExportHandler_PT."EDI Document Type"::"OUT SLSRPT", EDIExportHandler_PT."EDI Document Type"::"OUT INVRPT":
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
            EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT":
                BETFNOUTEDIMessageMgt.OpenSourceDocument(MessageName, EDIExportHandler_PT);

            EDIExportHandler_PT."EDI Document Type"::"OUT ORDRSP":
                case EDIExportHandler_PT."Source Type" of
                    Database::"Sales Header":
                        begin
                            SalesHeader_LT.Reset();
                            SalesHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                            SalesHeader_LT.SetRange("Document Type", EDIExportHandler_PT."Source Subtype");
                            if not SalesHeader_LT.IsEmpty() then
                                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesHeader_LT), SalesHeader_LT);
                        end;
                    Database::"Sales Header Archive":
                        begin
                            SalesHeaderArchive_LT.Reset();
                            SalesHeaderArchive_LT.SetCurrentKey("Document Type", "No.", "Version No.");
                            SalesHeaderArchive_LT.SetRange("No.", PostedWhseShipmentHeader_LT."BET FN Source No");
                            SalesHeaderArchive_LT.SetRange("Document Type", PostedWhseShipmentHeader_LT."BET FN Source Subtype");
                            SalesHeaderArchive_LT.SetRange("BET FN Last Archived Version", true);
                            if SalesHeaderArchive_LT.FindLast() then
                                PageManagement.PageRun(SalesHeaderArchive_LT);
                        end;
                    Database::"Posted Whse. Shipment Header":
                        begin
                            PostedWhseShipmentHeader_LT.Reset();
                            PostedWhseShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                            if not PostedWhseShipmentHeader_LT.IsEmpty() then
                                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(PostedWhseShipmentHeader_LT), PostedWhseShipmentHeader_LT);
                        end;
                    Database::"Sales Shipment Header":
                        begin
                            SalesShipmentHeader_LT.Reset();
                            SalesShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                            if not SalesShipmentHeader_LT.IsEmpty() then
                                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesShipmentHeader_LT), SalesShipmentHeader_LT);
                        end;
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT DESADV":
                case EDIExportHandler_PT."Source Type" of
                    Database::"Posted Whse. Shipment Header":
                        begin
                            PostedWhseShipmentHeader_LT.Reset();
                            PostedWhseShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                            if not PostedWhseShipmentHeader_LT.IsEmpty() then
                                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(PostedWhseShipmentHeader_LT), PostedWhseShipmentHeader_LT);
                        end;
                    Database::"Sales Shipment Header":
                        begin
                            SalesShipmentHeader_LT.Reset();
                            SalesShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                            if not SalesShipmentHeader_LT.IsEmpty() then
                                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesShipmentHeader_LT), SalesShipmentHeader_LT);
                        end;
                    Database::"Return Shipment Header":
                        begin
                            ReturnShipmentHeader_LT.Reset();
                            ReturnShipmentHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                            if not ReturnShipmentHeader_LT.IsEmpty() then
                                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(ReturnShipmentHeader_LT), ReturnShipmentHeader_LT);
                        end;
                end;
            EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC":
                case EDIExportHandler_PT."Source Type" of
                    Database::"Sales Invoice Header":
                        begin
                            SalesInvoiceHeader_LT.Reset();
                            SalesInvoiceHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                            if not SalesInvoiceHeader_LT.IsEmpty() then
                                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesInvoiceHeader_LT), SalesInvoiceHeader_LT);
                        end;
                    Database::"Sales Cr.Memo Header":
                        begin
                            SalesCrMemoHeader_LT.Reset();
                            SalesCrMemoHeader_LT.SetRange("No.", EDIExportHandler_PT."Source No.");
                            if not SalesCrMemoHeader_LT.IsEmpty() then
                                Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesCrMemoHeader_LT), SalesCrMemoHeader_LT);
                        end;
                end;
        end;
    end;

    procedure ProcessEntryForCreation(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
    begin
        MessageName := GetMessageNameFromOUTDocumentType(EDIExportHandler_PT."EDI Document Type");

        if MessageName = '' then
            Error(NoMessageNameForEDIDocumentTypeErr, EDIExportHandler_PT."EDI Document Type");

        case EDIExportHandler_PT."EDI Document Type" of
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDERS":
                CreateExportDocumentForOutOrders(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT SLSRPT":
                CreateExportDocumentForOutSlsrpt(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT INVRPT":
                CreateExportDocumentForOutInvrpt(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT":
                BETFNOUTEDIMessageMgt.ProcessEntryForCreation(MessageName, EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT ORDRSP":
                CreateExportDocumentForOutOrdrsp(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT DESADV":
                CreateExportDocumentForOutDesadv(EDIExportHandler_PT);
            EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC":
                CreateExportDocumentForOutInvoic(EDIExportHandler_PT);
        end;
    end;

    procedure ProcessEntryForExport(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        MessageName: Text[6];
        ErrorText: Text;
        IsHandled: Boolean;
    begin
        // Exportiert für alle Datensätze, die Status = Status::Export haben die Export-Container....
        // Manueller Aufruf aus der Liste heraus
        IsHandled := false;
        OnBeforeProcessEntryForExport(EDIExportHandler_PT, IsHandled);

        if IsHandled then
            exit;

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
        MessageName := GetMessageNameFromOUTDocumentType(EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT");

        // if there is no PRICAT Message name configured, there can be no OUT PRICAT export handlers
        if MessageName <> '' then begin
            EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT PRICAT");
            BETFNOUTEDIMessageMgt.ProcessEntryForExport(MessageName, EDIExportHandler_PT, true, ErrorText);
        end;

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

    procedure SetHideDialog(HideDialog_P: Boolean)
    begin
        HideDialog_G := HideDialog_P;
    end;

    procedure StartCalcEntries(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIErrorCodesSetup_LT: Record "BET FN EDI Error Codes Setup";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
    begin
        //Erstellt für alle Datensätze, die Status = Status::Create haben, die Export-Container....

        if EDIExportHandler_PT.FindSet(true) then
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

    procedure StartCalcEntriesForCreate(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
    begin
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_LT.Status::Create);
        StartCalcEntries(EDIExportHandler_PT);
    end;

    procedure StartCalcEntriesForExport()
    var
        EDIEventJournal_LT: Record "BET FN EDI Event Journal";
        EDISetup_LT: Record "BET FN EDI Setup";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
        ErrorText: Text;
    begin
        // Funktion für NAS-Aufruf CU

        EDISetup_LT.Get();

        // 0. OUT ORDERS
        if EDISetup_LT."OUT ORDERS Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT ORDERS Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), "BET FN EDI Ev. Jnl. Doc. Type"::"OUT ORDERS");
            end;
        end;

        // 1. OUT SLSRPT
        if EDISetup_LT."OUT SLSRPT Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT SLSRPT Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), "BET FN EDI Ev. Jnl. Doc. Type"::"OUT SLSRPT");
            end;
        end;

        // 2. OUT INVRPT
        if EDISetup_LT."OUT INVRPT Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT INVRPT Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), "BET FN EDI Ev. Jnl. Doc. Type"::"OUT INVRPT");
            end;
        end;

        // 3. OUT PRICAT
        if EDISetup_LT."PRICAT Message Name" <> '' then begin
            BETFNEDIExportHandler.Reset();
            if not BETFNOUTEDIMessageMgt.ProcessEntryForExport(EDISetup_LT."PRICAT Message Name", BETFNEDIExportHandler, false, ErrorText) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, ErrorText, "BET FN EDI Ev. Jnl. Doc. Type"::"OUT PRICAT");
            end;
        end;

        // 4. OUT ORDRSP
        if EDISetup_LT."OUT ORDRSP Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT ORDRSP Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), "BET FN EDI Ev. Jnl. Doc. Type"::"OUT ORDRSP");
            end;
        end;

        // 5. OUT DESADV
        if EDISetup_LT."OUT DESADV Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT DESADV Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), "BET FN EDI Ev. Jnl. Doc. Type"::"OUT DESADV");
            end;
        end;

        // 6. OUT INVOIC
        if EDISetup_LT."OUT INVOIC Immediately Export" then begin
            Clear(EDIMgt_LC);
            if not EDIMgt_LC.StartEdiProcessMgt(Database::"BET FN OUT INVOIC Header", '', 0, false, HideDialog_G) then begin
                EDIMgt_LC.CreateEventJournalEntry(EDIEventJournal_LT, false);
                EDIMgt_LC.FinishEventJournalEntry(EDIEventJournal_LT, '', true, GetLastErrorText(), "BET FN EDI Ev. Jnl. Doc. Type"::"OUT INVOIC");
            end;
        end;
    end;

    procedure UpdateEDIExportEntryForCrMemo(var PurchCrMemoLine_PT: Record "Purch. Cr. Memo Line")
    var
        EDIExportEntry_LT: Record "BET FN EDI Export Entry";
        ConsignmentMgt_LC: Codeunit "BET FN Consignment Mgt";
    begin
        // EDI Exportposten aktualisieren bei Buchung der Einkaufsgutschrift
        if PurchCrMemoLine_PT."BET FN Source Type" = Database::"BET FN EDI Export Entry" then begin
            EDIExportEntry_LT.ReadIsolation := EDIExportEntry_LT.ReadIsolation::UpdLock;

            if EDIExportEntry_LT.Get(PurchCrMemoLine_PT."BET FN Source Entry No") then begin
                EDIExportEntry_LT.Invoiced := true;
                EDIExportEntry_LT."Cost Amount (Actual)" := PurchCrMemoLine_PT."Line Amount";
                ConsignmentMgt_LC.UpdateCostAmountActual(EDIExportEntry_LT);
                EDIExportEntry_LT.Modify();
            end;
        end;
    end;

    [Obsolete('Use UpdateStatusEdiExportHandlerEx instead', '25.5')]
    procedure UpdateStatusEdiExportHandler(EntryNo_P: Integer; Status_P: Option " ",Create,Export,Processed)
    begin
        UpdateStatusEdiExportHandlerEx(EntryNo_P, Enum::"BET FN EDI Ex. Handler Status".FromInteger(Status_P));
    end;

    procedure UpdateStatusEdiExportHandlerEx(EntryNo: Integer; Status: Enum "BET FN EDI Ex. Handler Status")
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        if BETFNEDIExportHandler.Get(EntryNo) then begin
            BETFNEDIExportHandler.Status := Status;
            BETFNEDIExportHandler.Modify();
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
                if EDIExportHeader_LT.Get(EDIExportHandler_PT."Source No.") then begin
                    Clear(OUTINVRPTMgt_LC);
                    if OUTINVRPTMgt_LC.CheckEDIInformation(EDIExportHandler_PT, EDIExportHeader_LT) then begin
                        OUTINVRPTMgt_LC.CreateINVRPTFromEDIExport(EDIExportHeader_LT, EDIExportHandler_PT);
                        UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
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

    procedure GetMessageNameFromOUTDocumentType(BETFNEDIOUTDocumentType: Enum "BET FN EDI OUT Document Type"): Text[6]
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
        Result: Text[6];
        InvalidEDIOUTDocumentTypeErr: Label 'The EDI OUT Document Type %1 is invalid.', Comment = '%1 EDI OUT Document Type';
    begin
        BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

        case BETFNEDIOUTDocumentType of
            BETFNEDIOUTDocumentType::"OUT ORDERS":
                exit(BETFNEDISetup."ORDERS Message name");

            BETFNEDIOUTDocumentType::"OUT SLSRPT":
                exit(BETFNEDISetup."SLSRPT Message name");

            BETFNEDIOUTDocumentType::"OUT INVRPT":
                exit(BETFNEDISetup."INVRPT Message name");

            BETFNEDIOUTDocumentType::"OUT PRICAT":
                exit(BETFNEDISetup."PRICAT Message Name");

            BETFNEDIOUTDocumentType::"OUT ORDRSP":
                exit(BETFNEDISetup."ORDRSP Message name");

            BETFNEDIOUTDocumentType::"OUT DESADV":
                exit(BETFNEDISetup."DESADV Message name");

            BETFNEDIOUTDocumentType::"OUT INVOIC":
                exit(BETFNEDISetup."INVOIC Message name");

            else begin
                IsHandled := false;
                Result := '';

                OnGetMessageNameFromOUTDocumentTypeElseCase(BETFNEDIOUTDocumentType, BETFNEDISetup, Result, IsHandled);

                if not IsHandled then
                    Error(InvalidEDIOUTDocumentTypeErr, BETFNEDIOUTDocumentType);

                exit(Result);
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetMessageNameFromOUTDocumentTypeElseCase(BETFNEDIOUTDocumentType: Enum "BET FN EDI OUT Document Type"; BETFNEDISetup: Record "BET FN EDI Setup"; var Result: Text[6]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSendSalesHeaderAsEDI(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckCreateOUTDESADVForReturnShipment(var BETFNEDIPartner: Record "BET FN EDI Partner"; var ReturnShipmentHeader: Record "Return Shipment Header"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeEDIExportReturnShipment(PurchaseHeader: Record "Purchase Header"; var RetShptHdrNo: Code[20]; var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; var IsHandled: Boolean);
    begin
    end;

    [Obsolete('Missing return paramater "Result". Use OnBeforeCheckSendEdiDocument2 instead', '24.1')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Integer; IsManualCall: Boolean; CalledBy: Option; var ErrorText: Text; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#36315: use OnBeforeCheckSendEdiDocumentEx instead', '25.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSendEdiDocument2(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Integer; IsManualCall: Boolean; CalledBy: Option; var ErrorText: Text; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSendEdiDocumentEx(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessEntryForExport(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"; var IsHandled: Boolean)
    begin
    end;
}