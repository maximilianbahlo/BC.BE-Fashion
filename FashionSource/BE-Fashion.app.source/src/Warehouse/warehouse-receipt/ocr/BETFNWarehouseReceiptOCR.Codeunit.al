namespace BeTerna.Fashion.Warehouse;

using Microsoft.Foundation.Attachment;
using Microsoft.Foundation.UOM;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Request;
using System.Text;
using System.Utilities;

/// <summary>
/// Extracts warehouse receipt attachment data through Foundry, validates the result,
/// updates the warehouse receipt header, and retrieves the referenced source documents.
/// </summary>
codeunit 5581075 "BET FN Warehouse Receipt OCR"
{
    Access = Internal;


    var
        ApiKeyMissingErr: Label 'Enter the API key on the Warehouse Receipt OCR Setup page.';
        DownloadFileNameLbl: Label 'Warehouse Receipt %1 OCR.json', Comment = '%1 = warehouse receipt number';
        InvalidExtractionResultErr: Label 'The extraction result for %1 is not valid JSON.', Comment = '%1 = attachment file name';
        InvalidServiceResponseErr: Label 'The OCR service returned an invalid response.';
        JsonFileFilterLbl: Label 'JSON files (*.json)|*.json';
        NoOutputErr: Label 'The OCR service response does not contain extracted output.';
        RequestFailedErr: Label 'The request for attachment %1 could not be sent.', Comment = '%1 = attachment file name';
        ServiceErrorErr: Label 'The OCR service returned HTTP status %1: %2', Comment = '%1 = HTTP status code, %2 = response body';
        LayoutRequestFailedErr: Label 'The document layout request for attachment %1 could not be sent.', Comment = '%1 = attachment file name';
        LayoutServiceErrorErr: Label 'The document layout service returned HTTP status %1: %2', Comment = '%1 = HTTP status code, %2 = response body';
        InvalidLayoutResponseErr: Label 'The document layout service returned an invalid response.';
        LayoutOperationMissingErr: Label 'The document layout service did not return an operation location.';
        LayoutAnalysisFailedErr: Label 'Document layout analysis failed: %1', Comment = '%1 = service response';
        LayoutAnalysisTimeoutErr: Label 'Document layout analysis did not finish in time.';
        SetupMissingErr: Label 'Set up Warehouse Receipt OCR before sending attachments.';
        LayoutEvidenceLbl: Label 'Attachment %1 was analyzed by Azure Document Intelligence. The following JSON is the authoritative source for table row boundaries and cell values. Extract every item and its quantity from the same detected table row; never shift values between rows or replace them with PDF text order. Layout JSON: %2', Comment = '%1 = attachment file name, %2 = layout JSON', Locked = true;
        InvalidDocumentsErr: Label 'The extraction result does not contain a valid documents array.';
        InvalidDocumentErr: Label 'The documents array contains an invalid document.';
        ConflictingValuesErr: Label 'Conflicting values were extracted for %1: %2 and %3.', Comment = '%1 = field, %2/%3 = values';
        VendorShipmentNumberFieldLbl: Label 'vendor shipment number';
        VendorInvoiceNumberFieldLbl: Label 'vendor invoice number';
        ExpectedReceiptDateFieldLbl: Label 'expected receipt date';
        InvalidPurchaseOrderNumbersErr: Label 'The extraction result does not contain a valid purchase order numbers array.';
        PurchaseOrderNoTooLongErr: Label 'The extracted purchase order number %1 exceeds the maximum length of %2 characters.', Comment = '%1 = purchase order number, %2 = maximum length';
        InvalidExpectedReceiptDateErr: Label 'The extracted expected receipt date %1 is not a valid ISO date.', Comment = '%1 = extracted date';
        VendorShipmentNoTooLongErr: Label 'The extracted vendor shipment number %1 exceeds the maximum length of %2 characters.', Comment = '%1 = vendor shipment number, %2 = maximum length';
        VendorInvoiceNoTooLongErr: Label 'The extracted vendor invoice number %1 exceeds the maximum length of %2 characters.', Comment = '%1 = vendor invoice number, %2 = maximum length';
        ApplyExtractionQst: Label 'Process the OCR result for warehouse receipt %1? Available header values will be applied and the source documents will be retrieved.', Comment = '%1 = warehouse receipt number';
        PurchaseOrderNoMissingErr: Label 'No purchase order number was extracted.';
        InvalidExtractedLinesErr: Label 'The extraction result does not contain a valid lines array.';
        InvalidExtractedLineErr: Label 'The extraction result contains an invalid document line.';
        MissingLineValueErr: Label 'No %1 was extracted for delivery-note line %2.', Comment = '%1 = field name, %2 = source position';
        InvalidLineQuantityErr: Label 'The quantity for delivery-note line %1 is missing or invalid.', Comment = '%1 = source position';
        NegativeLineQuantityErr: Label 'The quantity for delivery-note line %1 cannot be negative.', Comment = '%1 = source position';
        InvalidPrintedTotalQuantityErr: Label 'The printed total quantity for document %1 is invalid.', Comment = '%1 = document number';
        PrintedTotalQuantityMismatchQst: Label 'Document %1 prints a total quantity of %2, but its extracted delivery-note lines total %3. Continue with the extracted line quantities?', Comment = '%1 = document number, %2 = printed total quantity, %3 = extracted line total';
        PrintedTotalQuantityMismatchErr: Label 'Document %1 prints a total quantity of %2, but its extracted lines total %3. No receipt quantities were changed.', Comment = '%1 = document number, %2 = printed total quantity, %3 = extracted line total';
        ExtractedLineValueTooLongErr: Label 'The extracted %1 %2 on delivery-note line %3 exceeds the maximum length of %4 characters.', Comment = '%1 = field name, %2 = value, %3 = source position, %4 = maximum length';
        NoMatchingReceiptLineErr: Label 'No warehouse receipt line matches delivery-note line %1 (purchase order %2, item %3, colour %4, size run %5, size %6, GTIN %7).', Comment = '%1 = source position, %2 = purchase order, %3 = item, %4 = colour, %5 = size run, %6 = size, %7 = GTIN';
        AmbiguousReceiptLineErr: Label 'More than one warehouse receipt line matches delivery-note line %1 (purchase order %2, item %3, colour %4, size run %5, size %6, GTIN %7).', Comment = '%1 = source position, %2 = purchase order, %3 = item, %4 = colour, %5 = size run, %6 = size, %7 = GTIN';
        PurchaseOrderFieldLbl: Label 'purchase order number';
        ItemNumberFieldLbl: Label 'item number';
        ColourCodeFieldLbl: Label 'colour code';
        SizeFieldLbl: Label 'size';
        LimitOverReceiptQst: Label 'Item %1, variant %2, colour %3, size run %4, size %5 has delivery quantity %6. The maximum allowed quantity is %7. Set the value to %7 and continue?', Comment = '%1 = item, %2 = variant, %3 = colour, %4 = size run, %5 = size, %6 = delivered quantity, %7 = maximum quantity';
        OverReceiptNotAcceptedErr: Label 'OCR processing was canceled for item %1, variant %2, colour %3, size run %4, size %5 because delivery quantity %6 exceeds the maximum allowed quantity %7.', Comment = '%1 = item, %2 = variant, %3 = colour, %4 = size run, %5 = size, %6 = delivered quantity, %7 = maximum quantity';

    /// <summary>
    /// Processes all supported attachments of a warehouse receipt and applies the confirmed extraction result.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Warehouse receipt number whose attachments are processed.</param>
    procedure SendToOCR(WarehouseReceiptNo: Code[20])
    var
        DocumentAttachment: Record "Document Attachment";
        TempBlob: Codeunit "Temp Blob";
        ResultTempBlob: Codeunit "Temp Blob";
        Base64Convert: Codeunit "Base64 Convert";
        AttachmentResult: JsonObject;
        ExtractionResult: JsonObject;
        Result: JsonObject;
        AttachmentResults: JsonArray;
        AttachmentInStream: InStream;
        AttachmentOutStream: OutStream;
        ResultInStream: InStream;
        ResultOutStream: OutStream;
        ExtractionText: Text;
        ResultText: Text;
        DownloadFileName: Text;
        NoAttachmentErr: Label 'No PDF or image is attached.';
        DocumentObject: JsonObject;
        Documents: JsonArray;
        DocumentToken: JsonToken;
        VendorShipmentNo: Text;
        VendorInvoiceNo: Text;
        ExpectedReceiptDateText: Text;
        PurchaseOrderNumbers: List of [Code[20]];
        ExpectedReceiptDate: Date;
        AttachmentBase64: Text;
        LayoutEvidence: Text;
    begin
        DocumentAttachment.SetRange("Table ID", Database::"Warehouse Receipt Header");
        DocumentAttachment.SetRange("No.", WarehouseReceiptNo);
        DocumentAttachment.SetFilter(
            "File Extension", '@pdf|@png|@jpg|@jpeg');

        if not DocumentAttachment.FindSet() then
            Error(NoAttachmentErr);

        repeat
            Clear(TempBlob);
            TempBlob.CreateOutStream(AttachmentOutStream);
            DocumentAttachment.ExportToStream(AttachmentOutStream);
            TempBlob.CreateInStream(AttachmentInStream);

            AttachmentBase64 := Base64Convert.ToBase64(AttachmentInStream);
            LayoutEvidence := AnalyzeDocumentLayout(AttachmentBase64, DocumentAttachment."File Name");
            ExtractionText := SendRequest(
                DocumentAttachment."File Name",
                LayoutEvidence);

            Clear(ExtractionResult);
            if not ExtractionResult.ReadFrom(ExtractionText) then
                Error(InvalidExtractionResultErr, DocumentAttachment."File Name");

            Documents := GetDocuments(ExtractionResult);
            foreach DocumentToken in Documents do begin
                if not DocumentToken.IsObject() then
                    Error(InvalidDocumentErr);

                DocumentObject := DocumentToken.AsObject();
                MergeTextValue(
                    VendorShipmentNo,
                    GetNullableText(DocumentObject, 'vendorShipmentNumber'),
                    VendorShipmentNumberFieldLbl);
                MergeTextValue(
                    VendorInvoiceNo,
                    GetNullableText(DocumentObject, 'vendorInvoiceNumber'),
                    VendorInvoiceNumberFieldLbl);
                MergeTextValue(
                    ExpectedReceiptDateText,
                    GetNullableText(DocumentObject, 'expectedReceiptDate'),
                    ExpectedReceiptDateFieldLbl);
                CollectPurchaseOrderNumbers(DocumentObject, PurchaseOrderNumbers);
            end;

            Clear(AttachmentResult);
            AttachmentResult.Add('fileName', DocumentAttachment."File Name");
            AttachmentResult.Add('extraction', ExtractionResult);
            AttachmentResults.Add(AttachmentResult);
        until DocumentAttachment.Next() = 0;

        ValidatePurchaseOrderNumbers(WarehouseReceiptNo, PurchaseOrderNumbers);
        if ApplyHeaderValues(WarehouseReceiptNo, VendorShipmentNo, VendorInvoiceNo, ExpectedReceiptDateText, ExpectedReceiptDate) then begin
            GetSourceDocuments(WarehouseReceiptNo, PurchaseOrderNumbers);
            SetQuantitiesToReceive(WarehouseReceiptNo, AttachmentResults);
            SetHeaderValues(WarehouseReceiptNo, VendorShipmentNo, VendorInvoiceNo, ExpectedReceiptDate);
        end;

        Result.Add('warehouseReceiptNo', WarehouseReceiptNo);
        Result.Add('attachments', AttachmentResults);
        Result.WriteTo(ResultText);

        ResultTempBlob.CreateOutStream(ResultOutStream, TextEncoding::UTF8);
        ResultOutStream.WriteText(ResultText);
        ResultTempBlob.CreateInStream(ResultInStream, TextEncoding::UTF8);
        DownloadFileName := StrSubstNo(DownloadFileNameLbl, WarehouseReceiptNo);
        DownloadFromStream(ResultInStream, '', '', JsonFileFilterLbl, DownloadFileName);
    end;

    /// <summary>
    /// Sends one attachment to the configured Foundry Responses API and returns its extracted JSON text.
    /// </summary>
    /// <param name="FileName">Attachment filename used by Foundry and error messages.</param>
    /// <param name="LayoutEvidence">Normalized Document Intelligence content and tables.</param>
    /// <returns>The JSON text produced by the model.</returns>
    local procedure SendRequest(
        FileName: Text;
        LayoutEvidence: Text): Text
    var
        OCRSetup: Record "BET FN Whse. Rcpt. OCR Setup";
        Client: HttpClient;
        Content: HttpContent;
        ContentHeaders: HttpHeaders;
        Request: HttpRequestMessage;
        RequestHeaders: HttpHeaders;
        Response: HttpResponseMessage;
        RequestJson: JsonObject;
        ResponseJson: JsonObject;
        RequestText: Text;
        ResponseText: Text;
        Endpoint: Text;
    begin
        GetAndValidateSetup(OCRSetup);

        RequestJson := BuildRequest(
            OCRSetup."Model Deployment",
            FileName,
            LayoutEvidence);
        RequestJson.WriteTo(RequestText);

        Content.WriteFrom(RequestText);
        Content.GetHeaders(ContentHeaders);
        ContentHeaders.Clear();
        ContentHeaders.Add('Content-Type', 'application/json');

        Endpoint := DelChr(OCRSetup."Azure OpenAI Endpoint", '>', '/') + '/responses';
        Request.Method('POST');
        Request.SetRequestUri(Endpoint);
        Request.Content(Content);
        Request.GetHeaders(RequestHeaders);
        RequestHeaders.Add('api-key', OCRSetup.GetApiKey());

        if not Client.Send(Request, Response) then
            Error(RequestFailedErr, FileName);

        Response.Content().ReadAs(ResponseText);
        if not Response.IsSuccessStatusCode() then
            Error(ServiceErrorErr, Response.HttpStatusCode(), CopyStr(ResponseText, 1, 1000));

        if not ResponseJson.ReadFrom(ResponseText) then
            Error(InvalidServiceResponseErr);

        exit(GetOutputText(ResponseJson));
    end;

    /// <summary>Extracts layout-aware document content and table cells through Azure Document Intelligence.</summary>
    /// <param name="Base64Data">Base64-encoded attachment content.</param>
    /// <param name="FileName">Attachment filename used by error messages.</param>
    /// <returns>Normalized layout evidence containing document content and tables.</returns>
    local procedure AnalyzeDocumentLayout(Base64Data: Text; FileName: Text): Text
    var
        OCRSetup: Record "BET FN Whse. Rcpt. OCR Setup";
        Client: HttpClient;
        Content: HttpContent;
        ContentHeaders: HttpHeaders;
        Request: HttpRequestMessage;
        RequestHeaders: HttpHeaders;
        Response: HttpResponseMessage;
        ResponseHeaders: HttpHeaders;
        RequestJson: JsonObject;
        ResponseJson: JsonObject;
        OperationLocations: List of [Text];
        RequestText: Text;
        ResponseText: Text;
        Endpoint: Text;
        OperationLocation: Text;
        Status: Text;
        Attempt: Integer;
    begin
        GetAndValidateSetup(OCRSetup);

        RequestJson.Add('base64Source', Base64Data);
        RequestJson.WriteTo(RequestText);
        Content.WriteFrom(RequestText);
        Content.GetHeaders(ContentHeaders);
        ContentHeaders.Clear();
        ContentHeaders.Add('Content-Type', 'application/json');

        Endpoint := DelChr(OCRSetup."Azure AI Services Endpoint", '>', '/') +
            '/documentintelligence/documentModels/prebuilt-layout:analyze?api-version=2024-11-30';
        Request.Method('POST');
        Request.SetRequestUri(Endpoint);
        Request.Content(Content);
        Request.GetHeaders(RequestHeaders);
        RequestHeaders.Add('Ocp-Apim-Subscription-Key', OCRSetup.GetApiKey());

        if not Client.Send(Request, Response) then
            Error(LayoutRequestFailedErr, FileName);

        Response.Content().ReadAs(ResponseText);
        if not Response.IsSuccessStatusCode() then
            Error(LayoutServiceErrorErr, Response.HttpStatusCode(), CopyStr(ResponseText, 1, 1000));

        ResponseHeaders := Response.Headers();
        if not ResponseHeaders.GetValues('Operation-Location', OperationLocations) then
            Error(LayoutOperationMissingErr);
        if OperationLocations.Count() = 0 then
            Error(LayoutOperationMissingErr);
        OperationLocation := OperationLocations.Get(1);

        for Attempt := 1 to 20 do begin
            Sleep(500);
            Clear(Request);
            Clear(Response);
            Request.Method('GET');
            Request.SetRequestUri(OperationLocation);
            Request.GetHeaders(RequestHeaders);
            RequestHeaders.Add('Ocp-Apim-Subscription-Key', OCRSetup.GetApiKey());
            if not Client.Send(Request, Response) then
                Error(LayoutRequestFailedErr, FileName);

            Response.Content().ReadAs(ResponseText);
            if not Response.IsSuccessStatusCode() then
                Error(LayoutServiceErrorErr, Response.HttpStatusCode(), CopyStr(ResponseText, 1, 1000));
            Clear(ResponseJson);
            if not ResponseJson.ReadFrom(ResponseText) then
                Error(InvalidLayoutResponseErr);

            Status := GetNullableText(ResponseJson, 'status');
            case Status of
                'succeeded':
                    exit(BuildLayoutEvidence(ResponseJson));
                'failed':
                    Error(LayoutAnalysisFailedErr, CopyStr(ResponseText, 1, 1000));
            end;
        end;

        Error(LayoutAnalysisTimeoutErr);
    end;

    /// <summary>Removes layout metadata that is not needed for semantic extraction.</summary>
    /// <param name="ResponseJson">Completed Document Intelligence operation response.</param>
    /// <returns>JSON containing only OCR content and detected tables.</returns>
    local procedure BuildLayoutEvidence(ResponseJson: JsonObject): Text
    var
        AnalyzeResult: JsonObject;
        Evidence: JsonObject;
        AnalyzeResultToken: JsonToken;
        ContentToken: JsonToken;
        TablesToken: JsonToken;
        EvidenceText: Text;
    begin
        if not ResponseJson.Get('analyzeResult', AnalyzeResultToken) then
            Error(InvalidLayoutResponseErr);
        if not AnalyzeResultToken.IsObject() then
            Error(InvalidLayoutResponseErr);
        AnalyzeResult := AnalyzeResultToken.AsObject();
        if not AnalyzeResult.Get('content', ContentToken) then
            Error(InvalidLayoutResponseErr);
        if not AnalyzeResult.Get('tables', TablesToken) then
            Error(InvalidLayoutResponseErr);

        Evidence.Add('content', ContentToken);
        Evidence.Add('tables', TablesToken);
        Evidence.WriteTo(EvidenceText);
        exit(EvidenceText);
    end;

    /// <summary>
    /// Loads the singleton OCR setup and verifies endpoint, deployment, and API key configuration.
    /// </summary>
    /// <param name="OCRSetup">Returns the validated OCR setup record.</param>
    local procedure GetAndValidateSetup(var OCRSetup: Record "BET FN Whse. Rcpt. OCR Setup")
    begin
        if not OCRSetup.Get() then
            Error(SetupMissingErr);

        OCRSetup.TestField("Azure OpenAI Endpoint");
        OCRSetup.TestField("Azure AI Services Endpoint");
        OCRSetup.TestField("Model Deployment");
        if not OCRSetup.HasApiKey() then
            Error(ApiKeyMissingErr);
    end;

    /// <summary>
    /// Builds the Responses API request containing layout evidence, prompt, and strict extraction schema.
    /// </summary>
    /// <param name="ModelDeployment">Configured Foundry model deployment.</param>
    /// <param name="FileName">Original attachment filename.</param>
    /// <param name="LayoutEvidence">Normalized Document Intelligence content and tables.</param>
    /// <returns>The complete Responses API request object.</returns>
    local procedure BuildRequest(ModelDeployment: Text; FileName: Text; LayoutEvidence: Text): JsonObject
    var
        RequestJson: JsonObject;
        InputMessage: JsonObject;
        PromptContent: JsonObject;
        LayoutContent: JsonObject;
        TextConfiguration: JsonObject;
        FormatConfiguration: JsonObject;
        Input: JsonArray;
        Content: JsonArray;
    begin
        PromptContent.Add('type', 'input_text');
        PromptContent.Add('text', GetExtractionPrompt());
        Content.Add(PromptContent);

        LayoutContent.Add('type', 'input_text');
        LayoutContent.Add(
            'text',
            StrSubstNo(
                LayoutEvidenceLbl,
                FileName,
                LayoutEvidence));
        Content.Add(LayoutContent);

        InputMessage.Add('role', 'user');
        InputMessage.Add('content', Content);
        Input.Add(InputMessage);

        FormatConfiguration.Add('type', 'json_schema');
        FormatConfiguration.Add('name', 'warehouse_receipt_extraction');
        FormatConfiguration.Add('schema', BuildExtractionSchema());
        FormatConfiguration.Add('strict', true);
        TextConfiguration.Add('format', FormatConfiguration);

        RequestJson.Add('model', ModelDeployment);
        RequestJson.Add('input', Input);
        RequestJson.Add('text', TextConfiguration);
        exit(RequestJson);
    end;

    /// <summary>
    /// Defines the strict JSON contract for document header, line, source, and warning data.
    /// </summary>
    /// <returns>The JSON schema supplied to Foundry.</returns>
    local procedure BuildExtractionSchema(): JsonObject
    var
        RootSchema: JsonObject;
        RootProperties: JsonObject;
        DocumentArray: JsonObject;
        DocumentSchema: JsonObject;
        DocumentProperties: JsonObject;
        LineArray: JsonObject;
        LineSchema: JsonObject;
        LineProperties: JsonObject;
        StringArray: JsonObject;
        StringItem: JsonObject;
        SchemaVersion: JsonObject;
        DocumentType: JsonObject;
        RootRequired: JsonArray;
        DocumentRequired: JsonArray;
        LineRequired: JsonArray;
        EnumValues: JsonArray;
    begin
        SchemaVersion.Add('type', 'string');
        EnumValues.Add('1.3');
        SchemaVersion.Add('enum', EnumValues);
        RootProperties.Add('schemaVersion', SchemaVersion);

        Clear(EnumValues);
        DocumentType.Add('type', 'string');
        EnumValues.Add('delivery_note');
        EnumValues.Add('packing_list');
        EnumValues.Add('goods_receipt');
        EnumValues.Add('transport_document');
        EnumValues.Add('purchase_order');
        EnumValues.Add('unknown');
        DocumentType.Add('enum', EnumValues);
        DocumentProperties.Add('documentType', DocumentType);
        AddNullableProperty(DocumentProperties, 'documentNumber', 'string');
        AddNullableProperty(DocumentProperties, 'documentDate', 'string');
        AddNullableProperty(DocumentProperties, 'expectedReceiptDate', 'string');
        AddNullableProperty(DocumentProperties, 'vendorNumber', 'string');
        AddNullableProperty(DocumentProperties, 'vendorName', 'string');
        AddNullableProperty(DocumentProperties, 'vendorShipmentNumber', 'string');
        AddNullableProperty(DocumentProperties, 'vendorInvoiceNumber', 'string');
        AddNullableProperty(DocumentProperties, 'printedTotalQuantity', 'number');

        StringItem.Add('type', 'string');
        StringArray.Add('type', 'array');
        StringArray.Add('items', StringItem);
        DocumentProperties.Add('purchaseOrderNumbers', StringArray);

        AddNullableProperty(LineProperties, 'sourcePosition', 'string');
        AddNullableProperty(LineProperties, 'purchaseOrderNumber', 'string');
        AddNullableProperty(LineProperties, 'itemNumber', 'string');
        AddProperty(LineProperties, 'description', 'string');
        AddNullableProperty(LineProperties, 'sizeRun', 'string');
        AddNullableProperty(LineProperties, 'size', 'string');
        AddNullableProperty(LineProperties, 'color', 'string');
        AddNullableProperty(LineProperties, 'colorCode', 'string');
        AddNullableProperty(LineProperties, 'colorDescription', 'string');
        AddNullableProperty(LineProperties, 'gtin', 'string');
        AddProperty(LineProperties, 'quantity', 'number');
        AddNullableProperty(LineProperties, 'unit', 'string');
        AddNullableProperty(LineProperties, 'sourcePage', 'integer');
        AddRequired(LineRequired, 'sourcePosition');
        AddRequired(LineRequired, 'purchaseOrderNumber');
        AddRequired(LineRequired, 'itemNumber');
        AddRequired(LineRequired, 'description');
        AddRequired(LineRequired, 'sizeRun');
        AddRequired(LineRequired, 'size');
        AddRequired(LineRequired, 'color');
        AddRequired(LineRequired, 'colorCode');
        AddRequired(LineRequired, 'colorDescription');
        AddRequired(LineRequired, 'gtin');
        AddRequired(LineRequired, 'quantity');
        AddRequired(LineRequired, 'unit');
        AddRequired(LineRequired, 'sourcePage');
        LineSchema.Add('type', 'object');
        LineSchema.Add('properties', LineProperties);
        LineSchema.Add('required', LineRequired);
        LineSchema.Add('additionalProperties', false);
        LineArray.Add('type', 'array');
        LineArray.Add('items', LineSchema);
        DocumentProperties.Add('lines', LineArray);

        Clear(StringArray);
        Clear(StringItem);
        StringItem.Add('type', 'string');
        StringArray.Add('type', 'array');
        StringArray.Add('items', StringItem);
        DocumentProperties.Add('warnings', StringArray);

        AddRequired(DocumentRequired, 'documentType');
        AddRequired(DocumentRequired, 'documentNumber');
        AddRequired(DocumentRequired, 'documentDate');
        AddRequired(DocumentRequired, 'expectedReceiptDate');
        AddRequired(DocumentRequired, 'vendorNumber');
        AddRequired(DocumentRequired, 'vendorName');
        AddRequired(DocumentRequired, 'vendorShipmentNumber');
        AddRequired(DocumentRequired, 'vendorInvoiceNumber');
        AddRequired(DocumentRequired, 'printedTotalQuantity');
        AddRequired(DocumentRequired, 'purchaseOrderNumbers');
        AddRequired(DocumentRequired, 'lines');
        AddRequired(DocumentRequired, 'warnings');
        DocumentSchema.Add('type', 'object');
        DocumentSchema.Add('properties', DocumentProperties);
        DocumentSchema.Add('required', DocumentRequired);
        DocumentSchema.Add('additionalProperties', false);
        DocumentArray.Add('type', 'array');
        DocumentArray.Add('items', DocumentSchema);
        RootProperties.Add('documents', DocumentArray);

        AddRequired(RootRequired, 'schemaVersion');
        AddRequired(RootRequired, 'documents');
        RootSchema.Add('type', 'object');
        RootSchema.Add('properties', RootProperties);
        RootSchema.Add('required', RootRequired);
        RootSchema.Add('additionalProperties', false);
        exit(RootSchema);
    end;

    /// <summary>Adds a non-nullable property definition to a JSON schema property collection.</summary>
    /// <param name="Properties">Schema property collection to update.</param>
    /// <param name="PropertyName">Property name.</param>
    /// <param name="PropertyType">JSON schema type.</param>
    local procedure AddProperty(var Properties: JsonObject; PropertyName: Text; PropertyType: Text)
    var
        Property: JsonObject;
    begin
        Property.Add('type', PropertyType);
        Properties.Add(PropertyName, Property);
    end;

    /// <summary>Adds a property definition that accepts the specified type or null.</summary>
    /// <param name="Properties">Schema property collection to update.</param>
    /// <param name="PropertyName">Property name.</param>
    /// <param name="PropertyType">Non-null JSON schema type.</param>
    local procedure AddNullableProperty(var Properties: JsonObject; PropertyName: Text; PropertyType: Text)
    var
        Property: JsonObject;
        PropertyTypes: JsonArray;
    begin
        PropertyTypes.Add(PropertyType);
        PropertyTypes.Add('null');
        Property.Add('type', PropertyTypes);
        Properties.Add(PropertyName, Property);
    end;

    /// <summary>Adds a property name to a JSON schema required-property array.</summary>
    /// <param name="RequiredProperties">Required-property array to update.</param>
    /// <param name="PropertyName">Required property name.</param>
    local procedure AddRequired(var RequiredProperties: JsonArray; PropertyName: Text)
    begin
        RequiredProperties.Add(PropertyName);
    end;

    /// <summary>
    /// Returns the extraction rules that restrict the model to explicitly visible document values.
    /// </summary>
    /// <returns>The user prompt sent with every attachment.</returns>
    local procedure GetExtractionPrompt(): Text
    var
        Prompt: TextBuilder;
    begin
        Prompt.AppendLine('Extract structured data from this warehouse receipt attachment for Business Central.');
        Prompt.AppendLine('Extract only explicitly visible values. Never invent, complete, translate, reconcile, or infer identifiers.');
        Prompt.AppendLine('Return null for missing, empty, or placeholder values. Preserve identifiers as strings and retain leading zeroes.');
        Prompt.AppendLine('Normalize a complete unambiguous date to YYYY-MM-DD; otherwise retain the visible value.');
        Prompt.AppendLine('Every returned item line must have a numeric quantity. Read it only from the quantity cell visually aligned with that same item row, never from PDF text order, and interpret German decimal commas correctly. Use 0 only when the visual quantity cell for that row is clearly present and blank; add a warning when the cell or alignment is unreadable or ambiguous.');
        Prompt.AppendLine('Extract printedTotalQuantity only from an explicitly printed, labelled document total such as Gesamtmenge, Total quantity, or pieces. Never calculate it from the extracted lines; return null when no such total is printed or its meaning is ambiguous.');
        Prompt.AppendLine('Keep descriptions, sizes, colors, and units as printed. Do not infer Business Central item or purchase line numbers.');
        Prompt.AppendLine('For each line, extract the explicitly printed item number, size run, size, colour code, colour description, and GTIN into their separate fields. Return null for each value that is not printed.');
        Prompt.AppendLine('A column headed GG, Größengang, Größenleiste, or Size run is the size run. Whenever such a column exists, return its row value as sizeRun for every line, for example "DG"; never leave sizeRun null when that cell is filled.');
        Prompt.AppendLine('Do not translate colour descriptions or combine the colour code with colorDescription. The legacy color field may retain the complete printed colour value.');
        Prompt.AppendLine('When no separate colour column exists but the description contains a clearly delimited colour segment such as "Sapporo skirt / 001 White", the printed code is explicitly visible: return colorCode "001", colorDescription "White", and color "001 White". Do not derive a colour code from a colour name alone.');
        Prompt.AppendLine('Associate lines only with explicitly printed purchase order numbers; otherwise use null.');
        Prompt.AppendLine('Keep multiple documents separate and in source order. Use one-based PDF page numbers when available.');
        Prompt.AppendLine('Add short warnings for ambiguous, contradictory, unreadable, or incomplete data.');
        Prompt.AppendLine('For forms, associate values by their visual row and column, not by PDF text extraction order. A blank line next to a label means that field is null.');
        Prompt.AppendLine('Map Kred.-Liefernummer to vendorShipmentNumber, Kred.-Rechnungsnummer or Supplier invoice no. to vendorInvoiceNumber, Lieferscheinnummer to documentNumber, and Erwarteter Wareneingang to expectedReceiptDate. Never substitute one identifier for another.');
        Prompt.AppendLine('A value visually aligned with Kred.-Liefernummer is vendorShipmentNumber even when extracted text places it near Lieferscheinnummer. If Lieferscheinnummer itself is blank, documentNumber is null.');
        Prompt.AppendLine('Extract expectedReceiptDate only when an expected delivery or goods receipt date is explicitly stated; otherwise return null.');
        Prompt.Append('Return only JSON conforming to the supplied schema.');
        exit(Prompt.ToText());
    end;

    /// <summary>
    /// Reads output text from both supported Responses API response shapes.
    /// </summary>
    /// <param name="ResponseJson">Parsed Responses API response.</param>
    /// <returns>The model-generated extraction JSON text.</returns>
    local procedure GetOutputText(ResponseJson: JsonObject): Text
    var
        Output: JsonArray;
        Content: JsonArray;
        OutputToken: JsonToken;
        ContentToken: JsonToken;
        ValueToken: JsonToken;
        OutputObject: JsonObject;
        ContentObject: JsonObject;
    begin
        if ResponseJson.Get('output_text', ValueToken) then
            exit(ValueToken.AsValue().AsText());

        if not ResponseJson.Get('output', ValueToken) then
            Error(NoOutputErr);
        Output := ValueToken.AsArray();
        foreach OutputToken in Output do begin
            OutputObject := OutputToken.AsObject();
            if OutputObject.Get('content', ValueToken) then begin
                Content := ValueToken.AsArray();
                foreach ContentToken in Content do begin
                    ContentObject := ContentToken.AsObject();
                    if ContentObject.Get('type', ValueToken) then
                        if ValueToken.AsValue().AsText() = 'output_text' then
                            if ContentObject.Get('text', ValueToken) then
                                exit(ValueToken.AsValue().AsText());
                end;
            end;
        end;

        Error(NoOutputErr);
    end;

    /// <summary>Reads a nullable JSON string and maps a missing or null value to an empty AL text.</summary>
    /// <param name="JsonObject">Object containing the property.</param>
    /// <param name="PropertyName">Property to read.</param>
    /// <returns>The property text or an empty string.</returns>
    local procedure GetNullableText(JsonObject: JsonObject; PropertyName: Text): Text
    var
        JsonToken: JsonToken;
    begin
        if not JsonObject.Get(PropertyName, JsonToken) then
            exit('');

        if JsonToken.AsValue().IsNull() then
            exit('');

        exit(JsonToken.AsValue().AsText());
    end;

    /// <summary>Returns the validated documents array from one attachment extraction.</summary>
    /// <param name="ExtractionResult">Parsed extraction result for one attachment.</param>
    /// <returns>The contained documents array.</returns>
    local procedure GetDocuments(ExtractionResult: JsonObject): JsonArray
    var
        DocumentsToken: JsonToken;
    begin
        if not ExtractionResult.Get('documents', DocumentsToken) then
            Error(InvalidDocumentsErr);

        if not DocumentsToken.IsArray() then
            Error(InvalidDocumentsErr);

        exit(DocumentsToken.AsArray());
    end;

    /// <summary>
    /// Merges a scalar value across documents and rejects conflicting non-empty values.
    /// </summary>
    /// <param name="CurrentValue">Previously collected value, updated when empty.</param>
    /// <param name="NewValue">Newly extracted value.</param>
    /// <param name="FieldName">Field description used in conflict errors.</param>
    local procedure MergeTextValue(var CurrentValue: Text; NewValue: Text; FieldName: Text)
    begin
        if NewValue = '' then
            exit;

        if CurrentValue = '' then begin
            CurrentValue := NewValue;
            exit;
        end;

        if CurrentValue <> NewValue then
            Error(ConflictingValuesErr, FieldName, CurrentValue, NewValue);
    end;

    /// <summary>
    /// Collects unique purchase order numbers from one document without truncating oversized identifiers.
    /// </summary>
    /// <param name="DocumentObject">Extracted document object.</param>
    /// <param name="PurchaseOrderNumbers">Combined unique purchase order number list.</param>
    local procedure CollectPurchaseOrderNumbers(DocumentObject: JsonObject; var PurchaseOrderNumbers: List of [Code[20]])
    var
        PurchaseOrderNumbersArray: JsonArray;
        PurchaseOrderNumberToken: JsonToken;
        PurchaseOrderNumbersToken: JsonToken;
        PurchaseOrderNo: Code[20];
        PurchaseOrderNumberText: Text;
    begin
        if not DocumentObject.Get('purchaseOrderNumbers', PurchaseOrderNumbersToken) then
            Error(InvalidPurchaseOrderNumbersErr);

        if not PurchaseOrderNumbersToken.IsArray() then
            Error(InvalidPurchaseOrderNumbersErr);

        PurchaseOrderNumbersArray := PurchaseOrderNumbersToken.AsArray();
        foreach PurchaseOrderNumberToken in PurchaseOrderNumbersArray do begin
            if not PurchaseOrderNumberToken.IsValue() then
                Error(InvalidPurchaseOrderNumbersErr);
            if PurchaseOrderNumberToken.AsValue().IsNull() then
                Error(InvalidPurchaseOrderNumbersErr);

            PurchaseOrderNumberText := PurchaseOrderNumberToken.AsValue().AsText();
            if PurchaseOrderNumberText <> '' then begin
                if StrLen(PurchaseOrderNumberText) > MaxStrLen(PurchaseOrderNo) then
                    Error(PurchaseOrderNoTooLongErr, PurchaseOrderNumberText, MaxStrLen(PurchaseOrderNo));

                PurchaseOrderNo := CopyStr(PurchaseOrderNumberText, 1, MaxStrLen(PurchaseOrderNo));
                if not PurchaseOrderNumbers.Contains(PurchaseOrderNo) then
                    PurchaseOrderNumbers.Add(PurchaseOrderNo);
            end;
        end;
    end;

    /// <summary>
    /// Validates every extracted number against an open warehouse request before any source lines are retrieved.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="PurchaseOrderNumbers">Unique extracted purchase order numbers.</param>
    local procedure ValidatePurchaseOrderNumbers(WarehouseReceiptNo: Code[20]; PurchaseOrderNumbers: List of [Code[20]])
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseRequest: Record "Warehouse Request";
        WarehouseReceiptFunctions: Codeunit "BET FN Warehouse Receipt Funcs";
        PurchaseOrderNo: Code[20];
        PurchaseOrderNoToValidate: Code[20];
    begin
        if PurchaseOrderNumbers.Count() = 0 then
            Error(PurchaseOrderNoMissingErr);

        WarehouseReceiptHeader.Get(WarehouseReceiptNo);
        foreach PurchaseOrderNo in PurchaseOrderNumbers do begin
            PurchaseOrderNoToValidate := PurchaseOrderNo;
            Clear(WarehouseRequest);
            WarehouseReceiptFunctions.ValidatePurchOrderNo(
                WarehouseReceiptHeader,
                WarehouseRequest,
                PurchaseOrderNoToValidate);
        end;
    end;

    /// <summary>
    /// Validates available extracted header values, asks for confirmation, and writes the confirmed values.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="VendorShipmentNo">Extracted vendor shipment number.</param>
    /// <param name="VendorInvoiceNo">Extracted vendor invoice number.</param>
    /// <param name="ExpectedReceiptDateText">Extracted ISO date text.</param>
    /// <param name="ExpectedReceiptDate">Returns the validated Business Central date.</param>
    /// <returns>True when the user confirmed and the values were written; otherwise false.</returns>
    local procedure ApplyHeaderValues(WarehouseReceiptNo: Code[20]; VendorShipmentNo: Text; VendorInvoiceNo: Text; ExpectedReceiptDateText: Text; var ExpectedReceiptDate: Date): Boolean
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if (ExpectedReceiptDateText <> '') and not Evaluate(ExpectedReceiptDate, ExpectedReceiptDateText, 9) then
            Error(InvalidExpectedReceiptDateErr, ExpectedReceiptDateText);

        if VendorShipmentNo <> '' then begin
            WarehouseReceiptHeader.Get(WarehouseReceiptNo);
            if StrLen(VendorShipmentNo) > MaxStrLen(WarehouseReceiptHeader."Vendor Shipment No.") then
                Error(
                    VendorShipmentNoTooLongErr,
                    VendorShipmentNo,
                    MaxStrLen(WarehouseReceiptHeader."Vendor Shipment No."));
        end;

        if VendorInvoiceNo <> '' then begin
            WarehouseReceiptHeader.Get(WarehouseReceiptNo);
            if StrLen(VendorInvoiceNo) > MaxStrLen(WarehouseReceiptHeader."BET FN Vendor Invoice No") then
                Error(
                    VendorInvoiceNoTooLongErr,
                    VendorInvoiceNo,
                    MaxStrLen(WarehouseReceiptHeader."BET FN Vendor Invoice No"));
        end;

        if not ConfirmManagement.GetResponse(
             StrSubstNo(ApplyExtractionQst, WarehouseReceiptNo),
             false)
        then
            exit(false);

        SetHeaderValues(WarehouseReceiptNo, VendorShipmentNo, VendorInvoiceNo, ExpectedReceiptDate);
        exit(true);
    end;

    /// <summary>
    /// Writes available validated OCR header values and leaves fields unchanged when no value was extracted.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="VendorShipmentNo">Validated vendor shipment number.</param>
    /// <param name="VendorInvoiceNo">Validated vendor invoice number.</param>
    /// <param name="ExpectedReceiptDate">Validated expected receipt date.</param>
    local procedure SetHeaderValues(WarehouseReceiptNo: Code[20]; VendorShipmentNo: Text; VendorInvoiceNo: Text; ExpectedReceiptDate: Date)
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        if (VendorShipmentNo = '') and (VendorInvoiceNo = '') and (ExpectedReceiptDate = 0D) then
            exit;

        WarehouseReceiptHeader.Get(WarehouseReceiptNo);
        if VendorShipmentNo <> '' then
            WarehouseReceiptHeader.Validate(
                "Vendor Shipment No.",
                CopyStr(VendorShipmentNo, 1, MaxStrLen(WarehouseReceiptHeader."Vendor Shipment No.")));
        if VendorInvoiceNo <> '' then
            WarehouseReceiptHeader.Validate(
                "BET FN Vendor Invoice No",
                CopyStr(VendorInvoiceNo, 1, MaxStrLen(WarehouseReceiptHeader."BET FN Vendor Invoice No")));
        if ExpectedReceiptDate <> 0D then
            WarehouseReceiptHeader.Validate("BET FN Expected Receipt Date", ExpectedReceiptDate);
        WarehouseReceiptHeader.Modify(true);
    end;

    /// <summary>
    /// Retrieves source lines for each extracted purchase order through the established warehouse receipt logic.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="PurchaseOrderNumbers">Validated unique purchase order numbers.</param>
    local procedure GetSourceDocuments(WarehouseReceiptNo: Code[20]; PurchaseOrderNumbers: List of [Code[20]])
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptFunctions: Codeunit "BET FN Warehouse Receipt Funcs";
        PurchaseOrderNo: Code[20];
        PurchaseOrderNoToGet: Code[20];
    begin
        WarehouseReceiptHeader.Get(WarehouseReceiptNo);
        foreach PurchaseOrderNo in PurchaseOrderNumbers do begin
            PurchaseOrderNoToGet := PurchaseOrderNo;
            WarehouseReceiptFunctions.GetSourceDocument_FN(
                WarehouseReceiptHeader,
                PurchaseOrderNoToGet);
        end;
    end;

    /// <summary>
    /// Resolves all extracted delivery-note lines before changing any warehouse receipt quantity.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="AttachmentResults">Combined extraction results for all processed attachments.</param>
    local procedure SetQuantitiesToReceive(WarehouseReceiptNo: Code[20]; AttachmentResults: JsonArray)
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        LineQuantities: Dictionary of [Integer, Decimal];
        WarehouseReceiptLineNo: Integer;
        Quantity: Decimal;
    begin
        BuildLineQuantities(WarehouseReceiptNo, AttachmentResults, LineQuantities);
        ConfirmAndLimitOverReceiptQuantities(WarehouseReceiptNo, LineQuantities);

        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptNo);
        if WarehouseReceiptLine.FindSet(true) then
            repeat
                WarehouseReceiptLine.Validate("Qty. to Receive", 0);
                WarehouseReceiptLine.Modify(true);
            until WarehouseReceiptLine.Next() = 0;

        foreach WarehouseReceiptLineNo in LineQuantities.Keys() do begin
            LineQuantities.Get(WarehouseReceiptLineNo, Quantity);
            WarehouseReceiptLine.Get(WarehouseReceiptNo, WarehouseReceiptLineNo);
            WarehouseReceiptLine.Validate("Qty. to Receive", Quantity);
            WarehouseReceiptLine.Modify(true);
        end;
    end;

    /// <summary>Confirms and limits OCR quantities that exceed the existing Fashion over-receipt maximum.</summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="LineQuantities">Quantity plan aggregated by warehouse receipt line number.</param>
    local procedure ConfirmAndLimitOverReceiptQuantities(WarehouseReceiptNo: Code[20]; var LineQuantities: Dictionary of [Integer, Decimal])
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        ConfirmManagement: Codeunit "Confirm Management";
        WarehouseReceiptLineNos: List of [Integer];
        WarehouseReceiptLineNo: Integer;
        DeliveryQuantity: Decimal;
        MaxQtyAllowed: Decimal;
    begin
        WarehouseReceiptLineNos := LineQuantities.Keys();
        foreach WarehouseReceiptLineNo in WarehouseReceiptLineNos do begin
            LineQuantities.Get(WarehouseReceiptLineNo, DeliveryQuantity);
            WarehouseReceiptLine.Get(WarehouseReceiptNo, WarehouseReceiptLineNo);
            if DeliveryQuantity > WarehouseReceiptLine."Qty. Outstanding" then
                if TryGetLimitedOverReceiptMaximum(WarehouseReceiptLine, MaxQtyAllowed) then
                    if DeliveryQuantity > MaxQtyAllowed then begin
                        if not ConfirmManagement.GetResponse(
                             StrSubstNo(
                                 LimitOverReceiptQst,
                                 WarehouseReceiptLine."Item No.",
                                 WarehouseReceiptLine."Variant Code",
                                 WarehouseReceiptLine."BET FN Colour",
                                 WarehouseReceiptLine."BET FN Size Run",
                                 WarehouseReceiptLine."BET FN Size",
                                 DeliveryQuantity,
                                 MaxQtyAllowed),
                             false)
                        then
                            Error(
                                OverReceiptNotAcceptedErr,
                                WarehouseReceiptLine."Item No.",
                                WarehouseReceiptLine."Variant Code",
                                WarehouseReceiptLine."BET FN Colour",
                                WarehouseReceiptLine."BET FN Size Run",
                                WarehouseReceiptLine."BET FN Size",
                                DeliveryQuantity,
                                MaxQtyAllowed);

                        LineQuantities.Set(WarehouseReceiptLineNo, MaxQtyAllowed);
                    end;
        end;
    end;

    /// <summary>Calculates the configured percentage limit for the OCR confirmation without changing over-receipt logic.</summary>
    /// <param name="WarehouseReceiptLine">Warehouse receipt line to evaluate.</param>
    /// <param name="MaxQtyAllowed">Returns the configured maximum quantity.</param>
    /// <returns>True when a positive percentage limit is configured.</returns>
    local procedure TryGetLimitedOverReceiptMaximum(WarehouseReceiptLine: Record "Warehouse Receipt Line"; var MaxQtyAllowed: Decimal): Boolean
    var
        PurchaseLine: Record "Purchase Line";
        OverReceiptCode: Record "Over-Receipt Code";
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
        UoMMgt: Codeunit "Unit of Measure Management";
        OriginalQuantity: Decimal;
        OverReceiptCodeValue: Code[20];
    begin
        if not OverReceiptMgt.IsOverReceiptAllowed() then
            exit(false);

        PurchaseLine.Get(
            WarehouseReceiptLine."Source Subtype",
            WarehouseReceiptLine."Source No.",
            WarehouseReceiptLine."Source Line No.");
        OverReceiptCodeValue := WarehouseReceiptLine."Over-Receipt Code";
        if OverReceiptCodeValue = '' then
            OverReceiptCodeValue := OverReceiptMgt.GetDefaultOverReceiptCode(PurchaseLine);
        if not OverReceiptCode.Get(OverReceiptCodeValue) then
            exit(false);
        if OverReceiptCode."Over-Receipt Tolerance %" <= 0 then
            exit(false);

        OriginalQuantity := PurchaseLine.Quantity - PurchaseLine."Over-Receipt Quantity";
        if OriginalQuantity <= 0 then
            exit(false);

        MaxQtyAllowed := OriginalQuantity * (1 + OverReceiptCode."Over-Receipt Tolerance %" / 100);
        MaxQtyAllowed := UoMMgt.RoundQty(MaxQtyAllowed, PurchaseLine."Qty. Rounding Precision", '<');
        exit(true);
    end;

    /// <summary>Builds the complete warehouse-line quantity plan and fails before writes on missing or ambiguous matches.</summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="AttachmentResults">Combined extraction results for all processed attachments.</param>
    /// <param name="LineQuantities">Receives the quantity aggregated by warehouse receipt line number.</param>
    local procedure BuildLineQuantities(WarehouseReceiptNo: Code[20]; AttachmentResults: JsonArray; var LineQuantities: Dictionary of [Integer, Decimal])
    var
        AttachmentObject: JsonObject;
        DocumentObject: JsonObject;
        ExtractionResult: JsonObject;
        LineObject: JsonObject;
        AttachmentToken: JsonToken;
        DocumentToken: JsonToken;
        ExtractionToken: JsonToken;
        LineToken: JsonToken;
        LinesToken: JsonToken;
        Documents: JsonArray;
        Lines: JsonArray;
    begin
        foreach AttachmentToken in AttachmentResults do begin
            AttachmentObject := AttachmentToken.AsObject();
            AttachmentObject.Get('extraction', ExtractionToken);
            ExtractionResult := ExtractionToken.AsObject();
            Documents := GetDocuments(ExtractionResult);

            foreach DocumentToken in Documents do begin
                DocumentObject := DocumentToken.AsObject();
                if not DocumentObject.Get('lines', LinesToken) then
                    Error(InvalidExtractedLinesErr);
                if not LinesToken.IsArray() then
                    Error(InvalidExtractedLinesErr);

                Lines := LinesToken.AsArray();
                ValidatePrintedTotalQuantity(DocumentObject, Lines);
                foreach LineToken in Lines do begin
                    if not LineToken.IsObject() then
                        Error(InvalidExtractedLineErr);
                    LineObject := LineToken.AsObject();
                    AddLineQuantity(WarehouseReceiptNo, LineObject, LineQuantities);
                end;
            end;
        end;
    end;

    /// <summary>Rejects a document when its extracted line sum differs from an explicitly printed total quantity.</summary>
    /// <param name="DocumentObject">Extracted document containing the optional printed total.</param>
    /// <param name="Lines">Extracted document lines whose quantities are summed.</param>
    local procedure ValidatePrintedTotalQuantity(DocumentObject: JsonObject; Lines: JsonArray)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        LineObject: JsonObject;
        LineToken: JsonToken;
        PrintedTotalToken: JsonToken;
        DocumentNo: Text;
        SourcePosition: Text;
        PrintedTotalQuantity: Decimal;
        ExtractedTotalQuantity: Decimal;
    begin
        DocumentNo := GetNullableText(DocumentObject, 'documentNumber');
        if DocumentNo = '' then
            DocumentNo := '?';

        if not DocumentObject.Get('printedTotalQuantity', PrintedTotalToken) then
            Error(InvalidPrintedTotalQuantityErr, DocumentNo);
        if not PrintedTotalToken.IsValue() then
            Error(InvalidPrintedTotalQuantityErr, DocumentNo);
        if PrintedTotalToken.AsValue().IsNull() then
            exit;

        PrintedTotalQuantity := PrintedTotalToken.AsValue().AsDecimal();
        if PrintedTotalQuantity < 0 then
            Error(InvalidPrintedTotalQuantityErr, DocumentNo);

        foreach LineToken in Lines do begin
            if not LineToken.IsObject() then
                Error(InvalidExtractedLineErr);
            LineObject := LineToken.AsObject();
            SourcePosition := GetNullableText(LineObject, 'sourcePosition');
            if SourcePosition = '' then
                SourcePosition := '?';
            ExtractedTotalQuantity += GetLineQuantity(LineObject, SourcePosition);
        end;

        if ExtractedTotalQuantity <> PrintedTotalQuantity then begin
            if ConfirmManagement.GetResponse(
                 StrSubstNo(
                    PrintedTotalQuantityMismatchQst,
                    DocumentNo,
                    PrintedTotalQuantity,
                    ExtractedTotalQuantity),
                 false)
            then
                exit;

            Error(
                PrintedTotalQuantityMismatchErr,
                DocumentNo,
                PrintedTotalQuantity,
                ExtractedTotalQuantity);
        end;
    end;

    /// <summary>Matches one extracted delivery-note line and adds its quantity to the target receipt line.</summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="LineObject">Extracted delivery-note line.</param>
    /// <param name="LineQuantities">Quantity plan aggregated by warehouse receipt line number.</param>
    local procedure AddLineQuantity(WarehouseReceiptNo: Code[20]; LineObject: JsonObject; var LineQuantities: Dictionary of [Integer, Decimal])
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        PurchaseOrderNo: Code[20];
        ItemNo: Code[20];
        ColourCode: Code[35];
        SizeRun: Code[10];
        Size: Code[10];
        GTIN: Code[50];
        SourcePosition: Text;
        Quantity: Decimal;
        CurrentQuantity: Decimal;
        WarehouseReceiptLineNo: Integer;
    begin
        SourcePosition := GetNullableText(LineObject, 'sourcePosition');
        if SourcePosition = '' then
            SourcePosition := '?';

        PurchaseOrderNo := CopyStr(CopyRequiredLineValue(LineObject, 'purchaseOrderNumber', PurchaseOrderFieldLbl, SourcePosition, MaxStrLen(PurchaseOrderNo)), 1, MaxStrLen(PurchaseOrderNo));
        ItemNo := CopyStr(CopyRequiredLineValue(LineObject, 'itemNumber', ItemNumberFieldLbl, SourcePosition, MaxStrLen(ItemNo)), 1, MaxStrLen(ItemNo));
        ColourCode := CopyStr(CopyRequiredLineValue(LineObject, 'colorCode', ColourCodeFieldLbl, SourcePosition, MaxStrLen(ColourCode)), 1, MaxStrLen(ColourCode));
        Size := CopyStr(CopyRequiredLineValue(LineObject, 'size', SizeFieldLbl, SourcePosition, MaxStrLen(Size)), 1, MaxStrLen(Size));
        SizeRun := CopyStr(CopyOptionalLineValue(LineObject, 'sizeRun', 'size run', SourcePosition, MaxStrLen(SizeRun)), 1, MaxStrLen(SizeRun));
        GTIN := CopyStr(CopyOptionalLineValue(LineObject, 'gtin', 'GTIN', SourcePosition, MaxStrLen(GTIN)), 1, MaxStrLen(GTIN));
        Quantity := GetLineQuantity(LineObject, SourcePosition);

        WarehouseReceiptLineNo := FindWarehouseReceiptLine(
            WarehouseReceiptNo, PurchaseOrderNo, ItemNo, ColourCode, SizeRun, Size, GTIN, WarehouseReceiptLine);
        if WarehouseReceiptLineNo = 0 then
            Error(NoMatchingReceiptLineErr, SourcePosition, PurchaseOrderNo, ItemNo, ColourCode, SizeRun, Size, GTIN);
        if WarehouseReceiptLineNo < 0 then
            Error(AmbiguousReceiptLineErr, SourcePosition, PurchaseOrderNo, ItemNo, ColourCode, SizeRun, Size, GTIN);

        if LineQuantities.Get(WarehouseReceiptLineNo, CurrentQuantity) then begin
            LineQuantities.Remove(WarehouseReceiptLineNo);
            LineQuantities.Add(WarehouseReceiptLineNo, CurrentQuantity + Quantity);
        end else
            LineQuantities.Add(WarehouseReceiptLineNo, Quantity);
    end;

    /// <summary>Finds one target line by unique GTIN first, then by the complete Fashion variant identity.</summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="PurchaseOrderNo">Extracted purchase order number.</param>
    /// <param name="ItemNo">Extracted item number.</param>
    /// <param name="ColourCode">Extracted colour code.</param>
    /// <param name="SizeRun">Extracted optional size run.</param>
    /// <param name="Size">Extracted size.</param>
    /// <param name="GTIN">Extracted optional GTIN.</param>
    /// <param name="WarehouseReceiptLine">Returns the uniquely matched warehouse receipt line.</param>
    /// <returns>The matched line number, zero when none match, or minus one when the match is ambiguous.</returns>
    local procedure FindWarehouseReceiptLine(WarehouseReceiptNo: Code[20]; PurchaseOrderNo: Code[20]; ItemNo: Code[20]; ColourCode: Code[35]; SizeRun: Code[10]; Size: Code[10]; GTIN: Code[50]; var WarehouseReceiptLine: Record "Warehouse Receipt Line"): Integer
    begin
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptNo);
        WarehouseReceiptLine.SetRange("Source No.", PurchaseOrderNo);
        if GTIN <> '' then begin
            WarehouseReceiptLine.SetRange("BET FN GTIN Code", GTIN);
            if WarehouseReceiptLine.Count() = 1 then begin
                WarehouseReceiptLine.FindFirst();
                exit(WarehouseReceiptLine."Line No.");
            end;
            WarehouseReceiptLine.SetRange("BET FN GTIN Code");
        end;

        WarehouseReceiptLine.SetRange("Item No.", ItemNo);
        WarehouseReceiptLine.SetRange("BET FN Colour", ColourCode);
        WarehouseReceiptLine.SetRange("BET FN Size", Size);
        if SizeRun <> '' then
            WarehouseReceiptLine.SetRange("BET FN Size Run", SizeRun);

        case WarehouseReceiptLine.Count() of
            0:
                exit(0);
            1:
                begin
                    WarehouseReceiptLine.FindFirst();
                    exit(WarehouseReceiptLine."Line No.");
                end;
            else
                exit(-1);
        end;
    end;

    /// <summary>Reads a required line identity value and rejects missing or oversized values.</summary>
    /// <param name="LineObject">Extracted delivery-note line.</param>
    /// <param name="PropertyName">JSON property name.</param>
    /// <param name="FieldName">Field caption used in validation errors.</param>
    /// <param name="SourcePosition">Delivery-note line position used in validation errors.</param>
    /// <param name="MaximumLength">Maximum target field length.</param>
    /// <returns>The validated text value.</returns>
    local procedure CopyRequiredLineValue(LineObject: JsonObject; PropertyName: Text; FieldName: Text; SourcePosition: Text; MaximumLength: Integer): Text
    var
        ValueText: Text;
    begin
        ValueText := GetNullableText(LineObject, PropertyName);
        if ValueText = '' then
            Error(MissingLineValueErr, FieldName, SourcePosition);

        exit(CopyCheckedLineValue(ValueText, FieldName, SourcePosition, MaximumLength));
    end;

    /// <summary>Reads an optional line identity value and rejects oversized values.</summary>
    /// <param name="LineObject">Extracted delivery-note line.</param>
    /// <param name="PropertyName">JSON property name.</param>
    /// <param name="FieldName">Field caption used in validation errors.</param>
    /// <param name="SourcePosition">Delivery-note line position used in validation errors.</param>
    /// <param name="MaximumLength">Maximum target field length.</param>
    /// <returns>The validated text value or an empty string.</returns>
    local procedure CopyOptionalLineValue(LineObject: JsonObject; PropertyName: Text; FieldName: Text; SourcePosition: Text; MaximumLength: Integer): Text
    begin
        exit(CopyCheckedLineValue(GetNullableText(LineObject, PropertyName), FieldName, SourcePosition, MaximumLength));
    end;

    /// <summary>Copies a line identity value only when it fits the corresponding Business Central field.</summary>
    /// <param name="ValueText">Extracted identity value.</param>
    /// <param name="FieldName">Field caption used in validation errors.</param>
    /// <param name="SourcePosition">Delivery-note line position used in validation errors.</param>
    /// <param name="MaximumLength">Maximum target field length.</param>
    /// <returns>The validated text value.</returns>
    local procedure CopyCheckedLineValue(ValueText: Text; FieldName: Text; SourcePosition: Text; MaximumLength: Integer): Text
    begin
        if StrLen(ValueText) > MaximumLength then
            Error(ExtractedLineValueTooLongErr, FieldName, ValueText, SourcePosition, MaximumLength);

        exit(CopyStr(ValueText, 1, MaximumLength));
    end;

    /// <summary>Reads a non-negative quantity from an extracted delivery-note line.</summary>
    /// <param name="LineObject">Extracted delivery-note line.</param>
    /// <param name="SourcePosition">Delivery-note line position used in validation errors.</param>
    /// <returns>The extracted non-negative quantity.</returns>
    local procedure GetLineQuantity(LineObject: JsonObject; SourcePosition: Text): Decimal
    var
        QuantityToken: JsonToken;
        Quantity: Decimal;
    begin
        if not LineObject.Get('quantity', QuantityToken) then
            Error(InvalidLineQuantityErr, SourcePosition);
        if not QuantityToken.IsValue() then
            Error(InvalidLineQuantityErr, SourcePosition);
        if QuantityToken.AsValue().IsNull() then
            Error(InvalidLineQuantityErr, SourcePosition);

        Quantity := QuantityToken.AsValue().AsDecimal();
        if Quantity < 0 then
            Error(NegativeLineQuantityErr, SourcePosition);

        exit(Quantity);
    end;

}