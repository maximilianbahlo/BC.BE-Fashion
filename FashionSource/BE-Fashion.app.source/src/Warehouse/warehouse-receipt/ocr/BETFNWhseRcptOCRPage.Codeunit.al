namespace BeTerna.Fashion.Warehouse;

/// <summary>
/// Background session for one OCR request (header or line batch): sends the request to the model, validates the response,
/// retries up to three times, and stores the response, warning, or error in the OCR buffer.
/// </summary>
codeunit 5581070 "BET FN Whse. Rcpt. OCR Page"
{
    Access = Internal;
    TableNo = "BET FN Whse. Rcpt. OCR Buffer";
    Permissions = tabledata "BET FN Whse. Rcpt. OCR Buffer" = RM;

    var
        AttemptLogLbl: Label 'Attempt %1 (%2): %3', Comment = '%1 = attempt number, %2 = duration, %3 = reason for the retry', Locked = true;

    trigger OnRun()
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        OCRClient: Codeunit "BET FN Whse. Rcpt. OCR Client";
        StartTime: DateTime;
        AttemptStartTime: DateTime;
        AttemptLog: TextBuilder;
        RequestText: Text;
        ResponseText: Text;
        UsableResponseText: Text;
        CoverageWarning: Text;
        ErrorText: Text;
        AttemptError: Text;
        Attempt: Integer;
        Succeeded: Boolean;
    begin
        // The OCR session deletes its requests when it stops; nothing is left to do then.
        if not OCRBuffer.Get(Rec."Batch ID", Rec."Page No.") then
            exit;

        RequestText := OCRBuffer.GetRequest();
        StartTime := CurrentDateTime();
        repeat
            Attempt += 1;
            AttemptStartTime := CurrentDateTime();
            if TryExtract(OCRClient, RequestText, OCRBuffer."File Name", ResponseText) then begin
                if OCRClient.ValidateResponse(OCRBuffer, ResponseText, ErrorText) then begin
                    UsableResponseText := ResponseText;
                    CoverageWarning := OCRClient.CheckRowCoverage(OCRBuffer, ResponseText);
                    Succeeded := CoverageWarning = '';
                    AttemptError := CoverageWarning;
                end else
                    AttemptError := ErrorText;
            end else begin
                ErrorText := GetLastErrorText();
                AttemptError := ErrorText;
            end;
            if not Succeeded then
                AttemptLog.AppendLine(StrSubstNo(AttemptLogLbl, Attempt, CurrentDateTime() - AttemptStartTime, AttemptError));

            if not Succeeded and (Attempt < MaxAttempts()) then begin
                // Also covers rate limits (HTTP 429) of the model deployment.
                Sleep(RetryDelay() * Attempt);
                if not RequestExists(Rec) then
                    exit;
            end;
        until Succeeded or (Attempt >= MaxAttempts());

        SelectLatestVersion(Database::"BET FN Whse. Rcpt. OCR Buffer");
        if not OCRBuffer.Get(Rec."Batch ID", Rec."Page No.") then
            exit;
        if UsableResponseText <> '' then begin
            OCRBuffer.SetResponse(UsableResponseText);
            OCRBuffer.Warning := CopyStr(CoverageWarning, 1, MaxStrLen(OCRBuffer.Warning));
        end else
            OCRBuffer."Error Message" := CopyStr(ErrorText, 1, MaxStrLen(OCRBuffer."Error Message"));
        OCRBuffer."Attempt Log" := CopyStr(AttemptLog.ToText(), 1, MaxStrLen(OCRBuffer."Attempt Log"));
        OCRBuffer.Attempts := Attempt;
        OCRBuffer.Duration := CurrentDateTime() - StartTime;
        OCRBuffer.Finished := true;
        OCRBuffer.Modify();
    end;

    [TryFunction]
    local procedure TryExtract(var OCRClient: Codeunit "BET FN Whse. Rcpt. OCR Client"; RequestText: Text; FileName: Text; var ResponseText: Text)
    begin
        ResponseText := OCRClient.SendExtractionRequest(RequestText, FileName);
    end;

    local procedure RequestExists(OCRRequest: Record "BET FN Whse. Rcpt. OCR Buffer"): Boolean
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
    begin
        OCRBuffer.ReadIsolation(IsolationLevel::ReadCommitted);
        OCRBuffer.SetRange("Batch ID", OCRRequest."Batch ID");
        OCRBuffer.SetRange("Page No.", OCRRequest."Page No.");
        exit(not OCRBuffer.IsEmpty());
    end;

    local procedure MaxAttempts(): Integer
    begin
        exit(3);
    end;

    local procedure RetryDelay(): Integer
    begin
        exit(3000);
    end;
}
