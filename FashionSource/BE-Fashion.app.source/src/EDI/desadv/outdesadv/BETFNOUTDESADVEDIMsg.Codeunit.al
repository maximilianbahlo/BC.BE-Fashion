codeunit 5232630 "BET FN OUT DESADV EDI Msg." implements "BET FN OUT EDI Message"
{
    Access = Internal;
    TableNo = "BET FN EDI Export Handler";
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Export Handler" = rm,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT DESADV Header" = rm,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Return Shipment Header" = r,
                      tabledata "Sales Shipment Header" = r;

    trigger OnRun()
    begin
        ExportOutDesadv(Rec);
    end;

    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean
    var
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDISetup: Record "BET FN EDI Setup";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        ReturnShipmentHeader: Record "Return Shipment Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        EDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        IsHandled, Result : Boolean;
        EDIPartnerCode: Code[10];
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 table caption, %2 primary key';
        DoesNotExist2Err: Label '%1 does not exist.', Comment = '%1 table caption';
        TableIsEmptyErr: Label 'Table %1, Field ''%2'' is empty. (%3)', Comment = '%1 table caption, %2 field caption, %3 primary key';
        ValueMustBeErr: Label 'Value for %1 is %2 (%3 %4). The value must be %5.', Comment = '%1 field caption, %2 source type, %3 table caption, %4, %5 enum value';
    begin

        if not BETFNEDISetup.Get() then begin
            ErrorText := StrSubstNo(DoesNotExist2Err, BETFNEDISetup.TableCaption());
            exit(false);
        end;

        case SourceType of
            Database::"Posted Whse. Shipment Header":
                begin
                    if BETFNEDISetup."OUT DESADV SourceType" <> BETFNEDISetup."OUT DESADV SourceType"::"Posted Warehouse Shipment" then begin
                        ErrorText := StrSubstNo(ValueMustBeErr, BETFNEDISetup.FieldCaption("OUT DESADV SourceType"), BETFNEDISetup."OUT DESADV SourceType", BETFNEDISetup.TableCaption(), '', BETFNEDISetup."OUT DESADV SourceType"::"Posted Warehouse Shipment");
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

                    IsHandled := false;
                    EDIExportMgt.CheckCreateOUTDESADVForPstdWhseShipHdr(BETFNEDIPartner, PostedWhseShipmentHeader, ErrorText, Result, IsHandled);
                    if IsHandled then
                        exit(Result);

                    exit(true);
                end;

            Database::"Sales Shipment Header":
                begin
                    if BETFNEDISetup."OUT DESADV SourceType" <> BETFNEDISetup."OUT DESADV SourceType"::"Sales Shipment" then begin
                        ErrorText := StrSubstNo(ValueMustBeErr, BETFNEDISetup.FieldCaption("OUT DESADV SourceType"), BETFNEDISetup."OUT DESADV SourceType", BETFNEDISetup.TableCaption(), '', BETFNEDISetup."OUT DESADV SourceType"::"Sales Shipment");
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

                    IsHandled := false;
                    EDIExportMgt.CheckCreateOUTDESADVForSalesShipHdr(BETFNEDIPartner, SalesShipmentHeader, ErrorText, Result, IsHandled);
                    if IsHandled then
                        exit(Result);

                    exit(true);
                end;

            Database::"Return Shipment Header":
                begin
                    if not (BETFNEDISetup."OUT DESADV SourceType" = BETFNEDISetup."OUT DESADV SourceType"::"Purchase Return Shipment") then begin
                        ErrorText := StrSubstNo(ValueMustBeErr, BETFNEDISetup.FieldCaption("OUT DESADV SourceType"), BETFNEDISetup."OUT DESADV SourceType", BETFNEDISetup.TableCaption(), '', BETFNEDISetup."OUT DESADV SourceType"::"Purchase Return Shipment");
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
                    EDIExportMgt.CheckCreateOUTDESADVForReturnShipment(BETFNEDIPartner, ReturnShipmentHeader, Result, IsHandled);

                    if IsHandled then
                        exit(Result);

                    exit(true);
                end;
        end;
    end;

    procedure ProcessEntryForCreation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        ReturnShipmentHeader: Record "Return Shipment Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTDESADVMgt: Codeunit "BET FN OUT DESADV Mgt";
        EDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        PurchaseOrderDoesNotExistErr: Label 'Purchase Order %1 does not exist.', Comment = '%1 primary key';
    begin
        case BETFNEDIExportHandler."Source Type" of
            Database::"Posted Whse. Shipment Header":
                if PostedWhseShipmentHeader.Get(BETFNEDIExportHandler."Source No.") then begin
                    if BETFNOUTDESADVMgt.CheckEdiInformationForPostWhseShip(BETFNEDIExportHandler, PostedWhseShipmentHeader) then begin
                        BETFNOUTDESADVMgt.CreateDESADVFromPstdWhseShpmt(PostedWhseShipmentHeader, BETFNEDIExportHandler);
                        EDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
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
            Database::"Sales Shipment Header":
                if SalesShipmentHeader.Get(BETFNEDIExportHandler."Source No.") then begin
                    if BETFNOUTDESADVMgt.CheckEdiInformationForSalesShipment(BETFNEDIExportHandler, SalesShipmentHeader) then begin
                        BETFNOUTDESADVMgt.CreateDESADVFromSalesShipment(SalesShipmentHeader, BETFNEDIExportHandler);
                        EDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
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
            Database::"Return Shipment Header":
                if ReturnShipmentHeader.Get(BETFNEDIExportHandler."Source No.") then begin
                    if BETFNOUTDESADVMgt.CheckEdiInformationForReturnShipment(BETFNEDIExportHandler, ReturnShipmentHeader) then begin
                        BETFNOUTDESADVMgt.CreateDESADVFromReturnShipment(ReturnShipmentHeader, BETFNEDIExportHandler);
                        EDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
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
        BETFNOUTDESADVEDIMsg: Codeunit "BET FN OUT DESADV EDI Msg.";
        Result: Boolean;
    begin
        Clear(ErrorText);

        if ThrowError then
            ExportOutDesadv(BETFNEDIExportHandler)
        else begin
            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

            if BETFNEDISetup."OUT DESADV Immediately Export" then begin
                Commit(); // persist the EDI entry before starting the immediate export
                ClearLastError();
                Clear(BETFNOUTDESADVEDIMsg);

                Result := BETFNOUTDESADVEDIMsg.Run(BETFNEDIExportHandler);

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
        BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        RecordVariant2OUTDESADVHeader(RecordVariant, BETFNOUTDESADVHeader);

        BETFNOUTDESADVHeader."File created" := false;
        BETFNOUTDESADVHeader."File Creation Date" := 0D;
        BETFNOUTDESADVHeader."File Creation Time" := 0T;
        BETFNOUTDESADVHeader."File Name" := '';
        BETFNOUTDESADVHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTDESADVHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();

        RecordVariant := BETFNOUTDESADVHeader;
    end;

    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header";
        PageManagement: Codeunit "Page Management";
    begin
        BETFNOUTDESADVHeader.Reset();
        BETFNOUTDESADVHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        if BETFNOUTDESADVHeader.FindFirst() then
            PageManagement.PageRun(BETFNOUTDESADVHeader);
    end;

    procedure OpenSourceDocument(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        ReturnShipmentHeader: Record "Return Shipment Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        PageManagement: Codeunit "Page Management";
    begin
        case BETFNEDIExportHandler."Source Type" of
            Database::"Posted Whse. Shipment Header":
                begin
                    PostedWhseShipmentHeader.Reset();
                    PostedWhseShipmentHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    if not PostedWhseShipmentHeader.IsEmpty() then
                        PageManagement.PageRun(PostedWhseShipmentHeader);
                end;
            Database::"Sales Shipment Header":
                begin
                    SalesShipmentHeader.Reset();
                    SalesShipmentHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    if not SalesShipmentHeader.IsEmpty() then
                        PageManagement.PageRun(SalesShipmentHeader);
                end;
            Database::"Return Shipment Header":
                begin
                    ReturnShipmentHeader.Reset();
                    ReturnShipmentHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    if not ReturnShipmentHeader.IsEmpty() then
                        PageManagement.PageRun(ReturnShipmentHeader);
                end;
        end;
    end;


    local procedure ExportOutDesadv(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"): Boolean
    var
        BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTDESADVMgt: Codeunit "BET FN OUT DESADV Mgt";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ExportOutDesadvLbl: Label 'Export OUT DESADV: ';
    begin
        //Exportiert alle Out DESADV die zum Export Posten gehören...
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT DESADV");
        if BETFNEDIExportHandler.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNEDIExportHandler.Count(), ExportOutDesadvLbl);
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                BETFNOUTDESADVHeader.Reset();
                BETFNOUTDESADVHeader.SetCurrentKey("Export Entry No.");
                BETFNOUTDESADVHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
                BETFNOUTDESADVHeader.SetRange("File created", false);
                if BETFNOUTDESADVHeader.FindSet() then
                    repeat
                        BETFNOUTDESADVMgt.AddDESADVToGlobalTempRec(BETFNOUTDESADVHeader);
                    until BETFNOUTDESADVHeader.Next() = 0;
            until BETFNEDIExportHandler.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;

        BETFNOUTDESADVMgt.ExportGlobalTempRecToFile(BETFNEDIMgt.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT DESADV Header"));

        exit(true);
    end;

    local procedure RecordVariant2OUTDESADVHeader(var RecordVariant: Variant; var BETFNOUTDESADVHeader: Record "BET FN OUT DESADV Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotOUTDESADVHeaderErr: Label 'The given RecordVariant is not a valid OUT DESADV Header record.';
    begin
        Clear(BETFNOUTDESADVHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotOUTDESADVHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN OUT DESADV Header" then
            Error(RecordVariantIsNotOUTDESADVHeaderErr);

        RecordRef.SetTable(BETFNOUTDESADVHeader);
    end;
}
