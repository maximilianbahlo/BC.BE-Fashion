codeunit 92028 "BET FN Library - Webshop"
{

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibrarySales: Codeunit "Library - Sales";
        LibraryERM: Codeunit "Library - ERM";

    /// <summary>
    /// Creates a webshop channel with assigned configurations like http setup, location groups, countries, line types etc.
    /// </summary>
    /// <param name="BETFNWSChannel"></param>
    procedure CreateFullWebshopSetup(var BETFNWSChannel: Record "BET FN WS Channel")
    var
        BETFNHTTPSetup: Record "BET FN HTTP Setup";
        BETFNOrderType: Record "BET FN Order Type";
        Location: Record Location;
        BETFNWSCategory: Record "BET FN WS Category";
    begin
        // webshop channel
        CreateWebshopChannel(BETFNWSChannel);

        // http setup
        CreateHTTPSetup(BETFNWSChannel.Code, BETFNHTTPSetup);

        // order type
        BETFNLibrarySales.CreateOrderType_FN(BETFNOrderType, false);
        BETFNWSChannel."Order Type Webshop" := BETFNOrderType.Code;

        // sales location code
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNWSChannel."Sales Location Code Webshop" := Location.Code;

        // assigned line types
        CreateWebshopChannelAssignedLineTypes(BETFNWSChannel.Code);

        // webshop categorie
        CreateWebshopCategory(BETFNWSCategory, BETFNWSChannel.Code, true, 1);

        // webshop country setups
        CreateWebshopCountrySetups(BETFNWSChannel.Code);

        BETFNWSChannel.Modify();
    end;

    /// <summary>
    /// Creates a webshop channel
    /// </summary>
    /// <param name="BETFNWSChannel"></param>
    procedure CreateWebshopChannel(var BETFNWSChannel: Record "BET FN WS Channel")
    begin
        BETFNWSChannel.Init();
        BETFNWSChannel.Validate(
          Code,
          CopyStr(
            LibraryUtility.GenerateRandomCode(BETFNWSChannel.FieldNo(Code), DATABASE::"BET FN WS Channel"), 1,
            LibraryUtility.GetFieldLength(DATABASE::"BET FN WS Channel", BETFNWSChannel.FieldNo(Code))));
        BETFNWSChannel.Insert();
    end;

    /// <summary>
    /// Creates a http setup for an existing webshop channel.
    /// </summary>
    /// <param name="WebshopChannelCode"></param>
    /// <param name="BETFNHTTPSetup"></param>
    procedure CreateHTTPSetup(WebshopChannelCode: Code[20]; var BETFNHTTPSetup: Record "BET FN HTTP Setup")
    var
        BETFNHTTPRequestCommand: Record "BET FN HTTP Request Command";
        URL: Text[250];
    begin
        URL := 'http://localhost/' + WebshopChannelCode; // e.g. http://localhost/B2B/item/

        BETFNHTTPSetup.Init();
        BETFNHTTPSetup."Webshop Channel Code" := WebshopChannelCode;
        BETFNHTTPSetup."Send HTTP Requests" := true;
        BETFNHTTPSetup."HTTP Request URL" := URL;
        BETFNHTTPSetup.Timeout := 10; // requests will always have a timeout

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'item', '/item/');
        BETFNHTTPSetup."Update Item Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Item Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'stock', '/stock/');
        BETFNHTTPSetup."Update Stock Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Stock Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'price', '/price/');
        BETFNHTTPSetup."Update Price Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Price Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'dynattribute', '/dynattribute/');
        BETFNHTTPSetup."Update Dyn.Attribute Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Dyn.Attribute Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'brand', '/brand/');
        BETFNHTTPSetup."Update Brand Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Brand Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'shopcategory', '/shopcategory/');
        BETFNHTTPSetup."Update Shop Category Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate ShopCategory Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'contact', '/contact/');
        BETFNHTTPSetup."Update Contact Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Contact Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'salecancel', '/salecancel/');
        BETFNHTTPSetup."Update Sale Cancel Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Sales Cancel Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'salecancelres', '/salecancelres/');
        BETFNHTTPSetup."Update Sale Cancel Res.Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate SaleCancReset Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'saleshipped', '/saleshipped/');
        BETFNHTTPSetup."Update Sale Shipped Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Sale Shipped Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'salereturn', '/salereturn/');
        BETFNHTTPSetup."Update Sale Return Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Sale Return Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'voucher', '/voucher/');
        BETFNHTTPSetup."Update Voucher Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Voucher Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'discountreason', '/discountreason/');
        BETFNHTTPSetup."Update Discount Reason Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Disc.Reason Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'creditmemopost', '/creditmemopost/');
        BETFNHTTPSetup."Update CreditMemo Post Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Credit Memo Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'stockdoc', '/stockdoc/');
        BETFNHTTPSetup."Update Stock Doc. Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Stock Doc. Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'freetextattr', '/freetextattr/');
        BETFNHTTPSetup."Update Freetext Attr. Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Freetext Attr.Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'webdocprocess', '/webdocprocess/');
        BETFNHTTPSetup."Update Web Doc Process Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Web Doc Process Req." := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'location', '/location/');
        BETFNHTTPSetup."Update Location Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Location Request" := true;

        Clear(BETFNHTTPRequestCommand);
        CreateHTTPRequestCommand(BETFNHTTPRequestCommand, 'saleinvoiced', '/saleinvoiced/');
        BETFNHTTPSetup."Update Sale Invoiced Command" := BETFNHTTPRequestCommand.Request;
        BETFNHTTPSetup."Activate Sale Invoiced Request" := true;

        BETFNHTTPSetup.Insert();
    end;

    /// <summary>
    /// Create a http request command.
    /// </summary>
    /// <param name="BETFNHTTPRequestCommand"></param>
    /// <param name="Request"></param>
    /// <param name="RequestCommand"></param>
    procedure CreateHTTPRequestCommand(var BETFNHTTPRequestCommand: Record "BET FN HTTP Request Command"; Request: Text[50]; RequestCommand: Text[250])
    begin
        BETFNHTTPRequestCommand.Init();
        BETFNHTTPRequestCommand.Request := Request;
        BETFNHTTPRequestCommand."Request Command" := RequestCommand;
        BETFNHTTPRequestCommand.Insert();
    end;

    /// <summary>
    /// Creates a webshop item.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateWebshopItem(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
    begin
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Item.Validate("BET FN WS Item", true);
        Item.Modify();
    end;

    /// <summary>
    /// Creates a webshop item with all necessery data for a release.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    procedure CreateFullWebshopItem(var Item: Record Item; var ItemVariant: Record "Item Variant"; WebshopChannelCode: Code[20])
    var
        BETFNWSCategory: Record "BET FN WS Category";
        BETFNWSCategoryAssigned: Record "BET FN WS Category Assigned";
    begin
        CreateWebshopItem(Item, ItemVariant);

        // assign webshop categorie
        CreateWebshopCategory(BETFNWSCategory, WebshopChannelCode, true, 1);
        CreateWebshopCategoryAssigned(BETFNWSCategoryAssigned, BETFNWSCategory, Item."No.");
    end;

    /// <summary>
    /// Creates a assigned line type for a webshop channel.
    /// </summary>
    /// <param name="BETFNWSLineType"></param>
    /// <param name="WebshopChannelCode"></param>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    procedure CreateWebshopChannelAssignedLineType(var BETFNWSLineType: Record "BET FN WS Line Type"; WebshopChannelCode: Code[20]; Code: Code[10]; Description: Text[50])
    var
        BETFNWSPropertiesAssigned: Record "BET FN WS Properties Assigned";
    begin
        BETFNWSLineType.Init();
        BETFNWSLineType.Code := Code;
        BETFNWSLineType.Description := Description;
        BETFNWSLineType.Insert();

        CreateNWSPropertiesAssigned(BETFNWSPropertiesAssigned, Database::"BET FN WS Channel", WebshopChannelCode, '', '', Database::"BET FN WS Line Type", BETFNWSLineType.Code, '', '');
    end;

    /// <summary>
    /// Create a single assigned property.
    /// </summary>
    /// <param name="BETFNWSPropertiesAssigned"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceCode1"></param>
    /// <param name="SourceCode2"></param>
    /// <param name="SourceCode3"></param>
    /// <param name="DestType"></param>
    /// <param name="DestCode1"></param>
    /// <param name="DestCode2"></param>
    /// <param name="DestCode3"></param>
    procedure CreateNWSPropertiesAssigned(var BETFNWSPropertiesAssigned: Record "BET FN WS Properties Assigned"; SourceType: Integer; SourceCode1: Code[20]; SourceCode2: Code[20]; SourceCode3: Code[20]; DestType: Integer; DestCode1: Code[20]; DestCode2: Code[20]; DestCode3: Code[20])
    begin
        BETFNWSPropertiesAssigned.Init();
        BETFNWSPropertiesAssigned."Source Type" := SourceType;
        BETFNWSPropertiesAssigned."Source Code 1" := SourceCode1;
        BETFNWSPropertiesAssigned."Source Code 2" := SourceCode2;
        BETFNWSPropertiesAssigned."Source Code 3" := SourceCode3;
        BETFNWSPropertiesAssigned."Destination Type" := DestType;
        BETFNWSPropertiesAssigned."Destination Code 1" := DestCode1;
        BETFNWSPropertiesAssigned."Destination Code 2" := DestCode2;
        BETFNWSPropertiesAssigned."Destination Code 3" := DestCode3;
        BETFNWSPropertiesAssigned.Insert();
    end;

    /// <summary>
    /// Creates a full set of line types.
    /// </summary>
    /// <param name="WebshopChannelCode"></param>
    procedure CreateWebshopChannelAssignedLineTypes(WebshopChannelCode: Code[20])
    var
        BETFNWSLineType: Record "BET FN WS Line Type";
    begin
        CreateWebshopChannelAssignedLineType(BETFNWSLineType, WebshopChannelCode, '1-TEST', 'item');
        CreateWebshopChannelAssignedLineType(BETFNWSLineType, WebshopChannelCode, '2-TEST', 'voucher');
        CreateWebshopChannelAssignedLineType(BETFNWSLineType, WebshopChannelCode, '3-TEST', 'discount');
        CreateWebshopChannelAssignedLineType(BETFNWSLineType, WebshopChannelCode, '4-TEST', 'shipping costs');
        CreateWebshopChannelAssignedLineType(BETFNWSLineType, WebshopChannelCode, '5-TEST', 'voucher redemption');
        CreateWebshopChannelAssignedLineType(BETFNWSLineType, WebshopChannelCode, '6-TEST', 'payment costs');
        CreateWebshopChannelAssignedLineType(BETFNWSLineType, WebshopChannelCode, '7-TEST', 'text');
        CreateWebshopChannelAssignedLineType(BETFNWSLineType, WebshopChannelCode, '8-TEST', 'resource');
    end;

    /// <summary>
    /// Create webshop category.
    /// </summary>
    /// <param name="BETFNWSCategory"></param>
    /// <param name="WebshopChannelCode"></param>
    /// <param name="Active"></param>
    /// <param name="Level"></param>
    procedure CreateWebshopCategory(var BETFNWSCategory: Record "BET FN WS Category"; WebshopChannelCode: Code[20]; Active: Boolean; Level: Integer)
    begin
        BETFNWSCategory.Init();
        BETFNWSCategory.Code := LibraryUtility.GenerateRandomCode(BETFNWSCategory.FIELDNO(Code), DATABASE::"BET FN WS Category");
        BETFNWSCategory."Webshop Channel Code" := WebshopChannelCode;
        BETFNWSCategory.Active := true;
        BETFNWSCategory.Path := Format(BETFNWSCategory.Code);
        BETFNWSCategory."Show Code" := Format(BETFNWSCategory.Code);
        BETFNWSCategory.Level := Level;
        BETFNWSCategory.Insert();
    end;

    /// <summary>
    /// Create webshop category assigned.
    /// </summary>
    /// <param name="BETFNWSCategoryAssigned"></param>
    /// <param name="BETFNWSCategory"></param>
    /// <param name="ItemNo"></param>
    procedure CreateWebshopCategoryAssigned(var BETFNWSCategoryAssigned: Record "BET FN WS Category Assigned"; BETFNWSCategory: Record "BET FN WS Category"; ItemNo: Code[20])
    begin
        BETFNWSCategoryAssigned.Init();
        BETFNWSCategoryAssigned.Validate("Item No.", ItemNo);
        BETFNWSCategoryAssigned."Webshop Channel Code" := BETFNWSCategory."Webshop Channel Code";
        BETFNWSCategoryAssigned.Validate("Webshop Category Code", BETFNWSCategory.Code);
        BETFNWSCategoryAssigned.Insert(true);
    end;

    /// <summary>
    /// Adds the country setups.
    /// </summary>
    /// <param name="WebshopChannelCode"></param>
    procedure CreateWebshopCountrySetups(WebshopChannelCode: Code[20])
    var
        BETFNWSPropertiesAssigned: Record "BET FN WS Properties Assigned";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        CreateNWSPropertiesAssigned(BETFNWSPropertiesAssigned, Database::"BET FN WS Channel", WebshopChannelCode, '', '', Database::"Country/Region", 'DE', '', '');
        BETFNWSPropertiesAssigned."Customer Posting Group" := 'INLAND';
        BETFNWSPropertiesAssigned."Gen. Bus. Posting Group" := 'NATIONAL';
        BETFNWSPropertiesAssigned."Customer Price Group" := BETFNFashionSetup."Retail Price Group";
        BETFNWSPropertiesAssigned."VAT Bus. Posting Group" := 'NATIONAL';
        BETFNWSPropertiesAssigned.Modify();
    end;

    /// <summary>
    /// Create webshop change queue entry.
    /// </summary>
    /// <param name="TableID"></param>
    /// <param name="Code1"></param>
    /// <param name="Code2"></param>
    /// <param name="Code3"></param>
    /// <param name="WebshopChannelCode"></param>
    /// <param name="Request"></param>
    procedure CreateChangeQueueEntry(var BETFNWSChangeQueue: Record "BET FN WS Change Queue"; TableID: Integer; Code1: Code[20]; Code2: Code[20]; Code3: Code[20]; WebshopChannelCode: Code[20]; Request: Text[50])
    begin
        BETFNWSChangeQueue.Init();
        BETFNWSChangeQueue."Table ID" := TableID;
        BETFNWSChangeQueue."Code" := Code1;
        BETFNWSChangeQueue."Code 2" := Code2;
        BETFNWSChangeQueue."Code 3" := Code3;
        BETFNWSChangeQueue."Webshop Channel Code" := WebshopChannelCode;
        BETFNWSChangeQueue.Request := Request;
        BETFNWSChangeQueue.Insert();
    end;

    /// <summary>
    /// Create a sales return order for a sales order.
    /// </summary>
    /// <param name="SalesHeader">sales return order.</param>
    /// <param name="SalesHeader2">sales order</param>
    /// <param name="LocationCode">location code for sales return order</param>
    procedure CreateSalesReturnOrderForSalesOrder(var SalesHeader: Record "Sales Header"; SalesHeader2: Record "Sales Header"; LocationCode: Code[10])
    var
        ReturnReason: Record "Return Reason";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        NextLineNo: Integer;
    begin
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::"Return Order", SalesHeader2."Sell-to Customer No.");
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Validate("Customer Price Group", SalesHeader2."Customer Price Group");
        SalesHeader."BET FN WS Channel Code" := SalesHeader2."BET FN WS Channel Code";
        SalesHeader."BET FN Order Type Variable" := SalesHeader2."BET FN Order Type Variable";
        SalesHeader.Modify();

        NextLineNo := 10000;
        LibraryERM.CreateReturnReasonCode(ReturnReason);

        SalesLine2.Reset();
        SalesLine2.SetRange("Document Type", SalesHeader2."Document Type");
        SalesLine2.SetRange("Document No.", SalesHeader2."No.");
        SalesLine2.FindSet();
        repeat
            SalesLine.init();
            SalesLine."Document No." := SalesHeader."No.";
            SalesLine."Document Type" := SalesHeader."Document Type";
            SalesLine."Line No." := NextLineNo;
            NextLineNo := NextLineNo + 10000;
            SalesLine.Type := SalesLine2.Type;
            SalesLine.validate("No.", SalesLine2."No.");
            SalesLine.validate("Variant Code", SalesLine2."Variant Code");
            SalesLine.validate(Quantity, SalesLine2.Quantity);
            SalesLine.Validate("Return Reason Code", ReturnReason.Code);
            SalesLine."BET FN Returned Sales Order No" := SalesLine2."Document No.";
            SalesLine."BET FN Retd Sales Ord Ln No" := SalesLine2."Line No.";
            SalesLine.insert(true);
        until SalesLine2.Next() = 0;
    end;

    /// <summary>
    /// Check if the webshop item selection has been updated
    /// </summary>
    procedure CheckWebshopSelectionInventoryUpdate(SourceType: Integer; WebshopChannelCode: Code[20]; ItemNo: Code[20]; LastStockChaangeAt: Datetime)
    var
        BETFNWSItemSelection: Record "BET FN WS Item Selection";
    begin
        BETFNWSItemSelection.Get(WebshopChannelCode, SourceType, ItemNo, '', '');
        BETFNWSItemSelection.TestField("Inventory Sent to Webshop", false);
        BETFNWSItemSelection.TestField("Last Stock Change at", LastStockChaangeAt);
    end;

}
