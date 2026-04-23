codeunit 5232595 "BET FN OUT ORDRSP EDI Msg." implements "BET FN OUT EDI Message"
{
    Access = Internal;
    TableNo = "BET FN EDI Export Handler";
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Export Handler" = rm,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Partner Order Type" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT ORDRSP Header" = rm,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Sales Header" = rid,
                      tabledata "Sales Header Archive" = r,
                      tabledata "Sales Shipment Header" = r,
                      tabledata "Warehouse Shipment Line" = r;

    trigger OnRun()
    begin
        ExportOutOrdrsp(Rec);
    end;

    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean

    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        SalesHeader: Record "Sales Header";
        TempSalesHeader: Record "Sales Header" temporary;
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        EDIPartnerCode: Code[10];
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 table caption %2 primary key';
        TableIsEmptyErr: Label 'Table %1, Field ''%2'' is empty. (%3)', Comment = '%1 table caption, %2 field caption, %3 primary key';
        DoesNotExist3Err: Label '%1 does not exist for %2.', Comment = '%1 table caption, %2 primary key';

    begin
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
    end;

    procedure ProcessEntryForCreation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        SalesHeader: Record "Sales Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTORDRSPMgt: Codeunit "BET FN OUT ORDRSP Mgt";
        EDIExportMgt: Codeunit "BET FN EDI Export Mgt"; // Import Codeunit um UpdateStatusEdiExportHandlerEx zu nutzen
        SalesOrderDoesNotExistErr: Label 'Sales Order %1 does not exist.', Comment = '%1 source number';
    begin
        BETFNEDIExportHandler.TestField("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.TestField("Source Subtype", SalesHeader."Document Type"::Order.AsInteger());
        BETFNEDIExportHandler.TestField("Source No.");

        // Errichtung Beleg für VK-Auftrag....
        // nur wenn dieser in Status "Freigegeben" ist, wird auch OUT ORDRSP Beleg erstellt....
#pragma warning disable PC0013
        if SalesHeader.Get(BETFNEDIExportHandler."Source Subtype", BETFNEDIExportHandler."Source No.") then begin
#pragma warning restore PC0013
            if BETFNOUTORDRSPMgt.CheckEDIInfoInSalesOrder(BETFNEDIExportHandler, SalesHeader) then begin
                BETFNOUTORDRSPMgt.CreateORDRSPFromSalesOrder(SalesHeader, BETFNEDIExportHandler);
                EDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
            end;
        end else begin
            Clear(BETFNEDIMgt);
            BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
            BETFNEDIErrorCodesSetup.Get();
            BETFNEDIExportHandler."Has Error" := true;
            BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(SalesOrderDoesNotExistErr, BETFNEDIExportHandler."Source No."), '');
            BETFNEDIExportHandler.Modify();
        end;
    end;

    procedure ProcessEntryForExport(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOUTORDRSPEDIMsg: Codeunit "BET FN OUT ORDRSP EDI Msg.";
        Result: Boolean;
    begin
        Clear(ErrorText);

        if ThrowError then
            ExportOutOrdrsp(BETFNEDIExportHandler)
        else begin
            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

            if BETFNEDISetup."OUT ORDRSP Immediately Export" then begin
                Commit(); // persist the EDI entry before starting the immediate export
                ClearLastError();
                Clear(BETFNOUTORDRSPEDIMsg);

                Result := BETFNOUTORDRSPEDIMsg.Run(BETFNEDIExportHandler);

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
        BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        RecordVariant2OUTORDRSPHeader(RecordVariant, BETFNOUTORDRSPHeader);

        BETFNOUTORDRSPHeader."File created" := false;
        BETFNOUTORDRSPHeader."File Creation Date" := 0D;
        BETFNOUTORDRSPHeader."File Creation Time" := 0T;
        BETFNOUTORDRSPHeader."File Name" := '';
        BETFNOUTORDRSPHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTORDRSPHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();

        RecordVariant := BETFNOUTORDRSPHeader;
    end;

    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header";
        PageManagement: Codeunit "Page Management";
    begin
        BETFNOUTORDRSPHeader.Reset();
        BETFNOUTORDRSPHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        if BETFNOUTORDRSPHeader.FindFirst() then
            PageManagement.PageRun(BETFNOUTORDRSPHeader);
    end;

    procedure OpenSourceDocument(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        PageManagement: Codeunit "Page Management";
    begin
        case BETFNEDIExportHandler."Source Type" of
            Database::"Sales Header":
                begin
                    SalesHeader.Reset();
                    SalesHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    SalesHeader.SetRange("Document Type", BETFNEDIExportHandler."Source Subtype");

                    if SalesHeader.FindFirst() then
                        PageManagement.PageRun(SalesHeader);
                end;
            Database::"Sales Header Archive":
                begin
                    SalesHeaderArchive.Reset();
                    SalesHeaderArchive.SetCurrentKey("Document Type", "No.", "Version No.");
                    SalesHeaderArchive.SetRange("No.", PostedWhseShipmentHeader."BET FN Source No");
                    SalesHeaderArchive.SetRange("Document Type", PostedWhseShipmentHeader."BET FN Source Subtype");
                    SalesHeaderArchive.SetRange("BET FN Last Archived Version", true);

                    if SalesHeaderArchive.FindLast() then
                        PageManagement.PageRun(SalesHeaderArchive);
                end;
            Database::"Posted Whse. Shipment Header":
                begin
                    PostedWhseShipmentHeader.Reset();
                    PostedWhseShipmentHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");

                    if PostedWhseShipmentHeader.FindFirst() then
                        PageManagement.PageRun(PostedWhseShipmentHeader);
                end;
            Database::"Sales Shipment Header":
                begin
                    SalesShipmentHeader.Reset();
                    SalesShipmentHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");

                    if SalesShipmentHeader.FindFirst() then
                        PageManagement.PageRun(SalesShipmentHeader);
                end;
        end;
    end;

    local procedure ExportOutOrdrsp(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"): Boolean
    var
        BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTORDRSPMgt: Codeunit "BET FN OUT ORDRSP Mgt";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ExportOutOrdrspLbl: Label 'Export OUT ORDRSP: ';
    begin
        //Exportiert alle OUT ORDRSP die zum Export Posten gehören...
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT ORDRSP");

        if BETFNEDIExportHandler.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNEDIExportHandler.Count(), ExportOutOrdrspLbl);

            repeat
                BETFNDialogMgt.UpdateDialog(0);
                BETFNOUTORDRSPHeader.Reset();
                BETFNOUTORDRSPHeader.SetCurrentKey("Export Entry No.");
                BETFNOUTORDRSPHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
                BETFNOUTORDRSPHeader.SetRange("File created", false);

                if BETFNOUTORDRSPHeader.FindSet() then
                    repeat
                        BETFNOUTORDRSPMgt.AddORDRSPToGlobalTempRec(BETFNOUTORDRSPHeader);
                    until BETFNOUTORDRSPHeader.Next() = 0;
            until BETFNEDIExportHandler.Next() = 0;

            BETFNDialogMgt.CloseDialog();

            BETFNOUTORDRSPMgt.ExportGlobalTempRecToFile(BETFNEDIMgt.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT ORDRSP Header"));
        end;
    end;

    local procedure RecordVariant2OUTORDRSPHeader(var RecordVariant: Variant; var BETFNOUTORDRSPHeader: Record "BET FN OUT ORDRSP Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotOUTORDRSPHeaderErr: Label 'The given RecordVariant is not a valid OUT ORDRSP Header record.';
    begin
        Clear(BETFNOUTORDRSPHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotOUTORDRSPHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN OUT ORDRSP Header" then
            Error(RecordVariantIsNotOUTORDRSPHeaderErr);

        RecordRef.SetTable(BETFNOUTORDRSPHeader);
    end;
}