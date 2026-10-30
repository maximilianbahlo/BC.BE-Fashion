namespace BeTerna.Fashion.Warehouse;

using BeTerna.Core.AIFoundation.Modules.RawPrompt;
using BeTerna.Core.AIFoundation.Provider.DocumentIntelligence;
using System.Utilities;

/// <summary>
/// Prepares and runs the model requests of one OCR run: one header request per attachment and line batches over the
/// Document Intelligence table rows, all executed in queued background sessions that exchange data through the OCR buffer.
/// </summary>
codeunit 5581067 "BET FN Whse. Rcpt. OCR Client"
{
    Access = Internal;
    Permissions = tabledata "BET FN Whse. Rcpt. OCR Buffer" = RIMD;

    var
        OCRPrompt: Codeunit "BET FN Whse. Rcpt. OCR Prompt";
        AttachmentDiagnostics: JsonArray;
        RequestDiagnostics: JsonArray;
        RowPositions: Dictionary of [Integer, Text];
        StartErrors: Dictionary of [Integer, Text];
        HeaderRequestNos: List of [Integer];
        LineRequestNos: List of [Integer];
        StartQueue: List of [Integer];
        BatchId: Guid;
        LastRequestNo: Integer;
        LastRowId: Integer;
        StartedRequests: Integer;
        ExtractedLines: JsonArray;
        RequestFailedErr: Label 'The request for attachment %1 failed: %2', Comment = '%1 = attachment file name, %2 = technical error';
        InvalidServiceResponseErr: Label 'The OCR service returned an invalid response.';
        InvalidJsonErr: Label 'The model response is not a valid JSON object.';
        MissingPropertyErr: Label 'The model response does not contain the array %1.', Comment = '%1 = property name';
        InvalidLineErr: Label 'The model returned a line that is not an array of %1 values.', Comment = '%1 = number of values';
        InvalidDocumentErr: Label 'The model returned a header document that does not follow the header schema.';
        InvalidQuantityErr: Label 'The model returned a line without a numeric quantity.';
        InvalidRowIdErr: Label 'The model returned a row ID outside the rows %1 to %2 of this batch.', Comment = '%1 = first row ID, %2 = last row ID';
        MissingRowsErr: Label 'The model returned neither items nor a skip entry for the rows %1.', Comment = '%1 = list of row IDs';
        ExtractionFailedErr: Label 'Extraction of %1 failed: %2', Comment = '%1 = request description, %2 = error message';
        ExtractionTimeoutErr: Label 'Extraction of %1 timed out.', Comment = '%1 = request description';
        SessionNotStartedErr: Label 'The background session could not be started.';
        IncompleteRowsQst: Label 'Some table rows were still not extracted completely after several attempts:\%1\Continue with the extracted lines? Missing rows are not received.', Comment = '%1 = one line per affected batch';
        IncompleteRowsErr: Label 'OCR processing was canceled because table rows were not extracted completely.';
        HeaderRequestLbl: Label 'the header of %1', Comment = '%1 = attachment file name';
        RowBatchLbl: Label 'the rows from %1 to %2', Comment = '%1 = position of the first row, %2 = position of the last row';
        PageRequestLbl: Label 'page %2 of %1', Comment = '%1 = attachment file name, %2 = page number';
        RowPositionLbl: Label '%1, page %2, table row %3', Comment = '%1 = attachment file name, %2 = page number, %3 = table row';
        PageLinePositionLbl: Label '%1, page %2, line %3', Comment = '%1 = attachment file name, %2 = page number, %3 = line number';
        IncompleteRowsLineLbl: Label '%1: %2', Locked = true;
        SelectedMarkTok: Label ':selected:', Locked = true;
        BuildTok: Label '2026-10-30.2 shipment-from-document-no', Locked = true;
        UnselectedMarkTok: Label ':unselected:', Locked = true;

    // Runs WaitForLines on this instance, so the OCR session can catch an error and still download the diagnostics.
    trigger OnRun()
    begin
        Clear(ExtractedLines);
        WaitForLines(ExtractedLines);
    end;

    /// <summary>Gets the lines collected by the last OnRun.</summary>
    /// <returns>One object per extracted item.</returns>
    procedure GetExtractedLines(): JsonArray
    begin
        exit(ExtractedLines);
    end;

    #region Run
    /// <summary>Starts a new OCR run and removes requests left behind by runs that were aborted by an error.</summary>
    procedure StartRun()
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
    begin
        // Background sessions of aborted runs stop as soon as their request rows are gone.
        OCRBuffer.SetFilter(SystemCreatedAt, '<%1', CurrentDateTime() - StaleRequestAge());
        if not OCRBuffer.IsEmpty() then begin
            OCRBuffer.DeleteAll();
            // Not kept open across the Document Intelligence calls that follow.
            Commit();
        end;
        BatchId := CreateGuid();
    end;

    /// <summary>
    /// Analyzes the layout of one attachment and queues its header request and line requests in the OCR buffer.
    /// Rows of item tables are numbered and split into batches; pages without an item table get one page request.
    /// </summary>
    /// <param name="Base64Data">Base64-encoded attachment content.</param>
    /// <param name="FileName">Attachment file name.</param>
    procedure AddAttachment(Base64Data: Text; FileName: Text)
    var
        DocumentIntelligence: Codeunit "AIF Document Intelligence";
        AnalyzeResult: JsonObject;
        Diagnostics: JsonObject;
        Pages: JsonArray;
        Tables: JsonArray;
        TableInfos: JsonArray;
        PagesToken: JsonToken;
        TablesToken: JsonToken;
        StartTime: DateTime;
        AttachmentNo: Integer;
        FirstRowId: Integer;
        FirstRequestNo: Integer;
        BatchSize: Integer;
    begin
        AttachmentNo := AttachmentDiagnostics.Count() + 1;
        StartTime := CurrentDateTime();
        AnalyzeResult := DocumentIntelligence.AnalyzeLayout(Base64Data);
        Diagnostics.Add('fileName', FileName);
        Diagnostics.Add('layoutDuration', Format(CurrentDateTime() - StartTime));
        if not AnalyzeResult.Get('pages', PagesToken) then
            Error(InvalidServiceResponseErr);
        Pages := PagesToken.AsArray();
        if AnalyzeResult.Get('tables', TablesToken) then
            Tables := TablesToken.AsArray();

        TableInfos := PrepareTables(Tables);
        FirstRowId := LastRowId + 1;
        FirstRequestNo := LastRequestNo + 1;
        InsertRequest(AttachmentNo, FileName, true, 0, 0, 0, OCRPrompt.BuildHeaderRequest(FileName, Pages.Count(), BuildHeaderEvidence(Pages, TableInfos)));
        BatchSize := GetLineBatchSize(CountBatchRows(TableInfos));
        AddTableRowBatches(AttachmentNo, FileName, TableInfos, BatchSize);
        AddPageRequests(AttachmentNo, FileName, Pages, TableInfos);

        Diagnostics.Add('pageCount', Pages.Count());
        Diagnostics.Add('lineBatchSize', BatchSize);
        Diagnostics.Add('tableRowCount', LastRowId - FirstRowId + 1);
        Diagnostics.Add('requestCount', LastRequestNo - FirstRequestNo + 1);
        Diagnostics.Add('tables', BuildTableDiagnostics(TableInfos));
        AttachmentDiagnostics.Add(Diagnostics);
    end;

    /// <summary>Commits the queued requests and starts their background sessions, header requests first.</summary>
    procedure StartRequests()
    begin
        // Background sessions only see committed rows; nothing else has been written in this transaction yet.
        Commit();
        StartQueue.AddRange(HeaderRequestNos);
        StartQueue.AddRange(LineRequestNos);
        StartPendingSessions();
    end;

    /// <summary>Waits for the header requests of all attachments; the line requests keep running in the background.</summary>
    /// <param name="HeaderDocuments">Returns the extracted documents of all attachments, following the header schema.</param>
    procedure WaitForHeaders(var HeaderDocuments: JsonArray)
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        ResponseObject: JsonObject;
        DocumentsToken: JsonToken;
        DocumentToken: JsonToken;
        RequestNo: Integer;
    begin
        WaitForRequests(HeaderRequestNos);
        foreach RequestNo in HeaderRequestNos do begin
            ResponseObject := ReadResult(RequestNo, OCRBuffer);
            ResponseObject.Get('documents', DocumentsToken);
            foreach DocumentToken in DocumentsToken.AsArray() do
                HeaderDocuments.Add(DocumentToken);
        end;
    end;

    /// <summary>
    /// Waits for all line requests, converts their positional line arrays into line objects, and removes the run from the buffer.
    /// Asks for confirmation when rows are still not covered after the retries of their background session.
    /// </summary>
    /// <param name="Lines">Returns one object per extracted item with sourcePosition, identifiers, and quantity.</param>
    procedure WaitForLines(var Lines: JsonArray)
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        ConfirmManagement: Codeunit "Confirm Management";
        ResponseObject: JsonObject;
        IncompleteRows: TextBuilder;
        RequestNo: Integer;
    begin
        WaitForRequests(LineRequestNos);
        foreach RequestNo in LineRequestNos do begin
            ResponseObject := ReadResult(RequestNo, OCRBuffer);
            AddLines(OCRBuffer, ResponseObject, Lines);
            if OCRBuffer.Warning <> '' then
                IncompleteRows.AppendLine(StrSubstNo(IncompleteRowsLineLbl, DescribeRequest(OCRBuffer), OCRBuffer.Warning));
        end;
        Cleanup();

        if IncompleteRows.Length() > 0 then
            if not ConfirmManagement.GetResponse(StrSubstNo(IncompleteRowsQst, IncompleteRows.ToText()), false) then
                Error(IncompleteRowsErr);
    end;

    /// <summary>Removes all requests of this run from the buffer and commits; running sessions of the run then stop.</summary>
    procedure Cleanup()
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
    begin
        OCRBuffer.SetRange("Batch ID", BatchId);
        OCRBuffer.DeleteAll();
        Commit();
    end;

    /// <summary>Gets the run diagnostics: batch size, layout durations per attachment, and duration, attempts, and response per request.</summary>
    /// <returns>The diagnostics object for the downloaded OCR JSON.</returns>
    procedure GetDiagnostics(): JsonObject
    var
        Diagnostics: JsonObject;
    begin
        // Identifies the published code in the downloaded JSON; increase with every behavioral change.
        Diagnostics.Add('build', BuildTok);
        Diagnostics.Add('requestCount', LastRequestNo);
        Diagnostics.Add('tableRowCount', LastRowId);
        Diagnostics.Add('attachments', AttachmentDiagnostics);
        Diagnostics.Add('requests', RequestDiagnostics);
        exit(Diagnostics);
    end;
    #endregion Run

    #region Requests
    /// <summary>Sends one prepared request through AI Foundation; called from the background request sessions.</summary>
    /// <param name="RequestText">Serialized system prompt and user message.</param>
    /// <param name="FileName">Attachment file name used in error messages.</param>
    /// <returns>The JSON text produced by the model.</returns>
    procedure SendExtractionRequest(RequestText: Text; FileName: Text): Text
    var
        RawPrompt: Codeunit "AIF Raw Prompt";
        RequestJson: JsonObject;
        SystemPromptToken: JsonToken;
        UserMessageToken: JsonToken;
        ResultText: Text;
    begin
        if not RequestJson.ReadFrom(RequestText) then
            Error(InvalidServiceResponseErr);
        if not RequestJson.Get('systemPrompt', SystemPromptToken) then
            Error(InvalidServiceResponseErr);
        if not RequestJson.Get('userMessage', UserMessageToken) then
            Error(InvalidServiceResponseErr);

        RawPrompt.Reset();
        RawPrompt.SetSystemPrompt(SystemPromptToken.AsValue().AsText());
        RawPrompt.SetUserMessage(UserMessageToken.AsValue().AsText());
        RawPrompt.SetJsonMode(true);
        if not RawPrompt.Generate(ResultText) then
            Error(RequestFailedErr, FileName, RawPrompt.GetLastErrorMessage());
        exit(ResultText);
    end;

    /// <summary>Checks the structure of a model response; called from the background request sessions before a retry decision.</summary>
    /// <param name="OCRBuffer">Request that produced the response.</param>
    /// <param name="ResponseText">Model response.</param>
    /// <param name="ErrorText">Returns the reason when the response is not usable.</param>
    /// <returns>True when the response can be processed.</returns>
    procedure ValidateResponse(OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer"; ResponseText: Text; var ErrorText: Text): Boolean
    var
        ResponseObject: JsonObject;
        LinesToken: JsonToken;
        LineToken: JsonToken;
        ValueToken: JsonToken;
        Quantity: Decimal;
        RowId: Integer;
        LineColumnCount: Integer;
    begin
        ErrorText := '';
        if not ResponseObject.ReadFrom(ResponseText) then
            exit(SetError(ErrorText, InvalidJsonErr));
        if OCRBuffer."Request Type" = OCRBuffer."Request Type"::Header then begin
            if not GetArrayProperty(ResponseObject, 'documents', LinesToken) then
                exit(SetError(ErrorText, StrSubstNo(MissingPropertyErr, 'documents')));
            foreach LineToken in LinesToken.AsArray() do begin
                if not LineToken.IsObject() then
                    exit(SetError(ErrorText, InvalidDocumentErr));
                if LineToken.AsObject().Get('purchaseOrderNumbers', ValueToken) then
                    if not ValueToken.IsArray() then
                        exit(SetError(ErrorText, InvalidDocumentErr));
                if LineToken.AsObject().Get('printedTotalQuantity', ValueToken) then
                    if not IsNullOrDecimal(ValueToken) then
                        exit(SetError(ErrorText, InvalidDocumentErr));
            end;
            exit(true);
        end;

        if not GetArrayProperty(ResponseObject, 'lines', LinesToken) then
            exit(SetError(ErrorText, StrSubstNo(MissingPropertyErr, 'lines')));
        LineColumnCount := OCRPrompt.GetLineColumns().Count();
        foreach LineToken in LinesToken.AsArray() do begin
            if not LineToken.IsArray() then
                exit(SetError(ErrorText, StrSubstNo(InvalidLineErr, LineColumnCount)));
            if LineToken.AsArray().Count() <> LineColumnCount then
                exit(SetError(ErrorText, StrSubstNo(InvalidLineErr, LineColumnCount)));
            foreach ValueToken in LineToken.AsArray() do
                if not ValueToken.IsValue() then
                    exit(SetError(ErrorText, StrSubstNo(InvalidLineErr, LineColumnCount)));
            LineToken.AsArray().Get(LineColumnCount - 1, ValueToken);
            if not TryGetDecimal(ValueToken, Quantity) then
                exit(SetError(ErrorText, InvalidQuantityErr));
            if OCRBuffer."First Row ID" <> 0 then begin
                LineToken.AsArray().Get(0, ValueToken);
                if not IsRowIdOfBatch(OCRBuffer, ValueToken, RowId) then
                    exit(SetError(ErrorText, StrSubstNo(InvalidRowIdErr, OCRBuffer."First Row ID", OCRBuffer."Last Row ID")));
            end;
        end;

        if OCRBuffer."First Row ID" = 0 then
            exit(true);
        if not GetArrayProperty(ResponseObject, 'skippedRowIds', LinesToken) then
            exit(SetError(ErrorText, StrSubstNo(MissingPropertyErr, 'skippedRowIds')));
        foreach ValueToken in LinesToken.AsArray() do
            if not IsRowIdOfBatch(OCRBuffer, ValueToken, RowId) then
                exit(SetError(ErrorText, StrSubstNo(InvalidRowIdErr, OCRBuffer."First Row ID", OCRBuffer."Last Row ID")));
        exit(true);
    end;

    /// <summary>Checks that a structurally valid line batch response returns every row of the batch as item or skipped row.</summary>
    /// <param name="OCRBuffer">Line batch request that produced the response.</param>
    /// <param name="ResponseText">Model response that passed ValidateResponse.</param>
    /// <returns>An empty text when every row is covered; otherwise the description of the missing rows.</returns>
    procedure CheckRowCoverage(OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer"; ResponseText: Text): Text
    var
        ResponseObject: JsonObject;
        PropertyToken: JsonToken;
        LineToken: JsonToken;
        ValueToken: JsonToken;
        CoveredRowIds: List of [Integer];
        MissingRowIds: TextBuilder;
        RowId: Integer;
        MissingRowCount: Integer;
    begin
        if OCRBuffer."First Row ID" = 0 then
            exit('');
        ResponseObject.ReadFrom(ResponseText);
        ResponseObject.Get('lines', PropertyToken);
        foreach LineToken in PropertyToken.AsArray() do begin
            LineToken.AsArray().Get(0, ValueToken);
            if IsRowIdOfBatch(OCRBuffer, ValueToken, RowId) then
                CoveredRowIds.Add(RowId);
        end;
        ResponseObject.Get('skippedRowIds', PropertyToken);
        foreach ValueToken in PropertyToken.AsArray() do
            if IsRowIdOfBatch(OCRBuffer, ValueToken, RowId) then
                CoveredRowIds.Add(RowId);

        for RowId := OCRBuffer."First Row ID" to OCRBuffer."Last Row ID" do
            if not CoveredRowIds.Contains(RowId) then begin
                MissingRowCount += 1;
                if MissingRowCount <= 20 then begin
                    if MissingRowIds.Length() > 0 then
                        MissingRowIds.Append(', ');
                    MissingRowIds.Append(Format(RowId, 0, 9));
                end;
            end;
        if MissingRowCount = 0 then
            exit('');
        if MissingRowCount > 20 then
            MissingRowIds.Append(', ...');
        exit(StrSubstNo(MissingRowsErr, MissingRowIds.ToText()));
    end;

    local procedure InsertRequest(AttachmentNo: Integer; FileName: Text; IsHeader: Boolean; SourcePage: Integer; FirstRowId: Integer; ToRowId: Integer; Request: JsonObject)
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        RequestText: Text;
    begin
        LastRequestNo += 1;
        Request.WriteTo(RequestText);
        OCRBuffer.Init();
        OCRBuffer."Batch ID" := BatchId;
        OCRBuffer."Page No." := LastRequestNo;
        if IsHeader then
            OCRBuffer."Request Type" := OCRBuffer."Request Type"::Header
        else
            OCRBuffer."Request Type" := OCRBuffer."Request Type"::"Line Batch";
        OCRBuffer."Attachment No." := AttachmentNo;
        OCRBuffer."File Name" := CopyStr(FileName, 1, MaxStrLen(OCRBuffer."File Name"));
        OCRBuffer."Source Page" := SourcePage;
        OCRBuffer."First Row ID" := FirstRowId;
        OCRBuffer."Last Row ID" := ToRowId;
        OCRBuffer.SetRequest(RequestText);
        OCRBuffer.Insert();
        if IsHeader then
            HeaderRequestNos.Add(LastRequestNo)
        else
            LineRequestNos.Add(LastRequestNo);
    end;

    // Business Central runs at most 5 child sessions per session at a time and queues the others (max. 100 queued).
    local procedure StartPendingSessions()
    var
        FinishedRequests: Integer;
    begin
        FinishedRequests := CountFinishedRequests(StartQueue);
        while (StartedRequests < StartQueue.Count()) and (StartedRequests - FinishedRequests < MaxQueuedSessions()) do begin
            StartedRequests += 1;
            StartRequestSession(StartQueue.Get(StartedRequests));
        end;
    end;

    local procedure StartRequestSession(RequestNo: Integer)
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        SessionId: Integer;
    begin
        OCRBuffer.Get(BatchId, RequestNo);
        if not StartSession(SessionId, Codeunit::"BET FN Whse. Rcpt. OCR Page", CompanyName(), OCRBuffer, SessionTimeout()) then
            StartErrors.Add(RequestNo, SessionNotStartedErr);
    end;

    // Waits as long as requests of the run keep finishing; only a stalled run times out.
    local procedure WaitForRequests(RequestNos: List of [Integer])
    var
        Deadline: DateTime;
        FinishedRequests: Integer;
        LastFinishedRequests: Integer;
    begin
        LastFinishedRequests := -1;
        repeat
            StartPendingSessions();
            FinishedRequests := CountFinishedRequests(StartQueue);
            if FinishedRequests <> LastFinishedRequests then begin
                LastFinishedRequests := FinishedRequests;
                Deadline := CurrentDateTime() + StallTimeout();
            end;
            if CountFinishedRequests(RequestNos) = RequestNos.Count() then
                exit;
            Sleep(500);
        until CurrentDateTime() > Deadline;
    end;

    local procedure CountFinishedRequests(RequestNos: List of [Integer]): Integer
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        RequestNo: Integer;
        FinishedRequests: Integer;
    begin
        OCRBuffer.ReadIsolation(IsolationLevel::ReadCommitted);
        OCRBuffer.SetLoadFields("Batch ID", "Page No.", Finished);
        OCRBuffer.SetRange("Batch ID", BatchId);
        OCRBuffer.SetRange(Finished, true);
        if OCRBuffer.FindSet() then
            repeat
                if RequestNos.Contains(OCRBuffer."Page No.") then
                    FinishedRequests += 1;
            until OCRBuffer.Next() = 0;
        foreach RequestNo in StartErrors.Keys() do
            if RequestNos.Contains(RequestNo) then
                FinishedRequests += 1;
        exit(FinishedRequests);
    end;

    // Returns the parsed response; a failed, unfinished, or invalid request removes the run and stops processing.
    local procedure ReadResult(RequestNo: Integer; var OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer"): JsonObject
    var
        ResponseObject: JsonObject;
        RequestDiagnostic: JsonObject;
        ErrorText: Text;
        StartError: Text;
    begin
        SelectLatestVersion(Database::"BET FN Whse. Rcpt. OCR Buffer");
        OCRBuffer.Get(BatchId, RequestNo);
        if StartErrors.Get(RequestNo, StartError) then
            ErrorText := StrSubstNo(ExtractionFailedErr, DescribeRequest(OCRBuffer), StartError)
        else
            if not OCRBuffer.Finished then
                ErrorText := StrSubstNo(ExtractionTimeoutErr, DescribeRequest(OCRBuffer))
            else
                if OCRBuffer."Error Message" <> '' then
                    ErrorText := StrSubstNo(ExtractionFailedErr, DescribeRequest(OCRBuffer), OCRBuffer."Error Message")
                else
                    if not ResponseObject.ReadFrom(OCRBuffer.GetResponse()) then
                        ErrorText := StrSubstNo(ExtractionFailedErr, DescribeRequest(OCRBuffer), InvalidJsonErr);

        RequestDiagnostic.Add('requestNo', RequestNo);
        RequestDiagnostic.Add('attachmentNo', OCRBuffer."Attachment No.");
        RequestDiagnostic.Add('type', Format(OCRBuffer."Request Type"));
        RequestDiagnostic.Add('sourcePage', OCRBuffer."Source Page");
        RequestDiagnostic.Add('firstRowId', OCRBuffer."First Row ID");
        RequestDiagnostic.Add('lastRowId', OCRBuffer."Last Row ID");
        RequestDiagnostic.Add('attempts', OCRBuffer.Attempts);
        RequestDiagnostic.Add('duration', Format(OCRBuffer.Duration));
        if OCRBuffer.Warning <> '' then
            RequestDiagnostic.Add('warning', OCRBuffer.Warning);
        if OCRBuffer."Attempt Log" <> '' then
            RequestDiagnostic.Add('attemptLog', OCRBuffer."Attempt Log");
        if ErrorText <> '' then
            RequestDiagnostic.Add('error', ErrorText)
        else
            RequestDiagnostic.Add('response', ResponseObject);
        RequestDiagnostics.Add(RequestDiagnostic);

        if ErrorText <> '' then begin
            Cleanup();
            Error(ErrorInfo.Create(ErrorText));
        end;
        exit(ResponseObject);
    end;

    // Converts the positional line arrays into the line objects expected by the apply codeunit.
    local procedure AddLines(OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer"; ResponseObject: JsonObject; var Lines: JsonArray)
    var
        LineColumns: List of [Text];
        LinesToken: JsonToken;
        LineToken: JsonToken;
        LineNo: Integer;
    begin
        LineColumns := OCRPrompt.GetLineColumns();
        ResponseObject.Get('lines', LinesToken);
        foreach LineToken in LinesToken.AsArray() do begin
            LineNo += 1;
            Lines.Add(BuildLineObject(OCRBuffer, LineToken.AsArray(), LineColumns, LineNo));
        end;
    end;

    // The first value is the row ID and the last value the quantity; all values in between are identifiers.
    local procedure BuildLineObject(OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer"; Values: JsonArray; LineColumns: List of [Text]; LineNo: Integer): JsonObject
    var
        LineObject: JsonObject;
        ValueToken: JsonToken;
        Quantity: Decimal;
        RowId: Integer;
        ColumnNo: Integer;
    begin
        Values.Get(0, ValueToken);
        if IsRowIdOfBatch(OCRBuffer, ValueToken, RowId) then
            LineObject.Add('sourcePosition', RowPositions.Get(RowId))
        else
            LineObject.Add('sourcePosition', StrSubstNo(PageLinePositionLbl, OCRBuffer."File Name", OCRBuffer."Source Page", LineNo));
        for ColumnNo := 2 to LineColumns.Count() - 1 do
            LineObject.Add(LineColumns.Get(ColumnNo), GetArrayText(Values, ColumnNo - 1));
        Values.Get(LineColumns.Count() - 1, ValueToken);
        if TryGetDecimal(ValueToken, Quantity) then
            LineObject.Add(LineColumns.Get(LineColumns.Count()), Quantity);
        exit(LineObject);
    end;

    local procedure DescribeRequest(OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer"): Text
    begin
        if OCRBuffer."Request Type" = OCRBuffer."Request Type"::Header then
            exit(StrSubstNo(HeaderRequestLbl, OCRBuffer."File Name"));
        if OCRBuffer."First Row ID" <> 0 then
            exit(StrSubstNo(RowBatchLbl, RowPositions.Get(OCRBuffer."First Row ID"), RowPositions.Get(OCRBuffer."Last Row ID")));
        exit(StrSubstNo(PageRequestLbl, OCRBuffer."File Name", OCRBuffer."Source Page"));
    end;

    local procedure IsRowIdOfBatch(OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer"; ValueToken: JsonToken; var RowId: Integer): Boolean
    begin
        if OCRBuffer."First Row ID" = 0 then
            exit(false);
        if not TryGetInteger(ValueToken, RowId) then
            exit(false);
        exit((RowId >= OCRBuffer."First Row ID") and (RowId <= OCRBuffer."Last Row ID"));
    end;
    #endregion Requests

    #region Evidence
    // Reduces every detected table to its page, column headers, and non-empty data rows with cell texts in column order.
    local procedure PrepareTables(Tables: JsonArray): JsonArray
    var
        TableInfos: JsonArray;
        PreviousColumns: JsonArray;
        TableToken: JsonToken;
        ItemTableColumnsText: Text;
        ColumnsText: Text;
        UseColumnHeaders: Boolean;
        ItemTable: Boolean;
        PreviousIsItemTable: Boolean;
    begin
        foreach TableToken in Tables do
            TableInfos.Add(PrepareTable(TableToken.AsObject(), PreviousColumns));

        // Item tables have detected column headers (Nr., Beschreibung, Menge, ...); label/value forms such as the repeated
        // "Bestellnr./Kred.-Nr." block do not, and their label column ("Bestellnr.:") excludes them in any case. A table without
        // headers continues the previous item table when it inherited its columns, even with only one row on the last page, or
        // when it directly follows an item table: a section heading inside the table often splits it with another column count.
        // Only without any detected headers the row count decides.
        foreach TableToken in TableInfos do
            if HasColumnHeaders(TableToken.AsObject()) and not GetBoolean(TableToken.AsObject(), 'isForm') then
                UseColumnHeaders := true;
        foreach TableToken in TableInfos do begin
            ColumnsText := GetText(TableToken.AsObject(), 'columnsText');
            if (GetArray(TableToken.AsObject(), 'columns').Count() < MinItemTableColumns()) or GetBoolean(TableToken.AsObject(), 'isForm') then
                ItemTable := false
            else
                if UseColumnHeaders then
                    ItemTable :=
                        HasColumnHeaders(TableToken.AsObject()) or
                        PreviousIsItemTable or
                        ((ItemTableColumnsText <> '') and (ColumnsText = ItemTableColumnsText))
                else
                    ItemTable := GetArray(TableToken.AsObject(), 'rows').Count() >= MinItemTableRows();
            if ItemTable then
                ItemTableColumnsText := ColumnsText;
            PreviousIsItemTable := ItemTable;
            TableToken.AsObject().Add('isItemTable', ItemTable);
        end;
        exit(TableInfos);
    end;

    // A label/value form has a column whose filled cells mostly end with a colon, for example "Bestellnr.:" or "Kred.-Nr.:".
    local procedure IsFormTable(DataRows: JsonArray; ColumnCount: Integer): Boolean
    var
        RowToken: JsonToken;
        CellToken: JsonToken;
        CellText: Text;
        ColumnIndex: Integer;
        FilledCells: Integer;
        LabelCells: Integer;
    begin
        for ColumnIndex := 0 to ColumnCount - 1 do begin
            FilledCells := 0;
            LabelCells := 0;
            foreach RowToken in DataRows do
                if GetArray(RowToken.AsObject(), 'cells').Get(ColumnIndex, CellToken) then begin
                    CellText := CellToken.AsValue().AsText().Trim();
                    if CellText <> '' then begin
                        FilledCells += 1;
                        if CellText.EndsWith(':') then
                            LabelCells += 1;
                    end;
                end;
            if (LabelCells >= 2) and (LabelCells * 2 > FilledCells) then
                exit(true);
        end;
        exit(false);
    end;

    local procedure BuildTableDiagnostics(TableInfos: JsonArray): JsonArray
    var
        TableDiagnostics: JsonArray;
        TableDiagnostic: JsonObject;
        TableToken: JsonToken;
    begin
        foreach TableToken in TableInfos do begin
            Clear(TableDiagnostic);
            TableDiagnostic.Add('pageNumber', GetInteger(TableToken.AsObject(), 'pageNumber'));
            TableDiagnostic.Add('columns', GetArray(TableToken.AsObject(), 'columns').Count());
            TableDiagnostic.Add('rows', GetArray(TableToken.AsObject(), 'rows').Count());
            TableDiagnostic.Add('hasColumnHeaders', HasColumnHeaders(TableToken.AsObject()));
            TableDiagnostic.Add('isForm', GetBoolean(TableToken.AsObject(), 'isForm'));
            TableDiagnostic.Add('isItemTable', IsItemTable(TableToken.AsObject()));
            TableDiagnostics.Add(TableDiagnostic);
        end;
        exit(TableDiagnostics);
    end;

    local procedure GetBoolean(JsonObject: JsonObject; PropertyName: Text): Boolean
    var
        ValueToken: JsonToken;
    begin
        if not JsonObject.Get(PropertyName, ValueToken) then
            exit(false);
        exit(ValueToken.AsValue().AsBoolean());
    end;

    local procedure HasColumnHeaders(TableInfo: JsonObject): Boolean
    begin
        exit(GetBoolean(TableInfo, 'hasColumnHeaders'));
    end;

    local procedure PrepareTable(TableObject: JsonObject; var PreviousColumns: JsonArray): JsonObject
    var
        TableInfo: JsonObject;
        Columns: JsonArray;
        DataRows: JsonArray;
        Cells: JsonArray;
        CellsToken: JsonToken;
        CellToken: JsonToken;
        SpansToken: JsonToken;
        CellTexts: Dictionary of [Text, Text];
        RowPageNumbers: Dictionary of [Integer, Integer];
        HeaderRowIndexes: List of [Integer];
        ColumnsText: Text;
        TablePageNumber: Integer;
        RowPageNumber: Integer;
        RowCount: Integer;
        ColumnCount: Integer;
        RowIndex: Integer;
        ColumnIndex: Integer;
        HasContent: Boolean;
    begin
        RowCount := GetInteger(TableObject, 'rowCount');
        ColumnCount := GetInteger(TableObject, 'columnCount');
        TablePageNumber := GetPageNumber(TableObject);
        if TableObject.Get('cells', CellsToken) then
            foreach CellToken in CellsToken.AsArray() do begin
                RowIndex := GetInteger(CellToken.AsObject(), 'rowIndex');
                ColumnIndex := GetInteger(CellToken.AsObject(), 'columnIndex');
                CellTexts.Set(CellKey(RowIndex, ColumnIndex), GetContent(CellToken.AsObject()));
                if (GetText(CellToken.AsObject(), 'kind') = 'columnHeader') and not HeaderRowIndexes.Contains(RowIndex) then
                    HeaderRowIndexes.Add(RowIndex);
                // A table can continue on the next page; each row keeps the page of its cells.
                if not RowPageNumbers.ContainsKey(RowIndex) then
                    if GetPageNumber(CellToken.AsObject()) <> 0 then
                        RowPageNumbers.Add(RowIndex, GetPageNumber(CellToken.AsObject()));
            end;

        // Continuation tables on later pages often repeat no header row.
        if (HeaderRowIndexes.Count() = 0) and (PreviousColumns.Count() = ColumnCount) then
            Columns := PreviousColumns
        else begin
            Columns := BuildColumns(CellTexts, HeaderRowIndexes, ColumnCount);
            if HeaderRowIndexes.Count() > 0 then
                PreviousColumns := Columns;
        end;

        for RowIndex := 0 to RowCount - 1 do
            if not HeaderRowIndexes.Contains(RowIndex) then begin
                Cells := BuildRowCells(CellTexts, RowIndex, ColumnCount, HasContent);
                if HasContent then begin
                    if not RowPageNumbers.Get(RowIndex, RowPageNumber) then
                        RowPageNumber := TablePageNumber;
                    DataRows.Add(BuildDataRow('rowIndex', RowIndex, RowPageNumber, Cells.AsToken()));
                end;
            end;

        Columns.WriteTo(ColumnsText);
        TableInfo.Add('pageNumber', TablePageNumber);
        TableInfo.Add('pageNumbers', GetRowPageNumbers(DataRows, TablePageNumber));
        TableInfo.Add('columns', Columns);
        TableInfo.Add('columnsText', ColumnsText);
        TableInfo.Add('hasColumnHeaders', HeaderRowIndexes.Count() > 0);
        TableInfo.Add('isForm', IsFormTable(DataRows, ColumnCount));
        TableInfo.Add('rows', DataRows);
        if TableObject.Get('spans', SpansToken) then
            TableInfo.Add('spans', SpansToken);
        exit(TableInfo);
    end;

    local procedure GetRowPageNumbers(DataRows: JsonArray; TablePageNumber: Integer): JsonArray
    var
        PageNumbers: JsonArray;
        RowToken: JsonToken;
        DistinctPageNumbers: List of [Integer];
        PageNumber: Integer;
    begin
        DistinctPageNumbers.Add(TablePageNumber);
        foreach RowToken in DataRows do begin
            PageNumber := GetInteger(RowToken.AsObject(), 'pageNumber');
            if not DistinctPageNumbers.Contains(PageNumber) then
                DistinctPageNumbers.Add(PageNumber);
        end;
        foreach PageNumber in DistinctPageNumbers do
            PageNumbers.Add(PageNumber);
        exit(PageNumbers);
    end;

    local procedure BuildColumns(CellTexts: Dictionary of [Text, Text]; HeaderRowIndexes: List of [Integer]; ColumnCount: Integer): JsonArray
    var
        Columns: JsonArray;
        ColumnHeader: TextBuilder;
        CellText: Text;
        HeaderRowIndex: Integer;
        ColumnIndex: Integer;
    begin
        for ColumnIndex := 0 to ColumnCount - 1 do begin
            Clear(ColumnHeader);
            foreach HeaderRowIndex in HeaderRowIndexes do
                if CellTexts.Get(CellKey(HeaderRowIndex, ColumnIndex), CellText) then
                    if CellText <> '' then begin
                        if ColumnHeader.Length() > 0 then
                            ColumnHeader.Append(' / ');
                        ColumnHeader.Append(CellText);
                    end;
            Columns.Add(ColumnHeader.ToText());
        end;
        exit(Columns);
    end;

    local procedure BuildRowCells(CellTexts: Dictionary of [Text, Text]; RowIndex: Integer; ColumnCount: Integer; var HasContent: Boolean): JsonArray
    var
        Cells: JsonArray;
        CellText: Text;
        ColumnIndex: Integer;
    begin
        HasContent := false;
        for ColumnIndex := 0 to ColumnCount - 1 do begin
            if not CellTexts.Get(CellKey(RowIndex, ColumnIndex), CellText) then
                CellText := '';
            if CellText <> '' then
                HasContent := true;
            Cells.Add(CellText);
        end;
        exit(Cells);
    end;

    local procedure BuildDataRow(KeyName: Text; KeyValue: Integer; PageNumber: Integer; Cells: JsonToken): JsonObject
    var
        DataRow: JsonObject;
    begin
        DataRow.Add(KeyName, KeyValue);
        if PageNumber <> 0 then
            DataRow.Add('pageNumber', PageNumber);
        DataRow.Add('cells', Cells);
        exit(DataRow);
    end;

    local procedure CellKey(RowIndex: Integer; ColumnIndex: Integer): Text
    begin
        exit(Format(RowIndex, 0, 9) + ':' + Format(ColumnIndex, 0, 9));
    end;

    // Item table rows go to the line batches; their last rows stay in because printed totals often close the table.
    local procedure BuildHeaderEvidence(Pages: JsonArray; TableInfos: JsonArray): Text
    var
        Evidence: JsonObject;
        PageEvidences: JsonArray;
        Tables: JsonArray;
        ItemTables: JsonArray;
        PageToken: JsonToken;
        TableToken: JsonToken;
        ItemTableSpanStarts: List of [Integer];
        ItemTableSpanEnds: List of [Integer];
        EvidenceText: Text;
    begin
        CollectItemTableSpans(TableInfos, ItemTableSpanStarts, ItemTableSpanEnds);
        foreach PageToken in Pages do
            PageEvidences.Add(BuildPageText(PageToken.AsObject(), ItemTableSpanStarts, ItemTableSpanEnds));

        foreach TableToken in TableInfos do
            if IsItemTable(TableToken.AsObject()) then
                ItemTables.Add(CompactTable(TableToken.AsObject(), ItemTableTailRows()))
            else
                Tables.Add(CompactTable(TableToken.AsObject(), 0));

        Evidence.Add('pages', PageEvidences);
        Evidence.Add('tables', Tables);
        Evidence.Add('itemTables', ItemTables);
        Evidence.WriteTo(EvidenceText);
        exit(EvidenceText);
    end;

    local procedure BuildPageText(PageObject: JsonObject; SpanStarts: List of [Integer]; SpanEnds: List of [Integer]): JsonObject
    var
        PageText: JsonObject;
        LinesToken: JsonToken;
        LineToken: JsonToken;
        Content: TextBuilder;
    begin
        if PageObject.Get('lines', LinesToken) then
            foreach LineToken in LinesToken.AsArray() do
                if not IsInSpans(LineToken.AsObject(), SpanStarts, SpanEnds) then
                    Content.AppendLine(GetContent(LineToken.AsObject()));
        PageText.Add('pageNumber', GetInteger(PageObject, 'pageNumber'));
        PageText.Add('content', Content.ToText());
        exit(PageText);
    end;

    local procedure CollectItemTableSpans(TableInfos: JsonArray; var SpanStarts: List of [Integer]; var SpanEnds: List of [Integer])
    var
        TableToken: JsonToken;
        SpansToken: JsonToken;
        SpanToken: JsonToken;
        Offset: Integer;
    begin
        foreach TableToken in TableInfos do
            if IsItemTable(TableToken.AsObject()) then
                if TableToken.AsObject().Get('spans', SpansToken) then
                    foreach SpanToken in SpansToken.AsArray() do begin
                        Offset := GetInteger(SpanToken.AsObject(), 'offset');
                        SpanStarts.Add(Offset);
                        SpanEnds.Add(Offset + GetInteger(SpanToken.AsObject(), 'length'));
                    end;
    end;

    // Lines without span information are kept, so the header request never loses text.
    local procedure IsInSpans(LineObject: JsonObject; SpanStarts: List of [Integer]; SpanEnds: List of [Integer]): Boolean
    var
        SpansToken: JsonToken;
        SpanToken: JsonToken;
        Offset: Integer;
        SpanNo: Integer;
    begin
        if SpanStarts.Count() = 0 then
            exit(false);
        if not LineObject.Get('spans', SpansToken) then
            exit(false);
        if not SpansToken.AsArray().Get(0, SpanToken) then
            exit(false);
        Offset := GetInteger(SpanToken.AsObject(), 'offset');
        for SpanNo := 1 to SpanStarts.Count() do
            if (Offset >= SpanStarts.Get(SpanNo)) and (Offset < SpanEnds.Get(SpanNo)) then
                exit(true);
        exit(false);
    end;

    // TailRowCount 0 returns all rows; otherwise only the last rows together with the total row count and all section
    // heading rows, so the header request still sees purchase order headings inside large item tables.
    local procedure CompactTable(TableInfo: JsonObject; TailRowCount: Integer): JsonObject
    var
        CompactTableObject: JsonObject;
        Rows: JsonArray;
        CompactRows: JsonArray;
        HeadingRows: JsonArray;
        RowToken: JsonToken;
        CellsToken: JsonToken;
        HeadingText: Text;
        FirstRowNo: Integer;
        RowNo: Integer;
    begin
        Rows := GetArray(TableInfo, 'rows');
        if (TailRowCount > 0) and (Rows.Count() > TailRowCount) then
            FirstRowNo := Rows.Count() - TailRowCount;
        for RowNo := 0 to Rows.Count() - 1 do begin
            Rows.Get(RowNo, RowToken);
            RowToken.AsObject().Get('cells', CellsToken);
            if RowNo >= FirstRowNo then
                CompactRows.Add(CellsToken)
            else begin
                HeadingText := GetHeadingText(CellsToken.AsArray());
                if HeadingText <> '' then
                    HeadingRows.Add(HeadingText);
            end;
        end;

        CompactTableObject.Add('pageNumber', GetInteger(TableInfo, 'pageNumber'));
        CompactTableObject.Add('columns', GetArray(TableInfo, 'columns'));
        if TailRowCount > 0 then begin
            CompactTableObject.Add('rowCount', Rows.Count());
            if HeadingRows.Count() > 0 then
                CompactTableObject.Add('headingRows', HeadingRows);
        end;
        CompactTableObject.Add('rows', CompactRows);
        exit(CompactTableObject);
    end;

    // The rows of all item tables are numbered consecutively and split into batches of BatchSize rows; a batch can span
    // several tables and pages. Other tables (header forms) stay in the header evidence. The model must return every
    // row as item or skipped row. Each batch receives the last section headings printed before its first row, because a
    // heading such as "Bestellung 106047" applies to all following rows, also those of later batches.
    local procedure AddTableRowBatches(AttachmentNo: Integer; FileName: Text; TableInfos: JsonArray; BatchSize: Integer)
    var
        Segments: JsonArray;
        SegmentRows: JsonArray;
        Columns: JsonArray;
        PrecedingHeadings: JsonArray;
        BatchHeadings: JsonArray;
        TableToken: JsonToken;
        RowToken: JsonToken;
        CellsToken: JsonToken;
        HeadingText: Text;
        PageNumber: Integer;
        SegmentPageNumber: Integer;
        FirstRowId: Integer;
        RowsInBatch: Integer;
    begin
        RowsInBatch := 0;
        FirstRowId := 0;
        foreach TableToken in TableInfos do
            if IsItemTable(TableToken.AsObject()) then begin
                Columns := GetArray(TableToken.AsObject(), 'columns');
                SegmentPageNumber := 0;
                foreach RowToken in GetArray(TableToken.AsObject(), 'rows') do begin
                    PageNumber := GetInteger(RowToken.AsObject(), 'pageNumber');
                    if RowsInBatch = BatchSize then begin
                        AddSegment(Segments, SegmentPageNumber, Columns, SegmentRows);
                        AddRowBatch(AttachmentNo, FileName, Segments, BatchHeadings, FirstRowId);
                        RowsInBatch := 0;
                    end;
                    // Each segment covers one page, so a table continuing on the next page starts a new segment.
                    if PageNumber <> SegmentPageNumber then begin
                        AddSegment(Segments, SegmentPageNumber, Columns, SegmentRows);
                        SegmentPageNumber := PageNumber;
                    end;
                    LastRowId += 1;
                    if RowsInBatch = 0 then begin
                        FirstRowId := LastRowId;
                        BatchHeadings := PrecedingHeadings.Clone().AsArray();
                    end;
                    RowsInBatch += 1;
                    RowPositions.Add(LastRowId, StrSubstNo(RowPositionLbl, FileName, PageNumber, GetInteger(RowToken.AsObject(), 'rowIndex') + 1));
                    RowToken.AsObject().Get('cells', CellsToken);
                    SegmentRows.Add(BuildDataRow('id', LastRowId, 0, CellsToken));
                    HeadingText := GetHeadingText(CellsToken.AsArray());
                    if HeadingText <> '' then begin
                        PrecedingHeadings.Add(HeadingText);
                        if PrecedingHeadings.Count() > MaxPrecedingHeadings() then
                            PrecedingHeadings.RemoveAt(0);
                    end;
                end;
                AddSegment(Segments, SegmentPageNumber, Columns, SegmentRows);
            end;
        AddRowBatch(AttachmentNo, FileName, Segments, BatchHeadings, FirstRowId);
    end;

    // A section heading row has exactly one filled cell with text, for example "Purchase Order No.: 106048"; fragments of
    // wrapped identifiers ("2") are too short.
    local procedure GetHeadingText(Cells: JsonArray): Text
    var
        CellToken: JsonToken;
        CellText: Text;
        HeadingText: Text;
        FilledCells: Integer;
    begin
        foreach CellToken in Cells do begin
            CellText := CellToken.AsValue().AsText().Trim();
            if CellText <> '' then begin
                FilledCells += 1;
                HeadingText := CellText;
            end;
        end;
        if (FilledCells <> 1) or (StrLen(HeadingText) < MinHeadingLength()) then
            exit('');
        if DelChr(HeadingText, '=', '0123456789.,:;-/ ') = '' then
            exit('');
        exit(HeadingText);
    end;

    local procedure AddSegment(var Segments: JsonArray; PageNumber: Integer; Columns: JsonArray; var SegmentRows: JsonArray)
    var
        Segment: JsonObject;
    begin
        if SegmentRows.Count() = 0 then
            exit;
        Segment.Add('pageNumber', PageNumber);
        Segment.Add('columns', Columns.Clone());
        Segment.Add('rows', SegmentRows.Clone());
        Segments.Add(Segment);
        Clear(SegmentRows);
    end;

    local procedure AddRowBatch(AttachmentNo: Integer; FileName: Text; var Segments: JsonArray; PrecedingHeadings: JsonArray; FirstRowId: Integer)
    var
        Evidence: JsonObject;
        EvidenceText: Text;
    begin
        if Segments.Count() = 0 then
            exit;
        if PrecedingHeadings.Count() > 0 then
            Evidence.Add('precedingHeadings', PrecedingHeadings.Clone());
        Evidence.Add('segments', Segments.Clone());
        Evidence.WriteTo(EvidenceText);
        InsertRequest(AttachmentNo, FileName, false, 0, FirstRowId, LastRowId, OCRPrompt.BuildLineBatchRequest(FileName, EvidenceText));
        Clear(Segments);
    end;

    // Pages without an item table keep a page request with text lines and tables, without row coverage check.
    local procedure AddPageRequests(AttachmentNo: Integer; FileName: Text; Pages: JsonArray; TableInfos: JsonArray)
    var
        PageToken: JsonToken;
        LinesToken: JsonToken;
        ItemTablePages: List of [Integer];
        PageNumber: Integer;
    begin
        ItemTablePages := GetItemTablePages(TableInfos);
        foreach PageToken in Pages do begin
            PageNumber := GetInteger(PageToken.AsObject(), 'pageNumber');
            if not ItemTablePages.Contains(PageNumber) then
                if PageToken.AsObject().Get('lines', LinesToken) then
                    if LinesToken.AsArray().Count() > 0 then
                        InsertRequest(
                            AttachmentNo, FileName, false, PageNumber, 0, 0,
                            OCRPrompt.BuildLineBatchRequest(FileName, BuildPageEvidence(PageToken.AsObject(), TableInfos, PageNumber)));
        end;
    end;

    local procedure BuildPageEvidence(PageObject: JsonObject; TableInfos: JsonArray; PageNumber: Integer): Text
    var
        Evidence: JsonObject;
        Segment: JsonObject;
        Segments: JsonArray;
        PageTables: JsonArray;
        TableToken: JsonToken;
        NoSpans: List of [Integer];
        PageNumbers: List of [Integer];
        PageText: JsonObject;
        ContentToken: JsonToken;
        EvidenceText: Text;
    begin
        PageNumbers.Add(PageNumber);
        foreach TableToken in TableInfos do
            if IsOnPages(TableToken.AsObject(), PageNumbers) then
                PageTables.Add(CompactTable(TableToken.AsObject(), 0));

        PageText := BuildPageText(PageObject, NoSpans, NoSpans);
        PageText.Get('content', ContentToken);
        Segment.Add('pageNumber', PageNumber);
        Segment.Add('content', ContentToken);
        Segment.Add('tables', PageTables);
        Segments.Add(Segment);
        Evidence.Add('segments', Segments);
        Evidence.WriteTo(EvidenceText);
        exit(EvidenceText);
    end;

    // Every page with a row of an item table, including pages an item table continues on.
    local procedure GetItemTablePages(TableInfos: JsonArray): List of [Integer]
    var
        TableToken: JsonToken;
        PageToken: JsonToken;
        ItemTablePages: List of [Integer];
        PageNumber: Integer;
    begin
        foreach TableToken in TableInfos do
            if IsItemTable(TableToken.AsObject()) then
                foreach PageToken in GetArray(TableToken.AsObject(), 'pageNumbers') do begin
                    PageNumber := PageToken.AsValue().AsInteger();
                    if not ItemTablePages.Contains(PageNumber) then
                        ItemTablePages.Add(PageNumber);
                end;
        exit(ItemTablePages);
    end;

    local procedure IsOnPages(TableInfo: JsonObject; PageNumbers: List of [Integer]): Boolean
    var
        PageToken: JsonToken;
    begin
        foreach PageToken in GetArray(TableInfo, 'pageNumbers') do
            if PageNumbers.Contains(PageToken.AsValue().AsInteger()) then
                exit(true);
        exit(false);
    end;

    local procedure IsItemTable(TableInfo: JsonObject): Boolean
    var
        ValueToken: JsonToken;
    begin
        if not TableInfo.Get('isItemTable', ValueToken) then
            exit(false);
        exit(ValueToken.AsValue().AsBoolean());
    end;

    // First page of a Document Intelligence element (table or cell) by its bounding regions; 0 when unknown.
    local procedure GetPageNumber(LayoutObject: JsonObject): Integer
    var
        RegionsToken: JsonToken;
        RegionToken: JsonToken;
    begin
        if not LayoutObject.Get('boundingRegions', RegionsToken) then
            exit(0);
        if not RegionsToken.AsArray().Get(0, RegionToken) then
            exit(0);
        exit(GetInteger(RegionToken.AsObject(), 'pageNumber'));
    end;
    #endregion Evidence

    #region Helpers
    // The rows are spread over all parallel slots: a request takes roughly 2-3 s plus 0.3 s per row, so one wave of small
    // batches is faster than a few large ones. Large documents use the maximum and run in several waves.
    local procedure GetLineBatchSize(RowCount: Integer): Integer
    var
        BatchSize: Integer;
    begin
        BatchSize := (RowCount + MaxParallelRequests() - 1) div MaxParallelRequests();
        if BatchSize < MinLineBatchSize() then
            exit(MinLineBatchSize());
        if BatchSize > MaxLineBatchSize() then
            exit(MaxLineBatchSize());
        exit(BatchSize);
    end;

    local procedure CountBatchRows(TableInfos: JsonArray): Integer
    var
        TableToken: JsonToken;
        RowCount: Integer;
    begin
        foreach TableToken in TableInfos do
            if IsItemTable(TableToken.AsObject()) then
                RowCount += GetArray(TableToken.AsObject(), 'rows').Count();
        exit(RowCount);
    end;

    // Business Central runs at most 5 child sessions of a session at the same time.
    local procedure MaxParallelRequests(): Integer
    begin
        exit(5);
    end;

    local procedure MinLineBatchSize(): Integer
    begin
        exit(20);
    end;

    local procedure MaxLineBatchSize(): Integer
    begin
        exit(100);
    end;

    // Tables with fewer data rows or columns are treated as header forms; their pages keep a page request.
    local procedure MinItemTableRows(): Integer
    begin
        exit(5);
    end;

    local procedure MinItemTableColumns(): Integer
    begin
        exit(3);
    end;

    local procedure ItemTableTailRows(): Integer
    begin
        exit(3);
    end;

    local procedure MaxPrecedingHeadings(): Integer
    begin
        exit(2);
    end;

    local procedure MinHeadingLength(): Integer
    begin
        exit(4);
    end;

    local procedure MaxQueuedSessions(): Integer
    begin
        exit(50);
    end;

    // Covers the retries of one request session.
    local procedure SessionTimeout(): Integer
    begin
        exit(600000);
    end;

    local procedure StallTimeout(): Integer
    begin
        exit(600000);
    end;

    // Runs can stay open for a long time while the user answers confirmation dialogs.
    local procedure StaleRequestAge(): BigInteger
    begin
        exit(24 * 3600000);
    end;

    local procedure SetError(var ErrorText: Text; NewErrorText: Text): Boolean
    begin
        ErrorText := NewErrorText;
        exit(false);
    end;

    local procedure IsNullOrDecimal(ValueToken: JsonToken): Boolean
    var
        Value: Decimal;
    begin
        if not ValueToken.IsValue() then
            exit(false);
        if ValueToken.AsValue().IsNull() then
            exit(true);
        exit(TryGetDecimal(ValueToken, Value));
    end;

    [TryFunction]
    local procedure TryGetDecimal(ValueToken: JsonToken; var Value: Decimal)
    begin
        Value := ValueToken.AsValue().AsDecimal();
    end;

    [TryFunction]
    local procedure TryGetInteger(ValueToken: JsonToken; var Value: Integer)
    begin
        Value := ValueToken.AsValue().AsInteger();
    end;

    local procedure GetArrayProperty(JsonObject: JsonObject; PropertyName: Text; var PropertyToken: JsonToken): Boolean
    begin
        if not JsonObject.Get(PropertyName, PropertyToken) then
            exit(false);
        exit(PropertyToken.IsArray());
    end;

    local procedure GetArray(JsonObject: JsonObject; PropertyName: Text): JsonArray
    var
        PropertyToken: JsonToken;
        EmptyArray: JsonArray;
    begin
        if GetArrayProperty(JsonObject, PropertyName, PropertyToken) then
            exit(PropertyToken.AsArray());
        exit(EmptyArray);
    end;

    local procedure GetArrayText(Values: JsonArray; Index: Integer): Text
    var
        ValueToken: JsonToken;
    begin
        if not Values.Get(Index, ValueToken) then
            exit('');
        if not ValueToken.IsValue() then
            exit('');
        if ValueToken.AsValue().IsNull() then
            exit('');
        exit(ValueToken.AsValue().AsText());
    end;

    // Document Intelligence inserts :selected: and :unselected: for detected selection marks (checkboxes); they are
    // not printed text and would end up in identifiers such as "XL :selected:".
    local procedure GetContent(LayoutObject: JsonObject): Text
    var
        Content: Text;
    begin
        Content := GetText(LayoutObject, 'content');
        if StrPos(Content, ':') = 0 then
            exit(Content);
        Content := Content.Replace(SelectedMarkTok, '').Replace(UnselectedMarkTok, '');
        while StrPos(Content, '  ') > 0 do
            Content := Content.Replace('  ', ' ');
        exit(Content.Trim());
    end;

    local procedure GetText(JsonObject: JsonObject; PropertyName: Text): Text
    var
        ValueToken: JsonToken;
    begin
        if not JsonObject.Get(PropertyName, ValueToken) then
            exit('');
        if ValueToken.AsValue().IsNull() then
            exit('');
        exit(ValueToken.AsValue().AsText());
    end;

    local procedure GetInteger(JsonObject: JsonObject; PropertyName: Text): Integer
    var
        ValueToken: JsonToken;
    begin
        if not JsonObject.Get(PropertyName, ValueToken) then
            exit(0);
        if ValueToken.AsValue().IsNull() then
            exit(0);
        exit(ValueToken.AsValue().AsInteger());
    end;
    #endregion Helpers
}
