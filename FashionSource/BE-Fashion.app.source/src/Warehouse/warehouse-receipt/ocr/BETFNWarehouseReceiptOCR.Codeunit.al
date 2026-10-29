namespace BeTerna.Fashion.Warehouse;

using Microsoft.Foundation.Attachment;
using Microsoft.Warehouse.Document;
using System.Environment;
using System.Text;
using System.Utilities;

/// <summary>
/// Entry point of Warehouse Receipt OCR: analyzes every PDF/image attachment, queues one header request per attachment and
/// line batches over the table rows, applies the header while the line batches are still running, then applies the lines
/// and downloads the extraction JSON for diagnostics.
/// </summary>
codeunit 5581075 "BET FN Warehouse Receipt OCR"
{
    Access = Internal;

    var
        NoAttachmentErr: Label 'No PDF or image is attached.';
        DownloadFileNameLbl: Label 'Warehouse Receipt %1 OCR.json', Comment = '%1 = warehouse receipt number';
        JsonFileFilterLbl: Label 'JSON files (*.json)|*.json';
        ResetTestDataQst: Label 'Delete all lines of warehouse receipt %1 and clear Expected Receipt Date, Vendor Shipment No. and Vendor Invoice No.?', Comment = '%1 = warehouse receipt number';
        ResetTestDataSandboxOnlyErr: Label 'OCR test data can only be reset in a sandbox environment.';

    /// <summary>Returns whether the OCR test reset is available (sandbox environments only).</summary>
    /// <returns>True in sandbox environments.</returns>
    procedure IsResetTestDataAllowed(): Boolean
    var
        EnvironmentInformation: Codeunit "Environment Information";
    begin
        exit(EnvironmentInformation.IsSandbox());
    end;

    /// <summary>Resets a warehouse receipt for a new OCR test run: deletes all lines and clears the header values set by OCR.</summary>
    /// <param name="WarehouseReceiptNo">Warehouse receipt to reset.</param>
    procedure ResetTestData(WarehouseReceiptNo: Code[20])
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if not IsResetTestDataAllowed() then
            Error(ResetTestDataSandboxOnlyErr);
        if not ConfirmManagement.GetResponse(StrSubstNo(ResetTestDataQst, WarehouseReceiptNo), false) then
            exit;

        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptNo);
        WarehouseReceiptLine.DeleteAll(true);

        WarehouseReceiptHeader.Get(WarehouseReceiptNo);
        WarehouseReceiptHeader.Validate("Vendor Shipment No.", '');
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", '');
        WarehouseReceiptHeader.Validate("BET FN Expected Receipt Date", 0D);
        WarehouseReceiptHeader.Modify(true);
    end;

    /// <summary>Processes all supported attachments of a warehouse receipt.</summary>
    /// <param name="WarehouseReceiptNo">Warehouse receipt whose attachments are processed.</param>
    procedure SendToOCR(WarehouseReceiptNo: Code[20])
    var
        DocumentAttachment: Record "Document Attachment";
        TempBlob: Codeunit "Temp Blob";
        Base64Convert: Codeunit "Base64 Convert";
        OCRClient: Codeunit "BET FN Whse. Rcpt. OCR Client";
        OCRApply: Codeunit "BET FN Whse. Rcpt. OCR Apply";
        HeaderDocuments: JsonArray;
        Lines: JsonArray;
        Timings: JsonObject;
        StartTime: DateTime;
        PhaseStartTime: DateTime;
        ErrorText: Text;
        AttachmentInStream: InStream;
        AttachmentOutStream: OutStream;
    begin
        DocumentAttachment.SetRange("Table ID", Database::"Warehouse Receipt Header");
        DocumentAttachment.SetRange("No.", WarehouseReceiptNo);
        DocumentAttachment.SetFilter("File Extension", '@pdf|@png|@jpg|@jpeg');
        if not DocumentAttachment.FindSet() then
            Error(NoAttachmentErr);

        StartTime := CurrentDateTime();
        OCRClient.StartRun();
        repeat
            Clear(TempBlob);
            TempBlob.CreateOutStream(AttachmentOutStream);
            DocumentAttachment.ExportToStream(AttachmentOutStream);
            TempBlob.CreateInStream(AttachmentInStream);
            OCRClient.AddAttachment(Base64Convert.ToBase64(AttachmentInStream), DocumentAttachment."File Name");
        until DocumentAttachment.Next() = 0;
        OCRClient.StartRequests();
        Timings.Add('requestsStarted', Format(CurrentDateTime() - StartTime));

        OCRClient.WaitForHeaders(HeaderDocuments);
        Timings.Add('headerExtracted', Format(CurrentDateTime() - StartTime));
        if not OCRApply.TryReadHeader(WarehouseReceiptNo, HeaderDocuments) then begin
            ErrorText := GetLastErrorText();
            OCRClient.Cleanup();
            DownloadResult(WarehouseReceiptNo, Timings, HeaderDocuments, Lines, OCRClient.GetDiagnostics(), ErrorText);
            Error(ErrorInfo.Create(ErrorText));
        end;

        PhaseStartTime := CurrentDateTime();
        if not OCRApply.ApplyHeader(WarehouseReceiptNo) then begin
            OCRClient.Cleanup();
            DownloadResult(WarehouseReceiptNo, Timings, HeaderDocuments, Lines, OCRClient.GetDiagnostics(), '');
            exit;
        end;
        // Header values and source lines persist while the line batches are still running; quantities stay 0 until the lines are applied.
        Commit();
        // Includes the time the user needs for confirmation dialogs.
        Timings.Add('headerApplyDuration', Format(CurrentDateTime() - PhaseStartTime));

        // Both line phases run through Codeunit.Run, so the diagnostics are downloaded even when they fail.
        if OCRClient.Run() then begin
            Lines := OCRClient.GetExtractedLines();
            Timings.Add('linesExtracted', Format(CurrentDateTime() - StartTime));
            PhaseStartTime := CurrentDateTime();
            OCRApply.SetLinesToApply(WarehouseReceiptNo, Lines);
            if OCRApply.Run() then
                Timings.Add('linesApplyDuration', Format(CurrentDateTime() - PhaseStartTime))
            else
                ErrorText := GetLastErrorText();
        end else begin
            ErrorText := GetLastErrorText();
            OCRClient.Cleanup();
        end;
        Timings.Add('total', Format(CurrentDateTime() - StartTime));
        DownloadResult(WarehouseReceiptNo, Timings, HeaderDocuments, Lines, OCRClient.GetDiagnostics(), ErrorText);
        if ErrorText <> '' then
            Error(ErrorInfo.Create(ErrorText));
    end;

    local procedure DownloadResult(WarehouseReceiptNo: Code[20]; Timings: JsonObject; HeaderDocuments: JsonArray; Lines: JsonArray; Diagnostics: JsonObject; ErrorText: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        Result: JsonObject;
        ResultInStream: InStream;
        ResultOutStream: OutStream;
        DownloadFileName: Text;
    begin
        Result.Add('warehouseReceiptNo', WarehouseReceiptNo);
        if ErrorText <> '' then
            Result.Add('error', ErrorText);
        Result.Add('timings', Timings);
        Result.Add('headerDocuments', HeaderDocuments);
        Result.Add('lines', Lines);
        Result.Add('extraction', Diagnostics);
        TempBlob.CreateOutStream(ResultOutStream, TextEncoding::UTF8);
        Result.WriteTo(ResultOutStream);
        TempBlob.CreateInStream(ResultInStream, TextEncoding::UTF8);
        DownloadFileName := StrSubstNo(DownloadFileNameLbl, WarehouseReceiptNo);
        DownloadFromStream(ResultInStream, '', '', JsonFileFilterLbl, DownloadFileName);
    end;
}
