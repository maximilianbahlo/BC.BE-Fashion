codeunit 5232619 "BET FN OUT ORDERS EDI Msg." implements "BET FN OUT EDI Message"
{
    Access = Internal;
    TableNo = "BET FN EDI Export Handler";
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Export Handler" = rm,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Partner Order Type" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT ORDERS Header" = rm,
                      tabledata "Purchase Header" = r;

    trigger OnRun()
    begin
        ExportOutOrders(Rec);
    end;

    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        EDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        EDIPartnerCode: Code[10];
        IsHandled, Result : Boolean;
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 table caption, %2 primary key';
        TableIsEmptyErr: Label 'Table %1, Field ''%2'' is empty. (%3)', Comment = '%1 table caption, %2 field caption, %3 primary key';

    begin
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
                        if not (BETFNEDIPartnerOrderType."CreateOUTORDERS" = CalledBy) then
                            exit(false);

                    IsHandled := false;
                    EDIExportMgt.CheckCreateOUTORDERSForPurchHdr(BETFNEDIPartner, PurchaseHeader, ErrorText, Result, IsHandled);
                    if IsHandled then
                        exit(Result);

                    exit(true);
                end;
        end;
    end;

    procedure ProcessEntryForCreation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        PurchaseHeader: Record "Purchase Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTORDERSMgt: Codeunit "BET FN OUT ORDERS Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt"; // Import Codeunit um UpdateStatusEdiExportHandlerEx zu nutzen
        PurchaseOrderDoesNotExistErr: Label 'Purchase Order %1 does not exist.', Comment = '%1 primary key';
    begin
        //Erstellt die Export-Container für T 38 (OUT ORDERS)

        case BETFNEDIExportHandler."Source Type" of
            Database::"Purchase Header":
                if BETFNEDIExportHandler."Source Subtype" = PurchaseHeader."Document Type"::Order.AsInteger() then
                    //Errichtung Beleg für EK-Bestellung....
                    //nur wenn dieser in Status "Freigegeben" ist, wird auch OUT ORDERS Beleg erstellt....
#pragma warning disable PC0013
                    if PurchaseHeader.Get(BETFNEDIExportHandler."Source Subtype", BETFNEDIExportHandler."Source No.") then begin
#pragma warning restore PC0013
                        if BETFNOUTORDERSMgt.CheckEDIInformation(BETFNEDIExportHandler, PurchaseHeader) then begin
                            BETFNOUTORDERSMgt.CreateORDERSFromPurchaseOrder(PurchaseHeader, BETFNEDIExportHandler);
                            BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
                        end;
                    end else begin
                        Clear(BETFNEDIMgt);
                        BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
                        BETFNEDIErrorCodesSetup.Get();
                        BETFNEDIExportHandler."Has Error" := true;
                        BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.",
                                                            BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(PurchaseOrderDoesNotExistErr, BETFNEDIExportHandler."Source No."), '');
                        BETFNEDIExportHandler.Modify();
                    end;
        end;
    end;

    procedure ProcessEntryForExport(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOUTORDERSEDIMsg: Codeunit "BET FN OUT ORDERS EDI Msg.";
        Result: Boolean;
    begin
        Clear(ErrorText);

        if ThrowError then
            ExportOutOrders(BETFNEDIExportHandler)
        else begin
            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

            if BETFNEDISetup."OUT ORDERS Immediately Export" then begin
                Commit(); // persist the EDI entry before starting the immediate export
                ClearLastError();
                Clear(BETFNOUTORDERSEDIMsg);

                Result := BETFNOUTORDERSEDIMsg.Run(BETFNEDIExportHandler);

                Commit(); // finish the immediate export transaction before evaluating the result
                if not Result then begin
                    ErrorText := GetLastErrorText();
                    exit(false);
                end;
            end;
        end;

        exit(true);
    end;

    procedure ResetForNewExport(var RecordVariant: Variant)
    var
        BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        RecordVariant2OUTORDERSHeader(RecordVariant, BETFNOUTORDERSHeader);

        BETFNOUTORDERSHeader."File created" := false;
        BETFNOUTORDERSHeader."File Creation Date" := 0D;
        BETFNOUTORDERSHeader."File Creation Time" := 0T;
        BETFNOUTORDERSHeader."File Name" := '';
        BETFNOUTORDERSHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTORDERSHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();

        RecordVariant := BETFNOUTORDERSHeader;
    end;

    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header";
        PageManagement: Codeunit "Page Management";
    begin
        BETFNEDIExportHandler.TestField("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDERS");
        BETFNEDIExportHandler.TestField("Entry No.");

        BETFNOUTORDERSHeader.Reset();
        BETFNOUTORDERSHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        if BETFNOUTORDERSHeader.FindFirst() then
            PageManagement.PageRun(BETFNOUTORDERSHeader);
    end;

    procedure OpenSourceDocument(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        PurchaseHeader: Record "Purchase Header";
        PageManagement: Codeunit "Page Management";
        PurchaseOrder: Page "Purchase Order";

    begin
        case BETFNEDIExportHandler."Source Type" of
            Database::"Purchase Header":
                begin
                    PurchaseHeader.Reset();
                    PurchaseHeader.SetRange("Document Type", Enum::"Purchase Document Type".FromInteger(BETFNEDIExportHandler."Source Subtype"));
                    PurchaseHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");

                    if not PurchaseHeader.IsEmpty() then begin
                        PurchaseOrder.SetTableView(PurchaseHeader);
                        PageManagement.PageRun(PurchaseOrder);
                    end;
                end;
        end;
    end;

    local procedure ExportOutOrders(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"): Boolean
    var
        BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTORDERSMgt: Codeunit "BET FN OUT ORDERS Mgt";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ExportOutOrdersLbl: Label 'Export OUT ORDERS: ';
    begin
        //Exportiert alle OUT ORDERS die zum Export Posten gehören...
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDERS");

        if BETFNEDIExportHandler.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNEDIExportHandler.Count(), ExportOutOrdersLbl);

            repeat
                BETFNDialogMgt.UpdateDialog(0);
                BETFNOUTORDERSHeader.Reset();
                BETFNOUTORDERSHeader.SetCurrentKey("Export Entry No.");
                BETFNOUTORDERSHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
                BETFNOUTORDERSHeader.SetRange("File created", false);

                if BETFNOUTORDERSHeader.FindSet() then
                    repeat
                        BETFNOUTORDERSMgt.AddORDERSToGlobalTempRec(BETFNOUTORDERSHeader);
                    until BETFNOUTORDERSHeader.Next() = 0;
            until BETFNEDIExportHandler.Next() = 0;

            BETFNDialogMgt.CloseDialog();
        end;

        BETFNOUTORDERSMgt.ExportGlobalTempRecToFile(BETFNEDIMgt.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT ORDERS Header"));

        exit(true);
    end;

    local procedure RecordVariant2OUTORDERSHeader(var RecordVariant: Variant; var BETFNOUTORDERSHeader: Record "BET FN OUT ORDERS Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotOUTORDERSHeaderErr: Label 'The given RecordVariant is not a valid OUT ORDERS Header record.';
    begin
        Clear(BETFNOUTORDERSHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotOUTORDERSHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN OUT ORDERS Header" then
            Error(RecordVariantIsNotOUTORDERSHeaderErr);

        RecordRef.SetTable(BETFNOUTORDERSHeader);
    end;
}