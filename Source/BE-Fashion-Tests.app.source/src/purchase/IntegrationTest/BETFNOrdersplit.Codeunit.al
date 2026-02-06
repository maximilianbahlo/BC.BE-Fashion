namespace BeTerna.Fashion.Test.Purchase;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Comment;
using Microsoft.Foundation.Address;
using Microsoft.Foundation.Shipping;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Purchases.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
// [FEATURE] [order-split]
codeunit 92043 "BET FN Order Split"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        LibraryERM: Codeunit "Library - ERM";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        isInitialized: Boolean;

    [Test]
    [HandlerFunctions('OrderSplitPageHandler')]
    procedure CopyComments()
    var
        BETFNPurchaseOrderSplitLn: Record "BET FN Purchase Order Split Ln";
        BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchCommentLine: Record "Purch. Comment Line";
        PurchCommentLine2: Record "Purch. Comment Line";
        PurchCommentLine3: Record "Purch. Comment Line";
        BETFNPurchaseOrderSptMgt: Codeunit "BET FN Purchase Order Spt Mgt";
        LineType: Option "Quantity in Source Purchase Order","Remaining Quantity in Source Purchase Order","Quantity for Split Order","Separator";
    begin
        // [FEATURE] [Purchase] [order-split]
        // [SCENARIO] Split purchase order with assigned comments. check if comments are copied to the splitted purchase order.

        Initialize();

        // [GIVEN] Create purchase order and assign comments
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Attach purch. comment to header and first line
        BETFNLibraryPurchase.GetFirstPurchaseLine(PurchaseLine, PurchaseHeader, Enum::"Purchase Line Type"::Item);
        LibraryPurchase.CreatePurchCommentLine(PurchCommentLine, PurchaseHeader."Document Type", PurchaseHeader."No.", 0);
        LibraryPurchase.CreatePurchCommentLine(PurchCommentLine2, PurchaseHeader."Document Type", PurchaseHeader."No.", PurchaseLine."Line No.");

        // [WHEN] Create split order
        BETFNPurchaseOrderSptMgt.CallOrderSplit(PurchaseHeader);
        PurchaseLine.Validate(Quantity, 50);
        PurchaseLine.Modify(true);

        BETFNLibraryPurchase.GetPurchaseOrderSplitLine(BETFNPurchaseOrderSplitLn, PurchaseLine, LineType::"Quantity for Split Order");
        BETFNPurchaseOrderSptMgt.SaveValueFromMatrix(BETFNPurchaseOrderSplitLn, PurchaseLine."Variant Code", 25);

        BETFNPurchaseOrderSptHdr.Get(BETFNPurchaseOrderSplitLn."Document No.");
        BETFNPurchaseOrderSptMgt.CreateOrderFromOrderSplitDocument(BETFNPurchaseOrderSptHdr);

        // [THEN] Purchase comment lines exist on new purchase order
        PurchaseHeader2.Reset();
        PurchaseHeader2.SetRange("BET FN Attached To Order", PurchaseHeader."No.");
        PurchaseHeader2.FindFirst();

        // header comment
        BETFNLibraryPurchase.GetPurchCommentLines(PurchCommentLine3, PurchaseHeader2."Document Type", PurchaseHeader2."No.", 0);
        PurchCommentLine3.FindFirst();
        PurchCommentLine3.TestField(Comment, PurchCommentLine.Comment);

        // line comment
        BETFNLibraryPurchase.GetPurchCommentLines(PurchCommentLine3, PurchaseHeader2."Document Type", PurchaseHeader2."No.", 10000);
        PurchCommentLine3.FindFirst();
        PurchCommentLine3.TestField(Comment, PurchCommentLine2.Comment);
    end;

    [Test]
    [HandlerFunctions('OrderSplitPageHandler')]
    procedure SplitMultipleLines()
    var
        BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLine2: Record "Purchase Line";
        BETFNPurchaseOrderSptMgt: Codeunit "BET FN Purchase Order Spt Mgt";
    begin
        // [FEATURE] [Purchase] [order-split]
        // [SCENARIO] Split all lines in a purchase order.

        Initialize();

        // [GIVEN] Create a purchase order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Set quantity = 100 in all purchase lines.
        SetPurchLineQuantityToValue(PurchaseHeader, 100);

        // [GIVEN] Create split order.
        BETFNPurchaseOrderSptMgt.CallOrderSplit(PurchaseHeader);

        // [WHEN] Split all lines to quantity = 50.
        SplitAllPurchLines(PurchaseHeader, 50);

        BETFNLibraryPurchase.GetLatestSplitOrder(BETFNPurchaseOrderSptHdr, PurchaseHeader, false);
        BETFNPurchaseOrderSptMgt.CreateOrderFromOrderSplitDocument(BETFNPurchaseOrderSptHdr);

        // [THEN] Source purchase order has quantity = 50 in all lines.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField(Quantity, 50);

            // [THEN] Split order with quantity = 50 in all lines is created.
            BETFNLibraryPurchase.GetAttachedPurchaseLines(PurchaseLine2, PurchaseLine);
            PurchaseLine2.TestField(Quantity, 50);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('OrderSplitPageHandler')]
    procedure DeleteSplittedPurchaseOrder()
    var
        BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNPurchaseOrderSptMgt: Codeunit "BET FN Purchase Order Spt Mgt";
    begin
        // [FEATURE] [Purchase] [order-split]
        // [SCENARIO] Delete a splitted purchase order. Check if outst. quantity is added to the origin purchase order.

        Initialize();

        // [GIVEN] Create a purchase order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // Set quantity = 100 in all purchase lines.
        SetPurchLineQuantityToValue(PurchaseHeader, 100);

        // Create split order.
        BETFNPurchaseOrderSptMgt.CallOrderSplit(PurchaseHeader);

        // Split all lines to quantity = 50.
        SplitAllPurchLines(PurchaseHeader, 50);

        BETFNLibraryPurchase.GetLatestSplitOrder(BETFNPurchaseOrderSptHdr, PurchaseHeader, false);
        BETFNPurchaseOrderSptMgt.CreateOrderFromOrderSplitDocument(BETFNPurchaseOrderSptHdr);

        // [WHEN] Delete split purchase order.
        PurchaseHeader2.Reset();
        PurchaseHeader2.SetRange("BET FN Attached To Order", PurchaseHeader."No.");
        PurchaseHeader2.FindFirst();
        PurchaseHeader2.SetHideValidationDialog(true);
        PurchaseHeader2.Delete(true);

        // [THEN] Source purchase order has quantity = 100 in all lines.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField(Quantity, 100);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('OrderSplitPageHandler')]
    procedure CheckPurchaseOrderSplitEntryCreation()
    var
        BETFNPurchaseOrderSptEnt: Record "BET FN Purchase Order Spt Ent";
        BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        BETFNPurchaseOrderSptMgt: Codeunit "BET FN Purchase Order Spt Mgt";
    begin
        // [FEATURE] [Purchase] [order-split]
        // [SCENARIO] Split all lines in a purchase order. Check if purchase order split entries are created.

        Initialize();

        // [GIVEN] Create a purchase order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // Set quantity = 100 in all purchase lines.
        SetPurchLineQuantityToValue(PurchaseHeader, 100);

        // Create split order.
        BETFNPurchaseOrderSptMgt.CallOrderSplit(PurchaseHeader);

        // [WHEN] Split all lines to quantity = 50.
        SplitAllPurchLines(PurchaseHeader, 50);

        BETFNLibraryPurchase.GetLatestSplitOrder(BETFNPurchaseOrderSptHdr, PurchaseHeader, false);
        BETFNPurchaseOrderSptMgt.CreateOrderFromOrderSplitDocument(BETFNPurchaseOrderSptHdr);

        // [THEN] Entries are posted.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            BETFNPurchaseOrderSptEnt.Reset();
            BETFNPurchaseOrderSptEnt.SetRange("Document No.", BETFNPurchaseOrderSptHdr."No.");
            BETFNPurchaseOrderSptEnt.SetRange("Item No.", PurchaseLine."No.");
            BETFNPurchaseOrderSptEnt.SetRange("Variant Code", PurchaseLine."Variant Code");
            BETFNPurchaseOrderSptEnt.SetRange(Quantity, PurchaseLine.Quantity);
            Assert.RecordIsNotEmpty(BETFNPurchaseOrderSptEnt);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('OrderSplitPageHandler')]
    procedure CreatePurchaseSplitDocument()
    var
        BETFNPurchaseOrderSplitLn: Record "BET FN Purchase Order Split Ln";
        BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr";
        CountryRegion: Record "Country/Region";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
        BETFNPurchaseOrderSptMgt: Codeunit "BET FN Purchase Order Spt Mgt";
        LineType: Option "Quantity in Source Purchase Order","Remaining Quantity in Source Purchase Order","Quantity for Split Order","Separator";
    begin
        // [FEATURE] [Purchase] [order-split]
        // [SCENARIO] Create a purchase split document.

        Initialize();

        // [GIVEN] Create a purchase order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        BETFNLibraryPurchase.AddShippingAgentToPurchaseOrder(PurchaseHeader, ShippingAgent, ShippingAgentServices);
        LibraryERM.CreateCountryRegion(CountryRegion);
        PurchaseHeader.Validate("BET FN Shipping Cntry Rgn Code", CountryRegion.Code);
        PurchaseHeader.Modify();

        // [WHEN] Create split order.
        BETFNPurchaseOrderSptMgt.CallOrderSplit(PurchaseHeader);

        // [THEN] Check header fields
        BETFNPurchaseOrderSptHdr.SetRange("Source Document No.", PurchaseHeader."No.");
        BETFNPurchaseOrderSptHdr.SetRange("Location Code", PurchaseHeader."Location Code");
        BETFNPurchaseOrderSptHdr.SetRange("Expected Receipt Date", PurchaseHeader."Expected Receipt Date");
        BETFNPurchaseOrderSptHdr.SetRange("Shipment Date Ex Work", PurchaseHeader."BET FN Shipment Date Ex Work");
        BETFNPurchaseOrderSptHdr.SetRange("Shipping Agent Code", PurchaseHeader."BET FN Shipping Agent Code");
        BETFNPurchaseOrderSptHdr.SetRange("Shipping Agent Service Code", PurchaseHeader."BET FN Shipping Agt Serv Code");
        BETFNPurchaseOrderSptHdr.SetRange("Shipping Country/Region Code", PurchaseHeader."BET FN Shipping Cntry Rgn Code");
        BETFNPurchaseOrderSptHdr.SetRange("Exit Point", PurchaseHeader."BET FN Exit Point");
        BETFNPurchaseOrderSptHdr.SetRange("Lead Time Calculation", PurchaseHeader."Lead Time Calculation");
        BETFNPurchaseOrderSptHdr.SetRange("Shipment Method Code", PurchaseHeader."Shipment Method Code");

        // [THEN] Check line and fields
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            //Split-Menge
            BETFNLibraryPurchase.GetPurchaseOrderSplitLine(BETFNPurchaseOrderSplitLn, PurchaseLine, LineType::"Quantity for Split Order");
            //Restmenge Ursprungsbestellung
            BETFNLibraryPurchase.GetPurchaseOrderSplitLine(BETFNPurchaseOrderSplitLn, PurchaseLine, LineType::"Remaining Quantity in Source Purchase Order");
            //Mögliche Splitmenge
            BETFNLibraryPurchase.GetPurchaseOrderSplitLine(BETFNPurchaseOrderSplitLn, PurchaseLine, LineType::"Quantity in Source Purchase Order");
            //Separator
            BETFNLibraryPurchase.GetPurchaseOrderSplitLine(BETFNPurchaseOrderSplitLn, PurchaseLine, LineType::"Separator");
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('OrderSplitPageHandler')]
    procedure Split40ItemVariants()
    var
        BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLine2: Record "Purchase Line";
        BETFNPurchaseOrderSptMgt: Codeunit "BET FN Purchase Order Spt Mgt";
        LibraryRandom: Codeunit "Library - Random";
    begin
        // [FEATURE] [Purchase] [order-split]
        // [SCENARIO] Split a purchase order that contains an item with 40 variants.
        Initialize();

        // [GIVEN] Create a purchase order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Create item with 40 variants and add to purchase order
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 40);
#pragma warning disable AL0603
        BETFNLibraryPurchase.CreatePurchaseLine_FN(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", ItemVariant.Code, LibraryRandom.RandInt(100), 0);
#pragma warning restore AL0603

        // [GIVEN] Set quantity = 100 in all purchase lines.
        SetPurchLineQuantityToValue(PurchaseHeader, 100);

        // [GIVEN] Create split order.
        BETFNPurchaseOrderSptMgt.CallOrderSplit(PurchaseHeader);

        // [WHEN] Split all lines to quantity = 50.
        SplitAllPurchLines(PurchaseHeader, 50);

        BETFNLibraryPurchase.GetLatestSplitOrder(BETFNPurchaseOrderSptHdr, PurchaseHeader, false);
        BETFNPurchaseOrderSptMgt.CreateOrderFromOrderSplitDocument(BETFNPurchaseOrderSptHdr);

        // [THEN] Source purchase order has quantity = 50 in all lines.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField(Quantity, 50);

            // [THEN] Split order with quantity = 50 in all lines is created.
            BETFNLibraryPurchase.GetAttachedPurchaseLines(PurchaseLine2, PurchaseLine);
            PurchaseLine2.TestField(Quantity, 50);
        until PurchaseLine.Next() = 0;
    end;

    #region locals

    /// <summary>
    /// Set the quantity in all lines of a purchase order to a specific value.
    /// </summary>
    /// <param name="PurchaseHeader">Purchase order</param>
    /// <param name="Quantity">New quantity</param>
    local procedure SetPurchLineQuantityToValue(PurchaseHeader: Record "Purchase Header"; Quantity: Decimal)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.Validate(Quantity, Quantity);
            PurchaseLine.Modify(true);
        until PurchaseLine.Next() = 0;
    end;

    /// <summary>
    /// Split all lines of a purchase order with a specific value.
    /// </summary>
    /// <param name="PurchaseHeader">Purchase order</param>
    /// <param name="Quantity">Split quantity</param>
    local procedure SplitAllPurchLines(PurchaseHeader: Record "Purchase Header"; Quantity: Decimal)
    var
        BETFNPurchaseOrderSplitLn: Record "BET FN Purchase Order Split Ln";
        PurchaseLine: Record "Purchase Line";
        BETFNPurchaseOrderSptMgt: Codeunit "BET FN Purchase Order Spt Mgt";
        LineType: Option "Quantity in Source Purchase Order","Remaining Quantity in Source Purchase Order","Quantity for Split Order","Separator";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.FindSet();
        repeat
            BETFNLibraryPurchase.GetPurchaseOrderSplitLine(BETFNPurchaseOrderSplitLn, PurchaseLine, LineType::"Quantity for Split Order");
            BETFNPurchaseOrderSptMgt.SaveValueFromMatrix(BETFNPurchaseOrderSplitLn, PurchaseLine."Variant Code", Quantity);
        until PurchaseLine.Next() = 0;
    end;

    #endregion locals

    #region handlers
    [PageHandler]
    procedure OrderSplitPageHandler(var BETFNPurchaseOrderSptCrd: Page "BET FN Purchase Order Spt Crd")
    begin
    end;

    #endregion handlers

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchaseHeader: Record "Purchase Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series 
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Split Order Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Validate("Delivery Distribution Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        LibrarySetupStorage.Save(Database::"Purchases & Payables Setup");
        isInitialized := true;
        Commit();
    end;


}
