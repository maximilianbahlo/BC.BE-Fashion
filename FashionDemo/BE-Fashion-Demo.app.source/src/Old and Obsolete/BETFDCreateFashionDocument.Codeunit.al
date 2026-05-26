#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594458 "BET FD Create Fashion Document"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateFashionDocSrcTabs();
        CreateAttachmentTypes();
        CreateFashionDocTypAssgd();
        CreateTypesOfSendDocument();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo fashion document source tables
    /// </summary>
    /// <param name="BETFNFashionDocSrcTabs"></param>
    /// <param name="TableNo"></param>
    local procedure CreateFashionDocSrcTabs(var BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs"; TableNo: Integer)
    begin
        BETFNFashionDocSrcTabs.Init();
        BETFNFashionDocSrcTabs."Source Table No." := TableNo;
        BETFNFashionDocSrcTabs."Use Media on Source Table" := true;
        BETFNFashionDocSrcTabs.Insert(true);
    end;

    /// <summary>
    /// Creates fashion document source tables
    /// </summary>
    local procedure CreateFashionDocSrcTabs()
    var
        BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs";
    begin
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::Item);
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::Customer);
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::Vendor);
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"Sales Header");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"Purchase Header");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"Sales Line");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"Purchase Line");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"Warehouse Receipt Header");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Colours Assigned");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Package Header");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Email Document Entry");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Material");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Admeasurement Scale");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Admeasurement Template");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Accessory");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Collection Header");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Quality Check Header");
        Clear(BETFNFashionDocSrcTabs);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabs, Database::"BET FN Deficiency Header"); // BET FN Sanction Header - obsolete
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo attachment types
    /// </summary>
    /// <param name="BETFNAttachmentType"></param>
    /// <param name="AttachmentTypeCode"></param>
    /// <param name="AttachmentTypeDesc"></param>
    local procedure CreateAttachmentType(var BETFNAttachmentType: Record "BET FN Attachment Type"; AttachmentTypeCode: Code[10]; AttachmentTypeDesc: Text[50])
    begin
        BETFNAttachmentType.Init();
        BETFNAttachmentType.Code := AttachmentTypeCode;
        BETFNAttachmentType.Description := AttachmentTypeDesc;
        BETFNAttachmentType.Insert(true);
    end;

    /// <summary>
    /// Creates fashion attachment types
    /// </summary>
    local procedure CreateAttachmentTypes()
    var
        BETFNAttachmentType: Record "BET FN Attachment Type";
    begin
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'DATABASE', 'Database');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'BACK', 'Backside');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'DETAIL', 'Details');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'FC', 'Fashion Cloud');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'FRONT', 'Front');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'LABEL', 'Shipping label');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'PRODUKTION', 'Production');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'PROTOKOLL', 'Protocol measurement table');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'RET-LABEL', 'Return-shipping-label');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'S. INVOICE', 'Sales Invoice');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'SEITE', 'Side view');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'SKIZZE', 'Product sketch');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'WS_BACK', 'Webshop Backside');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'WS_DETAIL', 'Webshop Detail');
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'WS_FRONT', 'Webshop Front');
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo fashion document types assigned
    /// </summary>
    /// <param name="BETFNFashionDocTypAssgd"></param>
    /// <param name="TableNo"></param>
    /// <param name="AttachmentTypeCode"></param>
    /// <param name="AttachmentTypeDesc"></param>
    /// <param name="StorageType"></param>
    local procedure CreateFashionDocTypAssgd(var BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; TableNo: Integer; AttachmentTypeCode: Code[10]; StorageType: Enum "BET FN FN Doc Stg Provider Ex"; AzStorageAccount: Text[50]; AzStorageContainer: Text[50]; AzStorageDirectory: Text[50])
    begin
        BETFNFashionDocTypAssgd.Init();
        BETFNFashionDocTypAssgd."Source Table" := TableNo;
        BETFNFashionDocTypAssgd.Validate("Attachment Type", AttachmentTypeCode);
        BETFNFashionDocTypAssgd.Validate("Storage Type Ex", StorageType);
        BETFNFashionDocTypAssgd."Az Storage Account" := AzStorageAccount;
        BETFNFashionDocTypAssgd."Az Storage Container" := AzStorageContainer;
        BETFNFashionDocTypAssgd."Az Storage Directory" := AzStorageDirectory;
        BETFNFashionDocTypAssgd.Insert(true);
    end;

    /// <summary>
    /// Creates fashion document types assigned
    /// </summary>
    local procedure CreateFashionDocTypAssgd()
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'DATABASE', Enum::"BET FN FN Doc Stg Provider Ex"::Database, '', '', '');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Customer, 'BACK', Enum::"BET FN FN Doc Stg Provider Ex"::Database, '', '', '');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'BACK', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'back');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'DETAIL', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'item');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'FC', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'fc');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'FRONT', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'front');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'PRODUKTION', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'produktion');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'SEITE', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'seite');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'SKIZZE', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'skizze');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'WS_BACK', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'ws_back');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'WS_DETAIL', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'ws_detail');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'WS_FRONT', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-item', 'ws_front');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::"BET FN Colours Assigned", 'FRONT', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-coloursassigned', '');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::"BET FN Package Header", 'LABEL', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-packageheader', 'label');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::"BET FN Package Header", 'RET-LABEL', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-packageheader', 'return-label');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::"BET FN Email Document Entry", 'S. INVOICE', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-salesinvoice', 'sinvoice');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::"BET FN Material", 'WS_DETAIL', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-material', 'wsdetail');
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::"BET FN Quality Check Header", 'PROTOKOLL', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'bcbefashiondev', 'demodata-qualitycheck', '');
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo type of send document
    /// </summary>
    /// <param name="BETFNTypeOfSendDocument"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    /// <param name="Type"></param>
    /// <param name="EDI"></param>
    local procedure CreateTypeOfSendDocument(var BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document"; Code: Code[10]; Description: Text[50]; Type: Enum "BET FN Document Delivery Types"; InPackage: Boolean; Letter: Boolean; Email: Boolean; EDI: Boolean)
    begin
        BETFNTypeOfSendDocument.Init();
        BETFNTypeOfSendDocument.Validate(Code, Code);
        BETFNTypeOfSendDocument.Validate(Description, Description);
        BETFNTypeOfSendDocument.Validate(Type, Type);
        if InPackage then
            BETFNTypeOfSendDocument.Validate("In Package", InPackage);
        if Letter then
            BETFNTypeOfSendDocument.Validate(Letter, Letter);
        if Email then
            BETFNTypeOfSendDocument.Validate("E-Mail", Email);
        if EDI then
            BETFNTypeOfSendDocument.Validate(EDI, EDI);
        BETFNTypeOfSendDocument.Insert(true);
    end;

    /// <summary>
    /// Creates types of send document
    /// </summary>
    local procedure CreateTypesOfSendDocument()
    var
        BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document";
    begin
        Clear(BETFNTypeOfSendDocument);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocument, '01', 'Brief', Enum::"BET FN Document Delivery Types"::"Sales Invoice", false, true, false, false);
        Clear(BETFNTypeOfSendDocument);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocument, '02', 'Paket', Enum::"BET FN Document Delivery Types"::"Sales Invoice", true, false, false, false);
        Clear(BETFNTypeOfSendDocument);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocument, '03', 'Mail', Enum::"BET FN Document Delivery Types"::"Sales Invoice", false, false, true, false);
        Clear(BETFNTypeOfSendDocument);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocument, '04', 'Brief / Mail', Enum::"BET FN Document Delivery Types"::"Sales Invoice", false, true, true, false);
        Clear(BETFNTypeOfSendDocument);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocument, '11', 'Brief', Enum::"BET FN Document Delivery Types"::"Sales Cr.Memo", false, true, false, false);
    end;

#if IncludePictures
    /// <summary>
    /// Create Fashion Document For Item Picture
    /// </summary>
    /// <param name="BETFNFashionDocument"></param>
    /// <param name="Description"></param>
    /// <param name="StorageTypeEx"></param>
    /// <param name="StoragePointer"></param>
    /// <param name="FileName"></param>
    /// <param name="OriginalFileName"></param>
    /// <param name="ReadOnly"></param>
    /// <param name="SourceTable"></param>
    /// <param name="ColourCode"></param>
    /// <param name="OutputSequence"></param>
    /// <param name="DeleteNotAllowed"></param>
    /// <param name="DefaultPicture"></param>
    /// <param name="ShowInColoursAssigned"></param>
    /// <param name="UseForFactboxScrolling"></param>
    /// <param name="SourceSystemId"></param>
    local procedure CreateFashionDocumentForItemPicture(var BETFNFashionDocument: Record "BET FN Fashion Document"; Description: Text[150]; StorageTypeEx: Enum "BET FN FN Doc Stg Provider Ex"; StoragePointer: Text[2048]; FileName: Text[150];
     OriginalFileName: Text[150]; ReadOnly: Boolean; SourceTable: Integer; ColourCode: Code[35]; OutputSequence: Integer; DeleteNotAllowed: Boolean; DefaultPicture: Boolean; AttachmentType: Code[10];
     ShowInColoursAssigned: Boolean; UseForFactboxScrolling: Boolean; SourceSystemId: Guid)
    var
        HttpClient: HttpClient;
        HttpResponseMessage: HttpResponseMessage;
        InStream: InStream;
        EntryNo: Integer;
        URLText: Text;
    begin
        BETFNFashionDocument.LockTable();
        if BETFNFashionDocument.FindLast() then
            EntryNo := BETFNFashionDocument."Entry No." + 1
        else
            EntryNo := 1;
        BETFNFashionDocument.Init();
        BETFNFashionDocument."Entry No." := EntryNo;
        BETFNFashionDocument.Description := Description;
        BETFNFashionDocument."Storage Type Ex" := StorageTypeEx;
        BETFNFashionDocument."File Name" := FileName;
        BETFNFashionDocument."Original File Name" := OriginalFileName;
        BETFNFashionDocument."Read Only" := ReadOnly;
        BETFNFashionDocument."Source Table" := SourceTable;
        BETFNFashionDocument."Output Sequence" := OutputSequence;
        BETFNFashionDocument."Delete Not Allowed" := DeleteNotAllowed;
        BETFNFashionDocument.Validate("Attachment Type", AttachmentType);
        BETFNFashionDocument.Validate("Storage Pointer", StoragePointer);
        BETFNFashionDocument."Source SystemId" := SourceSystemId;
        BETFNFashionDocument.Validate("Colour Code", ColourCode);
        BETFNFashionDocument.Validate("Use for Factbox Scrolling", UseForFactboxScrolling);
        URLText := StoragePointer + '?sp=r&st=2024-07-03T08:21:15Z&se=2025-06-03T16:21:15Z&spr=https&sv=2022-11-02&sr=c&sig=0ojIuKDos8lUt4zzm%2BOEuGmf8p5AGe3P5iwgvlxazEc%3D';
        HttpClient.Get(URLText, HttpResponseMessage);
        HttpResponseMessage.Content().ReadAs(InStream);
        BETFNFashionDocument.Media.ImportStream(InStream, FileName);
        if ShowInColoursAssigned then
            BETFNFashionDocument.Validate("Show in Colours Assigned", ShowInColoursAssigned);
        BETFNFashionDocument.Insert(true);
        BETFNFashionDocument.Validate("Default Picture", DefaultPicture);
        BETFNFashionDocument.Modify(true);
    end;

    /// <summary>
    /// Create Fashion Documents For Item Picture
    /// </summary>
    procedure CreateFashionDocumentsForItemPicture()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '118-0001 Badehose rot vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=118-0001/118-0001%20Badehose%20rot%20vorn.jpg', 'front/No.=118-0001/118-0001 Badehose rot vorn.jpg', '118-0001 Badehose rot vorn.jpg', false, 27, '009', 0, false, true, 'FRONT', true, true, 'da963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '102-0096 Bluse Peru vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=102-0096/102-0096%20Bluse%20Peru%20vorn.jpg', 'front/No.=102-0096/102-0096 Bluse Peru vorn.jpg', '102-0096 Bluse Peru vorn.jpg', false, 27, '020', 0, false, true, 'FRONT', true, true, 'b5963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '104-0224 Caroline Stretch-Jeans dark', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=104-0224/104-0224%20Caroline%20Stretch-Jeans%20dark.jpg', 'front/No.=104-0224/104-0224 Caroline Stretch-Jeans dark.jpg', '104-0224 Caroline Stretch-Jeans dark.jpg', false, 27, '2056', 0, false, true, 'FRONT', true, true, 'bc963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '103-0072 Pants beige', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=103-0072/103-0072%20HOSE%20beige.jpg', 'front/No.=103-0072/103-0072 Pants beige.jpg', '103-0072 Pants beige.jpg', false, 27, '003', 0, false, true, 'FRONT', true, true, 'b8963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '122-0027 Tasche', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=122-0027/122-0027%20Tasche.jpg', 'front/No.=122-0027/122-0027 Tasche.jpg', '122-0027 Tasche.jpg', false, 27, '001', 0, false, true, 'FRONT', true, true, 'de963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '106-0008 Pullover Turin', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=106-0008/106-0008%20Pullover%20Turin.jpg', 'front/No.=106-0008/106-0008 Pullover Turin.jpg', '106-0008 Pullover Turin.jpg', false, 27, '010', 0, false, true, 'FRONT', true, true, 'c1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '108-0208 T-SHIRT, SHIRT', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=108-0208/108-0208%20T-SHIRT,%20SHIRT.jpg', 'front/No.=108-0208/108-0208 T-SHIRT, SHIRT.jpg', '108-0208 T-SHIRT, SHIRT.jpg', false, 27, '001', 0, false, true, 'FRONT', true, true, 'c5963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '110-0307 WESTE beige vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=110-0307/110-0307%20WESTE%20beige%20vorn.jpg', 'front/Nr.=110-0307/110-0307 WESTE beige vorn.jpg', '110-0307 WESTE beige vorn.jpg', false, 27, '003', 0, false, true, 'FRONT', true, true, 'c9963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '110-0307 WESTE beige hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/ws_back/Nr.=110-0307/110-0307%20WESTE%20beige%20hinten.jpg', 'ws_back/Nr.=110-0307/110-0307 WESTE beige hinten.jpg', '110-0307 WESTE beige hinten.jpg', false, 27, '003', 0, false, false, 'WS_BACK', false, true, 'c9963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '110-0307 WESTE grün vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=110-0307/110-0307%20WESTE%20grün%20vorn.jpg', 'front/Nr.=110-0307/110-0307 WESTE grün vorn.jpg', '110-0307 WESTE grün vorn.jpg', false, 27, '006', 0, false, false, 'FRONT', true, true, 'c9963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '110-0307 WESTE grün hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/ws_back/Nr.=110-0307/110-0307%20WESTE%20grün%20hinten.jpg', 'ws_back/Nr.=110-0307/110-0307 WESTE grün hinten.jpg', '110-0307 WESTE grün hinten.jpg', false, 27, '006', 0, false, false, 'WS_BACK', false, true, 'c9963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '204-0020 JEANSHOSE blau', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=204-0020/204-0020%20JEANSHOSE%20blau.jpg', 'front/Nr.=204-0020/204-0020 JEANSHOSE blau.jpg', '204-0020 JEANSHOSE blau.jpg', false, 27, '011', 0, false, true, 'FRONT', false, true, '09973aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '204-0020 JEANSHOSE grau', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=204-0020/204-0020%20JEANSHOSE%20grau.jpg', 'front/Nr.=204-0020/204-0020 JEANSHOSE grau.jpg', '204-0020 JEANSHOSE grau.jpg', false, 27, '101', 0, false, false, 'FRONT', false, true, '09973aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0053 Skirt SAPPORO rot vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=101-0053/101-0053%20Rock%20SAPPORO%20rot%20vorne.jpg', 'front/Nr.=101-0053/101-0053 Skirt SAPPORO rot vorne.jpg', '101-0053 Skirt SAPPORO rot vorne.jpg', false, 27, '010', 0, false, true, 'FRONT', true, true, 'b1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0053 Skirt SAPPORO rot Seite', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/seite/Nr.=101-0053/101-0053%20Rock%20SAPPORO%20rot%20Seite.jpg', 'seite/Nr.=101-0053/101-0053 Skirt SAPPORO rot Seite.jpg', '101-0053 Skirt SAPPORO rot Seite.jpg', false, 27, '010', 0, false, false, 'SEITE', false, true, 'b1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0053 Skirt SAPPORO beige vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=101-0053/101-0053%20Rock%20SAPPORO%20beige%20vorne.jpg', 'front/Nr.=101-0053/101-0053 Skirt SAPPORO beige vorne.jpg', '101-0053 Skirt SAPPORO beige vorne.jpg', false, 27, '003', 0, false, false, 'FRONT', true, true, 'b1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0053 Skirt SAPPORO beige Seite', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/seite/Nr.=101-0053/101-0053%20Rock%20SAPPORO%20beige%20Seite.jpg', 'seite/Nr.=101-0053/101-0053 Skirt SAPPORO beige Seite.jpg', '101-0053 Skirt SAPPORO beige Seite.jpg', false, 27, '003', 0, false, false, 'SEITE', false, true, 'b1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015018 Pants Slim rot vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=0015018/0015018%20Hose%20Slim%20rot%20vorne.jpg', 'front/Nr.=0015018/0015018 Pants Slim rot vorne.jpg', '0015018 Pants Slim rot vorne.jpg', false, 27, '009', 0, false, false, 'FRONT', true, true, 'b0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015018 Pants Slim rot Seite', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/seite/Nr.=0015018/0015018%20Hose%20Slim%20rot%20Seite.jpg', 'seite/Nr.=0015018/0015018 Pants Slim rot Seite.jpg', '0015018 Pants Slim rot Seite.jpg', false, 27, '009', 0, false, false, 'SEITE', false, true, 'b0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015018 Pants Slim grau vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=0015018/0015018%20Hose%20Slim%20grau%20vorne.jpg', 'front/Nr.=0015018/0015018 Pants Slim grau vorne.jpg', '0015018 Pants Slim grau vorne.jpg', false, 27, '017', 0, false, true, 'FRONT', true, true, 'b0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015018 Pants Slim grau Seite', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/seite/Nr.=0015018/0015018%20Hose%20Slim%20grau%20Seite.jpg', 'seite/Nr.=0015018/0015018 Pants Slim grau Seite.jpg', '0015018 Pants Slim grau Seite.jpg', false, 27, '017', 0, false, false, 'SEITE', false, true, 'b0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015019 Pants PERFECT SLIM vorne grau', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=0015019/0015019%20HOSE%20PERFECT%20SLIM%20vorne%20grau.jpg', 'front/Nr.=0015019/0015019 Pants PERFECT SLIM vorne grau.jpg', '0015019 Pants PERFECT SLIM vorne grau.jpg', false, 27, '017', 0, false, true, 'FRONT', true, true, '9068f1dd-68da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0053 Skirt SAPPORO rot hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=101-0053/101-0053%20Rock%20SAPPORO%20rot%20hinten.jpg', 'back/No.=101-0053/101-0053 Skirt SAPPORO rot hinten.jpg', '101-0053 Skirt SAPPORO rot hinten.jpg', false, 27, '010', 0, false, false, 'BACK', false, true, 'b1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0053 Skirt SAPPORO beige hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=101-0053/101-0053%20Rock%20SAPPORO%20beige%20hinten.jpg', 'back/No.=101-0053/101-0053 Skirt SAPPORO beige hinten.jpg', '101-0053 Skirt SAPPORO beige hinten.jpg', false, 27, '003', 0, false, false, 'BACK', false, true, 'b1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015018 Pants Slim grau hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=0015018/0015018%20Hose%20Slim%20grau%20hinten.jpg', 'back/No.=0015018/0015018 Pants Slim grau hinten.jpg', '0015018 Pants Slim grau hinten.jpg', false, 27, '017', 0, false, false, 'BACK', false, true, 'b0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015018 Pants Slim rot hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=0015018/0015018%20Hose%20Slim%20rot%20hinten.jpg', 'back/No.=0015018/0015018 Pants Slim rot hinten.jpg', '0015018 Pants Slim rot hinten.jpg', false, 27, '009', 0, false, false, 'BACK', false, true, 'b0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015019 Pants PERFECT SLIM vorne gelb', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=0015019/0015019%20HOSE%20PERFECT%20SLIM%20vorne%20gelb.jpg', 'front/No.=0015019/0015019 Pants PERFECT SLIM vorne gelb.jpg', '0015019 Pants PERFECT SLIM vorne gelb.jpg', false, 27, '002', 0, false, false, 'FRONT', true, true, '9068f1dd-68da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015019 Pants PERFECT SLIM vorne rot', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=0015019/0015019%20HOSE%20PERFECT%20SLIM%20vorne%20rot.jpg', 'front/No.=0015019/0015019 Pants PERFECT SLIM vorne rot.jpg', '0015019 Pants PERFECT SLIM vorne rot.jpg', false, 27, '009', 0, false, false, 'FRONT', true, true, '9068f1dd-68da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015019 Pants PERFECT SLIM hinten gelb', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=0015019/0015019%20HOSE%20PERFECT%20SLIM%20hinten%20gelb.jpg', 'back/No.=0015019/0015019 Pants PERFECT SLIM hinten gelb.jpg', '0015019 Pants PERFECT SLIM hinten gelb.jpg', false, 27, '002', 0, false, false, 'BACK', false, true, '9068f1dd-68da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015019 Pants PERFECT SLIM hinten rot', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=0015019/0015019%20HOSE%20PERFECT%20SLIM%20hinten%20rot.jpg', 'back/No.=0015019/0015019 Pants PERFECT SLIM hinten rot.jpg', '0015019 Pants PERFECT SLIM hinten rot.jpg', false, 27, '009', 0, false, false, 'BACK', false, true, '9068f1dd-68da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '0015019 Pants PERFECT SLIM hinten grau', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=0015019/0015019%20HOSE%20PERFECT%20SLIM%20hinten%20grau.jpg', 'back/No.=0015019/0015019 Pants PERFECT SLIM hinten grau.jpg', '0015019 Pants PERFECT SLIM hinten grau.jpg', false, 27, '017', 0, false, false, 'BACK', false, true, '9068f1dd-68da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '051644 BAXTOR JEGGINS - SLIM FIT light blue vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=0051644/051644%20BAXTOR%20JEGGINS%20-%20SLIM%20FIT%20light%20blue%20vorn.jpg', 'front/No.=0051644/051644 BAXTOR JEGGINS - SLIM FIT light blue vorn.jpg', '051644 BAXTOR JEGGINS - SLIM FIT light blue vorn.jpg', false, 27, '012', 0, false, true, 'FRONT', true, true, '1271b5d9-74da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '051644 BAXTOR JEGGINS - SLIM FIT light blue hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=0051644/051644%20BAXTOR%20JEGGINS%20-%20SLIM%20FIT%20light%20blue%20hinten.jpg', 'back/No.=0051644/051644 BAXTOR JEGGINS - SLIM FIT light blue hinten.jpg', '051644BAXTOR JEGGINS - SLIM FIT light blue hinten.jpg', false, 27, '012', 0, false, false, 'BACK', false, true, '1271b5d9-74da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '051644 BAXTOR JEGGINS - SLIM FIT holly green vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=0051644/051644%20BAXTOR%20JEGGINS%20-%20SLIM%20FIT%20holly%20green%20vorn.jpg', 'front/No.=0051644/051644 BAXTOR JEGGINS - SLIM FIT holly green vorn.jpg', '051644 BAXTOR JEGGINS - SLIM FIT holly green vorn.jpg', false, 27, '006', 0, false, false, 'FRONT', true, true, '1271b5d9-74da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '051644 BAXTOR JEGGINS - SLIM FIT brown vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=0051644/051644%20BAXTOR%20JEGGINS%20-%20SLIM%20FIT%20brown%20vorn.jpg', 'front/No.=0051644/051644 BAXTOR JEGGINS - SLIM FIT brown vorn.jpg', '051644 BAXTOR JEGGINS - SLIM FIT brown vorn.jpg', false, 27, '015', 0, false, false, 'FRONT', true, true, '1271b5d9-74da-eb11-af8e-85dd30918502');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0061 Skirt Alina blau vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=101-0061/101-0061%20Rock%20Alina%20blau%20vorne.jpg', 'front/No.=101-0061/101-0061 Skirt Alina blau vorne.jpg', '101-0061 Skirt Alina blau vorne.jpg', false, 27, '012', 0, false, true, 'FRONT', true, true, 'b2963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0061 Skirt Alina weiß vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=101-0061/101-0061%20Rock%20Alina%20weiß%20vorne.jpg', 'front/No.=101-0061/101-0061 Skirt Alina weiß vorne.jpg', '101-0061 Skirt Alina weiß vorne.jpg', false, 27, '001', 0, false, false, 'FRONT', true, true, 'b2963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '100-0073 Skirt Petra rot vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=101-0073/100-0073%20Rock%20Petra%20rot%20vorne.jpg', 'front/No.=101-0073/100-0073 Skirt Petra rot vorne.jpg', '100-0073 Skirt Petra rot vorne.jpg', false, 27, '009', 0, false, true, 'FRONT', true, true, 'b4963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0073 Skirt Petra pink vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=101-0073/101-0073%20Rock%20Petra%20pink%20vorne.jpg', 'front/No.=101-0073/101-0073 Skirt Petra pink vorne.jpg', '101-0073 Skirt Petra pink vorne.jpg', false, 27, '123', 0, false, false, 'FRONT', true, true, 'b4963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '101-0073 Skirt Petra hellgrün vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=101-0073/101-0073%20Rock%20Petra%20hellgrün%20vorne.jpg', 'front/No.=101-0073/101-0073 Skirt Petra hellgrün vorne.jpg', '101-0073 Skirt Petra hellgrün vorne.jpg', false, 27, '006', 0, false, false, 'FRONT', true, true, 'b4963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '102-0096 Bluse Peru hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=102-0096/102-0096%20Bluse%20Peru%20hinten.jpg', 'back/No.=102-0096/102-0096 Bluse Peru hinten.jpg', '102-0096 Bluse Peru hinten.jpg', false, 27, '020', 0, false, false, 'BACK', false, true, 'b5963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '102-0099 Bluse Peggy', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=102-0099/102-0099%20Bluse%20Peggy.jpg', 'front/No.=102-0099/102-0099 Bluse Peggy.jpg', '102-0099 Bluse Peggy.jpg', false, 27, '002', 0, false, true, 'FRONT', true, true, 'b7963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '103-0072 Pants grün', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=103-0072/103-0072%20HOSE%20grün.jpg', 'front/No.=103-0072/103-0072 Pants grün.jpg', '103-0072 Pants grün.jpg', false, 27, '006', 0, false, false, 'FRONT', true, true, 'b8963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '103-0076 Caroline', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=103-0076/103-0076%20Caroline.jpg', 'front/No.=103-0076/103-0076 Caroline.jpg', '103-0076 Caroline.jpg', false, 27, '009', 0, false, true, 'FRONT', true, true, 'b9963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '103-0077 Pants', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=103-0077/103-0077%20HOSE.jpg', 'front/No.=103-0077/103-0077 Pants.jpg', '103-0077 Pants.jpg', false, 27, '011', 0, false, true, 'FRONT', true, true, 'ba963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '104-0223 JEANSHOSE vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=104-0223/104-0223%20JEANSHOSE%20vorn.jpg', 'front/No.=104-0223/104-0223 JEANSHOSE vorn.jpg', '104-0223 JEANSHOSE vorn.jpg', false, 27, '015', 0, false, true, 'FRONT', true, true, 'bb963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '104-0223 JEANSHOSE hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=104-0223/104-0223%20JEANSHOSE%20hinten.jpg', 'back/No.=104-0223/104-0223 JEANSHOSE hinten.jpg', '104-0223 JEANSHOSE hinten.jpg', false, 27, '015', 0, false, false, 'BACK', false, true, 'bb963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '104-0223 JEANSHOSE Seite', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/seite/No.=104-0223/104-0223%20JEANSHOSE%20Seite.jpg', 'seite/No.=104-0223/104-0223 JEANSHOSE Seite.jpg', '104-0223 JEANSHOSE Seite.jpg', false, 27, '015', 0, false, false, 'SEITE', false, true, 'bb963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '104-0224 Caroline Stretch-Jeans bleached', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=104-0224/104-0224%20Caroline%20Stretch-Jeans%20bleached.jpg', 'front/No.=104-0224/104-0224 Caroline Stretch-Jeans bleached.jpg', '104-0224 Caroline Stretch-Jeans bleached.jpg', false, 27, '2089', 0, false, false, 'FRONT', true, true, 'bc963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '105-0004 SHORTS, BERMUDA, CAPRI vorne', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=105-0004/105-0004%20SHORTS,%20BERMUDA,%20CAPRI%20vorne.jpg', 'front/No.=105-0004/105-0004 SHORTS, BERMUDA, CAPRI vorne.jpg', '105-0004 SHORTS, BERMUDA, CAPRI vorne.jpg', false, 27, '009', 0, false, true, 'FRONT', true, true, 'bf963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '105-0004 SHORTS, BERMUDA, CAPRI hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=105-0004/105-0004%20SHORTS,%20BERMUDA,%20CAPRI%20hinten.jpg', 'back/No.=105-0004/105-0004 SHORTS, BERMUDA, CAPRI hinten.jpg', '105-0004 SHORTS, BERMUDA, CAPRI hinten.jpg', false, 27, '009', 0, false, false, 'BACK', false, true, 'bf963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '105-0004 SHORTS, BERMUDA, CAPRI Seite', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/seite/No.=105-0004/105-0004%20SHORTS,%20BERMUDA,%20CAPRI%20Seite.jpg', 'seite/No.=105-0004/105-0004 SHORTS, BERMUDA, CAPRI Seite.jpg', '105-0004 SHORTS, BERMUDA, CAPRI Seite.jpg', false, 27, '009', 0, false, false, 'SEITE', false, true, 'bf963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '106-0007 PULLOVER Zena front', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=106-0007/106-0007%20PULLOVER%20Zena%20front.jpg', 'front/No.=106-0007/106-0007 PULLOVER Zena front.jpg', '106-0007 PULLOVER Zena front.jpg', false, 27, '006', 0, false, true, 'FRONT', true, true, 'c0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '106-0007 PULLOVER Zena back', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=106-0007/106-0007%20PULLOVER%20Zena%20back.jpg', 'back/No.=106-0007/106-0007 PULLOVER Zena back.jpg', '106-0007 PULLOVER Zena back.jpg', false, 27, '006', 0, false, false, 'BACK', false, true, 'c0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '106-0007 PULLOVER Zena side', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/seite/No.=106-0007/106-0007%20PULLOVER%20Zena%20side.jpg', 'seite/No.=106-0007/106-0007 PULLOVER Zena side.jpg', '106-0007 PULLOVER Zena side.jpg', false, 27, '006', 0, false, false, 'SEITE', false, true, 'c0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '108-0002 T-Shirt Basic schwarz', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=108-0002/108-0002%20T-Shirt%20Basic%20schwarz.jpg', 'front/No.=108-0002/108-0002 T-Shirt Basic schwarz.jpg', '108-0002 T-Shirt Basic schwarz.jpg', false, 27, '019', 0, false, true, 'FRONT', true, true, 'c4963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '108-0002 T-Shirt Basic weiß', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=108-0002/108-0002%20T-Shirt%20Basic%20weiß.jpg', 'front/No.=108-0002/108-0002 T-Shirt Basic weiß.jpg', '108-0002 T-Shirt Basic weiß.jpg', false, 27, '001', 0, false, false, 'FRONT', true, true, 'c4963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '108-0209 T-Shirt (lotiert)', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=108-0209/108-0209%20T-Shirt%20(lotiert).jpg', 'front/No.=108-0209/108-0209 T-Shirt (lotiert).jpg', '108-0209 T-Shirt (lotiert).jpg', false, 27, '015', 0, false, true, 'FRONT', true, true, 'c6963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '109-0201 LONGTOP schwarz', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=109-0201/109-0201%20LONGTOP%20schwarz.jpg', 'front/No.=109-0201/109-0201 LONGTOP schwarz.jpg', '109-0201 LONGTOP schwarz.jpg', false, 27, '019', 0, false, true, 'FRONT', true, true, 'c8963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '110-0308 Weste Kopenhagen blau', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=110-0308/110-0308%20Weste%20Kopenhagen%20blau.jpg', 'front/No.=110-0308/110-0308 Weste Kopenhagen blau.jpg', '110-0308 Weste Kopenhagen blau.jpg', false, 27, '992', 0, false, true, 'FRONT', true, true, 'ca963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '110-0308 Weste Kopenhagen rot', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=110-0308/110-0308%20Weste%20Kopenhagen%20rot.jpg', 'front/No.=110-0308/110-0308 Weste Kopenhagen rot.jpg', '110-0308 Weste Kopenhagen rot.jpg', false, 27, '991', 0, false, false, 'FRONT', true, true, 'ca963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '118-0001 Badehose schwarz vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=118-0001/118-0001%20Badehose%20schwarz%20vorn.jpg', 'front/No.=118-0001/118-0001 Badehose schwarz vorn.jpg', '118-0001 Badehose schwarz vorn.jpg', false, 27, '019', 0, false, false, 'FRONT', true, true, 'da963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '118-0001 Badehose blau vorn', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=118-0001/118-0001%20Badehose%20blau%20vorn.jpg', 'front/No.=118-0001/118-0001 Badehose blau vorn.jpg', '118-0001 Badehose blau vorn.jpg', false, 27, '011', 0, false, false, 'FRONT', true, true, 'da963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '118-0001 Badehose rot hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=118-0001/118-0001%20Badehose%20rot%20hinten.jpg', 'back/No.=118-0001/118-0001 Badehose rot hinten.jpg', '118-0001 Badehose rot hinten.jpg', false, 27, '009', 0, false, false, 'BACK', false, true, 'da963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '118-0001 Badehose schwarz hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=118-0001/118-0001%20Badehose%20schwarz%20hinten.jpg', 'back/No.=118-0001/118-0001 Badehose schwarz hinten.jpg', '118-0001 Badehose schwarz hinten.jpg', false, 27, '019', 0, false, false, 'BACK', false, true, 'da963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '118-0001 Badehose blau hinten', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/No.=118-0001/118-0001%20Badehose%20blau%20hinten.jpg', 'back/No.=118-0001/118-0001 Badehose blau hinten.jpg', '118-0001 Badehose blau hinten.jpg', false, 27, '011', 0, false, false, 'BACK', false, true, 'da963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '119-0010 BODY', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=119-0010/119-0010%20BODY.jpg', 'front/No.=119-0010/119-0010 BODY.jpg', '119-0010 BODY.jpg', false, 27, '001', 0, false, true, 'FRONT', true, true, 'db963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '119-0011 WALKIE', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=119-0011/119-0011%20WALKIE.jpg', 'front/No.=119-0011/119-0011 WALKIE.jpg', '119-0011 WALKIE.jpg', false, 27, '011', 0, false, true, 'FRONT', true, true, 'dc963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '121-0001 Tuch Sarah 1', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=121-0001/121-0001%20Tuch%20Sarah%201.jpg', 'front/No.=121-0001/121-0001 Tuch Sarah 1.jpg', '121-0001 Tuch Sarah 1.jpg', false, 27, '111', 0, false, true, 'FRONT', true, true, 'dd963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '123-0200 stabiler Silberring', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/No.=123-0200/123-0200%20stabiler%20Silberring.jpg', 'front/No.=123-0200/123-0200 stabiler Silberring.jpg', '123-0200 stabiler Silberring.jpg', false, 27, '111', 0, false, true, 'FRONT', true, true, 'df963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '123-0941 RING rot', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=123-0941/123-0941%20RING%20rot.jpg', 'front/Nr.=123-0941/123-0941 RING rot.jpg', '123-0941 RING rot.jpg', false, 27, '009', 0, false, false, 'FRONT', true, true, 'e0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '123-0941 RING schwarz', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=123-0941/123-0941%20RING%20schwarz.jpg', 'front/Nr.=123-0941/123-0941 RING schwarz.jpg', '123-0941 RING schwarz.jpg', false, 27, '019', 0, false, true, 'FRONT', true, true, 'e0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '123-0941 RING blau', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=123-0941/123-0941%20RING%20blau.jpg', 'front/Nr.=123-0941/123-0941 RING blau.jpg', '123-0941 RING blau.jpg', false, 27, '011', 0, false, false, 'FRONT', true, true, 'e0963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '125-0001 DAMENSCHUH Elégance', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=125-0001/125-0001%20DAMENSCHUH%20Elégance.jpg', 'front/Nr.=125-0001/125-0001 DAMENSCHUH Elégance.jpg', '125-0001 DAMENSCHUH Elégance.jpg', false, 27, '010', 0, false, true, 'FRONT', true, true, 'e1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '125-0001 DAMENSCHUH Seite 2', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/Nr.=125-0001/125-0001%20DAMENSCHUH%20Seite%202.jpg', 'back/Nr.=125-0001/125-0001 DAMENSCHUH Seite 2.jpg', '125-0001 DAMENSCHUH Seite 2.jpg', false, 27, '010', 0, false, false, 'BACK', false, true, 'e1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '125-0001 DAMENSCHUH Seite 1', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/seite/Nr.=125-0001/125-0001%20DAMENSCHUH%20Seite%201.jpg', 'seite/Nr.=125-0001/125-0001 DAMENSCHUH Seite 1.jpg', '125-0001 DAMENSCHUH Seite 1.jpg', false, 27, '010', 0, false, false, 'SEITE', false, true, 'e1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '125-0001 DAMENSCHUH oben', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=125-0001/125-0001%20DAMENSCHUH%20oben.jpg', 'front/Nr.=125-0001/125-0001 DAMENSCHUH oben.jpg', '125-0001 DAMENSCHUH oben.jpg', false, 27, '010', 0, false, false, 'FRONT', false, true, 'e1963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141508 Hemd Level Five gemustert blue', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141508/141508%20Hemd%20Level%20Five%20gemustert%20blue.jpg', 'front/Nr.=141508/141508 Hemd Level Five gemustert blue.jpg', '141508 Hemd Level Five gemustert blue.jpg', false, 27, '012', 0, false, true, 'FRONT', true, true, 'e2963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141508 Hemd Level Five gemustert marine', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141508/141508%20Hemd%20Level%20Five%20gemustert%20marine.jpg', 'front/Nr.=141508/141508 Hemd Level Five gemustert marine.jpg', '141508 Hemd Level Five gemustert marine.jpg', false, 27, '013', 0, false, false, 'FRONT', true, true, 'e2963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141509 Hemd Level Five marine', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141509/141509%20Hemd%20Level%20Five%20marine.jpg', 'front/Nr.=141509/141509 Hemd Level Five marine.jpg', '141509 Hemd Level Five marine.jpg', false, 27, '013', 0, false, true, 'FRONT', true, true, 'e3963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141509 Hemd Level Five rose', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141509/141509%20Hemd%20Level%20Five%20rose.jpg', 'front/Nr.=141509/141509 Hemd Level Five rose.jpg', '141509 Hemd Level Five rose.jpg', false, 27, '008', 0, false, false, 'FRONT', true, true, 'e3963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141510 Hemd Level Five gemustert Retrooptik', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141510/141510%20Hemd%20Level%20Five%20gemustert%20Retrooptik.jpg', 'front/Nr.=141510/141510 Hemd Level Five gemustert Retrooptik.jpg', '141510 Hemd Level Five gemustert Retrooptik.jpg', false, 27, '019', 0, false, true, 'FRONT', true, true, 'e4963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141511 Hemd Level Five Stretch-Struktur lila', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141511/141511%20Hemd%20Level%20Five%20Stretch-Struktur%20lila.jpg', 'front/Nr.=141511/141511 Hemd Level Five Stretch-Struktur lila.jpg', '141511 Hemd Level Five Stretch-Struktur lila.jpg', false, 27, '030', 0, false, false, 'FRONT', true, true, 'e5963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141511 Hemd Level Five Stretch-Struktur blau', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141511/141511%20Hemd%20Level%20Five%20Stretch-Struktur%20blau.jpg', 'front/Nr.=141511/141511 Hemd Level Five Stretch-Struktur blau.jpg', '141511 Hemd Level Five Stretch-Struktur blau.jpg', false, 27, '012', 0, false, true, 'FRONT', true, true, 'e5963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141512 Hemd Level Five mit feinem Kreismuster blau', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141512/141512%20Hemd%20Level%20Five%20mit%20feinem%20Kreismuster%20blau.jpg', 'front/Nr.=141512/141512 Hemd Level Five mit feinem Kreismuster blau.jpg', '141512Hemd Level Five mit feinem Kreismuster blau.jpg', false, 27, '012', 0, false, true, 'FRONT', true, true, 'e6963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '141512 Hemd Level Five mit feinem Kreismuster schwarz', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=141512/141512%20Hemd%20Level%20Five%20mit%20feinem%20Kreismuster%20schwarz.jpg', 'front/Nr.=141512/141512 Hemd Level Five mit feinem Kreismuster schwarz.jpg', '141512 Hemd Level Five mit feinem Kreismuster schwarz.jpg', false, 27, '019', 0, false, false, 'FRONT', false, true, 'e6963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '1418559006 Pumps rot Front', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=1418559006/1418559006%20Pumps%20rot%20Front.jpg', 'front/Nr.=1418559006/1418559006 Pumps rot Front.jpg', '1418559006 Pumps rot Front.jpg', false, 27, '009', 0, false, true, 'FRONT', true, true, 'e7963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '1418559006 Pumps blau Front', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=1418559006/1418559006%20Pumps%20blau%20Front.jpg', 'front/Nr.=1418559006/1418559006 Pumps blau Front.jpg', '1418559006 Pumps blau Front.jpg', false, 27, '012', 0, false, false, 'FRONT', true, true, 'e7963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '1418559006 Pumps weiß Front', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=1418559006/1418559006%20Pumps%20weiß%20Front.jpg', 'front/Nr.=1418559006/1418559006 Pumps weiß Front.jpg', '1418559006 Pumps weiß Front.jpg', false, 27, '001', 0, false, false, 'FRONT', true, true, 'e7963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '1418559006 Pumps rot Back', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/Nr.=1418559006/1418559006%20Pumps%20rot%20Back.jpg', 'back/Nr.=1418559006/1418559006 Pumps rot Back.jpg', '1418559006 Pumps rot Back.jpg', false, 27, '009', 0, false, false, 'BACK', false, false, 'e7963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '1418559006 Pumps blau Back', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/Nr.=1418559006/1418559006%20Pumps%20blau%20Back.jpg', 'back/Nr.=1418559006/1418559006 Pumps blau Back.jpg', '1418559006 Pumps blau Back.jpg', false, 27, '012', 0, false, false, 'BACK', false, false, 'e7963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '1418559006 Pumps weiß Back', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/back/Nr.=1418559006/1418559006%20Pumps%20weiß%20Back.jpg', 'back/Nr.=1418559006/1418559006 Pumps weiß Back.jpg', '1418559006 Pumps weiß Back.jpg', false, 27, '001', 0, false, false, 'BACK', false, false, 'e7963aad-7a08-eb11-aad6-eb66cb6af092');
        Clear(BETFNFashionDocument);
        CreateFashionDocumentForItemPicture(BETFNFashionDocument, '142002 Herren Anzug CG Simon Front', Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", 'https://bcbefashiondev.blob.core.windows.net/demodata-item/front/Nr.=142002/142002%20Herren%20Anzug%20CG%20Simon%20Front.jpg', 'front/Nr.=142002/142002 Herren Anzug CG Simon Front.jpg', '142002 Herren Anzug CG Simon Front.jpg', false, 27, '012', 0, false, false, 'FRONT', false, false, 'e8963aad-7a08-eb11-aad6-eb66cb6af092');
    end;
#endif
}
