namespace BeTerna.Fashion.Warehouse;

using Microsoft.Foundation.Attachment;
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
        DataUriLbl: Label 'data:%1;base64,%2', Locked = true;
        DownloadFileNameLbl: Label 'Warehouse Receipt %1 OCR.json', Comment = '%1 = warehouse receipt number';
        InvalidExtractionResultErr: Label 'The extraction result for %1 is not valid JSON.', Comment = '%1 = attachment file name';
        InvalidServiceResponseErr: Label 'The OCR service returned an invalid response.';
        JsonFileFilterLbl: Label 'JSON files (*.json)|*.json';
        NoOutputErr: Label 'The OCR service response does not contain extracted output.';
        RequestFailedErr: Label 'The request for attachment %1 could not be sent.', Comment = '%1 = attachment file name';
        ServiceErrorErr: Label 'The OCR service returned HTTP status %1: %2', Comment = '%1 = HTTP status code, %2 = response body';
        SetupMissingErr: Label 'Set up Warehouse Receipt OCR before sending attachments.';
        UnsupportedFileTypeErr: Label 'File extension %1 is not supported.', Comment = '%1 = file extension';
        InvalidDocumentsErr: Label 'The extraction result does not contain a valid documents array.';
        InvalidDocumentErr: Label 'The documents array contains an invalid document.';
        ConflictingValuesErr: Label 'Conflicting values were extracted for %1: %2 and %3.', Comment = '%1 = field, %2/%3 = values';
        VendorShipmentNumberFieldLbl: Label 'vendor shipment number';
        ExpectedReceiptDateFieldLbl: Label 'expected receipt date';
        InvalidPurchaseOrderNumbersErr: Label 'The extraction result does not contain a valid purchase order numbers array.';
        PurchaseOrderNoTooLongErr: Label 'The extracted purchase order number %1 exceeds the maximum length of %2 characters.', Comment = '%1 = purchase order number, %2 = maximum length';
        InvalidExpectedReceiptDateErr: Label 'The extracted expected receipt date %1 is not a valid ISO date.', Comment = '%1 = extracted date';
        VendorShipmentNoTooLongErr: Label 'The extracted vendor shipment number %1 exceeds the maximum length of %2 characters.', Comment = '%1 = vendor shipment number, %2 = maximum length';
        ApplyExtractionQst: Label 'Process the OCR result for warehouse receipt %1? Available header values will be applied and the source documents will be retrieved.', Comment = '%1 = warehouse receipt number';
        PurchaseOrderNoMissingErr: Label 'No purchase order number was extracted.';

    /// <summary>
    /// Processes all supported attachments of a warehouse receipt and applies the confirmed extraction result.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Warehouse receipt number whose attachments are processed.</param>
    procedure SendToOCR(WarehouseReceiptNo: Code[20])
    var
        DocumentAttachment: Record "Document Attachment";
        TempBlob: Codeunit "Temp Blob";
        ResultTempBlob: Codeunit "Temp Blob";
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
        ExpectedReceiptDateText: Text;
        PurchaseOrderNumbers: List of [Code[20]];
        ExpectedReceiptDate: Date;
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

            ExtractionText := SendRequest(
                AttachmentInStream,
                DocumentAttachment."File Name",
                DocumentAttachment."File Extension");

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
        if ApplyHeaderValues(WarehouseReceiptNo, VendorShipmentNo, ExpectedReceiptDateText, ExpectedReceiptDate) then begin
            GetSourceDocuments(WarehouseReceiptNo, PurchaseOrderNumbers);
            SetHeaderValues(WarehouseReceiptNo, VendorShipmentNo, ExpectedReceiptDate);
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
    /// <param name="AttachmentInStream">Attachment content.</param>
    /// <param name="FileName">Attachment filename used by Foundry and error messages.</param>
    /// <param name="FileExtension">Attachment extension used to select input and MIME types.</param>
    /// <returns>The JSON text produced by the model.</returns>
    local procedure SendRequest(
        AttachmentInStream: InStream;
        FileName: Text;
        FileExtension: Text): Text
    var
        OCRSetup: Record "BET FN Whse. Rcpt. OCR Setup";
        Base64Convert: Codeunit "Base64 Convert";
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
            FileExtension,
            Base64Convert.ToBase64(AttachmentInStream));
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

    /// <summary>
    /// Loads the singleton OCR setup and verifies endpoint, deployment, and API key configuration.
    /// </summary>
    /// <param name="OCRSetup">Returns the validated OCR setup record.</param>
    local procedure GetAndValidateSetup(var OCRSetup: Record "BET FN Whse. Rcpt. OCR Setup")
    begin
        if not OCRSetup.Get() then
            Error(SetupMissingErr);

        OCRSetup.TestField("Azure OpenAI Endpoint");
        OCRSetup.TestField("Model Deployment");
        if not OCRSetup.HasApiKey() then
            Error(ApiKeyMissingErr);
    end;

    /// <summary>
    /// Builds the Responses API request containing the attachment, prompt, and strict extraction schema.
    /// </summary>
    /// <param name="ModelDeployment">Configured Foundry model deployment.</param>
    /// <param name="FileName">Original attachment filename.</param>
    /// <param name="FileExtension">Attachment extension.</param>
    /// <param name="Base64Data">Base64-encoded attachment content.</param>
    /// <returns>The complete Responses API request object.</returns>
    local procedure BuildRequest(ModelDeployment: Text; FileName: Text; FileExtension: Text; Base64Data: Text): JsonObject
    var
        RequestJson: JsonObject;
        InputMessage: JsonObject;
        FileContent: JsonObject;
        PromptContent: JsonObject;
        TextConfiguration: JsonObject;
        FormatConfiguration: JsonObject;
        Input: JsonArray;
        Content: JsonArray;
    begin
        FileContent.Add('type', GetInputType(FileExtension));
        if LowerCase(FileExtension) = 'pdf' then begin
            FileContent.Add('filename', FileName);
            FileContent.Add('file_data', StrSubstNo(DataUriLbl, GetMimeType(FileExtension), Base64Data));
        end else
            FileContent.Add('image_url', StrSubstNo(DataUriLbl, GetMimeType(FileExtension), Base64Data));
        Content.Add(FileContent);

        PromptContent.Add('type', 'input_text');
        PromptContent.Add('text', GetExtractionPrompt());
        Content.Add(PromptContent);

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
        EnumValues.Add('1.0');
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

        StringItem.Add('type', 'string');
        StringArray.Add('type', 'array');
        StringArray.Add('items', StringItem);
        DocumentProperties.Add('purchaseOrderNumbers', StringArray);

        AddNullableProperty(LineProperties, 'sourcePosition', 'string');
        AddNullableProperty(LineProperties, 'purchaseOrderNumber', 'string');
        AddProperty(LineProperties, 'description', 'string');
        AddNullableProperty(LineProperties, 'size', 'string');
        AddNullableProperty(LineProperties, 'color', 'string');
        AddNullableProperty(LineProperties, 'quantity', 'number');
        AddNullableProperty(LineProperties, 'unit', 'string');
        AddNullableProperty(LineProperties, 'sourcePage', 'integer');
        AddRequired(LineRequired, 'sourcePosition');
        AddRequired(LineRequired, 'purchaseOrderNumber');
        AddRequired(LineRequired, 'description');
        AddRequired(LineRequired, 'size');
        AddRequired(LineRequired, 'color');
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
        Prompt.AppendLine('Return quantities as JSON numbers and interpret German decimal commas correctly.');
        Prompt.AppendLine('Keep descriptions, sizes, colors, and units as printed. Do not infer Business Central item or purchase line numbers.');
        Prompt.AppendLine('Associate lines only with explicitly printed purchase order numbers; otherwise use null.');
        Prompt.AppendLine('Keep multiple documents separate and in source order. Use one-based PDF page numbers when available.');
        Prompt.AppendLine('Add short warnings for ambiguous, contradictory, unreadable, or incomplete data.');
        Prompt.AppendLine('For forms, associate values by their visual row and column, not by PDF text extraction order. A blank line next to a label means that field is null.');
        Prompt.AppendLine('Map Kred.-Liefernummer to vendorShipmentNumber, Lieferscheinnummer to documentNumber, and Erwarteter Wareneingang to expectedReceiptDate. Never substitute one identifier for another.');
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
    /// <param name="ExpectedReceiptDateText">Extracted ISO date text.</param>
    /// <param name="ExpectedReceiptDate">Returns the validated Business Central date.</param>
    /// <returns>True when the user confirmed and the values were written; otherwise false.</returns>
    local procedure ApplyHeaderValues(WarehouseReceiptNo: Code[20]; VendorShipmentNo: Text; ExpectedReceiptDateText: Text; var ExpectedReceiptDate: Date): Boolean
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

        if not ConfirmManagement.GetResponse(
             StrSubstNo(ApplyExtractionQst, WarehouseReceiptNo),
             false)
        then
            exit(false);

        SetHeaderValues(WarehouseReceiptNo, VendorShipmentNo, ExpectedReceiptDate);
        exit(true);
    end;

    /// <summary>
    /// Writes available validated OCR header values and leaves fields unchanged when no value was extracted.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt number.</param>
    /// <param name="VendorShipmentNo">Validated vendor shipment number.</param>
    /// <param name="ExpectedReceiptDate">Validated expected receipt date.</param>
    local procedure SetHeaderValues(WarehouseReceiptNo: Code[20]; VendorShipmentNo: Text; ExpectedReceiptDate: Date)
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        if (VendorShipmentNo = '') and (ExpectedReceiptDate = 0D) then
            exit;

        WarehouseReceiptHeader.Get(WarehouseReceiptNo);
        if VendorShipmentNo <> '' then
            WarehouseReceiptHeader.Validate(
                "Vendor Shipment No.",
                CopyStr(VendorShipmentNo, 1, MaxStrLen(WarehouseReceiptHeader."Vendor Shipment No.")));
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

    /// <summary>Maps an attachment extension to the Responses API input content type.</summary>
    /// <param name="FileExtension">Attachment extension.</param>
    /// <returns>input_file for PDFs or input_image for supported images.</returns>
    local procedure GetInputType(FileExtension: Text): Text
    begin
        if LowerCase(FileExtension) = 'pdf' then
            exit('input_file');

        exit('input_image');
    end;

    /// <summary>Maps a supported attachment extension to its MIME type.</summary>
    /// <param name="FileExtension">Attachment extension.</param>
    /// <returns>The MIME type used in the attachment data URI.</returns>
    local procedure GetMimeType(FileExtension: Text): Text
    begin
        case LowerCase(FileExtension) of
            'pdf':
                exit('application/pdf');
            'png':
                exit('image/png');
            'jpg', 'jpeg':
                exit('image/jpeg');
        end;

        Error(UnsupportedFileTypeErr, FileExtension);
    end;



}