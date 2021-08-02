/// <summary>
/// [collective-invoice]
/// </summary>
codeunit 5407735 "BET FN Collective Inv Lt Mgt"
{
    // beterna MTH 08.10.18 übernommen aus BB
    // beterna KWE 09.05.19 - Code-Isolierung: DotNetDialogFunctions entfernt
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt
    // beterna CLI 02.10.19 Entfernung OPP-Modul


    trigger OnRun()
    begin
    end;

    procedure GetDocuments(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    var
        Customer_LT: Record Customer;
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        CustLedgerEntry_LT: Record "Cust. Ledger Entry";
        VATEntry_LT: Record "VAT Entry";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        NextLineNo_L: Integer;
        DocExists_L: Boolean;
        DocType_L: Integer;
        ExistingLinesWillBeDeletedQst: Label 'Existing lines for document %1 will be deleted during recalculation. Do you want to continue?', Comment = '%1';
        ChooseFilterToGroupDocumentsErr: Label 'Please choose either %1 or %2 as a filter to group the documents.', Comment = '%1 %2';
    begin
        //test fields
        InvoiceListHeader_PT.TestField(Canceled, false);
        InvoiceListHeader_PT.TestField("Date Filter");
        InvoiceListHeader_PT.TestField(Status, InvoiceListHeader_PT.Status::Open);

        if ((InvoiceListHeader_PT."Association No." = '') and (InvoiceListHeader_PT."Bill-to Customer No." = ''))
          or ((InvoiceListHeader_PT."Association No." <> '') and (InvoiceListHeader_PT."Bill-to Customer No." <> ''))
        then
            Error(ChooseFilterToGroupDocumentsErr, InvoiceListHeader_PT.FieldCaption("Association No."), InvoiceListHeader_PT.FieldCaption("Bill-to Customer No."));

        //delete existing lines
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.LockTable();
        if not InvoiceListLine_LT.IsEmpty() then
            if not Confirm(ExistingLinesWillBeDeletedQst, false, InvoiceListHeader_PT."No.") then
                exit;

        //deletes lines
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.LockTable();
        if not InvoiceListLine_LT.IsEmpty() then
            InvoiceListLine_LT.DeleteAll();

        //calc new line no.
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.LockTable();
        if InvoiceListLine_LT.FindLast() then
            NextLineNo_L := InvoiceListLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        CustLedgerEntry_LT.Reset();
        CustLedgerEntry_LT.SetFilter("Document Date", InvoiceListHeader_PT."Date Filter");
        CustLedgerEntry_LT.SetFilter("Document Type", '%1 | %2', CustLedgerEntry_LT."Document Type"::Invoice, CustLedgerEntry_LT."Document Type"::"Credit Memo");

        // beterna CLI 02.10.19...
        // if InvoiceListHeader_PT."Association No." <> '' then begin
        //  CustLedgerEntry_LT.SetCurrentKey("OPP Association No.",Open,"Document Date");
        //  CustLedgerEntry_LT.SetRange("OPP Association No.",InvoiceListHeader_PT."Association No.");
        // end else begin
        //  CustLedgerEntry_LT.SetCurrentKey("Customer No.",Open,"Document Date");
        //  CustLedgerEntry_LT.SetRange("Customer No.",InvoiceListHeader_PT."Bill-to Customer No.");
        // end;
        CustLedgerEntry_LT.SetCurrentKey("Customer No.", Open, "Document Date");
        CustLedgerEntry_LT.SetRange("Customer No.", InvoiceListHeader_PT."Bill-to Customer No.");
        // ...beterna CLI 02.10.19

        if CustLedgerEntry_LT.FindSet(true, false) then begin
            repeat
                DocExists_L := false;
                DocType_L := 0;
                case CustLedgerEntry_LT."Document Type" of
                    CustLedgerEntry_LT."Document Type"::Invoice:
                        begin
                            DocExists_L := SalesInvoiceHeader_LT.Get(CustLedgerEntry_LT."Document No.");
                            DocType_L := 1;
                        end;
                    CustLedgerEntry_LT."Document Type"::"Credit Memo":
                        begin
                            DocExists_L := SalesCrMemoHeader_LT.Get(CustLedgerEntry_LT."Document No.");
                            DocType_L := 2;
                        end;
                end;
                if not CheckIfDocumentIsInInvoiceList(DocType_L, CustLedgerEntry_LT."Document No.") and DocExists_L then begin
                    InvoiceListLine_LT.Init();
                    InvoiceListLine_LT."Document No." := InvoiceListHeader_PT."No.";
                    InvoiceListLine_LT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 10000;
                    case CustLedgerEntry_LT."Document Type" of
                        CustLedgerEntry_LT."Document Type"::Invoice:
                            begin
                                Customer_LT.Get(SalesInvoiceHeader_LT."Bill-to Customer No.");

                                InvoiceListLine_LT."Source Document Type" := InvoiceListLine_LT."Source Document Type"::Invoice;
                                InvoiceListLine_LT."Head Establishment No." := Customer_LT."BET FN Head Establishment No";
                            end;
                        CustLedgerEntry_LT."Document Type"::"Credit Memo":
                            begin
                                Customer_LT.Get(SalesCrMemoHeader_LT."Bill-to Customer No.");

                                InvoiceListLine_LT."Source Document Type" := InvoiceListLine_LT."Source Document Type"::"Credit Memo";
                                InvoiceListLine_LT."Head Establishment No." := Customer_LT."BET FN Head Establishment No";
                            end;
                    end;
                    InvoiceListLine_LT."Source Document No." := CustLedgerEntry_LT."Document No.";

                    VATEntry_LT.Reset();
                    VATEntry_LT.SetCurrentKey("Transaction No.");
                    VATEntry_LT.SetRange("Transaction No.", CustLedgerEntry_LT."Transaction No.");
                    if not VATEntry_LT.IsEmpty() then begin
                        VATEntry_LT.CalcSums(Base, Amount);
                        InvoiceListLine_LT.Amount := Abs(VATEntry_LT.Base);
                        InvoiceListLine_LT."Tax Amount" := Abs(VATEntry_LT.Amount);
                        InvoiceListLine_LT."Amount Including VAT" := Abs(VATEntry_LT.Amount + VATEntry_LT.Base);
                    end;
                    InvoiceListLine_LT."Source Document Date" := CustLedgerEntry_LT."Document Date";
                    InvoiceListLine_LT."Sell-to Customer No." := CustLedgerEntry_LT."Sell-to Customer No.";
                    InvoiceListLine_LT."Bill-to Customer No." := CustLedgerEntry_LT."Customer No.";
                    // InvoiceListLine_LT."Association No." := CustLedgerEntry_LT."OPP Association No.";  // beterna CLI 02.10.19
                    InvoiceListLine_LT."Currency Code" := CustLedgerEntry_LT."Currency Code";
                    InvoiceListLine_LT.Insert();
                end;
            until CustLedgerEntry_LT.Next() = 0;
        end;
    end;

    procedure CheckIfDocumentIsInInvoiceList(SourceDocumentType_P: Integer; SourceDocumentNo_P: Code[20]): Boolean
    var
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
    begin
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetCurrentKey("Source Document No.", "Source Document Type");
        InvoiceListLine_LT.SetRange("Source Document Type", SourceDocumentType_P);
        InvoiceListLine_LT.SetRange("Source Document No.", SourceDocumentNo_P);
        InvoiceListLine_LT.SetRange(Canceled, false);
        exit(not InvoiceListLine_LT.IsEmpty());
    end;

    procedure PrintInvoiceList(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    begin
        InvoiceListHeader_PT.TestField(Status, InvoiceListHeader_PT.Status::Released);

        InvoiceListHeader_PT.SetRecFilter();
        Report.RunModal(Report::"BET FN Collective Invoice List", true, false, InvoiceListHeader_PT);
    end;

    procedure SendInvoiceListEMail(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    var
        Customer_LT: Record Customer;
        DocumentMailing_LC: Codeunit "Document-Mailing";
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        AttachmentStream: InStream;
        ServerAttachmentFilePath_L: Text;
    begin
        // beterna CLI 02.10.19 Lokale Variable Association_LT Rec 5157814 gelöscht
        InvoiceListHeader_PT.TestField(Status, InvoiceListHeader_PT.Status::Released);

        case true of
            // beterna CLI 02.10.19...
            //  InvoiceListHeader_PT."Association No." <> '' :
            //    BEGIN
            //      Association_LT.Get(Association_LT.Type::Customer,InvoiceListHeader_PT."Association No.");
            //      Customer_LT.Get(Association_LT."Leading Account No.");
            //    end;
            // ...beterna CLI 02.10.19
            InvoiceListHeader_PT."Bill-to Customer No." <> '':
                begin
                    Customer_LT.Get(InvoiceListHeader_PT."Bill-to Customer No.");
                end;
        end;

        Customer_LT.TestField("E-Mail");

        ServerAttachmentFilePath_L := SaveReportAsPDF(Report::"BET FN Collective Invoice List", InvoiceListHeader_PT);
        Clear(DocumentMailing_LC);
        FileManagement.BLOBImportFromServerFile(TempBlob, ServerAttachmentFilePath_L);
        TempBlob.CreateInStream(AttachmentStream);
        DocumentMailing_LC.EmailFile(
            AttachmentStream,
            '',
            '',
            InvoiceListHeader_PT."No.",
            Customer_LT."E-Mail",
            InvoiceListHeader_PT.TableCaption(),
            false,
            0
        );
    end;

    local procedure SaveReportAsPDF(ReportID: Integer; RecordVariant: Variant) FilePath: Text[250]
    var
        FileMgt: Codeunit "File Management";
    begin
        FilePath := CopyStr(FileMgt.ServerTempFileName('pdf'), 1, 250);

        Report.SaveAsPdf(ReportID, FilePath, RecordVariant);
    end;

    procedure PrintAllDocuments(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    var
        SalesInvoiceHeader2_LT: Record "Sales Invoice Header";
        ReportSelections_LT: Record "Report Selections";
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
    begin
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetFilter("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.SetRange("Source Document Type", InvoiceListLine_LT."Source Document Type"::Invoice);
        if InvoiceListLine_LT.FindSet(false, false) then begin
            SalesInvoiceHeader2_LT.Reset();
            SalesInvoiceHeader2_LT.ClearMarks();
            repeat
                if SalesInvoiceHeader2_LT.Get(InvoiceListLine_LT."Source Document No.") then
                    SalesInvoiceHeader2_LT.Mark(true);
            until InvoiceListLine_LT.Next() = 0;
            //print all a lines as report
            ReportSelections_LT.Reset();
            ReportSelections_LT.SetRange(Usage, ReportSelections_LT.Usage::"S.Invoice");
            if (ReportSelections_LT.FindSet()) then begin
                SalesInvoiceHeader2_LT.MarkedOnly(true);
                repeat
                    if (ReportSelections_LT."Report ID" <> 0) then
                        Report.Run(ReportSelections_LT."Report ID", true, false, SalesInvoiceHeader2_LT);
                until ReportSelections_LT.Next() = 0;
            end;
        end;

        //credit memos
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetFilter("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.SetRange("Source Document Type", InvoiceListLine_LT."Source Document Type"::"Credit Memo");
        if InvoiceListLine_LT.FindSet(false, false) then begin
            SalesCrMemoHeader_LT.Reset();
            SalesCrMemoHeader_LT.ClearMarks();
            repeat
                if SalesCrMemoHeader_LT.Get(InvoiceListLine_LT."Source Document No.") then
                    SalesCrMemoHeader_LT.Mark(true);
            until InvoiceListLine_LT.Next() = 0;
            //print all a lines as report
            ReportSelections_LT.Reset();
            ReportSelections_LT.SetRange(Usage, ReportSelections_LT.Usage::"S.Cr.Memo");
            if (ReportSelections_LT.FindSet()) then begin
                SalesCrMemoHeader_LT.MarkedOnly(true);
                repeat
                    if (ReportSelections_LT."Report ID" <> 0) then
                        Report.Run(ReportSelections_LT."Report ID", true, false, SalesCrMemoHeader_LT);
                until ReportSelections_LT.Next() = 0;
            end;
        end;
    end;

    /// <summary>
    /// Create and download a zip archive that contains all pdf documents.
    /// </summary>
    /// <param name="InvoiceListHeader_PT"></param>
    procedure PrintAllDocumentsAsPDF2(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    var
        ReportSelections_LT: Record "Report Selections";
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        FileManagement_LC: Codeunit "File Management";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        FileManagement: Codeunit "File Management";
        // Path_L: Text;
        File_L: Text;
        SaveDocumentAsTxt: Label 'Save documents as';
        CreatingPDFDocumentsTxt: Label 'Creating PDF Documents for %1s...', Comment = '%1';
        PDFOutStream: OutStream;
        PDFInStream: InStream;
        RecRef: RecordRef;
        DataCompression: Codeunit "Data Compression";
        ZipTempBlob: Codeunit "Temp Blob";
        ZipInStream: InStream;
        ZipOutStream: OutStream;
        ToFile: Text;
        TempBlob: Codeunit "Temp Blob";
    begin
        DataCompression.CreateZipArchive;

        // Sales Invoices
        ReportSelections_LT.Reset();
        ReportSelections_LT.SetRange(Usage, ReportSelections_LT.Usage::"S.Invoice");
        if ReportSelections_LT.FindSet() then begin
            repeat
                if (ReportSelections_LT."Report ID" <> 0) then begin
                    InvoiceListLine_LT.Reset();
                    InvoiceListLine_LT.SetFilter("Document No.", InvoiceListHeader_PT."No.");
                    InvoiceListLine_LT.SetRange("Source Document Type", InvoiceListLine_LT."Source Document Type"::Invoice);
                    if InvoiceListLine_LT.FindSet(false, false) then begin
                        DialogMgt_LC.OpenDialog(InvoiceListLine_LT.Count(), StrSubstNo(CreatingPDFDocumentsTxt, InvoiceListLine_LT."Source Document Type"::Invoice));
                        repeat
                            DialogMgt_LC.UpdateDialog(0);
                            SalesInvoiceHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            SalesInvoiceHeader_LT.SetFilter("No.", SalesInvoiceHeader_LT."No.");

                            // save report and add to zip
                            File_L := Format(SalesInvoiceHeader_LT."No.") + '.pdf';
                            RecRef.GetTable(SalesInvoiceHeader_LT);
                            TempBlob.CreateOutStream(PDFOutStream);
                            Report.SaveAs(ReportSelections_LT."Report ID", '', ReportFormat::Pdf, PDFOutStream, RecRef);
                            TempBlob.CreateInStream(PDFInStream);
                            DataCompression.AddEntry(PDFInStream, File_L);

                        until InvoiceListLine_LT.Next() = 0;
                        DialogMgt_LC.CloseDialog();
                    end;
                end;
            until ReportSelections_LT.Next() = 0;
        end;

        Clear(DialogMgt_LC);
        //credit memos
        ReportSelections_LT.Reset();
        ReportSelections_LT.SetRange(Usage, ReportSelections_LT.Usage::"S.Cr.Memo");
        if ReportSelections_LT.FindSet() then begin
            repeat
                if (ReportSelections_LT."Report ID" <> 0) then begin
                    InvoiceListLine_LT.Reset();
                    InvoiceListLine_LT.SetFilter("Document No.", InvoiceListHeader_PT."No.");
                    InvoiceListLine_LT.SetRange("Source Document Type", InvoiceListLine_LT."Source Document Type"::"Credit Memo");
                    if InvoiceListLine_LT.FindSet(false, false) then begin
                        DialogMgt_LC.OpenDialog(InvoiceListLine_LT.Count(), StrSubstNo(CreatingPDFDocumentsTxt, InvoiceListLine_LT."Source Document Type"::"Credit Memo"));
                        repeat
                            DialogMgt_LC.UpdateDialog(0);
                            SalesCrMemoHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            SalesCrMemoHeader_LT.SetFilter("No.", SalesCrMemoHeader_LT."No.");

                            // save report and add to zip
                            File_L := Format(SalesCrMemoHeader_LT."No.") + '.pdf';
                            RecRef.GetTable(SalesCrMemoHeader_LT);
                            TempBlob.CreateOutStream(PDFOutStream);
                            Report.SaveAs(ReportSelections_LT."Report ID", '', ReportFormat::Pdf, PDFOutStream, RecRef);
                            TempBlob.CreateInStream(PDFInStream);
                            DataCompression.AddEntry(PDFInStream, File_L);

                        until InvoiceListLine_LT.Next() = 0;
                        DialogMgt_LC.CloseDialog();
                    end;
                end;
            until ReportSelections_LT.Next() = 0;
        end;

        // download zip
        ZipTempBlob.CreateOutStream(ZipOutStream);
        DataCompression.SaveZipArchive(ZipOutStream);
        DataCompression.CloseZipArchive();
        ZipTempBlob.CreateInStream(ZipInStream);
        ToFile := InvoiceListHeader_PT."No." + '.zip';
        DownloadFromStream(ZipInStream, '', '', '', ToFile);
    end;

    procedure CreateEDIINVOIC(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr"; AskConfirm_P: Boolean)
    var
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        InvoiceListLine2_LT: Record "BET FN Collective Inv Lt Ln";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCreditMemoHeader_LT: Record "Sales Cr.Memo Header";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        DocumentCreated_L: Boolean;
        Database_L: Integer;
        CreateOUTINVOICTxt: Label 'Create OUT INVOIC';
        NoDocumentCreatedMsg: Label 'No Document created.';
        DoYouWantToSendContainedDataQst: Label 'Do you really want to send the contained data as EDI INVOIC?';
    begin
        InvoiceListHeader_PT.TestField(Status, InvoiceListHeader_PT.Status::Released);

        if AskConfirm_P then
            if not Confirm(DoYouWantToSendContainedDataQst, false) then
                exit;

        CheckCreateEDIINVOIC(InvoiceListHeader_PT);

        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.SetRange("OUT INVOIC Created", false);
        if InvoiceListLine_LT.FindSet(true, false) then begin
            DialogMgt_LC.OpenDialog(InvoiceListLine_LT.Count(), CreateOUTINVOICTxt);
            repeat
                Clear(EDIExportHandler_LT);
                Clear(EDIExportMgt_LC);
                Clear(Database_L);
                case InvoiceListLine_LT."Source Document Type" of
                    InvoiceListLine_LT."Source Document Type"::Invoice:
                        begin
                            SalesInvoiceHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            Database_L := Database::"Sales Invoice Header";
                        end;
                    InvoiceListLine_LT."Source Document Type"::"Credit Memo":
                        begin
                            SalesCreditMemoHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            Database_L := Database::"Sales Cr.Memo Header";
                        end;
                    else
                        InvoiceListLine_LT.FieldError("Source Document Type");
                end;

                if EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database_L,
                                                               0,
                                                               InvoiceListLine_LT."Source Document No.",
                                                               EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC",
                                                               EDIExportHandler_LT,
                                                               EDIExportHandler_LT.Status::Create,
                                                               true,
                                                               0)
                then begin
                    InvoiceListLine2_LT.Get(InvoiceListLine_LT."Document No.", InvoiceListLine_LT."Line No.");
                    InvoiceListLine2_LT."EDI Export Entry No." := EDIExportHandler_LT."Entry No.";
                    InvoiceListLine2_LT."OUT INVOIC Created" := true;
                    InvoiceListLine2_LT.Modify();
                    DocumentCreated_L := true;
                end;

                DialogMgt_LC.UpdateDialog(0);
            until InvoiceListLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
            if not DocumentCreated_L and GuiAllowed() then
                Message(NoDocumentCreatedMsg);
        end;
    end;

    procedure CheckCreateEDIINVOIC(InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    var
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        Customer_LT: Record Customer;
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCreditMemoHeader_LT: Record "Sales Cr.Memo Header";
    begin
        InvoiceListLine_LT.Reset();
        InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
        InvoiceListLine_LT.SetRange("OUT INVOIC Created", false);
        if InvoiceListLine_LT.FindSet(true, false) then begin
            repeat
                case InvoiceListLine_LT."Source Document Type" of
                    InvoiceListLine_LT."Source Document Type"::Invoice:
                        begin
                            SalesInvoiceHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            Customer_LT.Get(SalesInvoiceHeader_LT."Sell-to Customer No.");
                            Customer_LT.TestField("BET FN EDI Partner Code");
                        end;
                    InvoiceListLine_LT."Source Document Type"::"Credit Memo":
                        begin
                            SalesCreditMemoHeader_LT.Get(InvoiceListLine_LT."Source Document No.");
                            Customer_LT.Get(SalesCreditMemoHeader_LT."Sell-to Customer No.");
                            Customer_LT.TestField("BET FN EDI Partner Code");
                        end;
                end;
            until InvoiceListLine_LT.Next() = 0;
        end;
    end;

    procedure CancelInvoiceList(var InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr"; Cancel_P: Boolean; AskConfirm_P: Boolean)
    var
        InvoiceListLine_LT: Record "BET FN Collective Inv Lt Ln";
        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
        CancelCollectiveInvoiceQst: Label 'Do you really want to cancel the collective invoice list ''%1''?', Comment = '%1';
        ResetCancelCollectiveInvoiceQst: Label 'Do you really want to reset the cancel for collecting invoice list ''%1''?', Comment = '%1';
    begin

        InvoiceListHeader_PT.TestField(Status, InvoiceListHeader_PT.Status::Open);

        if Cancel_P then begin
            if AskConfirm_P then
                if not Confirm(CancelCollectiveInvoiceQst, false, InvoiceListHeader_PT."No.") then
                    exit;

            InvoiceListHeader_PT.Validate(Canceled, true);
            InvoiceListHeader_PT.Modify();

            InvoiceListLine_LT.Reset();
            InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
            if InvoiceListLine_LT.FindSet(true, false) then begin
                repeat
                    if InvoiceListLine_LT."OUT INVOIC Created" then begin
                        EDIExportHandler_LT.Get(InvoiceListLine_LT."EDI Export Entry No.");
                        EDIExportHandler_LT.TestField(Status, EDIExportHandler_LT.Status::Create);

                        EDIExportHandler_LT.Validate(Status, EDIExportHandler_LT.Status::Canceled);
                        EDIExportHandler_LT.Validate("Cancel User", UserId());
                        EDIExportHandler_LT.Modify();
                    end;

                    InvoiceListLine_LT."OUT INVOIC Created" := false;
                    InvoiceListLine_LT.Canceled := true;
                    InvoiceListLine_LT.Modify();
                until InvoiceListLine_LT.Next() = 0;
            end;
        end else begin
            if AskConfirm_P then
                if not Confirm(ResetCancelCollectiveInvoiceQst, false, InvoiceListHeader_PT."No.") then
                    exit;

            InvoiceListHeader_PT.Validate(Canceled, false);
            InvoiceListHeader_PT.Modify();

            InvoiceListLine_LT.Reset();
            InvoiceListLine_LT.SetRange("Document No.", InvoiceListHeader_PT."No.");
            if not InvoiceListLine_LT.IsEmpty() then
                InvoiceListLine_LT.ModifyAll(Canceled, false);
        end;
    end;

    procedure ReleaseInvoiceList(var InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    begin

        if InvoiceListHeader_PT.Status = InvoiceListHeader_PT.Status::Released then
            exit;

        InvoiceListHeader_PT.Status := InvoiceListHeader_PT.Status::Released;
        InvoiceListHeader_PT.Modify();
    end;

    procedure ReOpenInvoiceList(var InvoiceListHeader_PT: Record "BET FN Collective Inv Lt Hdr")
    begin

        if InvoiceListHeader_PT.Status = InvoiceListHeader_PT.Status::Open then
            exit;

        InvoiceListHeader_PT.Status := InvoiceListHeader_PT.Status::Open;
        InvoiceListHeader_PT.Modify();
    end;
}

