namespace BeTerna.Fashion.Test.Purchase;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Archive;
using Microsoft.Purchases.Setup;
using Microsoft.Purchases.History;
using Microsoft.Inventory.Ledger;
using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Setup;
using Microsoft.Foundation.NoSeries;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Ledger;
using Microsoft.Purchases.Vendor;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Sales.Pricing;
using Microsoft.Pricing.PriceList;
using Microsoft.Pricing.Calculation;
using Microsoft.Finance.GeneralLedger.Ledger;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Payables;
using Microsoft.Finance.VAT.Ledger;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Sales.Document;
using Microsoft.Sales.Customer;
using Microsoft.Foundation.Company;
using System.Security.User;
// [FEATURE] [Purchase] [Invoice] [Return] [Credit Memo] [Archive] [edi] [FN WHS] [adv-text]
codeunit 92005 "Purchase Documents ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        EDIFactory: Codeunit "EDIFactory";
        InventoryScenario: Codeunit "InventoryScenario";
        PurchaseScenario: Codeunit "PurchaseScenario";
        PurchaseFactory: Codeunit "PurchaseFactory";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        DefaultSimpleLocationCode: Code[10];
        DefaultReceiveLocationCode: Code[10];
        DefaultBinMandatoryReceiveLocationCode: Code[10];
        OriginalPurchRespCenterFilter: Code[10];
        SelectedComponentOrderNo: Code[20];
        OtherComponentOrderNo: Code[20];
        isInitialized: Boolean;
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1,%2,%3';
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';

    trigger OnRun()
    begin
    end;

    /// <summary>Task 49891: An order appears once and supplies only its eligible component lines.</summary>
    [Test]
    [TransactionModel(TransactionModel::AutoRollback)]
    [HandlerFunctions('SelectComponentPurchaseOrder')]
    procedure GetComponentsByOrderUsesOnlyEligibleLines()
    var
        ProvidingHeader: Record "BET FN Component Providing Hdr";
        RegisteredProvidingHeader: Record "BET FN Component Providing Hdr";
        ProvidingSetup: Record "BET FN Providing Setup";
        PurchaseOrder: Record "Purchase Header";
        OtherOrder: Record "Purchase Header";
        IneligibleOrder: Record "Purchase Header";
        ItemVariant: Record "Item Variant";
        ComponentLocation: Record Location;
        ProvidingLine: Record "BET FN Component Providing Ln";
        ProvidingMgt: Codeunit "BET FN Component Providing Mgt";
    begin
        CreateComponentSelectionFixture(ProvidingHeader, PurchaseOrder, ItemVariant, ComponentLocation);
        ProvidingHeader.Validate("Get Document Header", true);
        ProvidingHeader.Modify(false);
        LibraryPurchase.CreatePurchHeader(OtherOrder, OtherOrder."Document Type"::Order, ProvidingHeader."Vendor No.");
        LibraryPurchase.CreatePurchHeader(IneligibleOrder, IneligibleOrder."Document Type"::Order, ProvidingHeader."Vendor No.");
        ProvidingSetup.Get();
        ProvidingSetup.Validate("Enable Ext. Comp. Prov. Logic", true);
        ProvidingSetup.Modify(false);
        RegisteredProvidingHeader.Validate("No.", LibraryUtility.GenerateRandomCode(RegisteredProvidingHeader.FieldNo("No."), Database::"BET FN Component Providing Hdr"));
        RegisteredProvidingHeader.Validate("Providing Registered", true);
        RegisteredProvidingHeader.Insert(false);

        CreateComponentCandidate(PurchaseOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 10000, WorkDate(), 2, false);
        CreateComponentCandidate(PurchaseOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 20000, WorkDate(), 8, false);
        CreateComponentCandidate(PurchaseOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 30000, WorkDate(), 13, true);
        CreateComponentCandidate(PurchaseOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 40000, WorkDate() + 1, 17, false);
        CreateComponentCandidate(OtherOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 10000, WorkDate(), 19, false);
        CreateComponentCandidate(IneligibleOrder, ItemVariant, ComponentLocation.Code, ComponentLocation.Code, 10000, WorkDate(), 23, false);
        CreateComponentCandidate(IneligibleOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 20000, WorkDate(), 7, false);
        CreateRegisteredComponentTransfer(RegisteredProvidingHeader."No.", PurchaseOrder."No.", 20000, 20000, 5);
        CreateRegisteredComponentTransfer(RegisteredProvidingHeader."No.", IneligibleOrder."No.", 20000, 30000, 7);
        SelectedComponentOrderNo := PurchaseOrder."No.";
        OtherComponentOrderNo := OtherOrder."No.";

        ProvidingMgt.CreateComponentProvidingLinesFromPurchaseOrder(ProvidingHeader);

        ProvidingLine.SetRange("Document No.", ProvidingHeader."No.");
        Assert.AreEqual(1, ProvidingLine.Count(), 'Group the selected components into one providing line.');
        Assert.IsTrue(ProvidingLine.FindFirst(), 'The providing line must exist.');
        ProvidingLine.TestField("Quantity Reqiured (Base)", 5);
        AssertComponentDetailCount(ProvidingHeader."No.", 2);
        AssertProvidedComponent(ProvidingHeader."No.", PurchaseOrder."No.", 10000, 2);
        AssertProvidedComponent(ProvidingHeader."No.", PurchaseOrder."No.", 20000, 3);
    end;

    /// <summary>Task 49891: The default lookup still accepts a single component line.</summary>
    [Test]
    [TransactionModel(TransactionModel::AutoRollback)]
    [HandlerFunctions('SelectFirstPurchaseComponent')]
    procedure GetComponentsByLinePreservesSingleSelection()
    var
        ProvidingHeader: Record "BET FN Component Providing Hdr";
        PurchaseOrder: Record "Purchase Header";
        ItemVariant: Record "Item Variant";
        ComponentLocation: Record Location;
        ProvidingMgt: Codeunit "BET FN Component Providing Mgt";
    begin
        CreateComponentSelectionFixture(ProvidingHeader, PurchaseOrder, ItemVariant, ComponentLocation);
        ProvidingHeader.TestField("Get Document Header", false);
        ProvidingHeader.Validate("Purchase Order No.", PurchaseOrder."No.");
        ProvidingHeader.Modify(false);
        CreateComponentCandidate(PurchaseOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 10000, WorkDate(), 2, false);
        CreateComponentCandidate(PurchaseOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 20000, WorkDate(), 3, false);

        ProvidingMgt.CreateComponentProvidingLinesFromPurchaseOrder(ProvidingHeader);

        AssertComponentDetailCount(ProvidingHeader."No.", 1);
        AssertProvidedComponent(ProvidingHeader."No.", PurchaseOrder."No.", 10000, 2);
    end;

    /// <summary>Task 49891: The card saves the option, but cancelling the order lookup does not assign components.</summary>
    [Test]
    [TransactionModel(TransactionModel::AutoRollback)]
    [HandlerFunctions('CancelComponentPurchaseOrder')]
    procedure CancelGetComponentsByOrderDoesNotAssignLines()
    var
        ProvidingHeader: Record "BET FN Component Providing Hdr";
        PurchaseOrder: Record "Purchase Header";
        OtherOrder: Record "Purchase Header";
        ItemVariant: Record "Item Variant";
        ComponentLocation: Record Location;
        ComponentLine: Record "BET FN Purchase Component Line";
        ProvidingCard: TestPage "BET FN Component Providing Crd";
    begin
        CreateComponentSelectionFixture(ProvidingHeader, PurchaseOrder, ItemVariant, ComponentLocation);
        ProvidingHeader.Validate("Purchase Order No.", PurchaseOrder."No.");
        ProvidingHeader.Modify(false);
        LibraryPurchase.CreatePurchHeader(OtherOrder, OtherOrder."Document Type"::Order, ProvidingHeader."Vendor No.");
        CreateComponentCandidate(PurchaseOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 10000, WorkDate(), 2, false);
        CreateComponentCandidate(OtherOrder, ItemVariant, ComponentLocation.Code, ProvidingHeader."Vendor Component Location Code", 10000, WorkDate(), 3, false);
        SelectedComponentOrderNo := PurchaseOrder."No.";

        ProvidingCard.OpenEdit();
        ProvidingCard.GoToRecord(ProvidingHeader);
        ProvidingCard."Get Document Header".SetValue(true);
        ProvidingCard.GetLines.Invoke();
        ProvidingCard.Close();

        Assert.IsTrue(ProvidingHeader.Get(ProvidingHeader."No."), 'Reload the same providing document.');
        ProvidingHeader.TestField("Get Document Header", true);
        AssertComponentDetailCount(ProvidingHeader."No.", 0);
        Assert.IsTrue(ComponentLine.Get(PurchaseOrder."Document Type", PurchaseOrder."No.", 10000, 10000), 'The original purchase component must still exist.');
        ComponentLine.TestField("In Providing Document", false);
    end;

    /// <summary>Task 49891: No eligible orders is a no-op and registration still prevents retrieval.</summary>
    [Test]
    [TransactionModel(TransactionModel::AutoRollback)]
    procedure GetComponentsByOrderWithNoCandidateOrRegistered()
    var
        ProvidingHeader: Record "BET FN Component Providing Hdr";
        PurchaseOrder: Record "Purchase Header";
        ItemVariant: Record "Item Variant";
        ComponentLocation: Record Location;
        ProvidingMgt: Codeunit "BET FN Component Providing Mgt";
    begin
        CreateComponentSelectionFixture(ProvidingHeader, PurchaseOrder, ItemVariant, ComponentLocation);
        ProvidingHeader.Validate("Get Document Header", true);
        ProvidingHeader.Validate("Purchase Order No.", PurchaseOrder."No.");
        ProvidingHeader.Modify(false);

        ProvidingMgt.CreateComponentProvidingLinesFromPurchaseOrder(ProvidingHeader);

        AssertComponentDetailCount(ProvidingHeader."No.", 0);
        ProvidingHeader.Validate("Weekly Planning", true);
        asserterror ProvidingMgt.CreateComponentProvidingLinesFromPurchaseOrder(ProvidingHeader);
        Assert.ExpectedError(ProvidingHeader.FieldCaption("Purchase Order No."));

        Clear(ProvidingHeader);
        CreateComponentSelectionFixture(ProvidingHeader, PurchaseOrder, ItemVariant, ComponentLocation);
        ProvidingHeader.Validate("Get Document Header", true);
        ProvidingHeader.Validate("Purchase Order No.", PurchaseOrder."No.");
        ProvidingHeader.Validate("Providing Registered", true);
        ProvidingHeader.Modify(false);
        asserterror ProvidingMgt.CreateComponentProvidingLinesFromPurchaseOrder(ProvidingHeader);
        Assert.ExpectedErrorCode('TestField');
    end;

    [ModalPageHandler]
    procedure SelectComponentPurchaseOrder(var OrderLookup: TestPage "BET FN Get Comp Purch Orders")
    var
        SelectedOrderIsFirst: Boolean;
    begin
        Assert.IsTrue(OrderLookup.First(), 'The lookup must contain eligible orders.');
        SelectedOrderIsFirst := OrderLookup."No.".Value() = SelectedComponentOrderNo;
        if not SelectedOrderIsFirst then
            OrderLookup."No.".AssertEquals(OtherComponentOrderNo);
        Assert.IsTrue(OrderLookup.Next(), 'Both eligible orders must be listed.');
        if SelectedOrderIsFirst then
            OrderLookup."No.".AssertEquals(OtherComponentOrderNo)
        else
            OrderLookup."No.".AssertEquals(SelectedComponentOrderNo);
        Assert.IsFalse(OrderLookup.Next(), 'Do not show duplicate or ineligible orders.');

        Assert.IsTrue(OrderLookup.First(), 'Return to the first order.');
        if not SelectedOrderIsFirst then
            Assert.IsTrue(OrderLookup.Next(), 'Select the order with two eligible components.');
        OrderLookup.OK().Invoke();
    end;

    [ModalPageHandler]
    procedure SelectFirstPurchaseComponent(var ComponentLookup: TestPage "BET FN Get Purchase Comp Lns")
    begin
        Assert.IsTrue(ComponentLookup.First(), 'The first component must be available.');
        ComponentLookup."Outstanding Quantity".AssertEquals(2);
        ComponentLookup.OK().Invoke();
    end;

    [ModalPageHandler]
    procedure CancelComponentPurchaseOrder(var OrderLookup: TestPage "BET FN Get Comp Purch Orders")
    begin
        Assert.IsTrue(OrderLookup.First(), 'An eligible order must be available before cancelling.');
        OrderLookup."No.".AssertEquals(SelectedComponentOrderNo);
        Assert.IsFalse(OrderLookup.Next(), 'Only the order specified on the providing document may be selected.');
        OrderLookup.Cancel().Invoke();
    end;

    local procedure CreateComponentSelectionFixture(var ProvidingHeader: Record "BET FN Component Providing Hdr"; var PurchaseOrder: Record "Purchase Header"; var ItemVariant: Record "Item Variant"; var ComponentLocation: Record Location)
    var
        ProvidingSetup: Record "BET FN Providing Setup";
        Item: Record Item;
        Colour: Record "BET FN Colour";
        AssignedColour: Record "BET FN Colours Assigned";
        Vendor: Record Vendor;
        VendorLocation: Record Location;
    begin
        if not ProvidingSetup.Get() then
            ProvidingSetup.Insert(false);
        ProvidingSetup.Validate("Component Providing Nos.", '');
        ProvidingSetup.Modify(false);

        LibraryInventory.CreateItemWithoutVAT(Item);
        Item.Validate("BET FN Providing Unit Of Meas", Item."Base Unit of Measure");
        Item.Modify(true);
        InventoryScenario.CreateColour(Colour);
        InventoryScenario.CreateAssignedColour(AssignedColour, Item, Colour);
        LibraryInventory.CreateItemVariant(ItemVariant, Item."No.");
        ItemVariant.Validate("BET FN Colour", Colour.Code);
        ItemVariant.Modify(true);

        LibraryWarehouse.CreateLocationWMS(ComponentLocation, false, false, false, false, false);
        LibraryWarehouse.CreateLocationWMS(VendorLocation, false, false, false, false, false);
        LibraryPurchase.CreateVendor(Vendor);
        Vendor.Validate("BET FN Prodctn Comp Loc Code", VendorLocation.Code);
        Vendor.Modify(true);
        LibraryPurchase.CreatePurchHeader(PurchaseOrder, PurchaseOrder."Document Type"::Order, Vendor."No.");

        ProvidingHeader.Validate("No.", LibraryUtility.GenerateRandomCode(ProvidingHeader.FieldNo("No."), Database::"BET FN Component Providing Hdr"));
        ProvidingHeader.Validate("Vendor No.", Vendor."No.");
        ProvidingHeader.Validate("Providing Date Filter", WorkDate());
        ProvidingHeader.Insert(false);
    end;

    local procedure CreateComponentCandidate(PurchaseOrder: Record "Purchase Header"; ItemVariant: Record "Item Variant"; ComponentLocationCode: Code[10]; VendorLocationCode: Code[10]; OrderLineNo: Integer; ProvidingDate: Date; QuantityBase: Decimal; AlreadyAssigned: Boolean)
    var
        ComponentLine: Record "BET FN Purchase Component Line";
        Item: Record Item;
    begin
        Item.Get(ItemVariant."Item No.");
        ComponentLine."Document Type" := PurchaseOrder."Document Type";
        ComponentLine."Document No." := PurchaseOrder."No.";
        ComponentLine."Document Line No." := OrderLineNo;
        ComponentLine."Line No." := 10000;
        ComponentLine."Item No." := Item."No.";
        ComponentLine."Variant Code" := ItemVariant.Code;
        ComponentLine."Unit of Measure Code" := Item."Base Unit of Measure";
        ComponentLine."Qty. per Unit of Measure" := 1;
        ComponentLine."Outstanding Quantity (Base)" := QuantityBase;
        ComponentLine."Providing Date" := ProvidingDate;
        ComponentLine."Component Location Code" := ComponentLocationCode;
        ComponentLine."Vendor Component Location Code" := VendorLocationCode;
        ComponentLine."In Providing Document" := AlreadyAssigned;
        ComponentLine.Insert(false);
    end;

    local procedure CreateRegisteredComponentTransfer(ProvidingNo: Code[20]; PurchaseOrderNo: Code[20]; OrderLineNo: Integer; DetailLineNo: Integer; PlannedQty: Decimal)
    var
        ProvidingDetail: Record "BET FN Component Prov Dtl Ln";
    begin
        ProvidingDetail.Validate("Document No.", ProvidingNo);
        ProvidingDetail.Validate("Document Line No.", 10000);
        ProvidingDetail.Validate("Line No.", DetailLineNo);
        ProvidingDetail.Validate("Purch. Comp. Document Type", ProvidingDetail."Purch. Comp. Document Type"::Order);
        ProvidingDetail.Validate("Purch. Comp. Document No.", PurchaseOrderNo);
        ProvidingDetail.Validate("Purch. Comp. Document Line No.", OrderLineNo);
        ProvidingDetail.Validate("Purch. Comp. Line No.", 10000);
        ProvidingDetail.Validate("Transfer Qty. Planned", PlannedQty);
        ProvidingDetail.Insert(false);
    end;

    local procedure AssertComponentDetailCount(ProvidingNo: Code[20]; ExpectedCount: Integer)
    var
        ProvidingDetail: Record "BET FN Component Prov Dtl Ln";
    begin
        ProvidingDetail.SetRange("Document No.", ProvidingNo);
        Assert.AreEqual(ExpectedCount, ProvidingDetail.Count(), 'Check the number of components assigned to this document.');
    end;

    local procedure AssertProvidedComponent(ProvidingNo: Code[20]; PurchaseOrderNo: Code[20]; OrderLineNo: Integer; ExpectedQuantity: Decimal)
    var
        ProvidingDetail: Record "BET FN Component Prov Dtl Ln";
        ComponentLine: Record "BET FN Purchase Component Line";
    begin
        ProvidingDetail.SetRange("Document No.", ProvidingNo);
        ProvidingDetail.SetRange("Purch. Comp. Document Type", ProvidingDetail."Purch. Comp. Document Type"::Order);
        ProvidingDetail.SetRange("Purch. Comp. Document No.", PurchaseOrderNo);
        ProvidingDetail.SetRange("Purch. Comp. Document Line No.", OrderLineNo);
        ProvidingDetail.SetRange("Purch. Comp. Line No.", 10000);
        Assert.IsTrue(ProvidingDetail.FindFirst(), 'The selected purchase component must be linked to the providing document.');
        ProvidingDetail.TestField("Quantity Provided", ExpectedQuantity);
        Assert.IsTrue(ComponentLine.Get(ComponentLine."Document Type"::Order, PurchaseOrderNo, OrderLineNo, 10000), 'The linked purchase component must still exist.');
        ComponentLine.TestField("In Providing Document", true);
    end;

    /// <summary>Missing cached purchase locations are recreated with their original warehouse requirements.</summary>
    [Test]
    procedure CachedPurchaseLocationsAreRecreatedWhenMissing()
    var
        Location: Record Location;
    begin
        Initialize();

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        DefaultSimpleLocationCode := Location.Code;
        Location.Delete(false);
        Assert.IsTrue(Location.Get(GetDefaultSimpleLocationCode()), 'Recreate a missing cached simple location.');
        Location.TestField("Bin Mandatory", false);
        Location.TestField("Require Receive", false);
        Assert.AreEqual(Location.Code, GetDefaultSimpleLocationCode(), 'Reuse an existing cached simple location.');

        Clear(Location);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        DefaultReceiveLocationCode := Location.Code;
        Location.Delete(false);
        Assert.IsTrue(Location.Get(GetDefaultReceiveLocationCode()), 'Recreate a missing cached receive location.');
        Location.TestField("Bin Mandatory", false);
        Location.TestField("Require Receive", true);
        Assert.AreEqual(Location.Code, GetDefaultReceiveLocationCode(), 'Reuse an existing cached receive location.');

        Clear(Location);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, false);
        DefaultBinMandatoryReceiveLocationCode := Location.Code;
        Location.Delete(false);
        Assert.IsTrue(Location.Get(GetDefaultBinMandatoryReceiveLocationCode()), 'Recreate a missing cached bin-mandatory receive location.');
        Location.TestField("Bin Mandatory", true);
        Location.TestField("Require Receive", true);
        Assert.AreEqual(Location.Code, GetDefaultBinMandatoryReceiveLocationCode(), 'Reuse an existing cached bin-mandatory receive location.');
    end;

    /// <summary>A confirmed variant plan order is consumed once and is not recreated by later plan increases.</summary>
    [Test]
    procedure NOSPurchaseConsumesConfirmedVariantPlanOrders()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        VerifyNOSPurchaseConsumesConfirmedPlanOrders(DispoNOSHeader, DispoNOSLine, false);
    end;

    /// <summary>Colour distribution consumes the confirmed original plan order exactly once.</summary>
    [Test]
    procedure NOSPurchaseConsumesConfirmedColourPlanOrders()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        VerifyNOSPurchaseConsumesConfirmedPlanOrders(DispoNOSHeader, DispoNOSLine, true);
    end;

    /// <summary>Explicit additional quantities remain orderable after the original plan order was processed.</summary>
    [Test]
    procedure NOSPurchaseAllowsManualExtraAfterProcessedPlanOrder()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        VerifyNOSPurchaseConsumesConfirmedPlanOrders(DispoNOSHeader, DispoNOSLine, false);
        DispoNOSLine.Validate("Plan Order Quantity", 2);
        DispoNOSLine.Modify();

        Assert.IsTrue(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Explicit manual additional quantities must remain orderable.');

        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.AreEqual(1, PurchaseHeader.Count(), 'Append the manual quantity to the existing order.');
        PurchaseHeader.FindFirst();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.AreEqual(2, PurchaseLine.Count(), 'Keep the original purchase line and add one manual line.');
        PurchaseLine.CalcSums(Quantity);
        Assert.AreEqual(7, PurchaseLine.Quantity, 'Order the five confirmed units and only two explicitly added units.');
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Consume the manual additional quantity once.');
        Assert.IsTrue(DispoNOSLine."Plan Order Processed", 'The original ordered marker must remain set.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Additional ordering must not resume automatic proposals.');
    end;

    /// <summary>A skipped purchase retains the confirmed quantity without marking it as ordered.</summary>
    [Test]
    [HandlerFunctions('NOSPurchaseResultMessageHandler')]
    procedure NOSSkippedPurchaseKeepsConfirmedPlanOrders()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        Item: Record Item;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSConfirmedPurchaseFixture(DispoNOSHeader, DispoNOSLine, false);
        Item.Get(DispoNOSLine."Item No.");
        Evaluate(Item."Lead Time Calculation", '<2M>');
        Item.Modify();

        Assert.IsFalse(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'A skipped item must not count as an order.');

        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(5, DispoNOSLine."Plan Order Quantity", 'Retain the unprocessed confirmed plan order.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'An unsuccessful attempt must not enable the legacy automatic marker.');
        Assert.IsFalse(DispoNOSLine."Plan Order Processed", 'Do not mark an unprocessed proposal as ordered.');
    end;

    /// <summary>A failed purchase retains the confirmed quantity and leaves the ordered marker unchanged.</summary>
    [Test]
    procedure NOSFailedPurchaseKeepsConfirmedPlanOrders()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PurchaseHeader: Record "Purchase Header";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSConfirmedPurchaseFixture(DispoNOSHeader, DispoNOSLine, false);
        SetNOSPurchaseLocationDefaults(DispoNOSHeader, '', '', '');
        Commit();

        asserterror DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date");

        Assert.ExpectedTestFieldError(PurchaseHeader.FieldCaption("Location Code"), '');
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(5, DispoNOSLine."Plan Order Quantity", 'Retain the complete confirmed plan order after an error.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'An error must not enable the legacy automatic marker.');
        Assert.IsFalse(DispoNOSLine."Plan Order Processed", 'An error must not mark the quantity as ordered.');
    end;

    local procedure VerifyNOSPurchaseConsumesConfirmedPlanOrders(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; PlanByColour: Boolean)
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSConfirmedPurchaseFixture(DispoNOSHeader, DispoNOSLine, PlanByColour);

        Assert.IsTrue(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Create the initial purchase order from the confirmed plan order.');

        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Consume the proposal after creating real purchase lines.');
        Assert.IsTrue(DispoNOSLine."Plan Order Processed", 'Mark the original planning period as ordered.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Disable further automatic proposals for the ordered period.');
        DispoNOSLine.Validate("Correction Quantity", 8);
        DispoNOSLine.Modify();
        Assert.AreEqual(8, DispoNOSLine."Plan Sales Quantity", 'The sales plan must still respond to later changes.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'A later plan increase must not create another automatic purchase proposal.');
        DispoPlanNOSMgt.CopyPlanSalesToPlanOrder(DispoNOSHeader."No.", DispoNOSLine."Start Date");
        Assert.IsFalse(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Neither recalculation nor the legacy copy path may order the same period again.');
        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.AreEqual(1, PurchaseHeader.Count(), 'Do not create a duplicate order.');
        PurchaseHeader.FindFirst();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.AreEqual(1, PurchaseLine.Count(), 'Do not duplicate the original purchase line.');
        PurchaseLine.FindFirst();
        Assert.AreEqual(5, PurchaseLine.Quantity, 'The actual purchased quantity must remain exactly five.');
    end;

    local procedure CreateNOSConfirmedPurchaseFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; PlanByColour: Boolean)
    var
        ItemVariant: Record "Item Variant";
        SizeKeyHeader: Record "NOS Size Key Header";
        SizeKeyLine: Record "NOS Size Key Line";
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        if PlanByColour then begin
            ItemVariant.Get(DispoNOSLine."Item No.", DispoNOSLine."Variant Code");
            SizeKeyHeader."No." := DispoNOSHeader."No.";
            SizeKeyHeader.Insert();
            SizeKeyLine."Header No." := SizeKeyHeader."No.";
            SizeKeyLine."Size Run Code" := ItemVariant."BET FN Size Run";
            SizeKeyLine.Size := ItemVariant."BET FN Size";
            SizeKeyLine.Percentage := 100;
            SizeKeyLine.Insert();
            DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemColour;
            DispoNOSHeader."NOS Size Key" := SizeKeyHeader."No.";
            DispoNOSHeader.Modify();
            DispoNOSLine."Colour Code" := ItemVariant."BET FN Colour";
            DispoNOSLine."Variant Code" := '';
        end;
        DispoNOSLine."Planning Factor" := 1;
        DispoNOSLine.Modify();
        DispoNOSLine.Validate("Correction Quantity", 5);
        DispoNOSLine.Validate("Plan Order Quantity", 5);
        DispoNOSLine.Modify();
        Assert.AreEqual(5, DispoNOSLine."Plan Order Quantity", 'Prepare a confirmed five-unit plan order.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Explicit plan orders must not use the legacy automatic marker.');
    end;

    /// <summary>New NOS orders retain the vendor location on header and lines.</summary>
    [Test]
    procedure NOSPurchaseCreationReturnsActualLineResult()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);

        Assert.IsTrue(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'New purchase lines must report success.');

        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.AreEqual(1, PurchaseHeader.Count(), 'Create one purchase order for the processed period.');
        PurchaseHeader.FindFirst();
        Assert.AreEqual(GetDefaultSimpleLocationCode(), PurchaseHeader."Location Code", 'Use the vendor location, not the NOS analysis locations.');
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.AreEqual(1, PurchaseLine.Count(), 'Create the planned purchase line.');
        PurchaseLine.FindFirst();
        Assert.AreEqual(5, PurchaseLine.Quantity, 'Keep the processed planned quantity.');
        Assert.AreEqual(GetDefaultSimpleLocationCode(), PurchaseLine."Location Code", 'Default the purchase line to the header location.');
        Assert.IsFalse(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Existing purchase lines must not make an empty repeat run successful.');
    end;

    /// <summary>Extending an order preserves its existing destination and lines.</summary>
    [Test]
    [HandlerFunctions('NOSPurchaseResultMessageHandler')]
    procedure NOSPurchaseExtensionReturnsActualLineResult()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Item: Record Item;
        Location: Record Location;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, DispoNOSHeader."Vendor No.");
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        PurchaseHeader.Validate("Location Code", Location.Code);
        PurchaseHeader."BET FN Source Type" := Database::"Dispo NOS Header";
        PurchaseHeader."BET FN Source No" := DispoNOSHeader."No.";
        PurchaseHeader."Expected Receipt Date" := DispoNOSLine."Start Date";
        PurchaseHeader.Modify();
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, DispoNOSLine."Item No.", 2);
        PurchaseLine.Validate("Variant Code", DispoNOSLine."Variant Code");
        PurchaseLine.Modify();

        Assert.IsTrue(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Adding purchase lines to an existing order must report success.');

        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.AreEqual(1, PurchaseHeader.Count(), 'Reuse the existing purchase order.');
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.AreEqual(2, PurchaseLine.Count(), 'Append a new line without replacing the existing line.');
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        Assert.AreEqual(Location.Code, PurchaseHeader."Location Code", 'Do not replace an existing destination with the current vendor default.');
        PurchaseLine.FindFirst();
        Assert.AreEqual(2, PurchaseLine.Quantity, 'Keep the original purchase line quantity.');
        Assert.AreEqual(Location.Code, PurchaseLine."Location Code", 'Keep the original line destination.');
        PurchaseLine.FindLast();
        Assert.AreEqual(5, PurchaseLine.Quantity, 'Append the planned quantity.');
        Assert.AreEqual(Location.Code, PurchaseLine."Location Code", 'Use the existing header destination for appended lines.');

        Item.Get(DispoNOSLine."Item No.");
        Evaluate(Item."Lead Time Calculation", '<2M>');
        Item.Modify();
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        DispoNOSLine."Plan Order Quantity" := 3;
        DispoNOSLine.Modify();

        Assert.IsFalse(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'An existing order must not count as extended when all items are skipped.');
        Assert.AreEqual(2, PurchaseLine.Count(), 'Skipping an item must not add purchase lines.');
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(3, DispoNOSLine."Plan Order Quantity", 'Keep skipped planned quantities.');
    end;

    /// <summary>A vendor location takes precedence over responsibility-center and company defaults.</summary>
    [Test]
    procedure NOSPurchaseVendorLocationOverridesFallbacks()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        FallbackLocation: Record Location;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        OriginalLocationFilter: Text;
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        LibraryWarehouse.CreateLocationWMS(FallbackLocation, false, false, false, false, false);
        SetNOSPurchaseLocationDefaults(DispoNOSHeader, GetDefaultSimpleLocationCode(), FallbackLocation.Code, FallbackLocation.Code);
        OriginalLocationFilter := DispoNOSHeader.GetLocationFilter();

        Assert.IsTrue(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Create the planned vendor order.');

        VerifyNOSPurchaseLocation(DispoNOSHeader, GetDefaultSimpleLocationCode());
        Assert.AreEqual(OriginalLocationFilter, DispoNOSHeader.GetLocationFilter(), 'Do not rewrite the NOS analysis scope to the purchase destination.');
    end;

    /// <summary>Standard vendor validation falls back to the responsibility-center location.</summary>
    [Test]
    procedure NOSPurchaseUsesResponsibilityCenterLocation()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        Location: Record Location;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        SetNOSPurchaseLocationDefaults(DispoNOSHeader, '', Location.Code, GetDefaultSimpleLocationCode());

        Assert.IsTrue(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Create an order using the responsibility-center default.');

        VerifyNOSPurchaseLocation(DispoNOSHeader, Location.Code);
    end;

    /// <summary>Standard vendor validation uses company information without a vendor or responsibility-center default.</summary>
    [Test]
    procedure NOSPurchaseUsesCompanyLocation()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        SetNOSPurchaseLocationDefaults(DispoNOSHeader, '', '', GetDefaultSimpleLocationCode());

        Assert.IsTrue(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Create an order using the company default.');

        VerifyNOSPurchaseLocation(DispoNOSHeader, GetDefaultSimpleLocationCode());
    end;

    /// <summary>Missing standard defaults abort creation without an order, purchase lines, or consumed planning quantity.</summary>
    [Test]
    procedure NOSPurchaseMissingLocationRollsBackCreation()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        SetNOSPurchaseLocationDefaults(DispoNOSHeader, '', '', '');
        Commit();

        asserterror DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date");

        Assert.ExpectedTestFieldError(PurchaseHeader.FieldCaption("Location Code"), '');
        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.IsTrue(PurchaseHeader.IsEmpty(), 'Do not leave an incomplete purchase header.');
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("No.", DispoNOSLine."Item No.");
        Assert.IsTrue(PurchaseLine.IsEmpty(), 'Do not leave purchase lines for the rejected order.');
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(5, DispoNOSLine."Plan Order Quantity", 'Preserve the complete planned quantity after the error.');
    end;

    /// <summary>An existing order without a destination is not extended, even when the vendor has a default.</summary>
    [Test]
    procedure NOSPurchaseMissingLocationPreservesExistingOrder()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ExistingLineNo: Integer;
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, DispoNOSHeader."Vendor No.");
        PurchaseHeader.Validate("Location Code", '');
        PurchaseHeader."BET FN Source Type" := Database::"Dispo NOS Header";
        PurchaseHeader."BET FN Source No" := DispoNOSHeader."No.";
        PurchaseHeader."Expected Receipt Date" := DispoNOSLine."Start Date";
        PurchaseHeader.Modify();
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, DispoNOSLine."Item No.", 2);
        PurchaseLine.Validate("Variant Code", DispoNOSLine."Variant Code");
        PurchaseLine.Modify();
        ExistingLineNo := PurchaseLine."Line No.";
        Commit();

        asserterror DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date");

        Assert.ExpectedTestFieldError(PurchaseHeader.FieldCaption("Location Code"), '');
        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.AreEqual(1, PurchaseHeader.Count(), 'Preserve the existing order without creating a replacement.');
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        Assert.AreEqual('', PurchaseHeader."Location Code", 'Do not silently re-resolve an existing order destination.');
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.AreEqual(1, PurchaseLine.Count(), 'Do not append lines to an order without a destination.');
        PurchaseLine.Get(PurchaseHeader."Document Type", PurchaseHeader."No.", ExistingLineNo);
        Assert.AreEqual(2, PurchaseLine.Quantity, 'Keep the original line unchanged.');
        Assert.AreEqual('', PurchaseLine."Location Code", 'Keep the original line destination unchanged.');
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(5, DispoNOSLine."Plan Order Quantity", 'Do not consume planned quantity on an invalid extension.');
    end;

    /// <summary>Purchase projection follows the analysis group without changing the order destination.</summary>
    [Test]
    procedure NOSPurchaseProjectionKeepsAnalysisLocationScope()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        Location: Record Location;
        LocationAssigned: Record "BET FN Location Assigned";
        Vendor: Record Vendor;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        OriginalLocationFilter: Text;
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Vendor.Get(DispoNOSHeader."Vendor No.");
        Vendor.Validate("Location Code", Location.Code);
        Vendor.Modify();
        OriginalLocationFilter := DispoNOSHeader.GetLocationFilter();
        Location.SetRange(SystemId, Location.SystemId);
        Location.SetFilter(Code, OriginalLocationFilter);
        Assert.IsTrue(Location.IsEmpty(), 'The destination created after the analysis group must be outside its scope.');

        Assert.IsTrue(DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, DispoNOSLine."Start Date", DispoNOSLine."End Date"), 'Create the order outside the current analysis scope.');

        VerifyNOSPurchaseLocation(DispoNOSHeader, Location.Code);
        Assert.AreEqual(OriginalLocationFilter, DispoNOSHeader.GetLocationFilter(), 'Keep the original analysis filter.');
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Clear the successfully processed planned quantity.');
        Assert.AreEqual(0, DispoNOSLine."Purch. Order Quantity", 'Exclude purchase receipts outside the analysis locations.');
        Assert.AreEqual(0, DispoNOSLine."Closing Inventory", 'Do not project stock in an unrelated analysis group.');

        LocationAssigned."Location Group Code" := DispoNOSHeader."Location Group";
        LocationAssigned."Location Code" := Location.Code;
        LocationAssigned.Insert();

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(5, DispoNOSLine."Purch. Order Quantity", 'Include the same purchase receipt when its destination belongs to the analysis group.');
        Assert.AreEqual(5, DispoNOSLine."Closing Inventory", 'Project the five ordered units exactly once.');
        VerifyNOSPurchaseLocation(DispoNOSHeader, Location.Code);
    end;

    [Test]
    [HandlerFunctions('NOSPurchaseConfirmHandler,NOSPurchaseResultMessageHandler')]
    procedure NOSAllSkippedPeriodsReportNoPurchaseOrders()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PurchaseHeader: Record "Purchase Header";
        Item: Record Item;
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        Item.Get(DispoNOSLine."Item No.");
        Evaluate(Item."Lead Time Calculation", '<2M>');
        Item.Modify();

        RunNOSPurchaseCreationAction(DispoNOSHeader);

        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.IsTrue(PurchaseHeader.IsEmpty(), 'Do not create an order when all items are skipped.');
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(5, DispoNOSLine."Plan Order Quantity", 'Keep the skipped planned quantity.');
    end;

    [Test]
    [HandlerFunctions('NOSPurchaseConfirmHandler,NOSPurchaseResultMessageHandler')]
    procedure NOSMixedPeriodsCountOnlyProcessedOrders()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LaterDispoNOSLine: Record "Dispo NOS Line";
        PurchaseHeader: Record "Purchase Header";
        Item: Record Item;
    begin
        CreateNOSPurchaseFixture(DispoNOSHeader, DispoNOSLine);
        Item.Get(DispoNOSLine."Item No.");
        Evaluate(Item."Lead Time Calculation", '<2M>');
        Item.Modify();
        LaterDispoNOSLine := DispoNOSLine;
        LaterDispoNOSLine."Line No." := 2;
        LaterDispoNOSLine."Period No." := 4;
        LaterDispoNOSLine."Start Date" := CalcDate('<3M>', DispoNOSLine."Start Date");
        LaterDispoNOSLine."End Date" := CalcDate('<CM>', LaterDispoNOSLine."Start Date");
        LaterDispoNOSLine.Insert();
        DispoNOSHeader."End Date" := LaterDispoNOSLine."End Date";
        DispoNOSHeader.Modify();

        RunNOSPurchaseCreationAction(DispoNOSHeader);

        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.AreEqual(1, PurchaseHeader.Count(), 'Do not count the skipped period as a processed purchase order.');
        PurchaseHeader.FindFirst();
        Assert.AreEqual(LaterDispoNOSLine."Start Date", PurchaseHeader."Expected Receipt Date", 'Only process the eligible period.');
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");
        Assert.AreEqual(5, DispoNOSLine."Plan Order Quantity", 'Keep the skipped period planned quantity.');
        LaterDispoNOSLine.Get(LaterDispoNOSLine."Document No.", LaterDispoNOSLine."Line No.");
        Assert.AreEqual(0, LaterDispoNOSLine."Plan Order Quantity", 'Clear the processed period planned quantity.');
    end;

    local procedure CreateNOSPurchaseFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line")
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Vendor: Record Vendor;
        LocationGroup: Record "BET FN Location Group";
        OrderType: Record "BET FN Order Type";
        Season: Record "BET FN Season";
        PlanningSetup: Record "BET FN Planning Setup";
        InventoryItemRequestHelper: Codeunit InventoryItemRequestHelper;
    begin
        Initialize();
        if not PlanningSetup.Get(0) then begin
            PlanningSetup.Init();
            PlanningSetup.Insert();
        end;
        PlanningSetup."NOS Hist. Purch. Qty. Basis" := Enum::"Dispo NOS Hist. Purch. Qty."::Outstanding;
        PlanningSetup."NOS Include Overdue Purch." := false;
        PlanningSetup.Modify();
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        DispoNOSHeader.Init();
        DispoNOSHeader."No." := Item."No.";
        DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemVariant;
        DispoNOSHeader."NOS Period Type" := DispoNOSHeader."NOS Period Type"::Month;
        DispoNOSHeader."Start Date" := CalcDate('<-CM>', WorkDate());
        DispoNOSHeader."End Date" := CalcDate('<CM>', DispoNOSHeader."Start Date");
        DispoNOSHeader.Insert();
        DispoNOSLine.Init();
        DispoNOSLine."Document No." := DispoNOSHeader."No.";
        DispoNOSLine."Line No." := 1;
        DispoNOSLine."Line Type" := DispoNOSLine."Line Type"::SKU;
        DispoNOSLine."Item No." := Item."No.";
        DispoNOSLine."Variant Code" := ItemVariant.Code;
        DispoNOSLine."Colour Code" := 'NOS-BLUE';
        DispoNOSLine."Period No." := 1;
        DispoNOSLine."Start Date" := DispoNOSHeader."Start Date";
        DispoNOSLine."End Date" := DispoNOSHeader."End Date";
        DispoNOSLine.Insert();
        LibraryPurchase.CreateVendor(Vendor);
        Vendor.Validate("Location Code", GetDefaultSimpleLocationCode());
        Evaluate(Vendor."Lead Time Calculation", '<0D>');
        Vendor.Modify();
        Item.Get(DispoNOSLine."Item No.");
        Evaluate(Item."Lead Time Calculation", '<0D>');
        Item.Modify();
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        PurchaseFactory.CreateOrderType(OrderType, false, false);
        InventoryScenario.CreateSeason(Season);
        PlanningSetup.Get(0);
        PlanningSetup."Dispo NOS Default Order Type" := OrderType.Code;
        PlanningSetup."Order Season NOS" := Season.Code;
        PlanningSetup.Modify();
        DispoNOSHeader."Item No. Filter" := Item."No.";
        DispoNOSHeader."Vendor No." := Vendor."No.";
        DispoNOSHeader."Location Group" := LocationGroup.Code;
        DispoNOSHeader."Start Date" := CalcDate('<CM+1D>', WorkDate());
        DispoNOSHeader."End Date" := CalcDate('<CM>', DispoNOSHeader."Start Date");
        DispoNOSHeader.Modify();
        DispoNOSLine."Start Date" := DispoNOSHeader."Start Date";
        DispoNOSLine."End Date" := DispoNOSHeader."End Date";
        DispoNOSLine."Plan Order Quantity" := 5;
        DispoNOSLine.Modify();
    end;

    local procedure SetNOSPurchaseLocationDefaults(DispoNOSHeader: Record "Dispo NOS Header"; VendorLocationCode: Code[10]; ResponsibilityLocationCode: Code[10]; CompanyLocationCode: Code[10])
    var
        Vendor: Record Vendor;
        CompanyInformation: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
    begin
        if ResponsibilityLocationCode <> '' then begin
            ResponsibilityCenter.Code := LibraryUtility.GenerateRandomCode(ResponsibilityCenter.FieldNo(Code), Database::"Responsibility Center");
            ResponsibilityCenter.Validate("Location Code", ResponsibilityLocationCode);
            ResponsibilityCenter.Insert();
        end;
        CompanyInformation.Get();
        CompanyInformation.Validate("Location Code", CompanyLocationCode);
        CompanyInformation."Responsibility Center" := ResponsibilityCenter.Code;
        CompanyInformation.Modify();
        if UserSetup.Get(UserId()) then begin
            UserSetup."Purchase Resp. Ctr. Filter" := '';
            UserSetup.Modify();
        end;
        Vendor.Get(DispoNOSHeader."Vendor No.");
        Vendor.Validate("Location Code", VendorLocationCode);
        Vendor.Validate("Responsibility Center", ResponsibilityCenter.Code);
        Vendor.Modify();
    end;

    local procedure VerifyNOSPurchaseLocation(DispoNOSHeader: Record "Dispo NOS Header"; ExpectedLocationCode: Code[10])
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        FilterNOSPurchaseOrders(PurchaseHeader, DispoNOSHeader."No.");
        Assert.AreEqual(1, PurchaseHeader.Count(), 'Create exactly one order with one destination.');
        PurchaseHeader.FindFirst();
        Assert.AreEqual(ExpectedLocationCode, PurchaseHeader."Location Code", 'Use the location resolved by the BC standard.');
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.AreEqual(1, PurchaseLine.Count(), 'Create exactly one planned purchase line.');
        PurchaseLine.FindFirst();
        Assert.AreEqual(ExpectedLocationCode, PurchaseLine."Location Code", 'Keep the line consistent with the final header location.');
        Assert.AreEqual(5, PurchaseLine.Quantity, 'Preserve the planned purchase quantity.');
    end;

    local procedure FilterNOSPurchaseOrders(var PurchaseHeader: Record "Purchase Header"; DocumentNo: Code[20])
    begin
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.SetRange("BET FN Source Type", Database::"Dispo NOS Header");
        PurchaseHeader.SetRange("BET FN Source No", DocumentNo);
    end;

    local procedure RunNOSPurchaseCreationAction(DispoNOSHeader: Record "Dispo NOS Header")
    var
        HeaderTest: TestPage "Dispo NOS Header";
    begin
        HeaderTest.OpenEdit();
        HeaderTest.GoToRecord(DispoNOSHeader);
        HeaderTest.CreatePurchaseOrderAction.Invoke();
        HeaderTest.Close();
    end;

    [ConfirmHandler]
    procedure NOSPurchaseConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [MessageHandler]
    procedure NOSPurchaseResultMessageHandler(Message: Text[1024])
    begin
    end;

    [Test]
    procedure PurchaseAgentPropagatesFromHeaderToExistingAndNewLines()
    var
        Agent: Record "BET FN Agent";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        Initialize();
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultSimpleLocationCode(), '');
        Agent.Code := CopyStr(LibraryUtility.GenerateRandomCode(Agent.FieldNo(Code), Database::"BET FN Agent"), 1, MaxStrLen(Agent.Code));
        Agent.Insert(true);

        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify(true);

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        PurchaseLine.TestField("BET FN Agent No", Agent.Code);

        Clear(PurchaseLine);
        PurchaseLineFunctions.InitHeaderDefaults_FN(PurchaseLine, PurchaseHeader);
        PurchaseLine.TestField("BET FN Agent No", Agent.Code);
    end;

    [Test]
    procedure LinkedPurchaseLinesKeepTheirAgent()
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine."Receipt No." := 'RECEIPT';
        VerifyLinkedPurchaseLineAgentIsUnchanged(PurchaseLine);

        Clear(PurchaseLine);
        PurchaseLine."Receipt Line No." := 10000;
        VerifyLinkedPurchaseLineAgentIsUnchanged(PurchaseLine);

        Clear(PurchaseLine);
        PurchaseLine."Return Shipment No." := 'RETURN';
        VerifyLinkedPurchaseLineAgentIsUnchanged(PurchaseLine);

        Clear(PurchaseLine);
        PurchaseLine."Return Shipment Line No." := 10000;
        VerifyLinkedPurchaseLineAgentIsUnchanged(PurchaseLine);
    end;

    [Test]
    procedure ReleasedPurchaseHeaderRejectsAgentValidation()
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        PurchaseHeader.Status := PurchaseHeader.Status::Released;

        asserterror PurchaseHeader.Validate("BET FN Agent No", '');

        Assert.ExpectedError(PurchaseHeader.FieldCaption(Status));
    end;

    [Test]
    procedure PurchaseOrderCreation()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [WHEN] Einkaufsbestellung anlegen
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        // [THEN] Einkaufsbestellung muss angelegt sein
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(PurchaseLine);
    end;

    [Test]
    procedure PurchaseOrderCreationAndRelease()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung errichten
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        // [WHEN] Einkaufsbestellung freigegeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] Einkaufsbestellung muss auf Kopf und Zeilen Status "freigegeben" haben
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Released);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("BET FN Status", PurchaseLine."BET FN Status"::Released);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderReleaseAndReopen()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben & Status zurücksetzen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen und freigeben
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Released);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("BET FN Status", PurchaseLine."BET FN Status"::Released);
        until PurchaseLine.Next() = 0;

        // [WHEN] Einkaufsbestellung zurücksetzen
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);

        // [THEN] Status der Einkaufsbestellung muss auf Kopf un Zeilen "Offen" sein
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Open);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("BET FN Status", PurchaseLine."BET FN Status"::Open);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderDeletion()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        Location: Record Location;
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Ccreate Purchase order and delete it.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Set AutoArchive for Sales Orders on deletion.
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup."Archive Orders" := true;
        PurchasesPayablesSetup.Modify();

        // [GIVEN] Einkaufsbestellung anlegen
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        // [WHEN] Delete Purchase Order.
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.Delete(true);

        // [THEN] Verify Purchase Order Archive is "Deleted manually".
        PurchaseHeaderArchive.Reset();
        PurchaseHeaderArchive.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseHeaderArchive.SetRange("No.", PurchaseHeader."No.");
        PurchaseHeaderArchive.SetRange("Doc. No. Occurrence", PurchaseHeader."Doc. No. Occurrence");
        PurchaseHeaderArchive.SetRange("Version No.", 1);
        PurchaseHeaderArchive.FindFirst();
        PurchaseHeaderArchive.TestField("BET FN Deleted Manually", true);
    end;

    [Test]
    procedure PurchaseOrderAsReceive_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseLineCount: Integer;
        PostedDocumentNo: Code[20];
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineCount := PurchaseLine.Count();

        // [WHEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [THEN] Abzahl Bestellzeilen entspricht Anzahl Lieferzeilen
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        Assert.AreEqual(
          PurchaseLineCount, PurchRcptLine.Count(), StrSubstNo(FieldErr, PurchaseLine.TableCaption(), PurchRcptLine.TableCaption()));
    end;

    [Test]
    procedure PurchaseOrderAsInvoice_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        PurchInvHeader: Record "Purch. Inv. Header";
        PostedDocumentNo: Code[20];
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern & fakturieren

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");


        // [WHEN] Einkaufsbestellung buchen (liefern & fakturieren)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] Prüfe GL Entry, Vendor Ledger Entry, Value Entry and VAT Entry.
        PurchInvHeader.Get(PostedDocumentNo);
        PurchInvHeader.CalcFields(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedDocumentNo, PurchInvHeader."Amount Including VAT");
        VerifyVendorLedgerEntry(PostedDocumentNo, PurchInvHeader."Amount Including VAT");
        VerifyVATEntry(PostedDocumentNo, PurchInvHeader."Amount Including VAT");
        VerifyValueEntry(PostedDocumentNo, PurchInvHeader.Amount);
    end;

    [Test]
    procedure PurchaseOrderForWhseLocation_FN()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        NoSeries: Codeunit "No. Series";
        PostedDocumentNo: Code[20];
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        Location.Get(GetDefaultReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(PurchaseHeader);

        // [WHEN] Wareneingang buchen
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // Verify Quantity Posted Receipt Document.
        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
              PurchRcptLine.TableCaption()));
            PurchRcptLine.TestField("No.", PurchaseLine."No.");
            PurchRcptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PurchRcptLine.TestField("Item Category Code", PurchaseLine."Item Category Code");
            PurchRcptLine.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PurchRcptLine.TestField("BET FN Size", PurchaseLine."BET FN Size");
            PurchRcptLine.TestField("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PurchRcptLine.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
            PurchRcptLine.TestField("BET FN Season", PurchaseLine."BET FN Season");
            PurchRcptLine.TestField("BET FN Order Season", PurchaseLine."BET FN Order Season");
            PurchRcptLine.TestField("BET FN Brand", PurchaseLine."BET FN Brand");
            PurchRcptLine.TestField("BET FN Order Type Variable", PurchaseLine."BET FN Order Type Variable");
            PurchRcptLine.TestField("BET FN Division", PurchaseLine."BET FN Division");
            PurchRcptLine.TestField("BET FN Main Waregroup", PurchaseLine."BET FN Main Waregroup");
            PurchRcptLine.TestField("BET FN Agent No", PurchaseLine."BET FN Agent No");
            PurchRcptLine.TestField("BET FN Purchaser Code", PurchaseLine."BET FN Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
              PostedWhseReceiptLine.TableCaption()));
            PostedWhseReceiptLine.TestField("Item No.", PurchaseLine."No.");
            PostedWhseReceiptLine.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");
            PostedWhseReceiptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PostedWhseReceiptLine.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PostedWhseReceiptLine.TestField("BET FN Size", PurchaseLine."BET FN Size");
            PostedWhseReceiptLine.TestField("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PostedWhseReceiptLine.TestField("BET FN Colour", PurchaseLine."BET FN Colour");

            PurchRcptLine.TestField("BET FN Posted Whse Rcpt No", PostedWhseReceiptLine."No.");
            PurchRcptLine.TestField("BET FN Posted Whse Rcpt Ln No", PostedWhseReceiptLine."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
            ItemLedgerEntry.SetRange("Location Code", PurchRcptLine."Location Code");
            ItemLedgerEntry.SetRange("Document No.", PostedDocumentNo);
            ItemLedgerEntry.SetRange("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            ItemLedgerEntry.FindFirst();
            ItemLedgerEntry.TestField("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.TestField("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.TestField("Item Category Code", PurchRcptLine."Item Category Code");
            ItemLedgerEntry.TestField("BET FN Size Run", PurchRcptLine."BET FN Size Run");
            ItemLedgerEntry.TestField("BET FN Size", PurchRcptLine."BET FN Size");
            ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('PurchInvoicesPageHandler')]
    procedure PurchaseOrderForWhseLocationAndCreatePurchaseInvoice_FN()
    var
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        NoSeries: Codeunit "No. Series";
        PostedDocumentNo: Code[20];
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if Post a Purchase Order with Warehouse Location and verify Posted Purchase Receipt Entry.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung mit Wareneingang anlegen
        Location.Get(GetDefaultReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify();

        // [WHEN] Wareneingang buchen
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, true);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
              PurchRcptLine.TableCaption()));

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
              PostedWhseReceiptLine.TableCaption()));

            // [THEN] Prüfe ob Einkaufsrechnung erstellt ist
            PurchaseHeader2.Reset();
            PurchaseHeader2.SetRange("Document Type", PurchaseHeader2."Document Type"::Invoice);
            PurchaseHeader2.SetRange("BET FN Warehouse Receipt No", PostedWhseReceiptLine."Whse. Receipt No.");
            PurchaseHeader2.FindSet();
            repeat
            // Pro Bestellung eine Rechnung für ggf. weitere Testfunktionen
            until PurchaseHeader2.Next() = 0;

        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderWarehouseReceiveWithFNWhsePosting_FN()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeries: Codeunit "No. Series";
        PostedDocumentNo: Code[20];
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen und FN nachgelagerter Whse Jnl Buchung

        // [GIVEN] FN Test Setup.
        Initialize();

        // Disable FN posting
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := true;
        BETFNBEWarehouseSetup.Modify();

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        Location.Get(GetDefaultBinMandatoryReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        LibraryWarehouse.CreateNumberOfBins(Location.Code, '', '', PurchaseLine.Count() + 1, false); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify();

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin.Reset();
        Bin.SetRange("Location Code", Location.Code);
        Bin.FindSet();
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Bin Code", Bin.Code);
            WarehouseReceiptLine.Modify();
            Bin.Next();
        until WarehouseReceiptLine.Next() = 0;

        WarehouseEntry.Reset();
        WhseEntryCountBeforePosting := WarehouseEntry.Count();

        ItemLedgerEntry.Reset();
        ILECountBeforePosting := ItemLedgerEntry.Count();

        // [WHEN] Wareneingang buchen
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
              PurchRcptLine.TableCaption()));
            PurchRcptLine.TestField("No.", PurchaseLine."No.");
            PurchRcptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PurchRcptLine.TestField("Item Category Code", PurchaseLine."Item Category Code");
            PurchRcptLine.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PurchRcptLine.TestField("BET FN Size", PurchaseLine."BET FN Size");
            PurchRcptLine.TestField("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PurchRcptLine.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
            PurchRcptLine.TestField("BET FN Season", PurchaseLine."BET FN Season");
            PurchRcptLine.TestField("BET FN Order Season", PurchaseLine."BET FN Order Season");
            PurchRcptLine.TestField("BET FN Brand", PurchaseLine."BET FN Brand");
            PurchRcptLine.TestField("BET FN Order Type Variable", PurchaseLine."BET FN Order Type Variable");
            PurchRcptLine.TestField("BET FN Division", PurchaseLine."BET FN Division");
            PurchRcptLine.TestField("BET FN Main Waregroup", PurchaseLine."BET FN Main Waregroup");
            PurchRcptLine.TestField("BET FN Agent No", PurchaseLine."BET FN Agent No");
            PurchRcptLine.TestField("BET FN Purchaser Code", PurchaseLine."BET FN Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
              PostedWhseReceiptLine.TableCaption()));
            PostedWhseReceiptLine.TestField("Item No.", PurchaseLine."No.");
            PostedWhseReceiptLine.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");
            PostedWhseReceiptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PostedWhseReceiptLine.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PostedWhseReceiptLine.TestField("BET FN Size", PurchaseLine."BET FN Size");
            PostedWhseReceiptLine.TestField("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PostedWhseReceiptLine.TestField("BET FN Colour", PurchaseLine."BET FN Colour");

            PurchRcptLine.TestField("BET FN Posted Whse Rcpt No", PostedWhseReceiptLine."No.");
            PurchRcptLine.TestField("BET FN Posted Whse Rcpt Ln No", PostedWhseReceiptLine."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
            ItemLedgerEntry.SetRange("Location Code", PurchRcptLine."Location Code");
            ItemLedgerEntry.SetRange("Document No.", PostedDocumentNo);
            ItemLedgerEntry.SetRange("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            ItemLedgerEntry.FindFirst();
            ItemLedgerEntry.TestField("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.TestField("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.TestField("Item Category Code", PurchRcptLine."Item Category Code");
            ItemLedgerEntry.TestField("BET FN Size Run", PurchRcptLine."BET FN Size Run");
            ItemLedgerEntry.TestField("BET FN Size", PurchRcptLine."BET FN Size");
            ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");

            // [THEN] Prüfe Lagerplatzposten (Artikel, Mengen etc.)
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Reference No.", PurchRcptLine."Document No.");
            WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"P. Order");
            WarehouseEntry.SetRange("Source No.", PurchRcptLine."Order No.");
            WarehouseEntry.SetRange("Source Line No.", PurchRcptLine."Order Line No.");
            WarehouseEntry.SetRange("Bin Code", PurchRcptLine."Bin Code");
            WarehouseEntry.SetRange("Item No.", PurchRcptLine."No.");
            WarehouseEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            WarehouseEntry.FindFirst();
            WarehouseEntry.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            WarehouseEntry.TestField("BET FN Size", PurchaseLine."BET FN Size");
            WarehouseEntry.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
            WarehouseEntry.TestField("BET FN Vendor Item No 50", PurchaseLine."Vendor Item No.");
            WarehouseEntry.TestField("BET FN Item Category Code", PurchaseLine."Item Category Code");
            WarehouseEntry.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");

        until PurchaseLine.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        if not Assert.Compare(ILECountBeforePosting + PurchaseLine.Count(), ItemLedgerEntry.Count()) then
            Error('Anzahl Posten abweichend');

        WarehouseEntry.Reset();
        if not Assert.Compare(WhseEntryCountBeforePosting + PurchaseLine.Count(), WarehouseEntry.Count()) then
            Error('Anzahl Posten abweichend');
    end;

    [Test]
    procedure PurchaseOrderWarehouseReceiveWithBins()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeries: Codeunit "No. Series";
        PostedDocumentNo: Code[20];
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Purchase] [FN WHS]
        // [SCENARIO] Wareneingang mit Lagerplätzen

        Initialize();

        // Disable FN posting
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Fashion Whse. Entry Posting" := false;
        BETFNBEWarehouseSetup.Modify();

        // [GIVEN] Einkaufsbestellung und Lagerort mit Lagerplätzen anlegen
        Location.Get(GetDefaultBinMandatoryReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        // Create Bin for each Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        LibraryWarehouse.CreateNumberOfBins(Location.Code, '', '', PurchaseLine.Count() + 1, false); // min 2 bins

        // [GIVEN] Wareneingang erstellen
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PostedDocumentNo := NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("BET FN Vendor Invoice No"), Database::"Warehouse Receipt Header"));
        WarehouseReceiptHeader.Modify();

        // [GIVEN] Lagerplätze auf WE-Zeilen zuweisen
        Bin.Reset();
        Bin.SetRange("Location Code", Location.Code);
        Bin.FindSet();
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Bin Code", Bin.Code);
            WarehouseReceiptLine.Modify();
            Bin.Next();
        until WarehouseReceiptLine.Next() = 0;

        WarehouseEntry.Reset();
        WhseEntryCountBeforePosting := WarehouseEntry.Count();

        // [WHEN] Wareneingang buchen
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] EK-Lieferung muss existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe EK-Lieferungszeilen (Artikel, Mengen etc.)
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PurchRcptLine.Quantity, StrSubstNo(FieldErr, PurchaseLine.TableCaption(),
              PurchRcptLine.TableCaption()));
            PurchRcptLine.TestField("No.", PurchaseLine."No.");
            PurchRcptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PurchRcptLine.TestField("Item Category Code", PurchaseLine."Item Category Code");
            PurchRcptLine.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PurchRcptLine.TestField("BET FN Size", PurchaseLine."BET FN Size");
            PurchRcptLine.TestField("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PurchRcptLine.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
            PurchRcptLine.TestField("BET FN Season", PurchaseLine."BET FN Season");
            PurchRcptLine.TestField("BET FN Order Season", PurchaseLine."BET FN Order Season");
            PurchRcptLine.TestField("BET FN Brand", PurchaseLine."BET FN Brand");
            PurchRcptLine.TestField("BET FN Order Type Variable", PurchaseLine."BET FN Order Type Variable");
            PurchRcptLine.TestField("BET FN Division", PurchaseLine."BET FN Division");
            PurchRcptLine.TestField("BET FN Main Waregroup", PurchaseLine."BET FN Main Waregroup");
            PurchRcptLine.TestField("BET FN Agent No", PurchaseLine."BET FN Agent No");
            PurchRcptLine.TestField("BET FN Purchaser Code", PurchaseLine."BET FN Purchaser Code");

            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            Assert.AreEqual(
            PurchaseLine."Quantity Received", PostedWhseReceiptLine.Quantity, StrSubstNo(FieldErr, PostedWhseReceiptLine.TableCaption(),
              PostedWhseReceiptLine.TableCaption()));
            PostedWhseReceiptLine.TestField("Item No.", PurchaseLine."No.");
            PostedWhseReceiptLine.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");
            PostedWhseReceiptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PostedWhseReceiptLine.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            PostedWhseReceiptLine.TestField("BET FN Size", PurchaseLine."BET FN Size");
            PostedWhseReceiptLine.TestField("BET FN Statistic Colour Code", PurchaseLine."BET FN Statistic Colour Code");
            PostedWhseReceiptLine.TestField("BET FN Colour", PurchaseLine."BET FN Colour");

            PurchRcptLine.TestField("BET FN Posted Whse Rcpt No", PostedWhseReceiptLine."No.");
            PurchRcptLine.TestField("BET FN Posted Whse Rcpt Ln No", PostedWhseReceiptLine."Line No.");

            // [THEN] Prüfe Artikelposten (Artikel, Mengen etc.)
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
            ItemLedgerEntry.SetRange("Location Code", PurchRcptLine."Location Code");
            ItemLedgerEntry.SetRange("Document No.", PostedDocumentNo);
            ItemLedgerEntry.SetRange("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            ItemLedgerEntry.FindFirst();
            ItemLedgerEntry.TestField("Item No.", PurchRcptLine."No.");
            ItemLedgerEntry.TestField("Variant Code", PurchRcptLine."Variant Code");
            ItemLedgerEntry.TestField("Item Category Code", PurchRcptLine."Item Category Code");
            ItemLedgerEntry.TestField("BET FN Size Run", PurchRcptLine."BET FN Size Run");
            ItemLedgerEntry.TestField("BET FN Size", PurchRcptLine."BET FN Size");
            ItemLedgerEntry.TestField("BET FN Colour", PurchRcptLine."BET FN Colour");
            ItemLedgerEntry.TestField("BET FN Season", PurchRcptLine."BET FN Season");
            ItemLedgerEntry.TestField("BET FN Order Season", PurchRcptLine."BET FN Order Season");
            ItemLedgerEntry.TestField("BET FN Order Type Variable", PurchRcptLine."BET FN Order Type Variable");

            // [THEN] Prüfe Lagerplatzposten (Artikel, Mengen etc.)
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Reference No.", PurchRcptLine."Document No.");
            WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"P. Order");
            WarehouseEntry.SetRange("Source No.", PurchRcptLine."Order No.");
            WarehouseEntry.SetRange("Source Line No.", PurchRcptLine."Order Line No.");
            WarehouseEntry.SetRange("Bin Code", PurchRcptLine."Bin Code");
            WarehouseEntry.SetRange("Item No.", PurchRcptLine."No.");
            WarehouseEntry.SetRange("Variant Code", PurchRcptLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, PurchRcptLine.Quantity);
            WarehouseEntry.FindFirst();
            WarehouseEntry.TestField("BET FN Size Run", PurchaseLine."BET FN Size Run");
            WarehouseEntry.TestField("BET FN Size", PurchaseLine."BET FN Size");
            WarehouseEntry.TestField("BET FN Colour", PurchaseLine."BET FN Colour");
            // WarehouseEntry.TestField("EAN Code", PurchaseLine."EAN-Code");
            WarehouseEntry.TestField("BET FN Vendor Item No 50", PurchaseLine."Vendor Item No.");
            WarehouseEntry.TestField("BET FN Item Category Code", PurchaseLine."Item Category Code");
            WarehouseEntry.TestField("BET FN Item No 2", PurchaseLine."BET FN No 2");

        until PurchaseLine.Next() = 0;

        // [THEN] Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        WarehouseEntry.Reset();
        if not Assert.Compare(WhseEntryCountBeforePosting + PurchaseLine.Count(), WarehouseEntry.Count()) then
            Error('Anzahl Posten abweichend');
    end;

    [Test]
    procedure CreateOUTORDER()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // [FEATURE] [Purchase] [edi]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben, OUT ORDER erstellen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor.Get(PurchaseScenario.CreateVendorNo());
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, Vendor."No.");

        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        // AUftragsart EDI Partner zuordnen
        BETFNEDIPartnerOrderType.Init();
        BETFNEDIPartnerOrderType."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerOrderType."Order Type" := BETFNEDIPartnerOrderType."Order Type"::Purchase;
        BETFNEDIPartnerOrderType."Order Code" := PurchaseHeader."BET FN Order Type Variable";
        BETFNEDIPartnerOrderType."CreateOUTORDERS" := BETFNEDIPartnerOrderType."CreateOUTORDERS"::"Purchase Order Release";
        BETFNEDIPartnerOrderType.Insert();

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Posten erstellt
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", PurchaseHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure CreatePurchOrderForEDIVendorAndSkipEDI()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        Vendor: Record Vendor;
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung anlegen & freigeben für EDI-Vendor. "Send as EDI" = false auf Purchase Header setzen -> EDI Beleg darf nicht erstellt werden.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Kreditor mit EDI Partner und "Create OUT ORDER" = true
        Vendor.Get(PurchaseScenario.CreateVendorNo());
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor.Modify();

        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, Vendor."No.");

        BETFNEDIPartner."Create OUT ORDER" := true;
        BETFNEDIPartner.Modify();

        // AUftragsart EDI Partner zuordnen
        BETFNEDIPartnerOrderType.Init();
        BETFNEDIPartnerOrderType."EDI Partner Code" := BETFNEDIPartner.Code;
        BETFNEDIPartnerOrderType."Order Type" := BETFNEDIPartnerOrderType."Order Type"::Purchase;
        BETFNEDIPartnerOrderType."Order Code" := PurchaseHeader."BET FN Order Type Variable";
        BETFNEDIPartnerOrderType."CreateOUTORDERS" := BETFNEDIPartnerOrderType."CreateOUTORDERS"::"Purchase Order Release";
        BETFNEDIPartnerOrderType.Insert();

        // [GIVEN] Einkaufsbestellung mit "Send as EDI" = false markieren
        PurchaseHeader."BET FN Send As EDI" := false;
        PurchaseHeader.Modify();

        // [WHEN] Freigabe der Einkaufsbestellung
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] EDI Export Posten erstellt
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Purchase Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", PurchaseHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", PurchaseHeader."No.");
        Assert.RecordIsEmpty(BETFNEDIExportHandler);
    end;

    [Test]
    procedure UndoPurchaseReceipt()
    var
        Location: Record Location;
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchRcptLine2: Record "Purch. Rcpt. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        UndoPurchaseReceiptLine: Codeunit "Undo Purchase Receipt Line";
        PostedDocumentNo: Code[20];
        PurchaseLineCount: Integer;
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Einkaufsbestellung liefern und anschließend Einkaufslieferung stornieren

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLineCount := PurchaseLine.Count();

        // [GIVEN] Einkaufsbestellung buchen (liefern)
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [WHEN] Einkaufslieferung stornieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        UndoPurchaseReceiptLine.SetHideDialog(true);
        UndoPurchaseReceiptLine.Run(PurchRcptLine);

        // [THEN] Einkaufslieferung muss storniert sein

        // [THEN] Doppelt so viele Lieferzeilen wie Bestellzeilen müssen existieren
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Document No.", PostedDocumentNo);
        Assert.AreEqual(
          PurchaseLineCount, PurchRcptLine.Count() / 2, StrSubstNo(FieldErr, PurchaseLine.TableCaption(), PurchRcptLine.TableCaption()));

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Einkaufslieferzeile mit positiver Menge muss existieren
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.SetRange(Quantity, PurchaseLine.Quantity);
            PurchRcptLine.FindFirst();

            // [THEN] Einkaufslieferzeile mit negativer Menge (Storno) muss existieren
            PurchRcptLine2.Reset();
            PurchRcptLine2.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine2.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine2.SetRange(Quantity, PurchaseLine.Quantity * (-1));
            PurchRcptLine2.FindFirst();
            PurchRcptLine2.TestField("BET FN Amount", PurchRcptLine."BET FN Amount" * (-1));
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvText()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
    begin
        // [FEATURE] [Purchase] [adv-text]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Check if texts are copied to purchase order.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Loop through sales lines
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Adv text must be copied to purchase line
            BETFNAdvancedTextMgtHdr.Reset();
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", PurchaseLine."Document No.");
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(PurchaseLine."Line No."));
            Assert.RecordIsNotEmpty(BETFNAdvancedTextMgtHdr);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndDeletePurchLine()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
    begin
        // [FEATURE] [Purchase] [adv-text]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Delete purchase line and check if adv text gets deleted.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Adv texts must be copied to purchase lines
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            BETFNAdvancedTextMgtHdr.Reset();
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", PurchaseLine."Document No.");
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(PurchaseLine."Line No."));
            BETFNAdvancedTextMgtHdr.FindFirst();
        until PurchaseLine.Next() = 0;

        // [WHEN] Delete purchase line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.DeleteAll(true);

        // [THEN] Adv text must be deleted
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", PurchaseLine."Document No.");
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(PurchaseLine."Line No."));
        Assert.RecordIsEmpty(BETFNAdvancedTextMgtHdr);
    end;

    [Test]
    procedure CreatePurchaseOrderWithItemWithAdvTextAndUpdatePurchLine()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
        ItemVariant: Record "Item Variant";
        Item: Record Item;
    begin
        // [FEATURE] [Purchase] [adv-text]
        // [SCENARIO] Create purchase order for an item that has advanced texts (textbausteine). Update purchase line with new item.

        Initialize();

        // [GIVEN] Create purchase order for items with adv text
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreatePurchaseOrderWithAdvTextItemLine_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Create new item without Adv Texts
        InventoryScenario.CreateItemFN(Item, ItemVariant);

        // [WHEN] Find first sales line and change item no.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        PurchaseLine.Validate("No.", Item."No.");
        PurchaseLine.Modify(true);

        // [THEN] Adv text for sales line must be deleted because new item has no adv. text
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", PurchaseLine."Document No.");
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(PurchaseLine."Line No."));
        Assert.RecordIsEmpty(BETFNAdvancedTextMgtHdr);
    end;

    [Test]
    procedure InsertDescLineWithOrderNoInInvoice()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
    begin
        // [FEATURE] [Purchase] [Invoice]
        // [SCENARIO] Create purchase invoice for purchase receipt and check if description line with order no. was created.

        Initialize();

        // [GIVEN] Create purchase order and receive
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        PurchaseScenario.InvoicePostedPurchaseOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [THEN] First line of purchase invoice must be a description line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader2."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader2."No.");
        PurchaseLine.SetRange("Line No.", 10000);
        PurchaseLine.FindFirst();
        PurchaseLine.TestField(Type, PurchaseLine.Type::" ");
        PurchaseLine.TestField(Description);
    end;

    [Test]
    procedure CheckCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeries: Codeunit "No. Series";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if warehouse receipt line with outstanding quantitiy is deleted after posting.

        Initialize();

        // [GIVEN] Enable FashionSetup."Complete Whse. Receipts"
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := true;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Purchase Order with warehouse receipt
        Location.Get(GetDefaultReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);

        // [GIVEN] Set "Qty. to Receive" to "1" on warehouse receipt line (partial delivery).
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", 1);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [WHEN] Post warehouse receipt
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Warehouse receipt must be deleted
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");
            WarehouseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            WarehouseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            Assert.RecordIsEmpty(WarehouseReceiptLine);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CheckDoNotCompleteWhseReceipts()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        NoSeries: Codeunit "No. Series";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Test if warehouse receipt line with outstanding quantitiy is not deleted after posting.

        Initialize();

        // [GIVEN] Disable FashionSetup."Complete Whse. Receipts"
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Complete Whse. Receipts" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Purchase Order with warehouse receipt
        Location.Get(GetDefaultReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);

        // [GIVEN] Set "Qty. to Receive" to "Quantity - 1" on warehouse receipt line (partial delivery).
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity - 1);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        // [WHEN] Post warehouse receipt
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Warehouse receipt must not be deleted
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");
            WarehouseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            WarehouseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            Assert.RecordIsNotEmpty(WarehouseReceiptLine);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CheckLCYAmountsOnWhseReceipt()
    var
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        NoSeries: Codeunit "No. Series";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Post warehouse receipt and check LCY Amounts

        Initialize();

        // [GIVEN] Create Purchase Order
        Location.Get(GetDefaultReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(PurchaseHeader);

        // [WHEN] Post Warehouse Receipt
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Amount LCY fields must be calculated.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            // Direct Unit Cost must be filled
            Assert.AreNotEqual(PostedWhseReceiptLine."BET FN Direct Unit Cost", 0, 'Dir. Unit Cost is zero');
            // Use Currency code of company
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Currency Code", '', 'Currency Code differs');
            // Check Amount fields
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Amount LCY", PostedWhseReceiptLine."BET FN Amount", '"Amount (LCY)" differs');

        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CheckLCYAmountsOnWhseReceiptWithoutDirUnitCost()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        NoSeries: Codeunit "No. Series";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Post warehouse receipt without direct unit cost and check if LCY Amounts are zero.

        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Purchase Order without direct unit cost
        Location.Get(GetDefaultReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        NoSeries.PeekNextNo(PurchaseHeader."Receiving No. Series");

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.Validate("Direct Unit Cost", 0);
            PurchaseLine.Modify();
        until PurchaseLine.Next() = 0;

        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(PurchaseHeader);

        // [WHEN] Post Warehouse Receipt
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Amount LCY fields must be zero.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.FindSet();
        repeat
            // [THEN] Prüfe Geb. WE-Zeilen (Artikel, Mengen etc.)
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
            PostedWhseReceiptLine.SetRange("Source Document", PostedWhseReceiptLine."Source Document"::"Purchase Order");
            PostedWhseReceiptLine.SetRange("Source No.", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            // Direct Unit Cost must be filled
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Direct Unit Cost", 0, 'Dir. Unit Cost not zero');
            // Use Currency code of company
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Currency Code", '', 'Currency Code differs');
            // Check Amount fields
            Assert.AreEqual(PostedWhseReceiptLine."BET FN Amount LCY", 0, '"Amount (LCY)" not zero');
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CheckGrossSalesPriceLCYUpdateInPurchaseOrder()
    var
        BETFNOrderType: Record "BET FN Order Type";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemUnitOfMeasureQty3: Record "Item Unit of Measure";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ValueEntry: Record "Value Entry";
        Vendor: Record Vendor;
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PostedPurchaseInvoiceNo: Code[20];
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Post two purchases with different unit of measures. Check if Gross Sales Price LCY has been posted correctly to value entries.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        // CustomerPriceGroup.Validate("Price Includes VAT", true);
        // CustomerPriceGroup.Modify();
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

        // [GIVEN] Create sales prices within the customer price group for base unit of measure and the additional UoM with quantity = 3
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                        '', // Description
                                        PriceListHeader."Source Group"::Customer, // SourceGroup
                                        PriceListHeader."Source Type"::"Customer Price Group", // SourceType
                                        CustomerPriceGroup.Code, // SourceNo
                                        PriceListHeader."Price Type"::Sale, // PriceType
                                        CustomerPriceGroup."BET FN Currency Code", // CurrencyCode
                                        WorkDate(), // StartingDate
                                        WorkDate(), // EndingDate
                                        PriceListHeader.Status::Draft, // PriceStatus
                                        PriceListHeader."Amount Type"::Price, //PriceAmountType
                                        false,
                                        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                        '', // BET FN Source No
                                        0, // BET FN Source Line No
                                        NullGuid, // BET FN Source ID
                                        false);
        // PriceListHeader."Price Includes VAT" := true;
        // PriceListHeader.Modify();

        // create price list line for base unit of measure.
        // unit price: 49.95
        // Suggested Retail Price: 49.95
        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
        NextLineNo, // LineNo
        PriceListHeader.Code, // PriceListCode
        PriceListHeader."Price Type", // PriceType
        PriceListHeader."Source Type", // SourceType
        PriceListHeader."Parent Source No.", // ParentSourceNo
        PriceListHeader."Source No.", // SourceNo
        PriceListHeader."Amount Type", // AmountType
        PriceListLine."Asset Type"::Item, // AssetType
        Item."No.", // AssetNo
        ItemVariant.Code, // VariantCode
        PriceListHeader."Starting Date", // StartingDate
        PriceListHeader."Ending Date", // EndingDate 
        49.95, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        Item."Base Unit of Measure", // Unit of Measure Code
        49.95, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        // create price list line for base unit of measure.
        // unit price: 129.95
        // Suggested Retail Price: 129.95
        Clear(PriceListLine);
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
        NextLineNo, // LineNo
        PriceListHeader.Code, // PriceListCode
        PriceListHeader."Price Type", // PriceType
        PriceListHeader."Source Type", // SourceType
        PriceListHeader."Parent Source No.", // ParentSourceNo
        PriceListHeader."Source No.", // SourceNo
        PriceListHeader."Amount Type", // AmountType
        PriceListLine."Asset Type"::Item, // AssetType
        Item."No.", // AssetNo
        ItemVariant.Code, // VariantCode
        PriceListHeader."Starting Date", // StartingDate
        PriceListHeader."Ending Date", // EndingDate 
        129.95, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        ItemUnitOfMeasureQty3.Code, // Unit of Measure Code
        129.95, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        PriceListHeader.Validate(Status, PriceListHeader.Status::Active);
        PriceListHeader.Modify();

        // [GIVEN] Create a new vendor
        Vendor.Get(PurchaseScenario.CreateVendorNo());
        // Vendor.Validate("Vendor Posting Group", 'INLAND');
        // Vendor.Modify();

        // [GIVEN] Create purchase order for given item and location. One sales line for each unit of measure (base and qty = 3)
        PurchaseFactory.CreateOrderType(BETFNOrderType, false, false);

        PurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, Vendor."No.");
        PurchaseHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        PurchaseHeader.Validate("Location Code", Location.Code);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Shipment No."), Database::"Purchase Header"));
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify();

        // [GIVEN] Create purchase line with base unit of measure.
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", 1);
        PurchaseLine.Validate("Variant Code", '1');
        PurchaseLine.Modify();
        PurchaseLine.TestField("Unit of Measure Code", Item."Base Unit of Measure");
        PurchaseLine.TestField("BET FN Gross Sales Price LCY", 49.95);

        // [GIVEN] Create Sales Line with additional unit of measure qty = 3.
        Clear(PurchaseLine);
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", 1);
        PurchaseLine.Validate("Variant Code", '1');
        PurchaseLine.Validate("Unit of Measure Code", ItemUnitOfMeasureQty3.Code);
        PurchaseLine.Modify();
        PurchaseLine.TestField("BET FN Gross Sales Price LCY", 129.95);

        // [WHEN] Receive & invoice
        PostedPurchaseInvoiceNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] 
        ValueEntry.Reset();
        ValueEntry.SetRange("Document No.", PostedPurchaseInvoiceNo);
        ValueEntry.SetRange("Document Line No.", 10000); // first sales order line
        ValueEntry.FindFirst();
        Assert.AreEqual(49.95, ValueEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        ValueEntry.Reset();
        ValueEntry.SetRange("Document No.", PostedPurchaseInvoiceNo);
        ValueEntry.SetRange("Document Line No.", 20000); // second sales order line
        ValueEntry.FindFirst();
        Assert.AreEqual(129.95, ValueEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CheckDirectUnitCostUpdateInPurchaseOrderForOneItemVariant()
    var
        Vendor: Record Vendor;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        BETFNOrderType: Record "BET FN Order Type";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] #32515 variant code validation and update direct unit cost on purchase line

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item with only one variant.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup.Validate("Price Includes VAT", true);
        CustomerPriceGroup.Modify();
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

        // [GIVEN] Create sales prices within the customer price group
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                        '', // Description
                                        PriceListHeader."Source Group"::Customer, // SourceGroup
                                        PriceListHeader."Source Type"::"Customer Price Group", // SourceType
                                        CustomerPriceGroup.Code, // SourceNo
                                        PriceListHeader."Price Type"::Sale, // PriceType
                                        CustomerPriceGroup."BET FN Currency Code", // CurrencyCode
                                        WorkDate(), // StartingDate
                                        WorkDate(), // EndingDate
                                        PriceListHeader.Status::Draft, // PriceStatus
                                        PriceListHeader."Amount Type"::Price, //PriceAmountType
                                        false,
                                        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                        '', // BET FN Source No
                                        0, // BET FN Source Line No
                                        NullGuid, // BET FN Source ID
                                        false);

        PriceListHeader."Price Includes VAT" := true;
        PriceListHeader.Modify();

        // create price list line for base unit of measure.
        // unit price: 49.95
        // Suggested Retail Price: 49.95
        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
            NextLineNo, // LineNo
            PriceListHeader.Code, // PriceListCode
            PriceListHeader."Price Type", // PriceType
            PriceListHeader."Source Type", // SourceType
            PriceListHeader."Parent Source No.", // ParentSourceNo
            PriceListHeader."Source No.", // SourceNo
            PriceListHeader."Amount Type", // AmountType
            PriceListLine."Asset Type"::Item, // AssetType
            Item."No.", // AssetNo
            ItemVariant.Code, // VariantCode
            PriceListHeader."Starting Date", // StartingDate
            PriceListHeader."Ending Date", // EndingDate 
            49.95, // LineValue (Unit Price)
            0,  // DiscountValue (Line Discount)
            PriceListHeader.Status,
            '', // Currency Code
            Item."Base Unit of Measure", // Unit of Measure Code
            49.95, // Suggested Retail Price
            CustomerPriceGroup."Price Includes VAT",
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid // BET FN Source ID
        );

        PriceListHeader.Validate(Status, PriceListHeader.Status::Active);
        PriceListHeader.Modify();

        // [GIVEN] Create a new vendor
        Vendor.Get(PurchaseScenario.CreateVendorNo());

        // [GIVEN] Create purchase order for given item and location. One sales line for each unit of measure (base and qty = 3)
        PurchaseFactory.CreateOrderType(BETFNOrderType, false, false);

        PurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, Vendor."No.");
        PurchaseHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        PurchaseHeader.Validate("Location Code", Location.Code);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Shipment No."), Database::"Purchase Header"));
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify();


        // [GIVEN] Create purchase line with base unit of measure.
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", 1);

        // [WHEN]
        PurchaseLine.Validate("Variant Code", '1');
        PurchaseLine.Modify();

        // [THEN]
        PurchaseLine.TestField("Direct Unit Cost");
    end;

    #region handlers

    /// <summary>
    /// Handler Einkaufsrechnung
    /// </summary>
    /// <param name="PurchaseInvoices"></param>
    [PageHandler]
    procedure PurchInvoicesPageHandler(var PurchaseInvoices: TestPage "Purchase Invoices")
    begin
        PurchaseInvoices.Close();
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    #region helpers

    local procedure VerifyLinkedPurchaseLineAgentIsUnchanged(PurchaseLine: Record "Purchase Line")
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeaderFunctions: Codeunit "BET FN Purchase Header Funcs";
    begin
#pragma warning disable PC0037
        PurchaseHeader."BET FN Agent No" := 'AGENT-NEW';
#pragma warning restore PC0037

        PurchaseHeaderFunctions.OnUpdatePurchLinesByChangedFieldName_FN(
            PurchaseHeader, PurchaseLine, PurchaseHeader.FieldName("BET FN Agent No"), PurchaseHeader.FieldNo("BET FN Agent No"));

        PurchaseLine.TestField("BET FN Agent No", '');
    end;

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if (DefaultSimpleLocationCode = '') or not Location.Get(DefaultSimpleLocationCode) then begin
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
            DefaultSimpleLocationCode := Location.Code;
        end;

        exit(DefaultSimpleLocationCode);
    end;

    local procedure GetDefaultReceiveLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if (DefaultReceiveLocationCode = '') or not Location.Get(DefaultReceiveLocationCode) then begin
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
            DefaultReceiveLocationCode := Location.Code;
        end;

        exit(DefaultReceiveLocationCode);
    end;

    local procedure GetDefaultBinMandatoryReceiveLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if (DefaultBinMandatoryReceiveLocationCode = '') or not Location.Get(DefaultBinMandatoryReceiveLocationCode) then begin
            LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, false);
            DefaultBinMandatoryReceiveLocationCode := Location.Code;
        end;

        exit(DefaultBinMandatoryReceiveLocationCode);
    end;

    local procedure VerifyGLEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GLEntry: Record "G/L Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        TotalGLAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        GLEntry.SetRange("Document No.", DocumentNo);
        GLEntry.SetRange("Document Type", GLEntry."Document Type"::Invoice);
        GLEntry.SetFilter(Amount, '>0');
        GLEntry.FindSet();
        repeat
            TotalGLAmount += GLEntry.Amount;
        until GLEntry.Next() = 0;
        Assert.AreNearlyEqual(
          Amount, TotalGLAmount, GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, GLEntry.FieldCaption(Amount), Amount, GLEntry.TableCaption()));
    end;

    local procedure VerifyVendorLedgerEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        VendorLedgerEntry.SetRange("Document No.", DocumentNo);
        VendorLedgerEntry.SetRange("Document Type", VendorLedgerEntry."Document Type"::Invoice);
        VendorLedgerEntry.FindFirst();
        VendorLedgerEntry.CalcFields("Amount (LCY)");
        Assert.AreNearlyEqual(
          Amount, Abs(VendorLedgerEntry."Amount (LCY)"), GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, VendorLedgerEntry.FieldCaption("Amount (LCY)"), Amount, VendorLedgerEntry.TableCaption()));
    end;

    local procedure VerifyValueEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        ValueEntry: Record "Value Entry";
        PurchaseAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        ValueEntry.SetRange("Document No.", DocumentNo);
        ValueEntry.FindSet();
        repeat
            PurchaseAmount += ValueEntry."Purchase Amount (Actual)";
        until ValueEntry.Next() = 0;
        Assert.AreNearlyEqual(
          Amount, PurchaseAmount, GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, ValueEntry.FieldCaption("Purchase Amount (Actual)"), Amount, ValueEntry.TableCaption()));
    end;

    local procedure VerifyVATEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        VATEntry: Record "VAT Entry";
    begin
        GeneralLedgerSetup.Get();
        VATEntry.SetRange("Document No.", DocumentNo);
        VATEntry.SetRange("Document Type", VATEntry."Document Type"::Invoice);
        VATEntry.FindFirst();
        Assert.AreNearlyEqual(
          Amount, Abs(VATEntry.Base + VATEntry.Amount), GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, VATEntry.FieldCaption(Amount), Amount, VATEntry.TableCaption()));
    end;

    #endregion helpers

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        UserSetup: Record "User Setup";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibrarySetupStorage.Restore();
        if isInitialized and UserSetup.Get(UserId()) then begin
            UserSetup."Purchase Resp. Ctr. Filter" := OriginalPurchRespCenterFilter;
            UserSetup.Modify();
        end;
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        // setup for EDI testing
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        LibrarySetupStorage.Save(Database::"Purchases & Payables Setup");
        LibrarySetupStorage.Save(Database::"Company Information");
        if UserSetup.Get(UserId()) then
            OriginalPurchRespCenterFilter := UserSetup."Purchase Resp. Ctr. Filter";
        isInitialized := true;
        Commit();
    end;
}