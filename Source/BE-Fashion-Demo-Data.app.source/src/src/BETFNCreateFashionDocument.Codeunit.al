codeunit 50516 "BET FN Create Fashion Document"
{
    trigger OnRun()
    begin
        CreateFashionDocSrcTabs();
        CreateAttachmentType();
        CreateFashionDocTypAssgd();
        CreateTypeOfSendDocuments();
    end;

    /// <summary>
    /// Create Fashion Document Source Tables
    /// </summary>
    /// <param name="BETFNFashionDocSrcTabs"></param>
    /// <param name="TableNo"></param>
    local procedure CreateFashionDocSrcTabs(var BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs"; TableNo: Integer)
    begin
        BETFNFashionDocSrcTabs.Init();
        BETFNFashionDocSrcTabs."Source Table No." := TableNo;
        BETFNFashionDocSrcTabs.Insert(true);
    end;

    /// <summary>
    /// Create Fashion Document Source Tables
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
    /// Create Attachment Type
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
    /// Create Attachment Type
    /// </summary>
    local procedure CreateAttachmentType()
    var
        BETFNAttachmentType: Record "BET FN Attachment Type";
    begin
        Clear(BETFNAttachmentType);
        CreateAttachmentType(BETFNAttachmentType, 'DATABASE', 'Database');
    end;

    /// <summary>
    /// Create Fashion Document Type Assigned
    /// </summary>
    /// <param name="BETFNFashionDocTypAssgd"></param>
    /// <param name="TableNo"></param>
    /// <param name="AttachmentTypeCode"></param>
    /// <param name="AttachmentTypeDesc"></param>
    /// <param name="StorageType"></param>
    local procedure CreateFashionDocTypAssgd(var BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; TableNo: Integer; AttachmentTypeCode: Code[10]; AttachmentTypeDesc: Text[50]; StorageType: Enum "BET FN FN Doc Stg Provider Ex")
    begin
        BETFNFashionDocTypAssgd.Init();
        BETFNFashionDocTypAssgd."Source Table" := TableNo;
        BETFNFashionDocTypAssgd.Validate("Attachment Type", AttachmentTypeCode);
        BETFNFashionDocTypAssgd.Validate("Storage Type Ex", StorageType);
        BETFNFashionDocTypAssgd.Insert(true);
    end;

    /// <summary>
    /// Create Fashion Document Type Assigned
    /// </summary>
    local procedure CreateFashionDocTypAssgd()
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        Clear(BETFNFashionDocTypAssgd);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgd, Database::Item, 'DATABASE', 'Database', Enum::"BET FN FN Doc Stg Provider Ex"::Database);
    end;

    /// <summary>
    /// Create Type Of Send Document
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
    /// Create Type Of Send Documents
    /// </summary>
    local procedure CreateTypeOfSendDocuments()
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
}