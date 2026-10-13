namespace BeTerna.Fashion.Warehouse;

using Microsoft.Foundation.Attachment;
using Microsoft.Warehouse.Document;
using System.Text;
using System.Utilities;

/// <summary>
/// Entry point of Warehouse Receipt OCR: extracts every PDF/image attachment, applies the result,
/// and downloads the extraction JSON for diagnostics.
/// </summary>
codeunit 5581075 "BET FN Warehouse Receipt OCR"
{
    Access = Internal;

    var
        NoAttachmentErr: Label 'No PDF or image is attached.';
        DownloadFileNameLbl: Label 'Warehouse Receipt %1 OCR.json', Comment = '%1 = warehouse receipt number';
        JsonFileFilterLbl: Label 'JSON files (*.json)|*.json';

    /// <summary>Processes all supported attachments of a warehouse receipt.</summary>
    /// <param name="WarehouseReceiptNo">Warehouse receipt whose attachments are processed.</param>
    procedure SendToOCR(WarehouseReceiptNo: Code[20])
    var
        DocumentAttachment: Record "Document Attachment";
        TempBlob: Codeunit "Temp Blob";
        Base64Convert: Codeunit "Base64 Convert";
        OCRClient: Codeunit "BET FN Whse. Rcpt. OCR Client";
        OCRApply: Codeunit "BET FN Whse. Rcpt. OCR Apply";
        AttachmentResult: JsonObject;
        Timings: JsonObject;
        StartTime: DateTime;
        PageResults: JsonArray;
        AttachmentResults: JsonArray;
        Documents: JsonArray;
        PageResultToken: JsonToken;
        DocumentsToken: JsonToken;
        DocumentToken: JsonToken;
        AttachmentInStream: InStream;
        AttachmentOutStream: OutStream;
    begin
        DocumentAttachment.SetRange("Table ID", Database::"Warehouse Receipt Header");
        DocumentAttachment.SetRange("No.", WarehouseReceiptNo);
        DocumentAttachment.SetFilter("File Extension", '@pdf|@png|@jpg|@jpeg');
        if not DocumentAttachment.FindSet() then
            Error(NoAttachmentErr);

        repeat
            Clear(TempBlob);
            TempBlob.CreateOutStream(AttachmentOutStream);
            DocumentAttachment.ExportToStream(AttachmentOutStream);
            TempBlob.CreateInStream(AttachmentInStream);
            Clear(Timings);
            PageResults := OCRClient.ExtractDocument(Base64Convert.ToBase64(AttachmentInStream), DocumentAttachment."File Name", Timings);

            foreach PageResultToken in PageResults do begin
                PageResultToken.AsObject().Get('documents', DocumentsToken);
                foreach DocumentToken in DocumentsToken.AsArray() do
                    Documents.Add(DocumentToken);
            end;

            Clear(AttachmentResult);
            AttachmentResult.Add('fileName', DocumentAttachment."File Name");
            AttachmentResult.Add('durations', Timings);
            AttachmentResult.Add('pages', PageResults);
            AttachmentResults.Add(AttachmentResult);
        until DocumentAttachment.Next() = 0;

        StartTime := CurrentDateTime();
        OCRApply.Apply(WarehouseReceiptNo, Documents);
        // Includes the time the user needs for confirmation dialogs.
        DownloadResult(WarehouseReceiptNo, AttachmentResults, Format(CurrentDateTime() - StartTime));
    end;

    local procedure DownloadResult(WarehouseReceiptNo: Code[20]; AttachmentResults: JsonArray; ApplyDuration: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        Result: JsonObject;
        ResultInStream: InStream;
        ResultOutStream: OutStream;
        DownloadFileName: Text;
    begin
        Result.Add('warehouseReceiptNo', WarehouseReceiptNo);
        Result.Add('applyDuration', ApplyDuration);
        Result.Add('attachments', AttachmentResults);
        TempBlob.CreateOutStream(ResultOutStream, TextEncoding::UTF8);
        Result.WriteTo(ResultOutStream);
        TempBlob.CreateInStream(ResultInStream, TextEncoding::UTF8);
        DownloadFileName := StrSubstNo(DownloadFileNameLbl, WarehouseReceiptNo);
        DownloadFromStream(ResultInStream, '', '', JsonFileFilterLbl, DownloadFileName);
    end;
}
