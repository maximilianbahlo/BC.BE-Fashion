namespace BeTerna.Fashion.Warehouse;

/// <summary>
/// Background session that sends one page request to the model and stores the response or error in the OCR buffer.
/// </summary>
codeunit 5581070 "BET FN Whse. Rcpt. OCR Page"
{
    Access = Internal;
    TableNo = "BET FN Whse. Rcpt. OCR Buffer";
    Permissions = tabledata "BET FN Whse. Rcpt. OCR Buffer" = RM;

    trigger OnRun()
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        StartTime: DateTime;
        ResponseText: Text;
    begin
        // The OCR session deletes the batch after a timeout; nothing is left to report then.
        if not OCRBuffer.Get(Rec."Batch ID", Rec."Page No.") then
            exit;

        StartTime := CurrentDateTime();
        if TryExtractPage(OCRBuffer.GetRequest(), OCRBuffer."File Name", ResponseText) then
            OCRBuffer.SetResponse(ResponseText)
        else
            OCRBuffer."Error Message" := CopyStr(GetLastErrorText(), 1, MaxStrLen(OCRBuffer."Error Message"));
        OCRBuffer.Duration := CurrentDateTime() - StartTime;
        OCRBuffer.Finished := true;
        OCRBuffer.Modify();
    end;

    [TryFunction]
    local procedure TryExtractPage(RequestText: Text; FileName: Text; var ResponseText: Text)
    var
        OCRClient: Codeunit "BET FN Whse. Rcpt. OCR Client";
    begin
        ResponseText := OCRClient.SendExtractionRequest(RequestText, FileName);
    end;
}
