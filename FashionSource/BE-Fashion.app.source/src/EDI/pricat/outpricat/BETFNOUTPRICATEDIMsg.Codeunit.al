codeunit 5232567 "BET FN OUT PRICAT EDI Msg." implements "BET FN OUT EDI Message"
{
    Access = Internal;
    TableNo = "BET FN EDI Export Handler";
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Export Handler" = rm,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Partner Order Type" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT PRICAT Header" = rm,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Header Archive" = r,
                      tabledata "Sales Shipment Header" = r;

    trigger OnRun()
    begin
        ExportOutPricat(Rec);
    end;

    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean
    var
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        BETFNOUTPRICATMgt: Codeunit "BET FN OUT PRICAT Mgt";
        RecRef: RecordRef;
        EDIPartnerCode: Code[20];
        CustomerNo: Code[20];
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 table caption, %2 primary key';
        TableIsEmptyErr: Label 'Table %1, Field ''%2'' is empty. (%3)', Comment = '%1 table caption, %2 field caption, %3 primary key';
        DoesNotExistForErr: Label '%1 does not exist for %2.', Comment = '%1 table caption, %2 primary key';
    begin
        case SourceType of
            Database::"Sales Header":
                begin
                    if not SalesHeader.Get(Enum::"Sales Document Type".FromInteger(SourceSubtype), SourceNo) then
                        exit(false);

                    if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Quote) and (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) then
                        exit(false);

                    if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Quote) and (SalesHeader.Status <> SalesHeader.Status::Released) then
                        exit(false);

                    if SalesHeader."Sell-to Customer No." = '' then
                        exit(false);

                    CustomerNo := SalesHeader."Sell-to Customer No.";
                    RecRef.GetTable(SalesHeader);
                end;

            Database::"Sales Header Archive":
                begin
                    SalesHeaderArchive.Reset();
                    SalesHeaderArchive.SetCurrentKey("Document Type", "No.", "Version No.");
                    SalesHeaderArchive.SetRange("Document Type", Enum::"Sales Document Type".FromInteger(SourceSubtype));
                    SalesHeaderArchive.SetRange("No.", SourceNo);
                    SalesHeaderArchive.SetRange("BET FN Last Archived Version", true);

                    if not SalesHeaderArchive.FindLast() then
                        exit(false);

                    if SalesHeaderArchive."Sell-to Customer No." = '' then
                        exit(false);

                    if not IsManualCall then
                        exit(false);

                    CustomerNo := SalesHeaderArchive."Sell-to Customer No.";
                    RecRef.GetTable(SalesHeaderArchive);

                    exit(true);
                end;

            Database::"Posted Whse. Shipment Header":
                begin
                    if not PostedWhseShipmentHeader.Get(SourceNo) then
                        exit(false);

                    if not (PostedWhseShipmentHeader."BET FN Source Type" = Database::"Sales Line") then
                        exit(false);

                    if PostedWhseShipmentHeader."BET FN Destination No" = '' then
                        exit(false);

                    CustomerNo := PostedWhseShipmentHeader."BET FN Destination No";
                    RecRef.GetTable(PostedWhseShipmentHeader);
                end;

            Database::"Sales Shipment Header":
                begin
                    if not SalesShipmentHeader.Get(SourceNo) then
                        exit(false);

                    if SalesShipmentHeader."Sell-to Customer No." = '' then
                        exit(false);

                    if not IsManualCall then
                        exit(false);

                    CustomerNo := SalesShipmentHeader."Sell-to Customer No.";
                    RecRef.GetTable(SalesShipmentHeader);

                    exit(true);
                end;

            else
                exit(false);
        end;

        EDIPartnerCode := BETFNEDIPartnerMgt.GetEdiPartnerCode(CustomerNo, 0);

#pragma warning disable PC0013
        if not BETFNEDIPartner.Get(EDIPartnerCode) then begin
#pragma warning restore PC0013
            ErrorText := StrSubstNo(DoesNotExistErr, BETFNEDIPartner.TableCaption(), EDIPartnerCode);
            exit(false);
        end;

        if not BETFNEDIPartner."Create OUT PRICAT" then begin
            ErrorText := StrSubstNo(TableIsEmptyErr, BETFNEDIPartner.TableCaption(), BETFNEDIPartner.FieldCaption("Create OUT PRICAT"), EDIPartnerCode);
            exit(false);
        end;

        if not IsManualCall then
            if not BETFNOUTPRICATMgt.CheckCreateOUTPRICATOnOrderType(RecRef) then begin
                ErrorText := StrSubstNo(DoesNotExistForErr, BETFNEDIPartnerOrderType.TableCaption(), EDIPartnerCode);
                exit(false);
            end;

        exit(true);
    end;

    procedure ProcessEntryForCreation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesHeader: Record "Sales Header";
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTPRICATMgt: Codeunit "BET FN OUT PRICAT Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        ArchivedSalesQuoteDoesNotExistErr: Label 'Archived Sales Quote %1 does not exist.', Comment = '%1';
        SalesQuoteDoesNotExistErr: Label 'Sales Quote %1 does not exist.', Comment = '%1';
    begin
        // BL 09.03.16
        case BETFNEDIExportHandler."Source Type" of
            Database::"Sales Header":
                if BETFNEDIExportHandler."Source Subtype" in [SalesHeader."Document Type"::Quote.AsInteger(), SalesHeader."Document Type"::Order.AsInteger()] then
                    //Errichtung Beleg für Verkaufsangebot oder Verkaufsauftrag
#pragma warning disable PC0013
                    if SalesHeader.Get(BETFNEDIExportHandler."Source Subtype", BETFNEDIExportHandler."Source No.") then begin
#pragma warning restore PC0013
                        if BETFNOUTPRICATMgt.CheckEDIInformationOnSalesQuoteOrOrder(BETFNEDIExportHandler, SalesHeader) then begin
                            BETFNOUTPRICATMgt.CreatePRICATFromSalesQuoteOrOrder(SalesHeader, BETFNEDIExportHandler);
                            BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
                        end;
                    end else begin
                        Clear(BETFNEDIMgt);
                        BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
                        BETFNEDIErrorCodesSetup.Get();
                        BETFNEDIExportHandler."Has Error" := true;
                        BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(SalesQuoteDoesNotExistErr, BETFNEDIExportHandler."Source No."), '');
                        BETFNEDIExportHandler.Modify();
                    end;

            Database::"Sales Header Archive":
                begin
                    //Verkaufsarchiv
                    SalesHeaderArchive.Reset();
                    SalesHeaderArchive.SetCurrentKey("Document Type", "No.", "Version No.");
                    SalesHeaderArchive.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    SalesHeaderArchive.SetRange("Document Type", BETFNEDIExportHandler."Source Subtype");
                    SalesHeaderArchive.SetRange("BET FN Last Archived Version", true);

                    if SalesHeaderArchive.FindLast() then begin
                        if BETFNOUTPRICATMgt.CheckEDIInformationOnSalesArchive(BETFNEDIExportHandler, SalesHeaderArchive) then begin
                            BETFNOUTPRICATMgt.CreatePRICATFromArchSalesOrder(SalesHeaderArchive, BETFNEDIExportHandler);
                            BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
                        end;
                    end else begin
                        Clear(BETFNEDIMgt);
                        BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
                        BETFNEDIErrorCodesSetup.Get();
                        BETFNEDIExportHandler."Has Error" := true;
                        BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(ArchivedSalesQuoteDoesNotExistErr, BETFNEDIExportHandler."Source No."), '');
                        BETFNEDIExportHandler.Modify();
                    end;
                end;

            Database::"Posted Whse. Shipment Header":
                //Geb. Warenausgang
                if PostedWhseShipmentHeader.Get(BETFNEDIExportHandler."Source No.") then begin
                    if BETFNOUTPRICATMgt.CheckEDIInformationOnPstdWhseShipment(BETFNEDIExportHandler, PostedWhseShipmentHeader) then begin
                        BETFNOUTPRICATMgt.CreatePRICATFromPostedWhseShip(PostedWhseShipmentHeader, BETFNEDIExportHandler);
                        BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
                    end;
                end else begin
                    Clear(BETFNEDIMgt);
                    BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
                    BETFNEDIErrorCodesSetup.Get();
                    BETFNEDIExportHandler."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(ArchivedSalesQuoteDoesNotExistErr, BETFNEDIExportHandler."Source No."), '');
                    BETFNEDIExportHandler.Modify();
                end;

            Database::"Sales Shipment Header":
                //Verkaufslieferung
                if SalesShipmentHeader.Get(BETFNEDIExportHandler."Source No.") then begin
                    if BETFNOUTPRICATMgt.CheckEDIInformationOnSalesShipment(BETFNEDIExportHandler, SalesShipmentHeader) then begin
                        BETFNOUTPRICATMgt.CreatePRICATFromSalesShipment(SalesShipmentHeader, BETFNEDIExportHandler);
                        BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
                    end;
                end else begin
                    Clear(BETFNEDIMgt);
                    BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
                    BETFNEDIErrorCodesSetup.Get();
                    BETFNEDIExportHandler."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.", BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(ArchivedSalesQuoteDoesNotExistErr, BETFNEDIExportHandler."Source No."), '');
                    BETFNEDIExportHandler.Modify();
                end;
        end;
    end;

    procedure ProcessEntryForExport(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOUTPRICATEDIMsg: Codeunit "BET FN OUT PRICAT EDI Msg.";
        Result: Boolean;
    begin
        Clear(ErrorText);

        if ThrowError then
            ExportOutPricat(BETFNEDIExportHandler)
        else begin
            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

            if BETFNEDISetup."OUT PRICAT Immediately Export" then begin
                Commit(); // persist the EDI entry before starting the immediate export
                ClearLastError();
                Clear(BETFNOUTPRICATEDIMsg);

                Result := BETFNOUTPRICATEDIMsg.Run(BETFNEDIExportHandler);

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
        BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        RecordVariant2OUTPRICATHeader(RecordVariant, BETFNOUTPRICATHeader);

        BETFNOUTPRICATHeader."File created" := false;
        BETFNOUTPRICATHeader."File Creation Date" := 0D;
        BETFNOUTPRICATHeader."File Creation Time" := 0T;
        BETFNOUTPRICATHeader."File Name" := '';
        BETFNOUTPRICATHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTPRICATHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();

        RecordVariant := BETFNOUTPRICATHeader;
    end;

    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header";
        PageManagement: Codeunit "Page Management";
    begin
        BETFNEDIExportHandler.TestField("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT");
        BETFNEDIExportHandler.TestField("Entry No.");

        BETFNOUTPRICATHeader.Reset();
        BETFNOUTPRICATHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        if BETFNOUTPRICATHeader.FindFirst() then
            PageManagement.PageRun(BETFNOUTPRICATHeader);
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
                    SalesHeader.SetRange("Document Type", Enum::"Sales Document Type".FromInteger(BETFNEDIExportHandler."Source Subtype"));
                    SalesHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");

                    if SalesHeader.FindFirst() then
                        PageManagement.PageRun(SalesHeader);
                end;

            Database::"Sales Header Archive":
                begin
                    SalesHeaderArchive.Reset();
                    SalesHeaderArchive.SetCurrentKey("Document Type", "No.", "Version No.");
                    SalesHeaderArchive.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    SalesHeaderArchive.SetRange("Document Type", Enum::"Sales Document Type".FromInteger(BETFNEDIExportHandler."Source Subtype"));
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

    local procedure RecordVariant2OUTPRICATHeader(var RecordVariant: Variant; var BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotOUTPRICATHeaderErr: Label 'The given RecordVariant is not a valid OUT PRICAT Header record.';
    begin
        Clear(BETFNOUTPRICATHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotOUTPRICATHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN OUT PRICAT Header" then
            Error(RecordVariantIsNotOUTPRICATHeaderErr);

        RecordRef.SetTable(BETFNOUTPRICATHeader);
    end;

    local procedure ExportOutPricat(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNOUTPRICATHeader: Record "BET FN OUT PRICAT Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTPRICATMgt: Codeunit "BET FN OUT PRICAT Mgt";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ExportOutPricatLbl: Label 'Export OUT PRICAT: ';
    begin
        //Exportiert alle Out Pricat die zum Export Posten gehören...
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT PRICAT");

        if BETFNEDIExportHandler.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNEDIExportHandler.Count(), ExportOutPricatLbl);

            repeat
                BETFNDialogMgt.UpdateDialog(0);
                BETFNOUTPRICATHeader.Reset();
                BETFNOUTPRICATHeader.SetCurrentKey("Export Entry No.");
                BETFNOUTPRICATHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
                BETFNOUTPRICATHeader.SetRange("File created", false);
                if BETFNOUTPRICATHeader.FindSet() then
                    repeat
                        BETFNOUTPRICATMgt.AddPRICATToGlobalTempRec(BETFNOUTPRICATHeader);
                    until BETFNOUTPRICATHeader.Next() = 0;
            until BETFNEDIExportHandler.Next() = 0;

            BETFNDialogMgt.CloseDialog();

            BETFNOUTPRICATMgt.ExportGlobalTempRecToFile(BETFNEDIMgt.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT PRICAT Header"));
        end;
    end;
}