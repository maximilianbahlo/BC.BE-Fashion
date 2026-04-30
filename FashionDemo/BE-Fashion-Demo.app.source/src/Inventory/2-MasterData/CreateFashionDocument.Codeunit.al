namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Sales.Customer;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Document;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;
using BeTerna.Fashion.Demo.Tool;
codeunit 5594420 "Create Fashion Document"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Attachment Type" = RI,
        tabledata "BET FN Fashion Doc Src Tabs" = RI,
        tabledata "BET FN Fashion Doc Typ Assgd" = RI,
        tabledata "BET FN Fashion Document" = i,
        tabledata "BET FN Type Of Send Document" = RI;

    var
        BETFNFashionDocSrcTabsGlobal: Record "BET FN Fashion Doc Src Tabs";
        BETFNFashionDocTypAssgdGlobal: Record "BET FN Fashion Doc Typ Assgd";
        BETFNAttachmentTypeGlobal: Record "BET FN Attachment Type";
        BETFNTypeOfSendDocumentGlobal: Record "BET FN Type Of Send Document";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        //CreateAttachmentType 
        CreateDatabaseAttachmentType();
        CreateBackAttachmentType();
        CreateDetailAttachmentType();
        CreateFashionCloudAttachmentType();
        CreateFrontAttachmentType();
        CreateProductionAttachmentType();
        CreateProtocolAttachmentType();
        CreateRetLabelAttachmentType();
        CreateInvoiceAttachmentType();
        CreateSideAttachmentType();
        CreateSketchAttachmentType();
        CreateWsBackAttachmentType();
        CreateWsDetailAttachmentType();
        CreateWsFrontAttachmentType();

        //CreateTypesofSendDocument
        CreateLetterTypeOfSendDocument();
        CreatePackageTypeOfSendDocument();
        CreateMailTypeOfSendDocument();
        CreateLetterMailTypeOfSendDocument();
        CreateLetterSalesCrMemoTypeOfSendDocument();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        //CreateFashionDocSrcTabs
        CreateItemFashionDocSrcTabs();
        CreateCustomerFashionDocSrcTabs();
        CreateVendorFashionDocSrcTabs();
        CreateSalesHeaderFashionDocSrcTabs();
        CreatePurchaseHeaderFashionDocSrcTabs();
        CreateSalesLineFashionDocSrcTabs();
        CreatePurchaseLineFashionDocSrcTabs();
        CreateWarehouseReceiptHeaderFashionDocSrcTabs();
        CreateColoursAssignedFashionDocSrcTabs();
        CreatePackageHeaderFashionDocSrcTabs();
        CreateEmailDocumentEntryFashionDocSrcTabs();
        CreateMaterialFashionDocSrcTabs();
        CreateAdmeasurementScaleFashionDocSrcTabs();
        CreateAdmeasurementTemplateFashionDocSrcTabs();
        CreateAccessoryFashionDocSrcTabs();
        CreateCollectionHeaderFashionDocSrcTabs();
        CreateQualityCheckHeaderFashionDocSrcTabs();
        CreateDeficiencyHeaderFashionDocSrcTabs();

        //CreateAttachmentType Extended
        CreateLabelAttachmentType();

        //CreateFashionDocTypAssgd
        CreateDatabaseFashionDocTypAssgd();
        CreateBackFashionDocTypAssgd();
        CreateDetailFashionDocTypAssgd();
        CreateFashionCloudFashionDocTypAssgd();
        CreateFrontFashionDocTypAssgd();
        CreateProductionFashionDocTypAssgd();
        CreateProtocolFashionDocTypAssgd();
        CreateRetLabelFashionDocTypAssgd();
        CreateInvoiceFashionDocTypAssgd();
        CreateSideFashionDocTypAssgd();
        CreateSketchFashionDocTypAssgd();
        CreateWsBackFashionDocTypAssgd();
        CreateWsDetailFashionDocTypAssgd();
        CreateWsFrontFashionDocTypAssgd();
    end;

    //CreateFashionDocSrcTabs
    procedure CreateItemFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::Item);
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateCustomerFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::Customer);
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateVendorFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::Vendor);
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateSalesHeaderFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"Sales Header");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreatePurchaseHeaderFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"Purchase Header");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateSalesLineFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"Sales Line");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreatePurchaseLineFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"Purchase Line");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateWarehouseReceiptHeaderFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"Warehouse Receipt Header");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateColoursAssignedFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Colours Assigned");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreatePackageHeaderFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Package Header");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateEmailDocumentEntryFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Email Document Entry");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateMaterialFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Material");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateAdmeasurementScaleFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Admeasurement Scale");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateAdmeasurementTemplateFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Admeasurement Template");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateAccessoryFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Accessory");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateCollectionHeaderFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Collection Header");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateQualityCheckHeaderFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Quality Check Header");
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    procedure CreateDeficiencyHeaderFashionDocSrcTabs(): Integer
    begin
        Clear(BETFNFashionDocSrcTabsGlobal);
        CreateFashionDocSrcTabs(BETFNFashionDocSrcTabsGlobal, Database::"BET FN Deficiency Header"); // BET FN Sanction Header - obsolete
        exit(BETFNFashionDocSrcTabsGlobal."Source Table No.");
    end;

    //CreateAttachmentType
    procedure CreateDatabaseAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetDatabaseLbl(), LabelMgmt.GetDatabaseLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateBackAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetBackLbl(), LabelMgmt.GetBackLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateDetailAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetDetailLbl(), LabelMgmt.GetDetailLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateFashionCloudAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetFcCodeTok(), LabelMgmt.GetFashionCloudLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateFrontAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetFrontLbl(), LabelMgmt.GetFrontLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateLabelAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetLabelLbl(), LabelMgmt.GetLabelLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateProductionAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetProductionLbl(), LabelMgmt.GetProductionLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateProtocolAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetProtocolLbl(), LabelMgmt.GetProtocolLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateRetLabelAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetRetLabelLbl(), LabelMgmt.GetRetLabelLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateInvoiceAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetInvoiceLbl(), LabelMgmt.GetInvoiceLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateSideAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetSideLbl(), LabelMgmt.GetSideLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateSketchAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetSketchLbl(), LabelMgmt.GetSketchLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateWsBackAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetWsBackLbl(), LabelMgmt.GetWebShopLbl() + LabelMgmt.GetBackLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateWsDetailAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetWsDetailLbl(), LabelMgmt.GetWebShopLbl() + LabelMgmt.GetDetailLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    procedure CreateWsFrontAttachmentType(): Code[10]
    begin
        Clear(BETFNAttachmentTypeGlobal);
        CreateAttachmentType(BETFNAttachmentTypeGlobal, LabelMgmt.GetWsFrontLbl(), LabelMgmt.GetWebShopLbl() + LabelMgmt.GetFrontLbl());
        exit(BETFNAttachmentTypeGlobal.Code);
    end;

    //CreateFashionDocTypAssgd
    procedure CreateDatabaseFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateDatabaseAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::Database, '', '', '');
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateBackFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Customer, CreateBackAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::Database, '', '', '');
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateDetailFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateDetailAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetItemStorageLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateFashionCloudFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateFashionCloudAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetFcCodeTok());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateFrontFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateFrontAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetFrontLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateProductionFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateProductionAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetProductionStorageLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateProtocolFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::"BET FN Quality Check Header", CreateProtocolAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataQualitycheckLbl(), '');
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateRetLabelFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::"BET FN Package Header", CreateRetLabelAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataPackageheaderLbl(), LabelMgmt.GetRetLabelLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateInvoiceFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::"BET FN Email Document Entry", CreateInvoiceAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataSalesinvoiceLbl(), LabelMgmt.GetSalesInvoiceStorageLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateSideFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateSideAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetSideLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateSketchFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateSketchAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetSketchLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateWsBackFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateWsBackAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetWsBackLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateWsDetailFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateWsDetailAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetWsDetailLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    procedure CreateWsFrontFashionDocTypAssgd(): Record "BET FN Fashion Doc Typ Assgd"
    begin
        Clear(BETFNFashionDocTypAssgdGlobal);
        CreateFashionDocTypAssgd(BETFNFashionDocTypAssgdGlobal, Database::Item, CreateWsFrontAttachmentType(), Enum::"BET FN FN Doc Stg Provider Ex"::"Azure Blob Storage", LabelMgmt.GetBcbefashiondevLbl(), LabelMgmt.GetDemodataItemLbl(), LabelMgmt.GetWsFrontLbl());
        exit(BETFNFashionDocTypAssgdGlobal);
    end;

    //CreateTypesofSendDocument
    procedure CreateLetterTypeOfSendDocument(): Code[10]
    begin
        Clear(BETFNTypeOfSendDocumentGlobal);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocumentGlobal, LabelMgmt.GetTypeOfSendDoc01Tok(), LabelMgmt.GetLetterLbl(), Enum::"BET FN Document Delivery Types"::"Sales Invoice", false, true, false, false);
        exit(BETFNTypeOfSendDocumentGlobal.Code);
    end;

    procedure CreatePackageTypeOfSendDocument(): Code[10]
    begin
        Clear(BETFNTypeOfSendDocumentGlobal);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocumentGlobal, LabelMgmt.GetTypeOfSendDoc02Tok(), LabelMgmt.GetPackageLbl(), Enum::"BET FN Document Delivery Types"::"Sales Invoice", true, false, false, false);
        exit(BETFNTypeOfSendDocumentGlobal.Code);
    end;

    procedure CreateMailTypeOfSendDocument(): Code[10]
    begin
        Clear(BETFNTypeOfSendDocumentGlobal);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocumentGlobal, LabelMgmt.GetTypeOfSendDoc03Tok(), LabelMgmt.GetMailLbl(), Enum::"BET FN Document Delivery Types"::"Sales Invoice", false, false, true, false);
        exit(BETFNTypeOfSendDocumentGlobal.Code);
    end;

    procedure CreateLetterMailTypeOfSendDocument(): Code[10]
    begin
        Clear(BETFNTypeOfSendDocumentGlobal);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocumentGlobal, LabelMgmt.GetTypeOfSendDoc04Tok(), LabelMgmt.GetLetterMailLbl(), Enum::"BET FN Document Delivery Types"::"Sales Invoice", false, true, true, false);
        exit(BETFNTypeOfSendDocumentGlobal.Code);
    end;

    procedure CreateLetterSalesCrMemoTypeOfSendDocument(): Code[10]
    begin
        Clear(BETFNTypeOfSendDocumentGlobal);
        CreateTypeOfSendDocument(BETFNTypeOfSendDocumentGlobal, LabelMgmt.GetTypeOfSendDoc11Tok(), LabelMgmt.GetLetterLbl(), Enum::"BET FN Document Delivery Types"::"Sales Cr.Memo", false, true, false, false);
        exit(BETFNTypeOfSendDocumentGlobal.Code);
    end;

    local procedure CreateFashionDocSrcTabs(var BETFNFashionDocSrcTabs: Record "BET FN Fashion Doc Src Tabs"; TableNo: Integer)
    begin
        if BETFNFashionDocSrcTabs.Get(TableNo) then
            exit;
        BETFNFashionDocSrcTabs.Init();
        BETFNFashionDocSrcTabs.Validate("Source Table No.", TableNo);
        BETFNFashionDocSrcTabs.Validate("Use Media on Source Table", true);
        BETFNFashionDocSrcTabs.Insert(true);
    end;


    local procedure CreateAttachmentType(var BETFNAttachmentType: Record "BET FN Attachment Type"; AttachmentTypeCode: Code[10]; AttachmentTypeDesc: Text[50])
    begin
        if BETFNAttachmentType.Get(AttachmentTypeCode) then
            exit;
        BETFNAttachmentType.Init();
        BETFNAttachmentType.Validate(Code, AttachmentTypeCode);
        BETFNAttachmentType.Validate(Description, AttachmentTypeDesc);
        BETFNAttachmentType.Insert(true);
    end;

    local procedure CreateFashionDocTypAssgd(var BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; TableNo: Integer; AttachmentTypeCode: Code[10]; StorageType: Enum "BET FN FN Doc Stg Provider Ex"; AzStorageAccount: Text[50]; AzStorageContainer: Text[50]; AzStorageDirectory: Text[50])
    begin
        if BETFNFashionDocTypAssgd.Get(TableNo, AttachmentTypeCode) then
            exit;
        BETFNFashionDocTypAssgd.Init();
        BETFNFashionDocTypAssgd.Validate("Source Table", TableNo);
        BETFNFashionDocTypAssgd.Validate("Attachment Type", AttachmentTypeCode);
        BETFNFashionDocTypAssgd.Validate("Storage Type Ex", StorageType);
        BETFNFashionDocTypAssgd.Validate("Az Storage Account", AzStorageAccount);
        BETFNFashionDocTypAssgd.Validate("Az Storage Container", AzStorageContainer);
        BETFNFashionDocTypAssgd.Validate("Az Storage Directory", AzStorageDirectory);
        BETFNFashionDocTypAssgd.Insert(true);
    end;

    local procedure CreateTypeOfSendDocument(var BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document"; Code: Code[10]; Description: Text[50]; Type: Enum "BET FN Document Delivery Types"; InPackage: Boolean; Letter: Boolean; Email: Boolean; EDI: Boolean)
    begin
        if BETFNTypeOfSendDocument.Get(Code) then
            exit;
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
}