namespace BeTerna.Fashion.Test.Inventory;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Counting.Document;
using Microsoft.Inventory.Counting.Recording;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Structure;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Sales.Document;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
codeunit 92035 "Phys. Inventory ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        InventoryScenario: Codeunit "InventoryScenario";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryRandom: Codeunit "Library - Random";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        DefaultBinMandatoryLocationCode: Code[10];
        isInitialized: Boolean;
        StrMenuHandlerChoice: Integer;

    [Test]
    [HandlerFunctions('StrMenuHandler,ConfirmHandler')]
    procedure CheckOnRecordingLines()
    var
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtOrderLineNoRecording: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        Item: Record Item;
        ItemNoRecording: Record Item;
        ItemVariant: Record "Item Variant";
        ItemVariantNoRecording: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        PhysInvtRecFinishYN: Codeunit "Phys. Invt. Rec.-Finish (Y/N)";
        PhysInvtCalcQtyAll: Codeunit "Phys. Invt.-Calc. Qty. All";
        PhysInvtOrderFinishYN: Codeunit "Phys. Invt. Order-Finish (Y/N)";
        PhysInvtOrderReopenYN: Codeunit "Phys. Invt. Order-Reopen (Y/N)";
    begin
        // [FEATURE] [phys-invt]
        // [SCENARIO] Reopen Physical Inventory Order and check if On Recording Lines is false on lines that don't have a recording

        Initialize();

        // [GIVEN] Location, Bin and Items with variants, one for the line with recording other for the line without recording
        Location.Get(GetDefaultBinMandatoryLocationCode());
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        InventoryScenario.CreateItemWithSingleVariant(ItemNoRecording, ItemVariantNoRecording);

        // [GIVEN] Physical Inventory Order with two lines, one with recording one without recording
        InventoryScenario.CreatePhysInvtOrderHeader(PhysInvtOrderHeader, Location.Code);
        InventoryScenario.CreatePhysInvtOrderLine(PhysInvtOrderLine, PhysInvtOrderHeader."No.", Item."No.", ItemVariant.Code, Bin.Code);
        InventoryScenario.CreatePhysInvtOrderLine(PhysInvtOrderLineNoRecording, PhysInvtOrderHeader."No.", ItemNoRecording."No.", ItemVariantNoRecording.Code, Bin.Code);

        // [GIVEN] Physical Inventory Recording for Physical Inventory Order Line
        InventoryScenario.CreatePhysInvtRecordHeader(PhysInvtRecordHeader, PhysInvtOrderHeader."No.", Location.Code);
        InventoryScenario.CreatePhysInvtRecordLine(PhysInvtRecordLine, PhysInvtOrderLine, PhysInvtRecordHeader."Recording No.", LibraryRandom.RandInt(10), Bin.Code, ItemVariant.Code);

        // [WHEN] Release Physical Inventory Order
        StrMenuHandlerChoice := 1;
        PhysInvtCalcQtyAll.Run(PhysInvtOrderHeader);
        PhysInvtRecFinishYN.Run(PhysInvtRecordHeader);
        PhysInvtOrderFinishYN.Run(PhysInvtOrderHeader);
        PhysInvtOrderLine.Get(PhysInvtOrderHeader."No.", PhysInvtOrderLine."Line No.");
        PhysInvtOrderLineNoRecording.Get(PhysInvtOrderHeader."No.", PhysInvtOrderLineNoRecording."Line No.");

        // [THEN] On Recording Lines is true on both lines
        Assert.AreEqual(true, PhysInvtOrderLine."On Recording Lines", '');
        Assert.AreEqual(true, PhysInvtOrderLineNoRecording."On Recording Lines", '');

        // [THEN] Reopen Physical Inventory Order
        PhysInvtOrderReopenYN.Run(PhysInvtOrderHeader);
        PhysInvtOrderLine.Get(PhysInvtOrderHeader."No.", PhysInvtOrderLine."Line No.");
        PhysInvtOrderLineNoRecording.Get(PhysInvtOrderHeader."No.", PhysInvtOrderLineNoRecording."Line No.");

        // [THEN] On Recording Lines is false on line without recording
        Assert.AreEqual(true, PhysInvtOrderLine."On Recording Lines", '');
        Assert.AreEqual(false, PhysInvtOrderLineNoRecording."On Recording Lines", '');
    end;

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [StrMenuHandler]
    procedure StrMenuHandler(_Options: Text[1024]; var Choice: Integer; _Instruction: Text[1024])
    begin
        Choice := StrMenuHandlerChoice;
    end;

    #endregion handlers

    local procedure GetDefaultBinMandatoryLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultBinMandatoryLocationCode <> '' then
            exit(DefaultBinMandatoryLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        DefaultBinMandatoryLocationCode := Location.Code;
        exit(DefaultBinMandatoryLocationCode);
    end;

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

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
        isInitialized := true;
        Commit();
    end;
}

