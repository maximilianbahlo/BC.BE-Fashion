codeunit 5232623 "BET FN OUT INVRPT EDI Msg." implements "BET FN OUT EDI Message"
{
    Access = Internal;
    TableNo = "BET FN EDI Export Handler";
    Permissions = tabledata "BET FN EDI Error Codes Setup" = r,
                      tabledata "BET FN EDI Export Handler" = rm,
                      tabledata "BET FN EDI Export Header" = r,
                      tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN OUT INVRPT Header" = rm;

    trigger OnRun()
    begin
        ExportOutInvrpt(Rec);
    end;

    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean
    var
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        EDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        EDIPartnerCode: Code[10];
        IsHandled, Result : Boolean;
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 table caption, %2 primary key';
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

        IsHandled := false;
        EDIExportMgt.CheckCreateOUTINVRPTForExportHdr(BETFNEDIPartner, BETFNEDIExportHeader, ErrorText, Result, IsHandled);
        if IsHandled then
            exit(Result);

        exit(true);
    end;

    procedure ProcessEntryForCreation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        BETFNEDIExportHeader: Record "BET FN EDI Export Header";
        TempBETFNEDIExportLine: Record "BET FN EDI Export Line" temporary;
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTINVRPTMgt: Codeunit "BET FN OUT INVRPT Mgt";
        EdiExportDocDoesNotExistErr: Label 'EDI Export-Doc. %1 does not exist.', Comment = '%1 primary key';
    begin
        // Erstellt die Export-Container für T 71574
        case BETFNEDIExportHandler."Source Type" of
            Database::"BET FN EDI Export Header":
                if BETFNEDIExportHeader.Get(BETFNEDIExportHandler."Source No.") then begin
                    Clear(BETFNOUTINVRPTMgt);
                    if BETFNOUTINVRPTMgt.CheckEDIInformationEx(BETFNEDIExportHandler, BETFNEDIExportHeader, TempBETFNEDIExportLine) then begin
                        BETFNOUTINVRPTMgt.CreateINVRPTFromEDIExportEx(BETFNEDIExportHeader, BETFNEDIExportHandler, TempBETFNEDIExportLine);
                        BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(BETFNEDIExportHandler."Entry No.", BETFNEDIExportHandler.Status::Export);
                    end;
                end else begin
                    Clear(BETFNEDIMgt);
                    BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.");
                    BETFNEDIErrorCodesSetup.Get();
                    BETFNEDIExportHandler."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', BETFNEDIExportHandler."Entry No.",
                                                        BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(EdiExportDocDoesNotExistErr, BETFNEDIExportHandler."Source No."), '');
                    BETFNEDIExportHandler.Modify();
                end;
        end;
    end;

    procedure ProcessEntryForExport(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOUTINVRPTEDIMsg: Codeunit "BET FN OUT INVRPT EDI Msg.";
        Result: Boolean;
    begin
        Clear(ErrorText);

        if ThrowError then
            ExportOutInvrpt(BETFNEDIExportHandler)
        else begin
            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

            if BETFNEDISetup."OUT INVRPT Immediately Export" then begin
                Commit(); // persist the EDI entry before starting the immediate export
                ClearLastError();
                Clear(BETFNOUTINVRPTEDIMsg);

                Result := BETFNOUTINVRPTEDIMsg.Run(BETFNEDIExportHandler);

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
        BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        RecordVariant2OUTINVRPTHeader(RecordVariant, BETFNOUTINVRPTHeader);

        BETFNOUTINVRPTHeader."File created" := false;
        BETFNOUTINVRPTHeader."File Creation Date" := 0D;
        BETFNOUTINVRPTHeader."File Creation Time" := 0T;
        BETFNOUTINVRPTHeader."File Name" := '';
        BETFNOUTINVRPTHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTINVRPTHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();

        RecordVariant := BETFNOUTINVRPTHeader;
    end;

    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler");
    var
        BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header";
        PageManagement: Codeunit "Page Management";
    begin
        BETFNEDIExportHandler.TestField("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");
        BETFNEDIExportHandler.TestField("Entry No.");

        BETFNOUTINVRPTHeader.Reset();
        BETFNOUTINVRPTHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        if BETFNOUTINVRPTHeader.FindFirst() then
            PageManagement.PageRun(BETFNOUTINVRPTHeader);
    end;

    procedure OpenSourceDocument(BETFNEDIExportHandler: Record "BET FN EDI Export Handler");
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

    local procedure ExportOutInvrpt(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"): Boolean
    var
        BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTINVRPTMgt: Codeunit "BET FN OUT INVRPT Mgt";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ExportOutInvrptLbl: Label 'Export OUT INVRPT: ';
    begin
        // Exportiert alle Out Invrpts, die zum Export Posten gehören...
        BETFNEDIExportHandler.SetRange(Status, BETFNEDIExportHandler.Status::Export);
        BETFNEDIExportHandler.SetRange("EDI Document Type", BETFNEDIExportHandler."EDI Document Type"::"OUT INVRPT");
        if BETFNEDIExportHandler.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNEDIExportHandler.Count(), ExportOutInvrptLbl);
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                BETFNOUTINVRPTHeader.Reset();
                BETFNOUTINVRPTHeader.SetCurrentKey("Export Entry No.");
                BETFNOUTINVRPTHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");
                BETFNOUTINVRPTHeader.SetRange("File created", false);
                if BETFNOUTINVRPTHeader.FindSet() then
                    repeat
                        BETFNOUTINVRPTMgt.AddINVRPTToGlobalTempRec(BETFNOUTINVRPTHeader);
                    until BETFNOUTINVRPTHeader.Next() = 0;
            until BETFNEDIExportHandler.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;

        BETFNOUTINVRPTMgt.ExportGlobalTempRecToFile(BETFNEDIMgt.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT INVRPT Header"));

        exit(true);
    end;

    local procedure RecordVariant2OUTINVRPTHeader(var RecordVariant: Variant; var BETFNOUTINVRPTHeader: Record "BET FN OUT INVRPT Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotOUTINVRPTHeaderErr: Label 'The given RecordVariant is not a valid OUT INVRPT Header record.';
    begin
        Clear(BETFNOUTINVRPTHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotOUTINVRPTHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number <> Database::"BET FN OUT INVRPT Header" then
            Error(RecordVariantIsNotOUTINVRPTHeaderErr);

        RecordRef.SetTable(BETFNOUTINVRPTHeader);
    end;
}
