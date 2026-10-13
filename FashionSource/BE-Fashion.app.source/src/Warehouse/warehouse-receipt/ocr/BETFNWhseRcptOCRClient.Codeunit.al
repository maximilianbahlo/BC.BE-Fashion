namespace BeTerna.Fashion.Warehouse;

/// <summary>
/// Calls Azure Document Intelligence and the Foundry Responses API for one attachment.
/// </summary>
codeunit 5581067 "BET FN Whse. Rcpt. OCR Client"
{
    Access = Internal;

    var
        OCRSetup: Record "BET FN Whse. Rcpt. OCR Setup";
        SetupMissingErr: Label 'Set up Warehouse Receipt OCR before sending attachments.';
        ApiKeyMissingErr: Label 'Enter the API key on the Warehouse Receipt OCR Setup page.';
        RequestFailedErr: Label 'The request for attachment %1 could not be sent: %2', Comment = '%1 = attachment file name, %2 = technical error';
        ServiceErrorErr: Label 'The OCR service returned HTTP status %1: %2', Comment = '%1 = HTTP status code, %2 = response body';
        InvalidServiceResponseErr: Label 'The OCR service returned an invalid response.';
        NoOutputErr: Label 'The OCR service response does not contain extracted output.';
        InvalidExtractionResultErr: Label 'The extraction result for %1 is not valid JSON.', Comment = '%1 = attachment file name';
        LayoutOperationMissingErr: Label 'The document layout service did not return an operation location.';
        LayoutAnalysisFailedErr: Label 'Document layout analysis failed: %1', Comment = '%1 = service response';
        LayoutAnalysisTimeoutErr: Label 'Document layout analysis did not finish in time.';

    /// <summary>
    /// Analyzes the layout of one attachment once and extracts every page with a separate model call,
    /// because a single call for long documents stops returning lines before the end.
    /// </summary>
    /// <param name="Base64Data">Base64-encoded attachment content.</param>
    /// <param name="FileName">Attachment file name.</param>
    /// <returns>One extraction result per page, each conforming to the strict extraction schema.</returns>
    procedure ExtractDocument(Base64Data: Text; FileName: Text): JsonArray
    var
        AnalyzeResult: JsonObject;
        PageResults: JsonArray;
        Tables: JsonArray;
        PagesToken: JsonToken;
        PageToken: JsonToken;
        TablesToken: JsonToken;
        PageNumber: Integer;
        PageCount: Integer;
    begin
        LoadSetup();

        AnalyzeResult := AnalyzeLayout(Base64Data, FileName);
        if not AnalyzeResult.Get('pages', PagesToken) then
            Error(InvalidServiceResponseErr);
        if AnalyzeResult.Get('tables', TablesToken) then
            Tables := TablesToken.AsArray();

        PageCount := PagesToken.AsArray().Count();
        foreach PageToken in PagesToken.AsArray() do begin
            PageNumber := GetInteger(PageToken.AsObject(), 'pageNumber');
            PageResults.Add(ExtractPage(FileName, PageNumber, PageCount, BuildPageEvidence(PageToken.AsObject(), Tables, PageNumber)));
        end;
        exit(PageResults);
    end;

    local procedure ExtractPage(FileName: Text; PageNumber: Integer; PageCount: Integer; PageEvidence: Text): JsonObject
    var
        OCRPrompt: Codeunit "BET FN Whse. Rcpt. OCR Prompt";
        Response: HttpResponseMessage;
        RequestJson: JsonObject;
        ExtractionResult: JsonObject;
        RequestText: Text;
        ResponseText: Text;
    begin
        RequestJson := OCRPrompt.BuildRequest(OCRSetup."Model Deployment", FileName, PageNumber, PageCount, PageEvidence);
        RequestJson.WriteTo(RequestText);
        ResponseText := Send('POST', DelChr(OCRSetup."Azure OpenAI Endpoint", '>', '/') + '/responses', RequestText, 'api-key', FileName, Response);

        if not ExtractionResult.ReadFrom(GetOutputText(ReadJson(ResponseText))) then
            Error(InvalidExtractionResultErr, FileName);
        exit(ExtractionResult);
    end;

    local procedure AnalyzeLayout(Base64Data: Text; FileName: Text): JsonObject
    var
        Response: HttpResponseMessage;
        RequestJson: JsonObject;
        ResponseJson: JsonObject;
        StatusToken: JsonToken;
        AnalyzeResultToken: JsonToken;
        OperationLocations: List of [Text];
        RequestText: Text;
        ResponseText: Text;
        Attempt: Integer;
    begin
        RequestJson.Add('base64Source', Base64Data);
        RequestJson.WriteTo(RequestText);
        Send(
            'POST',
            DelChr(OCRSetup."Azure AI Services Endpoint", '>', '/') + '/documentintelligence/documentModels/prebuilt-layout:analyze?api-version=2024-11-30',
            RequestText, 'Ocp-Apim-Subscription-Key', FileName, Response);
        if not Response.Headers().GetValues('Operation-Location', OperationLocations) then
            Error(LayoutOperationMissingErr);

        for Attempt := 1 to 60 do begin
            Sleep(500);
            ResponseText := Send('GET', OperationLocations.Get(1), '', 'Ocp-Apim-Subscription-Key', FileName, Response);
            ResponseJson := ReadJson(ResponseText);
            if ResponseJson.Get('status', StatusToken) then
                case StatusToken.AsValue().AsText() of
                    'succeeded':
                        begin
                            if not ResponseJson.Get('analyzeResult', AnalyzeResultToken) then
                                Error(InvalidServiceResponseErr);
                            exit(AnalyzeResultToken.AsObject());
                        end;
                    'failed':
                        Error(LayoutAnalysisFailedErr, CopyStr(ResponseText, 1, 1000));
                end;
        end;

        Error(LayoutAnalysisTimeoutErr);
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

    local procedure GetOutputText(ResponseJson: JsonObject): Text
    var
        OutputArrayToken: JsonToken;
        OutputToken: JsonToken;
        ContentArrayToken: JsonToken;
        ContentToken: JsonToken;
        ValueToken: JsonToken;
    begin
        if ResponseJson.Get('output_text', ValueToken) then
            exit(ValueToken.AsValue().AsText());

        if ResponseJson.Get('output', OutputArrayToken) then
            foreach OutputToken in OutputArrayToken.AsArray() do
                if OutputToken.AsObject().Get('content', ContentArrayToken) then
                    foreach ContentToken in ContentArrayToken.AsArray() do
                        if ContentToken.AsObject().Get('type', ValueToken) then
                            if ValueToken.AsValue().AsText() = 'output_text' then
                                if ContentToken.AsObject().Get('text', ValueToken) then
                                    exit(ValueToken.AsValue().AsText());

        Error(NoOutputErr);
    end;

    local procedure Send(Method: Text; Uri: Text; Body: Text; ApiKeyHeaderName: Text; FileName: Text; var Response: HttpResponseMessage): Text
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Content: HttpContent;
        ContentHeaders: HttpHeaders;
        RequestHeaders: HttpHeaders;
        ResponseText: Text;
    begin
        Request.Method(Method);
        Request.SetRequestUri(Uri);
        if Body <> '' then begin
            Content.WriteFrom(Body);
            Content.GetHeaders(ContentHeaders);
            ContentHeaders.Clear();
            ContentHeaders.Add('Content-Type', 'application/json');
            Request.Content(Content);
        end;
        Request.GetHeaders(RequestHeaders);
        RequestHeaders.Add(ApiKeyHeaderName, OCRSetup.GetApiKey());

        Clear(Response);
        // Model calls for dense pages can exceed the 100 s default.
        Client.Timeout(300000);
        if not Client.Send(Request, Response) then
            Error(RequestFailedErr, FileName, GetLastErrorText());

        Response.Content().ReadAs(ResponseText);
        if not Response.IsSuccessStatusCode() then
            Error(ServiceErrorErr, Response.HttpStatusCode(), CopyStr(ResponseText, 1, 1000));
        exit(ResponseText);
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

    local procedure ReadJson(JsonText: Text): JsonObject
    var
        ResponseJson: JsonObject;
    begin
        if not ResponseJson.ReadFrom(JsonText) then
            Error(InvalidServiceResponseErr);
        exit(ResponseJson);
    end;

    local procedure LoadSetup()
    begin
        if not OCRSetup.Get() then
            Error(SetupMissingErr);

        OCRSetup.TestField("Azure OpenAI Endpoint");
        OCRSetup.TestField("Azure AI Services Endpoint");
        OCRSetup.TestField("Model Deployment");
        if not OCRSetup.HasApiKey() then
            Error(ApiKeyMissingErr);
    end;
}
