namespace BeTerna.Fashion.Warehouse;

using BeTerna.Core.AIFoundation.Modules.RawPrompt;
using BeTerna.Core.AIFoundation.Provider.DocumentIntelligence;

/// <summary>
/// Calls Azure Document Intelligence and the configured AI Foundation provider for one attachment.
/// </summary>
codeunit 5581067 "BET FN Whse. Rcpt. OCR Client"
{
    Access = Internal;
    Permissions = tabledata "BET FN Whse. Rcpt. OCR Buffer" = RIMD;

    var
        RequestFailedErr: Label 'The request for attachment %1 failed: %2', Comment = '%1 = attachment file name, %2 = technical error';
        InvalidServiceResponseErr: Label 'The OCR service returned an invalid response.';
        InvalidExtractionResultErr: Label 'The extraction result for %1 is not valid JSON.', Comment = '%1 = attachment file name';
        PageFailedErr: Label 'Page %1 could not be extracted: %2', Comment = '%1 = page number, %2 = error message';
        PageTimeoutErr: Label 'Page %1 was not extracted in time.', Comment = '%1 = page number';
        SessionNotStartedErr: Label 'The background session for this page could not be started.';

    /// <summary>
    /// Analyzes the layout of one attachment once and extracts every page with a separate model call,
    /// because a single call for long documents stops returning lines before the end.
    /// </summary>
    /// <param name="Base64Data">Base64-encoded attachment content.</param>
    /// <param name="FileName">Attachment file name.</param>
    /// <param name="Timings">Returns the layout and per-page durations for diagnostics.</param>
    /// <returns>One extraction result per page, following the extraction schema.</returns>
    procedure ExtractDocument(Base64Data: Text; FileName: Text; var Timings: JsonObject): JsonArray
    var
        DocumentIntelligence: Codeunit "AIF Document Intelligence";
        AnalyzeResult: JsonObject;
        PageResults: JsonArray;
        PageDurations: JsonArray;
        Tables: JsonArray;
        PagesToken: JsonToken;
        PageToken: JsonToken;
        TablesToken: JsonToken;
        Requests: List of [Text];
        StartTime: DateTime;
        PageNumber: Integer;
        PageCount: Integer;
    begin
        StartTime := CurrentDateTime();
        AnalyzeResult := DocumentIntelligence.AnalyzeLayout(Base64Data);
        Timings.Add('layout', Format(CurrentDateTime() - StartTime));
        if not AnalyzeResult.Get('pages', PagesToken) then
            Error(InvalidServiceResponseErr);
        if AnalyzeResult.Get('tables', TablesToken) then
            Tables := TablesToken.AsArray();

        PageCount := PagesToken.AsArray().Count();
        foreach PageToken in PagesToken.AsArray() do begin
            PageNumber := GetInteger(PageToken.AsObject(), 'pageNumber');
            Requests.Add(BuildPageRequest(FileName, PageNumber, PageCount, BuildPageEvidence(PageToken.AsObject(), Tables, PageNumber)));
        end;

        PageResults := ExtractPagesInParallel(FileName, Requests, PageDurations);
        Timings.Add('pages', PageDurations);
        exit(PageResults);
    end;

    /// <summary>Sends one prepared page request through AI Foundation; called from the background page sessions.</summary>
    /// <param name="RequestText">Serialized system prompt and user message.</param>
    /// <param name="FileName">Attachment file name used in error messages.</param>
    /// <returns>The extraction JSON text produced by the model.</returns>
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

    local procedure BuildPageRequest(FileName: Text; PageNumber: Integer; PageCount: Integer; PageEvidence: Text): Text
    var
        OCRPrompt: Codeunit "BET FN Whse. Rcpt. OCR Prompt";
        RequestText: Text;
    begin
        OCRPrompt.BuildRequest(FileName, PageNumber, PageCount, PageEvidence).WriteTo(RequestText);
        exit(RequestText);
    end;

    // Each page runs in its own background session; the buffer is the only channel between the sessions.
    local procedure ExtractPagesInParallel(FileName: Text; Requests: List of [Text]; var PageDurations: JsonArray): JsonArray
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        PageResults: JsonArray;
        ExtractionResult: JsonObject;
        BatchId: Guid;
        Deadline: DateTime;
        ErrorText: Text;
        PageNo: Integer;
        StartedPages: Integer;
        FinishedPages: Integer;
    begin
        BatchId := CreateGuid();
        for PageNo := 1 to Requests.Count() do begin
            OCRBuffer.Init();
            OCRBuffer."Batch ID" := BatchId;
            OCRBuffer."Page No." := PageNo;
            OCRBuffer."File Name" := CopyStr(FileName, 1, MaxStrLen(OCRBuffer."File Name"));
            OCRBuffer.SetRequest(Requests.Get(PageNo));
            OCRBuffer.Insert();
        end;
        // Background sessions only see committed rows; nothing else has been written in this transaction yet.
        Commit();

        StartedPages := 0;
        Deadline := CurrentDateTime() + 300000;
        repeat
            FinishedPages := CountFinishedPages(BatchId);
            while (StartedPages < Requests.Count()) and (StartedPages - FinishedPages < MaxParallelPages()) do begin
                StartedPages += 1;
                StartPageSession(BatchId, StartedPages);
            end;
            if FinishedPages < Requests.Count() then
                Sleep(500);
        until (FinishedPages = Requests.Count()) or (CurrentDateTime() > Deadline);

        SelectLatestVersion(Database::"BET FN Whse. Rcpt. OCR Buffer");
        for PageNo := 1 to Requests.Count() do
            if ErrorText = '' then begin
                OCRBuffer.Get(BatchId, PageNo);
                case true of
                    not OCRBuffer.Finished:
                        ErrorText := StrSubstNo(PageTimeoutErr, PageNo);
                    OCRBuffer."Error Message" <> '':
                        ErrorText := StrSubstNo(PageFailedErr, PageNo, OCRBuffer."Error Message");
                    else begin
                        Clear(ExtractionResult);
                        if ExtractionResult.ReadFrom(OCRBuffer.GetResponse()) then begin
                            PageResults.Add(ExtractionResult);
                            PageDurations.Add(Format(OCRBuffer.Duration));
                        end else
                            ErrorText := StrSubstNo(InvalidExtractionResultErr, FileName);
                    end;
                end;
            end;

        OCRBuffer.SetRange("Batch ID", BatchId);
        OCRBuffer.DeleteAll();
        Commit();
        if ErrorText <> '' then
            Error(ErrorInfo.Create(ErrorText));
        exit(PageResults);
    end;

    local procedure StartPageSession(BatchId: Guid; PageNo: Integer)
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
        SessionId: Integer;
    begin
        OCRBuffer.Get(BatchId, PageNo);
        if StartSession(SessionId, Codeunit::"BET FN Whse. Rcpt. OCR Page", CompanyName(), OCRBuffer, 300000) then
            exit;

        OCRBuffer."Error Message" := CopyStr(SessionNotStartedErr, 1, MaxStrLen(OCRBuffer."Error Message"));
        OCRBuffer.Finished := true;
        OCRBuffer.Modify();
    end;

    local procedure CountFinishedPages(BatchId: Guid): Integer
    var
        OCRBuffer: Record "BET FN Whse. Rcpt. OCR Buffer";
    begin
        OCRBuffer.SetRange("Batch ID", BatchId);
        OCRBuffer.SetRange(Finished, true);
        exit(OCRBuffer.Count());
    end;

    // Business Central limits concurrent background sessions per user.
    local procedure MaxParallelPages(): Integer
    begin
        exit(5);
    end;

    // Sends only the text lines and compact tables of one page to keep the model input small.
    local procedure BuildPageEvidence(PageObject: JsonObject; Tables: JsonArray; PageNumber: Integer): Text
    var
        Evidence: JsonObject;
        PageTables: JsonArray;
        LinesToken: JsonToken;
        LineToken: JsonToken;
        TableToken: JsonToken;
        Content: TextBuilder;
        EvidenceText: Text;
    begin
        if PageObject.Get('lines', LinesToken) then
            foreach LineToken in LinesToken.AsArray() do
                Content.AppendLine(GetText(LineToken.AsObject(), 'content'));

        foreach TableToken in Tables do
            if GetTablePageNumber(TableToken.AsObject()) = PageNumber then
                PageTables.Add(CompactTable(TableToken.AsObject()));

        Evidence.Add('pageNumber', PageNumber);
        Evidence.Add('content', Content.ToText());
        Evidence.Add('tables', PageTables);
        Evidence.WriteTo(EvidenceText);
        exit(EvidenceText);
    end;

    local procedure GetTablePageNumber(TableObject: JsonObject): Integer
    var
        RegionsToken: JsonToken;
        RegionToken: JsonToken;
    begin
        if not TableObject.Get('boundingRegions', RegionsToken) then
            exit(0);
        if not RegionsToken.AsArray().Get(0, RegionToken) then
            exit(0);
        exit(GetInteger(RegionToken.AsObject(), 'pageNumber'));
    end;

    local procedure CompactTable(TableObject: JsonObject): JsonObject
    var
        CompactCells: JsonArray;
        CompactCell: JsonObject;
        CompactTableObject: JsonObject;
        CellsToken: JsonToken;
        CellToken: JsonToken;
    begin
        if TableObject.Get('cells', CellsToken) then
            foreach CellToken in CellsToken.AsArray() do begin
                Clear(CompactCell);
                CompactCell.Add('rowIndex', GetInteger(CellToken.AsObject(), 'rowIndex'));
                CompactCell.Add('columnIndex', GetInteger(CellToken.AsObject(), 'columnIndex'));
                if GetText(CellToken.AsObject(), 'kind') <> '' then
                    CompactCell.Add('kind', GetText(CellToken.AsObject(), 'kind'));
                CompactCell.Add('content', GetText(CellToken.AsObject(), 'content'));
                CompactCells.Add(CompactCell);
            end;

        CompactTableObject.Add('rowCount', GetInteger(TableObject, 'rowCount'));
        CompactTableObject.Add('columnCount', GetInteger(TableObject, 'columnCount'));
        CompactTableObject.Add('cells', CompactCells);
        exit(CompactTableObject);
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
        exit(ValueToken.AsValue().AsInteger());
    end;

}
