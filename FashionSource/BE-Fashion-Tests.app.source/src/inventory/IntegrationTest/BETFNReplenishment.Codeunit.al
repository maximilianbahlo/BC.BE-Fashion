namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Location;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Item;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Warehouse;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Sales.Setup;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using BeTerna.Fashion.Test.FnCore;
using Microsoft.Inventory.Journal;
codeunit 92102 "BET FN Replenishment"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    #region Testcases

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure ReplenishmentBySalesHeaderForShadowLocation()
    var
        ReplenishmentHeader: Record "BET FN Replenishment Header";
        ShadowLocation: Record Location;
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        BETFNReplenishmentLocations: Record "BET FN Replenishment Locations";

        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
        Assert: Codeunit Assert;
    begin
        // [FEATURE] [Sales] [Replenishment]
        // [SCENARIO] Nachsortierung mittels VK-Aufträgen auf Schattenlager

        // [GIVEN] FN Setup
        this.Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Shadow Location + replenishment

        this.BETFNLibraryInventory.CreateLocation(ShadowLocation, this.LibraryUtility.GenerateRandomCode(ShadowLocation.FieldNo(Code), Database::Location), 'Shadow Location', false, false, false, true, false);
        ShadowLocation."BET FN Shadow Location" := true;
        this.BETFashionSetup.TestField("Central Warehouse Whole Sale");
        ShadowLocation."BET FN Replenishment From Loc" := this.BETFashionSetup."Central Warehouse Whole Sale";
        ShadowLocation.Modify();
        BETFNReplenishmentLocations.Init();
        BETFNReplenishmentLocations.Validate("Location Code", ShadowLocation.Code);
        BETFNReplenishmentLocations.Validate("Starting Date", WorkDate());
        BETFNReplenishmentLocations.Insert(true);

        // [GIVEN] cutomer with shadow location
        this.CreateCustomerWithShadowlocation(Customer, ShadowLocation);

        // [GIVEN] create NOS items
        this.CreateItems(5);

        // [GIVEN] replenishment document
        this.CreateReplenishmentDocument(ReplenishmentHeader);

        // [GIVEN] set replenishment document filter
        ReplenishmentHeader."Location Filter" := ShadowLocation.Code;
        ReplenishmentHeader.Modify(true);

        // [GIVEN] Sollwerte für Lagerort
        this.CreateStockKeepingQtiesForLocation(ShadowLocation);

        // [GIVEN] create inventory in warehouse wholesale
        this.CreateInventoryForCreatedItems(WarehouseWholeSaleLocation);

        // [GIVEN] calculate replenishment document
        Clear(ReplenishmentMgt_LC);
        ReplenishmentMgt_LC.InitProcessing(ReplenishmentHeader, false);


        // [WHEN] create sales header documents
        this.ConfirmHandlerChoice := true;
        ReplenishmentMgt_LC.CreateDocuments(ReplenishmentHeader, true);

        // [THEN] sales header was created
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("BET FN Source Type", Database::"BET FN Replenishment Header");
        SalesHeader.SetRange("BET FN Source No", ReplenishmentHeader."No.");
        SalesHeader.SetRange("Sell-to Customer No.", Customer."No.");
        SalesHeader.SetRange("Location Code", WarehouseWholeSaleLocation.Code);
        SalesHeader.SetRange("BET FN Shadow Location Code", ShadowLocation.Code);
        SalesHeader.SetRange("BET FN Shadow Loc Customer", true);
        Assert.IsTrue(not SalesHeader.IsEmpty(), 'Sales Header not created for Shadow Location');
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure ReplenishmentBySalesHeaderForShadowLocation_NoInventory()
    var
        ReplenishmentHeader: Record "BET FN Replenishment Header";
        ShadowLocation: Record Location;
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        BETFNReplenishmentLocations: Record "BET FN Replenishment Locations";

        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
        Assert: Codeunit Assert;
    begin
        // [FEATURE] [Sales] [Replenishment]
        // [SCENARIO] Nachsortierung mittels VK-Aufträgen auf Schattenlager

        // [GIVEN] FN Setup
        this.Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Shadow Location + replenishment

        this.BETFNLibraryInventory.CreateLocation(ShadowLocation, this.LibraryUtility.GenerateRandomCode(ShadowLocation.FieldNo(Code), Database::Location), 'Shadow Location', false, false, false, true, false);
        ShadowLocation."BET FN Shadow Location" := true;
        this.BETFashionSetup.TestField("Central Warehouse Whole Sale");
        ShadowLocation."BET FN Replenishment From Loc" := this.BETFashionSetup."Central Warehouse Whole Sale";
        ShadowLocation.Modify();
        BETFNReplenishmentLocations.Init();
        BETFNReplenishmentLocations.Validate("Location Code", ShadowLocation.Code);
        BETFNReplenishmentLocations.Validate("Starting Date", WorkDate());
        BETFNReplenishmentLocations.Insert(true);

        // [GIVEN] cutomer with shadow location
        this.CreateCustomerWithShadowlocation(Customer, ShadowLocation);

        // [GIVEN] create NOS items
        // reset created items
        this.TempCreated_Item.Reset();
        this.TempCreated_Item.DeleteAll();
        this.TempCreated_ItemVariant.Reset();
        this.TempCreated_ItemVariant.DeleteAll();
        this.CreateItems(5);

        // [GIVEN] replenishment document
        this.CreateReplenishmentDocument(ReplenishmentHeader);

        // [GIVEN] set replenishment document filter
        ReplenishmentHeader."Location Filter" := ShadowLocation.Code;
        ReplenishmentHeader.Modify(true);

        // [GIVEN] Sollwerte für Lagerort
        this.CreateStockKeepingQtiesForLocation(ShadowLocation);


        // [GIVEN] calculate replenishment document
        Clear(ReplenishmentMgt_LC);
        ReplenishmentMgt_LC.InitProcessing(ReplenishmentHeader, false);


        // [WHEN] create sales header documents
        this.ConfirmHandlerChoice := true;
        ReplenishmentMgt_LC.CreateDocuments(ReplenishmentHeader, true);

        // [THEN] sales header was created
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("BET FN Source Type", Database::"BET FN Replenishment Header");
        SalesHeader.SetRange("BET FN Source No", ReplenishmentHeader."No.");
        SalesHeader.SetRange("Sell-to Customer No.", Customer."No.");
        SalesHeader.SetRange("Location Code", WarehouseWholeSaleLocation.Code);
        SalesHeader.SetRange("BET FN Shadow Location Code", ShadowLocation.Code);
        SalesHeader.SetRange("BET FN Shadow Loc Customer", true);
        Assert.IsTrue(SalesHeader.IsEmpty(), 'Sales Header created for Shadow Location, but there is no inventory in the warehouse wholesale location');
    end;

    #endregion Testcases





    #region Global Variables
    var
        BETFashionSetup: Record "BET FN Fashion Setup";

        TempCreated_Item: Record Item temporary;
        TempCreated_ItemVariant: Record "Item Variant" temporary;
        WarehouseWholeSaleLocation: Record Location;
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";

        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";

        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
        LIbSales: Codeunit "Lib Sales";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryUtility: Codeunit "Library - Utility";
        LibrarySales: Codeunit "Library - Sales";
        IsInitialized: Boolean;
        StrMenuHandlerChoice: Integer;
        ConfirmHandlerChoice: Boolean;
    #endregion Global Variables
    #region Helpers
    local procedure Initialize()
    var
        BETFNOrderTypeSales: Record "BET FN Order Type";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryERM: Codeunit "Library - ERM";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if this.IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");

        // cenral warehouse wholesale
        BETFNLibraryWarehouse.SetupCentralWarehouseWholeSale(false, false, false, false, false);
        this.BETFashionSetup.Get();
        WarehouseWholeSaleLocation.GET(this.BETFashionSetup."Central Warehouse Whole Sale");

        // create nos order type
        this.LIbSales.CreateOrderType(BETFNOrderTypeSales, false, false);
        // replenishment setup
        // No Series
        this.BETFashionSetup.Get();
        this.BETFashionSetup.Validate(Replenishments, LibraryERM.CreateNoSeriesCode());
        this.LIbSales.CreateOrderType(BETFNOrderTypeSales, false, false);
        this.BETFashionSetup."Sales Reorder Order Type" := BETFNOrderTypeSales."Code";
        this.BETFashionSetup."Check Sales Doc. Unit Price" := false;
        this.BETFashionSetup.Modify();
        this.IsInitialized := true;


        Commit();
    end;

    procedure CreateReplenishmentDocument(var ReplenishmentHeader: Record "BET FN Replenishment Header")


    begin
        ReplenishmentHeader.Init();
        ReplenishmentHeader."Consider Availability" := true;
        ReplenishmentHeader.Insert(true);

    end;

    procedure CreateCustomerWithShadowlocation(var Customer: Record Customer; ShadowLocation: Record Location)
    var
        BETFNPostingGroupHelper: Codeunit "BET FN Posting Group Helper";
        customerNo: Code[20];

    begin
        customerNo := LibrarySales.CreateCustomerWithVATBusPostingGroup(BETFNPostingGroupHelper.GetDefaultCustomerVATBusPostingGroup());
        Customer.Get(customerNo);
        Customer."BET FN Shadow Loc Customer" := true;
        Customer."BET FN Shadow Location Code" := ShadowLocation.Code;
        Customer.Modify();
    end;

    internal procedure CreateInventoryForCreatedItems(Location: Record Location)
    var
        ItemJournalLine: Record "Item Journal Line";
        BETFNLibraryTransfer: Codeunit "BET FN Library - Transfer";
        LibraryRandom: Codeunit "Library - Random";
        QtyToGenerate: Integer;
    begin
        TempCreated_ItemVariant.Reset();
        if TempCreated_ItemVariant.FindSet(false) then
            repeat
                QtyToGenerate := LibraryRandom.RandIntInRange(1, 10);
#pragma warning disable AL0603
                BETFNLibraryTransfer.CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine."Entry Type"::"Positive Adjmt.", TempCreated_ItemVariant."Item No.", QtyToGenerate, 0.0, Location.Code, TempCreated_ItemVariant.Code);
#pragma warning restore AL0603
            until TempCreated_ItemVariant.Next() = 0;

    end;

    local procedure CreateItems(ItemsToCreate: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        loop: Integer;
    begin
        for loop := 1 to ItemsToCreate do begin
            this.BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
            this.TempCreated_Item := Item;
            this.TempCreated_Item.Insert(false);
            ItemVariant.Reset();
            ItemVariant.SetRange("Item No.", TempCreated_Item."No.");
            if ItemVariant.FindSet(false) then
                repeat
                    this.TempCreated_ItemVariant := ItemVariant;
                    this.TempCreated_ItemVariant.Insert(false);
                until ItemVariant.Next() = 0;

            BETFNColoursAssigned.Reset();
            BETFNColoursAssigned.SetRange("Item No.", Item."No.");
            if BETFNColoursAssigned.FindSet(true) then
                repeat
                    BETFNColoursAssigned.NOS := true;
                    BETFNColoursAssigned."NOS Starting Date" := 0D;
                    BETFNColoursAssigned."Restocking by" := BETFNColoursAssigned."Restocking by"::"Keep in Stock Quantities";
                    BETFNColoursAssigned.Modify(true);
                until BETFNColoursAssigned.Next() = 0;
        end;
    end;

    local procedure CreateStockKeepingQtiesForLocation(ShadowLocation: Record Location)
    var
        BETFNKeepInStockQties: Record "BET FN Keep In Stock Qties";
    begin
        this.TempCreated_Item.Reset();
        if this.TempCreated_Item.FindSet(false) then
            repeat
                this.TempCreated_ItemVariant.Reset();
                this.TempCreated_ItemVariant.SetRange("Item No.", TempCreated_Item."No.");
                if this.TempCreated_ItemVariant.FindSet(false) then
                    repeat
                        BETFNKeepInStockQties.Init();
                        BETFNKeepInStockQties.Validate("Item No.", TempCreated_Item."No.");
                        BETFNKeepInStockQties.Validate("Variant Code", TempCreated_ItemVariant.Code);
                        BETFNKeepInStockQties.Validate("Location Code", ShadowLocation.Code);
                        BETFNKeepInStockQties.Validate("Keep in Stock Quantity", 5); // TODO randomize
                        BETFNKeepInStockQties.Insert(true);
                    until TempCreated_ItemVariant.Next() = 0;
            until TempCreated_Item.Next() = 0;
    end;
    #endregion Helpers

    #region handlers

    [StrMenuHandler]
    procedure StrMenuHandler(Options: Text; var Choice: Integer; Instruction: Text)
    begin
        Choice := this.StrMenuHandlerChoice;
    end;
    #endregion handlers

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin

        Reply := this.ConfirmHandlerChoice;
    end;


}