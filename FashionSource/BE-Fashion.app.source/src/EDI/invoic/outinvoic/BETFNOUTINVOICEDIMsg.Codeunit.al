codeunit 5232622 "BET FN OUT INVOIC EDI Msg." implements "BET FN OUT EDI Message"
{
    Access = Internal;
    TableNo = "BET FN EDI Export Handler";
    Permissions =
        tabledata "BET FN EDI Error Codes Setup" = r,
        tabledata "BET FN EDI Export Handler" = rm,
        tabledata "BET FN EDI Partner" = r,
        tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN OUT INVOIC Header" = rm,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Cr.Memo Line" = r,
        tabledata "Sales Invoice Header" = r,
        tabledata "Sales Invoice Line" = r;

    trigger OnRun()
    begin
        ExportOutInvoic(Rec);
    end;

    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean
    var
        BETFNEDIPartner: Record "BET FN EDI Partner";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        BETFNEDIPartnerMgt: Codeunit "BET FN EDI Partner Mgt";
        EDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        EDIPartnerCode: Code[10];
        IsHandled, Result : Boolean;
        DoesNotExistErr: Label '%1 %2 does not exist.', Comment = '%1 table caption, %2 primary key';
        TableIsEmptyErr: Label 'Table %1, Field ''%2'' is empty. (%3)', Comment = '%1 table caption, %2 field caption, %3 primary key';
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

                    if not HasItemLinesInPostedSalesDocument(Database::"Sales Cr.Memo Header", SalesCrMemoHeader."No.") then
                        exit(false);

                    IsHandled := false;
                    EDIExportMgt.CheckCreateOUTINVOICEForSalesCrMemo(BETFNEDIPartner, SalesCrMemoHeader, ErrorText, Result, IsHandled);
                    if IsHandled then
                        exit(Result);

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

                    if not HasItemLinesInPostedSalesDocument(Database::"Sales Invoice Header", SalesInvoiceHeader."No.") then
                        exit(false);

                    IsHandled := false;
                    EDIExportMgt.CheckCreateOUTINVOICEForSalesInvoiceHdr(BETFNEDIPartner, SalesInvoiceHeader, ErrorText, Result, IsHandled);
                    if IsHandled then
                        exit(Result);

                end;

            else
                exit(false);
        end;

        exit(true);

    end;

    procedure ProcessEntryForCreation(var EDIExportHandler_PT: Record "BET FN EDI Export Handler")
    var
        BETFNEDIErrorCodesSetup: Record "BET FN EDI Error Codes Setup";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNEDIExportMgt: Codeunit "BET FN EDI Export Mgt";
        BETFNOUTINVOICMgt: Codeunit "BET FN OUT INVOIC Mgt";
        DoesNotExistErr: Label '%1 ''%2'' does not exist.', Comment = '%1 table caption, %2 primary key';
    begin
        // BL 09.05.16
        case EDIExportHandler_PT."Source Type" of
            Database::"Sales Invoice Header":
                if SalesInvoiceHeader.Get(EDIExportHandler_PT."Source No.") then begin
                    if BETFNOUTINVOICMgt.CheckEDIInfoOnSlsInvoice(EDIExportHandler_PT, SalesInvoiceHeader) then begin
                        BETFNOUTINVOICMgt.CreateOUTINVOICFromSlsInvoice(EDIExportHandler_PT, SalesInvoiceHeader);
                        BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                    end;
                end else begin
                    Clear(BETFNEDIMgt);
                    BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                    BETFNEDIErrorCodesSetup.Get();
                    EDIExportHandler_PT."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                        BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(DoesNotExistErr, SalesInvoiceHeader.TableCaption(), EDIExportHandler_PT."Source No."), '');
                    EDIExportHandler_PT.Modify();
                end;
            Database::"Sales Cr.Memo Header":
                if SalesCrMemoHeader.Get(EDIExportHandler_PT."Source No.") then begin
                    if BETFNOUTINVOICMgt.CheckEDIInfoOnSlsCrMemo(EDIExportHandler_PT, SalesCrMemoHeader) then begin
                        BETFNOUTINVOICMgt.CreateOUTINVOICFromSlsCrMemo(EDIExportHandler_PT, SalesCrMemoHeader);
                        BETFNEDIExportMgt.UpdateStatusEdiExportHandlerEx(EDIExportHandler_PT."Entry No.", EDIExportHandler_PT.Status::Export);
                    end;
                end else begin
                    Clear(BETFNEDIMgt);
                    BETFNEDIMgt.ClearAssignedErrorCodes(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.");
                    BETFNEDIErrorCodesSetup.Get();
                    EDIExportHandler_PT."Has Error" := true;
                    BETFNEDIMgt.CreateAssignedErrorCode(Database::"BET FN EDI Export Handler", '', EDIExportHandler_PT."Entry No.",
                                                        BETFNEDIErrorCodesSetup."Default Error Code", StrSubstNo(DoesNotExistErr, SalesInvoiceHeader.TableCaption(), EDIExportHandler_PT."Source No."), '');
                    EDIExportHandler_PT.Modify();
                end;
        end;
    end;

    procedure ProcessEntryForExport(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNOUTINVOICEDIMsg: Codeunit "BET FN OUT INVOIC EDI Msg.";
        Result: Boolean;

    begin
        Clear(ErrorText);

        if ThrowError then
            ExportOutInvoic(BETFNEDIExportHandler)
        else begin
            BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);

            if BETFNEDISetup."OUT ORDRSP Immediately Export" then begin
                Commit(); // persist the EDI entry before starting the immediate export
                ClearLastError();
                Clear(BETFNOUTINVOICEDIMsg);

                Result := BETFNOUTINVOICEDIMsg.Run(BETFNEDIExportHandler);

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
        BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        RecordVariant2OUTINVOICHeader(RecordVariant, BETFNOUTINVOICHeader);

        BETFNOUTINVOICHeader."File created" := false;
        BETFNOUTINVOICHeader."File Creation Date" := 0D;
        BETFNOUTINVOICHeader."File Creation Time" := 0T;
        BETFNOUTINVOICHeader."File Name" := '';
        BETFNOUTINVOICHeader.Modify();

        BETFNEDIExportHandler.ReadIsolation := BETFNEDIExportHandler.ReadIsolation::UpdLock;
        BETFNEDIExportHandler.Get(BETFNOUTINVOICHeader."Export Entry No.");
        BETFNEDIExportHandler.Status := BETFNEDIExportHandler.Status::Export;
        BETFNEDIExportHandler.Modify();

        RecordVariant := BETFNOUTINVOICHeader;
    end;

    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header";
        PageManagement: Codeunit "Page Management";
    begin
        BETFNOUTINVOICHeader.Reset();
        BETFNOUTINVOICHeader.SetRange("Export Entry No.", BETFNEDIExportHandler."Entry No.");

        if BETFNOUTINVOICHeader.FindFirst() then
            PageManagement.PageRun(BETFNOUTINVOICHeader);
    end;

    procedure OpenSourceDocument(BETFNEDIExportHandler: Record "BET FN EDI Export Handler")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PageManagement: Codeunit "Page Management";
    begin
        case BETFNEDIExportHandler."Source Type" of
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceHeader.Reset();
                    SalesInvoiceHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    if not SalesInvoiceHeader.IsEmpty() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesInvoiceHeader), SalesInvoiceHeader);
                end;
            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoHeader.Reset();
                    SalesCrMemoHeader.SetRange("No.", BETFNEDIExportHandler."Source No.");
                    if not SalesCrMemoHeader.IsEmpty() then
                        PageManagement.PageRun(SalesCrMemoHeader);
                end;
        end;
    end;

    local procedure ExportOutInvoic(var EDIExportHandler_PT: Record "BET FN EDI Export Handler"): Boolean
    var
        BETFNOUTINVOICHeader: Record "BET FN OUT INVOIC Header";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        BETFNOUTINVOICMgt: Codeunit "BET FN OUT INVOIC Mgt";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ExportOutInvoicLbl: Label 'Export OUT INVOIC: ';
    begin
        //Exportiert alle Out Invoic die zum Export Posten gehören...
        EDIExportHandler_PT.SetRange(Status, EDIExportHandler_PT.Status::Export);
        EDIExportHandler_PT.SetRange("EDI Document Type", EDIExportHandler_PT."EDI Document Type"::"OUT INVOIC");

        if EDIExportHandler_PT.FindSet(true) then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(EDIExportHandler_PT.Count(), ExportOutInvoicLbl);

            repeat
                BETFNDialogMgt.UpdateDialog(0);
                BETFNOUTINVOICHeader.Reset();
                BETFNOUTINVOICHeader.SetCurrentKey("Export Entry No.");
                BETFNOUTINVOICHeader.SetRange("Export Entry No.", EDIExportHandler_PT."Entry No.");
                BETFNOUTINVOICHeader.SetRange("File created", false);

                if BETFNOUTINVOICHeader.FindSet() then
                    repeat
                        BETFNOUTINVOICMgt.AddINVOICToGlobalTempRec(BETFNOUTINVOICHeader);
                    until BETFNOUTINVOICHeader.Next() = 0;
            until EDIExportHandler_PT.Next() = 0;

            BETFNDialogMgt.CloseDialog();

            BETFNOUTINVOICMgt.ExportGlobalTempRecToFile(BETFNEDIMgt.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT INVOIC Header"));
        end;
    end;

    /// <summary>
    /// Checks whether the specified posted sales document contains at least one item line.
    /// </summary>
    /// <param name="SourceType">The source document table ID (Sales Invoice Header or Sales Cr.Memo Header).</param>
    /// <param name="SourceNo">The posted document number to check.</param>
    /// <returns>True when at least one item line exists for the document; otherwise false.</returns>
    local procedure HasItemLinesInPostedSalesDocument(SourceType: Integer; SourceNo: Code[20]): Boolean
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        case SourceType of
            Database::"Sales Cr.Memo Header":
                begin
                    SalesCrMemoLine.SetRange("Document No.", SourceNo);
                    SalesCrMemoLine.SetRange(Type, SalesCrMemoLine.Type::Item);
                    exit(not SalesCrMemoLine.IsEmpty());
                end;
            Database::"Sales Invoice Header":
                begin
                    SalesInvoiceLine.SetRange("Document No.", SourceNo);
                    SalesInvoiceLine.SetRange(Type, SalesInvoiceLine.Type::Item);
                    exit(not SalesInvoiceLine.IsEmpty());
                end;
        end;

        exit(false);
    end;

    local procedure RecordVariant2OUTINVOICHeader(var RecordVariant: Variant; var BETFNOUTINVOICPHeader: Record "BET FN OUT INVOIC Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotOUTINVOICHeaderErr: Label 'The given RecordVariant is not a valid OUT INVOIC Header record.';
    begin
        Clear(BETFNOUTINVOICPHeader);

        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotOUTINVOICHeaderErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN OUT ORDRSP Header" then
            Error(RecordVariantIsNotOUTINVOICHeaderErr);

        RecordRef.SetTable(BETFNOUTINVOICPHeader);
    end;
}
