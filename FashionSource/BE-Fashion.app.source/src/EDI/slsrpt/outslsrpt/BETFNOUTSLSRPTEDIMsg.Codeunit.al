codeunit 5232631 "BET FN OUT SLSRPT EDI Msg." implements "BET FN OUT EDI Message"
{
    Access = Internal;
    TableNo = "BET FN EDI Export Handler";
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Export Handler" = rm,
                      tabledata "BET FN EDI Export Header" = r,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT SLSRPT Header" = rm;

    trigger OnRun()
    begin
        ExportOutSlsrpt(Rec);
    end;

    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean

    var
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        EDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        EDIPartnerCode: Code[10];
        IsHandled, Result : Boolean;
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 table caption %2 primary key';
        TableIsEmptyErr: Label 'Table %1, Field ''%2'' is empty. (%3)', Comment = '%1 table caption, %2 field caption, %3 primary key';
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

        IsHandled := false;
        EDIExportMgt.CheckCreateOUTSLSRPTForExportHdr(BETFNEDIPartner, BETFNEDIExportHeader, ErrorText, Result, IsHandled);
        if IsHandled then
            exit(Result);

        exit(true);
    end;


    procedure ProcessEntryForCreation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTSLSRPTMgt: Codeunit "BET FN OUT SLSRPT Mgt";
        EDIExportDocDoesNotExistErr: Label 'EDI Export-Doc. %1 does not exist.', Comment = '%1 primary key';
    begin
        // Erstellt die Export-Container für T EDI Export Entry (OUT SLSRPT)
        case BETFNEDIExportHandler."Source Type" of
            Database::"BET FN EDI Export Header":
                if BETFNEDIExportHeader.Get(BETFNEDIExportHandler."Source No.") then begin
                    Clear(BETFNOUTSLSRPTMgt);
                    if BETFNOUTSLSRPTMgt.CheckEDIInformation(BETFNEDIExportHandler, BETFNEDIExportHeader) then begin
                        BETFNOUTSLSRPTMgt.CreateSLSRPTFromEDISlsrptExport(BETFNEDIExportHeader, BETFNEDIExportHandler);
                        BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
                    end;
                end else begin
                    Clear(BETFNEDIMgt);
                    BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
                    BETFNEDIErrorCodesSetup.Get();
                    BETFNEDIExportHandler."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.",
                                                        BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(EDIExportDocDoesNotExistErr, BETFNEDIExportHandler."Source No."), '');
                    BETFNEDIExportHandler.Modify();
                end;
        end;
    end;


    procedure ProcessEntryForExport(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOUTSLSRPTEDIMsg: Codeunit "BET FN OUT SLSRPT EDI Msg.";
        Result: Boolean;
    begin
        Clear(ErrorText);

        if ThrowError then
            ExportOutSlsrpt(BETFNEDIExportHandler)
        else begin
            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

            if BETFNEDISetup."OUT SLSRPT Immediately Export" then begin
                Commit(); // persist the EDI entry before starting the immediate export
                ClearLastError();
                Clear(BETFNOUTSLSRPTEDIMsg);

                Result := BETFNOUTSLSRPTEDIMsg.Run(BETFNEDIExportHandler);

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
        BETFNOUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        RecordVariant2OUTSLSRPTHeader(RecordVariant, BETFNOUTSLSRPTHeader);

        BETFNOUTSLSRPTHeader."File created" := false;
        BETFNOUTSLSRPTHeader."File Creation Date" := 0D;
        BETFNOUTSLSRPTHeader."File Creation Time" := 0T;
        BETFNOUTSLSRPTHeader."File Name" := '';
        BETFNOUTSLSRPTHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTSLSRPTHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();

        RecordVariant := BETFNOUTSLSRPTHeader;
    end;

    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNOUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header";
        PageManagement: Codeunit "Page Management";
    begin
        BETFNOUTSLSRPTHeader.Reset();
        BETFNOUTSLSRPTHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
        if BETFNOUTSLSRPTHeader.FindFirst() then
            PageManagement.PageRun(BETFNOUTSLSRPTHeader);
    end;

    procedure OpenSourceDocument(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        BETFNEDIExport: Page "BET FN EDI Export";
    begin
        case BETFNEDIExportHandler."Source Type" of
            Database::"BET FN EDI Export Header":
                begin
                    BETFNEDIExportHeader.Reset();
                    BETFNEDIExportHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    if not BETFNEDIExportHeader.IsEmpty() then begin
                        BETFNEDIExport.SetTableView(BETFNEDIExportHeader);
                        BETFNEDIExport.Run();
                    end;
                end;
        end;

    end;

    local procedure ExportOutSlsrpt(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"): Boolean
    var
        BETFNOUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTSLSRPTMgt: Codeunit "BET FN OUT SLSRPT Mgt";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ExportOutSlsrptLbl: Label 'Export OUT SLSRPT: ';
    begin
        // Exportiert alle Out Slsrpts, die zum Export Posten gehören...
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT SLSRPT");
        if BETFNEDIExportHandler.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNEDIExportHandler.Count(), ExportOutSlsrptLbl);
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                BETFNOUTSLSRPTHeader.Reset();
                BETFNOUTSLSRPTHeader.SetCurrentKey("Export Entry No.");
                BETFNOUTSLSRPTHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
                BETFNOUTSLSRPTHeader.SetRange("File created", false);
                if BETFNOUTSLSRPTHeader.FindSet() then
                    repeat
                        BETFNOUTSLSRPTMgt.AddSLSRPTToGlobalTempRec(BETFNOUTSLSRPTHeader);
                    until BETFNOUTSLSRPTHeader.Next() = 0;
            until BETFNEDIExportHandler.Next() = 0;
        end;

        BETFNOUTSLSRPTMgt.ExportGlobalTempRecToFile(BETFNEDIMgt.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT SLSRPT Header"));

        exit(true);
    end;

    local procedure RecordVariant2OUTSLSRPTHeader(var RecordVariant: Variant; var BETFNOUTSLSRPTHeader: Record "BET FN OUT SLSRPT Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotOUTSLSRPTHeaderErr: Label 'The given RecordVariant is not a valid OUT SLSRPT Header record.';
    begin
        Clear(BETFNOUTSLSRPTHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotOUTSLSRPTHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN OUT SLSRPT Header" then
            Error(RecordVariantIsNotOUTSLSRPTHeaderErr);

        RecordRef.SetTable(BETFNOUTSLSRPTHeader);
    end;
}