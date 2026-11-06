namespace BeTerna.Fashion.Test.Purchase;

using BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Transfer;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Purchases.Setup;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using System.TestLibraries.Utilities;

codeunit 92033 "NOS Dispo Planning ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;
    EventSubscriberInstance = Manual;

    var
        TempNOSExpectedSales: Record "Sales Line" temporary;
        TempNOSExpectedPurchase: Record "Purchase Line" temporary;
        TempNOSExpectedReceipt: Record "Purch. Rcpt. Line" temporary;
        TempNOSExpectedHistory: Record "Item Ledger Entry" temporary;
        Assert: Codeunit Assert;
        InventoryItemRequestHelper: Codeunit InventoryItemRequestHelper;
        InventoryScenario: Codeunit InventoryScenario;
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        isInitialized: Boolean;
        NOSExpectedQuantity: Decimal;
        NOSExpectOrderedQuantity: Boolean;
        NOSFilterLocationCode: Code[10];
        NOSResultAdjustment: Decimal;
        NOSHandleHistory: Boolean;
        NOSFilterEventCount: Integer;
        NOSAverageSalesAdjustment: Decimal;
        NOSForecastAdjustment: Decimal;
        NOSInventoryAdjustment: Decimal;
        NOSCurrentSalesLocationCode: Code[10];

    [Test]
    procedure NOSAverageCustomizationHandlesEmptyAndPostedHistory()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        Subscribers: Codeunit "NOS Dispo Planning ITest";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Count Zero Periods", false);
        Subscribers.ConfigureNOSCalculationSubscribers(2.5, 0, 0, '');
        BindSubscription(Subscribers);

        Assert.AreEqual(2.5, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'The event must run even when no periods contribute to the average.');
        CreateLedgerEntry(DispoNOSLine, '', '', DispoNOSLine."Start Date" - 1, -6, true);
        Assert.AreEqual(8.5, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Adjust the calculated average exactly once.');

        UnbindSubscription(Subscribers);
        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Without a subscriber the standard average remains unchanged.');
        WorkDate(PreviousWorkDate);
    end;

    [Test]
    procedure NOSForecastCustomizationReachesPlanProjectionAndMatrix()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        Subscribers: Codeunit "NOS Dispo Planning ITest";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 2);
        WorkDate(DispoNOSLine."Start Date");
        DispoNOSLine."Average Sales Quantity" := 10;
        Subscribers.ConfigureNOSCalculationSubscribers(0, 3, 0, '');
        BindSubscription(Subscribers);

        DispoNOSLine.CalcPlanValue();
        DispoNOSLine.Modify();

        Assert.AreEqual(23, DispoNOSLine.GetForecastQuantity(), 'Adjust the factored forecast exactly once.');
        Assert.AreEqual(23, DispoNOSLine."Plan Sales Quantity", 'Planned sales must use the customized forecast.');
        Assert.AreEqual(-23, DispoNOSLine."Closing Inventory", 'The current-period projection must use the same customized forecast.');
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Base;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        Assert.AreEqual(23, ValueArray[1], 'The matrix must display the same customized forecast.');

        UnbindSubscription(Subscribers);
        Assert.AreEqual(20, DispoNOSLine.GetForecastQuantity(), 'Without a subscriber the standard forecast remains unchanged.');
        WorkDate(PreviousWorkDate);
    end;

    [Test]
    procedure NOSProjectionCustomizationCarriesAcrossBothPaths()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        Subscribers: Codeunit "NOS Dispo Planning ITest";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        Subscribers.ConfigureNOSCalculationSubscribers(0, 0, 5, '');
        BindSubscription(Subscribers);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(5, DispoNOSLine."Closing Inventory", 'Complete projection must also invoke the event for a completed period.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(5, DispoNOSLine."Closing Inventory", 'Customize the current-period closing inventory.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(5, DispoNOSLine."Init. Inventory", 'Complete projection must carry the customized inventory into the following period.');
        Assert.AreEqual(10, DispoNOSLine."Closing Inventory", 'Each period must be customized exactly once.');

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(DispoNOSLine);
        Assert.AreEqual(5, DispoNOSLine."Closing Inventory", 'Single-variant projection must customize the selected current period.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(5, DispoNOSLine."Init. Inventory", 'Single-variant projection must carry the customized inventory into the following period.');
        Assert.AreEqual(10, DispoNOSLine."Closing Inventory", 'Single-variant projection must customize the following period exactly once.');

        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(DispoNOSLine);
        Assert.AreEqual(5, DispoNOSLine."Closing Inventory", 'Single-variant projection must also invoke the event for a completed period.');

        UnbindSubscription(Subscribers);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(0, DispoNOSLine."Closing Inventory", 'Without a subscriber the standard projection remains unchanged.');
        WorkDate(PreviousWorkDate);
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSCurrentSalesCustomizationKeepsDrilldownConsistent()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        IncludedLocation: Record Location;
        ExcludedLocation: Record Location;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        Subscribers: Codeunit "NOS Dispo Planning ITest";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 1);
        LibraryWarehouse.CreateLocation(IncludedLocation);
        LibraryWarehouse.CreateLocation(ExcludedLocation);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", IncludedLocation.Code, WorkDate(), -7);
        TempNOSExpectedHistory := ItemLedgerEntry;
        TempNOSExpectedHistory.Insert();
        NOSExpectedQuantity := 7;
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", ExcludedLocation.Code, WorkDate(), -11);
        CreateLedgerEntry(DispoNOSLine, '', IncludedLocation.Code, DispoNOSLine."Start Date" - 1, -6, true);
        CreateLedgerEntry(DispoNOSLine, '', ExcludedLocation.Code, DispoNOSLine."Start Date" - 1, -12, true);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;
        Subscribers.ConfigureNOSCalculationSubscribers(0, 0, 0, IncludedLocation.Code);
        BindSubscription(Subscribers);

        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'The average must use the customized current-sales filters.');
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        Assert.AreEqual(7, ValueArray[2], 'The matrix must exclude sales outside the customized location filter.');
        OpenNOSDetail(TempMatrix, 2, ValueArray[2]);

        UnbindSubscription(Subscribers);
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        Assert.AreEqual(18, ValueArray[2], 'Without a subscriber the standard location selection remains unchanged.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Compare the factored forecast with unchanged sales orders, then add the correction once.
    /// </summary>
    [Test]
    procedure NOSPlanUsesMaximumBeforeCorrection()
    begin
        VerifyNOSPlanMaximum(10, 2, 25, 3, 28);
        VerifyNOSPlanMaximum(10, 2, 15, 3, 23);
        VerifyNOSPlanMaximum(10, 2, 20, 3, 23);
    end;

    /// <summary>
    /// Round after multiplication and after correction, but never round sales orders before comparison.
    /// </summary>
    [Test]
    procedure NOSPlanRoundsProductAndFinalResult()
    begin
        VerifyNOSPlanMaximum(10.4, 1, 10.2, 0.2, 10);
        VerifyNOSPlanMaximum(10.49, 1, 10.25, 0.25, 11);
        VerifyNOSPlanMaximum(10.49, 1, 0, 0.49, 10);
        VerifyNOSPlanMaximum(10.5, 1, 0, 0.5, 12);
        VerifyNOSPlanMaximum(2.4, 1.2, 0, 0, 3);
    end;

    /// <summary>
    /// A zero forecast or factor never removes outstanding sales or a nonnegative correction.
    /// </summary>
    [Test]
    procedure NOSPlanZeroFactorKeepsSalesAndCorrection()
    begin
        VerifyNOSPlanMaximum(10, 0, 5, 3, 8);
        VerifyNOSPlanMaximum(10, 0, 0, 3, 3);
        VerifyNOSPlanMaximum(0, 2, 7, 0, 7);
        VerifyNOSPlanMaximum(0, 0, 0, 0, 0);
    end;

    /// <summary>
    /// Demand remains visible without unconfirmed automatic receipts; manual and processed quantities remain protected.
    /// </summary>
    [Test]
    procedure NOSPlanMaximumPreservesOrderModes()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PeriodNo: Integer;
        ExpectedOrder: Decimal;
    begin
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 2);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Average Sales Quantity" := 10;
            DispoNOSLine."Actual Order Quantity" := 25;
            DispoNOSLine."Correction Quantity" := 3;
            DispoNOSLine."Automatic Plan Order" := PeriodNo = 1;
            DispoNOSLine."Plan Order Processed" := PeriodNo = 3;
            if PeriodNo = 3 then
                DispoNOSLine."Plan Order Quantity" := 7;

            DispoNOSLine.CalcPlanValue();
            DispoNOSLine.Modify();

            ExpectedOrder := 0;
            case PeriodNo of
                3:
                    ExpectedOrder := 7;
            end;
            Assert.AreEqual(28, DispoNOSLine."Plan Sales Quantity", 'All modes use the same maximum plus correction.');
            Assert.AreEqual(ExpectedOrder, DispoNOSLine."Plan Order Quantity", 'Demand must not create unconfirmed automatic receipts.');
            Assert.AreEqual(PeriodNo = 1, DispoNOSLine."Automatic Plan Order", 'Preserve the selected order mode.');
            Assert.AreEqual(PeriodNo = 3, DispoNOSLine."Plan Order Processed", 'Preserve permanent repeat-order protection.');
        end;
    end;

    /// <summary>
    /// Positive and negative corrections change only planned sales after the maximum.
    /// </summary>
    [Test]
    procedure NOSPlanAcceptsSignedCorrectionInput()
    begin
        VerifyNOSPlanMaximum(10, 2, 25, -3, 22);
        VerifyNOSPlanMaximum(10, 2, 15, -3, 17);
        VerifyNOSPlanMaximum(10, 2, 20, -3, 17);
        VerifyNOSPlanMaximum(10.4, 1, 10.2, -0.2, 10);
        VerifyNOSPlanMaximum(0, 1, 0, -1.6, -2);
    end;

    /// <summary>
    /// Stored negative corrections are recalculated without changing the forecast, manual order or projection mode.
    /// </summary>
    [Test]
    procedure NOSPlanRecalculatesStoredNegativeCorrection()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 2);
        DispoNOSLine."Average Sales Quantity" := 10;
        DispoNOSLine."Actual Order Quantity" := 25;
        DispoNOSLine."Correction Quantity" := -3;
        DispoNOSLine."Plan Quantity Base" := 11;
        DispoNOSLine."Plan Sales Quantity" := 22;
        DispoNOSLine."Plan Order Quantity" := 33;
        DispoNOSLine."Closing Inventory" := 44;
        DispoNOSLine.Modify();

        DispoNOSLine.CalcPlanValue(false);

        Assert.AreEqual(-3, DispoNOSLine."Correction Quantity", 'Keep the saved negative input.');
        Assert.AreEqual(10, DispoNOSLine."Plan Quantity Base", 'Recalculate the basis without correction.');
        Assert.AreEqual(20, DispoNOSLine.GetForecastQuantity(), 'The forecast includes its factor, but never the correction.');
        Assert.AreEqual(22, DispoNOSLine."Plan Sales Quantity", 'Subtract the correction after comparing forecast twenty with sales twenty-five.');
        Assert.AreEqual(33, DispoNOSLine."Plan Order Quantity", 'Keep the manually selected order quantity.');
        Assert.AreEqual(44, DispoNOSLine."Closing Inventory", 'Do not project inventory when projection was explicitly disabled.');
    end;

    /// <summary>
    /// Complete projection accepts stored negative corrections in later periods.
    /// </summary>
    [Test]
    procedure NOSPlanRefreshAcceptsNegativeCorrection()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PlanningSetup: Record "BET FN Planning Setup";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        DispoNOSLine."Correction Quantity" := -1;
        DispoNOSLine.Modify();

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(-1, DispoNOSLine."Correction Quantity", 'Complete refresh preserves a negative correction.');
        Assert.AreEqual(0, DispoNOSLine.GetForecastQuantity(), 'The correction must not create or change forecast demand.');
        Assert.AreEqual(-1, DispoNOSLine."Plan Sales Quantity", 'Apply the signed correction once after the maximum.');
        AssertInventoryEquation(DispoNOSLine);
    end;

    /// <summary>
    /// Rebuilding accepts negative past corrections and preserves the existing completed-period discard rule.
    /// </summary>
    [Test]
    procedure NOSPlanRebuildAcceptsNegativePastCorrection()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PlanningSetup: Record "BET FN Planning Setup";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        PlanningSetup."NOS Keep Past Plan Values" := false;
        PlanningSetup.Modify();
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSHeader."Item No. Filter" := DispoNOSLine."Item No.";
        DispoNOSHeader.Modify();
        DispoNOSLine."Start Date" := CalcDate('<-1M-CM>', WorkDate());
        DispoNOSLine."End Date" := CalcDate('<CM>', DispoNOSLine."Start Date");
        DispoNOSLine."Correction Quantity" := -1;
        DispoNOSLine.Modify();

        DispoPlanNOSMgt.CreateDispoLinesNOS(DispoNOSHeader, false);

        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Correction Quantity", -1);
        Assert.IsTrue(DispoNOSLine.IsEmpty(), 'A completed-period correction must not be restored when past plan values are disabled.');
    end;

    /// <summary>
    /// Weekly refresh uses current and overdue sales before the maximum on the first calculation.
    /// </summary>
    [Test]
    procedure NOSPlanMaximumRefreshUsesWeeklySales()
    begin
        VerifyNOSPlanMaximumRefresh("Dispo NOS Period Type"::Week);
    end;

    /// <summary>
    /// Monthly refresh replaces stale sales inputs before calculating plan and inventory.
    /// </summary>
    [Test]
    procedure NOSPlanMaximumRefreshUsesMonthlySales()
    begin
        VerifyNOSPlanMaximumRefresh("Dispo NOS Period Type"::Month);
    end;

    /// <summary>
    /// Decade refresh shares the same maximum, matrix values and inventory equation.
    /// </summary>
    [Test]
    procedure NOSPlanMaximumRefreshUsesDecadeSales()
    begin
        VerifyNOSPlanMaximumRefresh("Dispo NOS Period Type"::Decade);
    end;

    local procedure VerifyNOSPlanMaximumRefresh(PeriodType: Enum "Dispo NOS Period Type")
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
        CurrentSalesLine: Record "Sales Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        PeriodNo: Integer;
        ExpectedSales: array[3] of Decimal;
        ExpectedPlan: array[3] of Decimal;
        ValueArray: array[100] of Decimal;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, PeriodType);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Planning Factor" := 2;
            DispoNOSLine."Ref. Depot Quantity" := 10;
            DispoNOSLine."Correction Quantity" := 3;
            DispoNOSLine."Actual Order Quantity" := 99;
            DispoNOSLine.Modify();
        end;
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSHeader."Start Date" - 1, 7);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', 0D, 3);
        CreateNOSSalesSource(CurrentSalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), 15);
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 15);
        ExpectedSales[2] := 25;
        ExpectedSales[3] := 15;
        ExpectedPlan[1] := 23;
        ExpectedPlan[2] := 28;
        ExpectedPlan[3] := 23;

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(ExpectedSales[PeriodNo], DispoNOSLine."Actual Order Quantity", 'Replace stale sales with the assigned period quantity before calculating.');
            Assert.AreEqual(10, DispoNOSLine."Plan Quantity Base", 'Do not add correction or sales to the unrounded forecast basis.');
            Assert.AreEqual(ExpectedPlan[PeriodNo], DispoNOSLine."Plan Sales Quantity", 'The first refresh must use the current sales quantity, not the old value of 99.');
            Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Keep a manual zero even when the new maximum raises demand.');
            if PeriodNo = 1 then begin
                Assert.AreEqual(0, DispoNOSLine."Init. Inventory", 'Without postings, historical opening inventory is zero.');
                Assert.AreEqual(0, DispoNOSLine."Closing Inventory", 'A historical plan of 23 cannot change posted stock.');
            end else
                AssertInventoryEquation(DispoNOSLine);
        end;
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(-28, DispoNOSLine."Closing Inventory", 'The current period consumes the plan of 28 once.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(-28, DispoNOSLine."Init. Inventory", 'Carry the current closing inventory into the future.');
        Assert.AreEqual(-51, DispoNOSLine."Closing Inventory", 'Do not additionally subtract either sales-order quantity.');
        InitializeMatrix(TempMatrix, DispoNOSLine);
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 28, 23, 51);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Base;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 20, 20, 40);

        CurrentSalesLine.Delete();
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(10, DispoNOSLine."Actual Order Quantity", 'After removing fifteen sales, keep only seven overdue and three undated.');
        Assert.AreEqual(23, DispoNOSLine."Plan Sales Quantity", 'A second refresh immediately returns to the larger factored forecast.');
        Assert.AreEqual(-23, DispoNOSLine."Closing Inventory", 'Replace the old demand instead of retaining the old maximum.');
        AssertInventoryEquation(DispoNOSLine);
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(15, DispoNOSLine."Actual Order Quantity", 'Future sales remain in their own period.');
        Assert.AreEqual(-23, DispoNOSLine."Init. Inventory", 'Carry the newly calculated current closing inventory forward.');
        Assert.AreEqual(-46, DispoNOSLine."Closing Inventory", 'Repeated refreshes share the same inventory equation.');
        AssertInventoryEquation(DispoNOSLine);
        WorkDate(PreviousWorkDate);
    end;

    local procedure VerifyNOSPlanMaximum(SalesBasis: Decimal; PlanningFactor: Decimal; OutstandingSales: Decimal; CorrectionQuantity: Decimal; ExpectedPlan: Decimal)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, PlanningFactor);
        DispoNOSLine."Average Sales Quantity" := SalesBasis;
        DispoNOSLine."Actual Order Quantity" := OutstandingSales;

        DispoNOSLine.Validate("Correction Quantity", CorrectionQuantity);
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSHeader."No.", DispoNOSLine."Line No.");

        Assert.AreEqual(SalesBasis, DispoNOSLine."Plan Quantity Base", 'Keep the unrounded basis separate from the correction.');
        Assert.AreEqual(SalesBasis * PlanningFactor, DispoNOSLine.GetForecastQuantity(), 'Apply the factor to forecast once, without sales or correction.');
        Assert.AreEqual(SalesBasis, DispoNOSLine."Average Sales Quantity", 'Never round or overwrite the average input.');
        Assert.AreEqual(PlanningFactor, DispoNOSLine."Planning Factor", 'Keep the entered factor unchanged.');
        Assert.AreEqual(OutstandingSales, DispoNOSLine."Actual Order Quantity", 'Never factor or round outstanding sales before comparison.');
        Assert.AreEqual(CorrectionQuantity, DispoNOSLine."Correction Quantity", 'Keep the entered decimal correction unchanged.');
        Assert.AreEqual(ExpectedPlan, DispoNOSLine."Plan Sales Quantity", 'Use the confirmed maximum and correction order with both rounding stages.');
        Assert.AreEqual(-ExpectedPlan, DispoNOSLine."Closing Inventory", 'Project exactly the stored whole-piece plan without adding sales twice.');
        AssertInventoryEquation(DispoNOSLine);
    end;

    /// <summary>
    /// Off hides both historical row types without changing the recent-average forecast.
    /// Completed-period forecast cells stay blank without changing stored plan values.
    /// </summary>
    [Test]
    procedure NOSPreviousYearOffHidesHistoricalRows()
    begin
        VerifyNOSPreviousYearMode(false, false);
    end;

    /// <summary>
    /// Display Only keeps historical detail and colour sums visible without calculation influence.
    /// Completed-period forecast cells stay blank without changing stored plan values.
    /// </summary>
    [Test]
    procedure NOSPreviousYearDisplayOnlyKeepsRecentAverage()
    begin
        VerifyNOSPreviousYearMode(false, true);
    end;

    /// <summary>
    /// Calculation averages each matching previous-year period with the unrounded recent average before the factor.
    /// Completed-period forecast cells stay blank and are excluded from the displayed forecast total.
    /// </summary>
    [Test]
    procedure NOSPreviousYearCalculationUsesMatchingPeriod()
    begin
        VerifyNOSPreviousYearMode(true, true);
    end;

    local procedure VerifyNOSPreviousYearMode(UsePreviousYear: Boolean; ShowHistory: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        PeriodNo: Integer;
        ExpectedHistoryRows: Integer;
        ExpectedBasis: Decimal;
        ExpectedPlan: Decimal;
        ValueArray: array[100] of Decimal;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        if UsePreviousYear then
            DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::"Display and Calculate")
        else
            if ShowHistory then
                DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::"Display Only")
            else
                DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::Off);
        DispoNOSHeader.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
            CalcDate('<-CM>', WorkDate()) - 1, -12);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Planning Factor" := 1.25;
            DispoNOSLine.Modify();
            CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
                CalcDate('<-1Y>', DispoNOSLine."Start Date"), -(6 + 4 * PeriodNo));
        end;

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            ExpectedBasis := 6;
            ExpectedPlan := 8;
            if UsePreviousYear then begin
                ExpectedBasis := 6 + 2 * PeriodNo;
                case PeriodNo of
                    1:
                        ExpectedPlan := 10;
                    2:
                        ExpectedPlan := 13;
                    3:
                        ExpectedPlan := 15;
                end;
            end;
            Assert.AreEqual(6, DispoNOSLine."Average Sales Quantity", 'Keep the independent recent average in every mode.');
            Assert.AreEqual(6 + 4 * PeriodNo, DispoNOSLine."Ref. Sales Quantity", 'Keep the matching previous-year actuals separate.');
            Assert.IsTrue(DispoNOSLine."Has Ref. Sales Entries", 'Matching previous-year postings must be distinguished from absence.');
            Assert.AreEqual(ExpectedBasis, DispoNOSLine."Plan Quantity Base", 'Apply the selected mode independently for each plan period.');
            Assert.AreEqual(ExpectedPlan, DispoNOSLine."Plan Sales Quantity", 'Apply the factor before whole-piece rounding.');
        end;
        DispoPlanNOSMgt.CreateTempNOSMatrix(DispoNOSHeader, TempMatrix, false, false);
        if ShowHistory then
            ExpectedHistoryRows := 1;
        TempMatrix.SetRange("Line Type", TempMatrix."Line Type"::Hist);
        Assert.AreEqual(ExpectedHistoryRows, TempMatrix.Count(), 'The mode controls the SKU history row.');
        TempMatrix.SetRange("Line Type", TempMatrix."Line Type"::ColourSummaryHist);
        Assert.AreEqual(ExpectedHistoryRows, TempMatrix.Count(), 'The mode also controls the colour-summary history row.');
        TempMatrix.SetRange("Line Type", TempMatrix."Line Type"::ActualSales);
        Assert.AreEqual(1, TempMatrix.Count(), 'Never hide current actuals with the previous-year mode.');
        TempMatrix.SetRange("Line Type", TempMatrix."Line Type"::ColourSummaryActualSales);
        Assert.AreEqual(1, TempMatrix.Count(), 'Keep current-actual colour sums visible.');
        TempMatrix.Reset();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Base;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        if UsePreviousYear then
            AssertMatrixValues(ValueArray, 0, 12.5, 15, 27.5)
        else
            AssertMatrixValues(ValueArray, 0, 7.5, 7.5, 15);
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Missing history keeps basis six, true net-zero gives three, and signed returns remain negative.
    /// </summary>
    [Test]
    procedure NOSPreviousYearMissingAndNetZeroRemainDistinct()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        ReferenceStart: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::"Display and Calculate");
        DispoNOSHeader.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
            CalcDate('<-CM>', WorkDate()) - 1, -12);
        ReferenceStart := CalcDate('<-1Y>', DispoNOSLine."Start Date");
        DispoNOSLine."Comparison Colour Code" := 'NOS-OLD';
        DispoNOSLine.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -5);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, 5);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'COMP', DispoNOSLine."Comparison Colour Code", '', ReferenceStart, -20);
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
            CalcDate('<-1Y>', DispoNOSLine."Start Date"), 4);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.IsFalse(DispoNOSLine."Has Ref. Sales Entries", 'No matching previous-year postings means missing history.');
        Assert.AreEqual(6, DispoNOSLine."Plan Quantity Base", 'Do not halve the recent average when history is missing.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.IsTrue(DispoNOSLine."Has Ref. Sales Entries", 'Offsetting sales and returns are present history.');
        Assert.AreEqual(0, DispoNOSLine."Ref. Sales Quantity", 'Do not replace a true own net-zero with comparison history.');
        Assert.AreEqual(3, DispoNOSLine."Plan Quantity Base", 'Average the true net-zero with recent average six.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(-4, DispoNOSLine."Ref. Sales Quantity", 'Keep the signed net return in previous-year actuals.');
        Assert.AreEqual(1, DispoNOSLine."Plan Quantity Base", 'Average negative history without premature rounding or clamping.');

        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Item No.", DispoNOSLine."Item No.");
        ItemLedgerEntry.SetRange("Posting Date", ReferenceStart, CalcDate('<CM>', ReferenceStart));
        ItemLedgerEntry.DeleteAll();
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.IsFalse(DispoNOSLine."Has Ref. Sales Entries", 'Recalculation clears a formerly present history marker.');
        Assert.AreEqual(0, DispoNOSLine."Ref. Sales Quantity", 'Do not retain a stale previous-year quantity.');
        Assert.AreEqual(6, DispoNOSLine."Plan Quantity Base", 'Return to the recent average once own and comparison history are absent.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Existing comparison-colour data supplies missing previous-year history and participates in the mean.
    /// </summary>
    [Test]
    procedure NOSPreviousYearComparisonProvidesMissingHistory()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::"Display and Calculate");
        DispoNOSHeader.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
            CalcDate('<-CM>', WorkDate()) - 1, -12);
        DispoNOSLine."Comparison Colour Code" := 'NOS-OLD';
        DispoNOSLine.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'COMP', DispoNOSLine."Comparison Colour Code", '',
            CalcDate('<-1Y>', DispoNOSLine."Start Date"), -10);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.IsTrue(DispoNOSLine."Has Ref. Sales Entries", 'A usable comparison period is present history.');
        Assert.AreEqual(10, DispoNOSLine."Ref. Sales Quantity", 'Use comparison data only when own history is absent.');
        Assert.AreEqual(6, DispoNOSLine."Average Sales Quantity", 'Keep the independent recent average from own sales.');
        Assert.AreEqual(8, DispoNOSLine."Plan Quantity Base", 'Average comparison history ten with recent average six.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Mode recalculation preserves manual zero orders, corrections and already processed periods.
    /// </summary>
    [Test]
    procedure NOSPreviousYearCalculationPreservesManualPlans()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        PeriodNo: Integer;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::"Display and Calculate");
        DispoNOSHeader.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
            CalcDate('<-CM>', WorkDate()) - 1, -12);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Planning Factor" := 1.25;
            DispoNOSLine."Automatic Plan Order" := PeriodNo <> 2;
            DispoNOSLine."Plan Order Processed" := PeriodNo = 3;
            if PeriodNo = 2 then
                DispoNOSLine."Correction Quantity" := 1;
            if PeriodNo = 3 then
                DispoNOSLine."Plan Order Quantity" := 7;
            DispoNOSLine.Modify();
            CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
                CalcDate('<-1Y>', DispoNOSLine."Start Date"), -10);
        end;

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Historical calculation must not refill an automatic completed period.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(8, DispoNOSLine."Plan Quantity Base", 'Keep the historical mean separate from the correction.');
        Assert.AreEqual(11, DispoNOSLine."Plan Sales Quantity", 'Add correction after rounding the factored historical mean.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Do not replace an explicitly manual zero order.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Preserve the manual order mode.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Do not refill a period that has already been ordered.');
        Assert.IsTrue(DispoNOSLine."Plan Order Processed", 'Preserve the permanent processed-period protection.');

        DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::Off);
        DispoNOSHeader.Modify();
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(6, DispoNOSLine."Plan Quantity Base", 'Switching off historical calculation restores the recent-average basis.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'A calculation-mode change must keep completed automatic proposals at zero.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(1, DispoNOSLine."Correction Quantity", 'Mode changes preserve manual corrections.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Mode changes preserve a manual zero order.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Mode changes preserve an already processed order.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Display Only is the safe default; new documents copy setup while existing overrides remain independent.
    /// </summary>
    [Test]
    procedure NOSPreviousYearSetupAppliesOnlyToNewDocuments()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        NewSetup: Record "BET FN Planning Setup";
        DispoNOSHeader: Record "Dispo NOS Header";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        NewSetup.Init();
        DispoNOSHeader.Init();
        Assert.AreEqual(0, Enum::"Dispo NOS Previous Year Mode"::"Display Only".AsInteger(), 'Preserve the legacy display-only ordinal.');
        Assert.AreEqual(1, Enum::"Dispo NOS Previous Year Mode"::Off.AsInteger(), 'Preserve the legacy off ordinal.');
        Assert.AreEqual(2, Enum::"Dispo NOS Previous Year Mode"::"Display and Calculate".AsInteger(), 'Preserve the legacy calculation ordinal.');
        Assert.AreEqual(NewSetup."NOS Previous Year Mode"::"Display Only", NewSetup."NOS Previous Year Mode", 'New setup defaults to display only.');
        Assert.AreEqual(DispoNOSHeader."Previous Year Mode"::"Display Only", DispoNOSHeader."Previous Year Mode", 'Zero-valued legacy documents retain display-only behaviour.');
        PlanningSetup.Validate("NOS Previous Year Mode", PlanningSetup."NOS Previous Year Mode"::"Display and Calculate");
        PlanningSetup.Modify();
        DispoNOSHeader."No." := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(DispoNOSHeader."No."));
        DispoNOSHeader.Insert(true);
        Assert.AreEqual(DispoNOSHeader."Previous Year Mode"::"Display and Calculate", DispoNOSHeader."Previous Year Mode", 'New documents copy the configured setup mode.');
        DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::Off);
        DispoNOSHeader.Modify();
        PlanningSetup.Validate("NOS Previous Year Mode", PlanningSetup."NOS Previous Year Mode"::"Display Only");
        PlanningSetup.Modify();
        DispoNOSHeader.Get(DispoNOSHeader."No.");
        Assert.AreEqual(DispoNOSHeader."Previous Year Mode"::Off, DispoNOSHeader."Previous Year Mode", 'A later setup change does not replace an existing document override.');
        DispoNOSHeader.Delete();
        DispoNOSHeader.Insert(true);
        Assert.AreEqual(DispoNOSHeader."Previous Year Mode"::"Display Only", DispoNOSHeader."Previous Year Mode", 'A newly inserted document receives the changed setup.');
    end;

    /// <summary>
    /// Group sales remain the default; only newly inserted documents copy changed transfer-demand setup.
    /// </summary>
    [Test]
    procedure NOSSupplyDemandSetupAppliesOnlyToNewDocuments()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        NewSetup: Record "BET FN Planning Setup";
        ExistingHeader: Record "Dispo NOS Header";
        NewHeader: Record "Dispo NOS Header";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        NewSetup.Init();
        ExistingHeader.Init();
        Assert.IsFalse(NewSetup."NOS Include Transfer Demand", 'New setup preserves group sales by default.');
        Assert.IsFalse(ExistingHeader."Include Transfer Demand", 'Legacy documents retain group sales.');
        PlanningSetup."NOS Include Transfer Demand" := false;
        PlanningSetup.Modify();
        ExistingHeader."No." := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(ExistingHeader."No."));
        ExistingHeader.Insert(true);
        PlanningSetup."NOS Include Transfer Demand" := true;
        PlanningSetup.Modify();
        NewHeader."No." := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(NewHeader."No."));
        NewHeader.Insert(true);
        Assert.IsTrue(NewHeader."Include Transfer Demand", 'A new document copies the enabled supplying-demand mode.');
        ExistingHeader.Get(ExistingHeader."No.");
        Assert.IsFalse(ExistingHeader."Include Transfer Demand", 'Enabling setup never changes an existing group-sales document.');
        PlanningSetup."NOS Include Transfer Demand" := false;
        PlanningSetup.Modify();
        NewHeader.Get(NewHeader."No.");
        Assert.IsTrue(NewHeader."Include Transfer Demand", 'Disabling setup never changes an existing supplying-demand document.');
        NewHeader.Delete();
        NewHeader.Insert(true);
        Assert.IsFalse(NewHeader."Include Transfer Demand", 'A later document copies the new group-sales default.');
    end;

    /// <summary>
    /// Explicit historical edits, including zero, are usable calculation data until the next complete refresh.
    /// </summary>
    [Test]
    procedure NOSPreviousYearManualHistoryParticipatesInCalculation()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::"Display and Calculate");
        DispoNOSHeader.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
            CalcDate('<-CM>', WorkDate()) - 1, -12);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.IsFalse(DispoNOSLine."Has Ref. Sales Entries", 'The fixture starts without historical data.');
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;

        DispoPlanNOSMgt.StoreValues(TempMatrix, 2, 0, DispoNOSLine."Start Date");

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.IsTrue(DispoNOSLine."Has Ref. Sales Entries", 'An explicitly entered zero is data rather than absence.');
        Assert.AreEqual(3, DispoNOSLine."Plan Quantity Base", 'Average the explicit zero with recent average six.');
        DispoPlanNOSMgt.StoreValues(TempMatrix, 2, 10, DispoNOSLine."Start Date");
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(8, DispoNOSLine."Plan Quantity Base", 'Average an explicit historical ten with recent average six.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// A handled historical zero is present custom data and retains its explicit calculation influence.
    /// </summary>
    [Test]
    procedure NOSPreviousYearHandledZeroRemainsPresent()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        Subscribers: Codeunit "NOS Dispo Planning ITest";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::"Display and Calculate");
        DispoNOSHeader.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
            CalcDate('<-CM>', WorkDate()) - 1, -12);
        Subscribers.ConfigureNOSDrilldownSubscribers('', 0, true);
        BindSubscription(Subscribers);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        UnbindSubscription(Subscribers);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.IsTrue(DispoNOSLine."Has Ref. Sales Entries", 'An explicitly handled zero must not be mistaken for missing history.');
        Assert.AreEqual(0, DispoNOSLine."Ref. Sales Quantity", 'Preserve the handled zero result.');
        Assert.AreEqual(3, DispoNOSLine."Plan Quantity Base", 'Average the explicit handled zero with recent average six.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Six completed periods are independent of visible columns; optional current actuals give an unrounded 39/7 average.
    /// </summary>
    [Test]
    procedure NOSAverageUsesCompletedPeriodsOutsideVisibleColumns()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        PeriodNo: Integer;
        MonthOffsetLbl: Label '<-%1M>', Locked = true, Comment = '%1 = number of completed months before the current period';
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Count Zero Periods", true);
        DispoNOSHeader.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        for PeriodNo := 1 to 6 do
            CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '',
                CalcDate(StrSubstNo(MonthOffsetLbl, PeriodNo), DispoNOSLine."Start Date"), -6);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -3);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate() + 1, -100);

        Assert.AreEqual(1, DispoNOSHeader."Periods Before", 'The fixture must display fewer past columns than the calculation window.');
        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Use all six completed periods, not just visible columns.');
        DispoNOSHeader.Validate("Include Current Period", true);
        DispoNOSHeader.Modify();
        Assert.AreEqual(39 / 7, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Current actuals are an additional equal-weight period without extrapolation or rounding.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Zero-period selection uses net period quantities, including offsetting returns and an empty current period.
    /// </summary>
    [Test]
    procedure NOSAverageCountsAndSkipsNetZeroPeriods()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(1, 9, 2026), -6);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(1, 8, 2026), -5);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(31, 8, 2026), 5);

        Assert.AreEqual(1, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Include all six completed periods, including net-zero and unposted periods.');
        DispoNOSHeader.Validate("Count Zero Periods", false);
        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Exclude a period whose shipments and returns cancel out.');
        DispoNOSHeader.Validate("Include Current Period", true);
        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Do not count an empty current period when zero periods are excluded.');
        DispoNOSHeader.Validate("Count Zero Periods", true);
        Assert.AreEqual(6 / 7, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'The current-period switch adds one period when zero periods count.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Posted customer returns retain their sign, including a negative net average.
    /// </summary>
    [Test]
    procedure NOSAveragePreservesSignedReturns()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(1, 8, 2026), -2);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(30, 9, 2026), 5);

        Assert.AreEqual(-1.5, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Two shipped minus five returned over two periods is a negative average.');
        DispoNOSHeader.Validate("Count Zero Periods", false);
        Assert.AreEqual(-1.5, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Negative periods are not zero periods.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Missing own and comparison history and an empty denominator yield zero while manual inputs remain intact.
    /// </summary>
    [Test]
    procedure NOSAverageMissingHistoryReturnsZero()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        Assert.AreEqual(0, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Missing history returns zero without an error.');
        DispoNOSLine."Comparison Colour Code" := 'NOS-COMP';
        Assert.AreEqual(0, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'An unused comparison colour does not invent a forecast.');
        DispoNOSHeader.Validate("Count Zero Periods", false);
        DispoNOSHeader.Modify();
        Assert.AreEqual(0, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'An empty denominator returns zero without division or an error.');
        DispoNOSLine."Planning Factor" := 2;
        DispoNOSLine."Correction Quantity" := 3;
        DispoNOSLine."Plan Order Quantity" := 7;
        DispoNOSLine.Modify();

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(0, DispoNOSLine."Average Sales Quantity", 'Persist the missing calculation basis as zero.');
        Assert.AreEqual(2, DispoNOSLine."Planning Factor", 'Missing history must not reset the planning factor.');
        Assert.AreEqual(3, DispoNOSLine."Correction Quantity", 'Missing history must not reset manual correction.');
        Assert.AreEqual(3, DispoNOSLine."Plan Sales Quantity", 'Missing history must not cause the correction to be multiplied by the factor.');
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Keep the manual plan order while recalculating the forecast.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Comparison data replaces the complete selected window only when no own posting lies inside that window.
    /// </summary>
    [Test]
    procedure NOSAverageComparisonColourUsesWholeWindow()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PlanningLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        ValueArray: array[100] of Decimal;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        DispoNOSHeader.Modify();
        DispoNOSLine."Comparison Colour Code" := 'NOS-COMP';
        PlanningLine.SetRange("Document No.", DispoNOSHeader."No.");
        PlanningLine.SetRange("Line Type", PlanningLine."Line Type"::SKU);
        PlanningLine.ModifyAll("Comparison Colour Code", DispoNOSLine."Comparison Colour Code");
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(31, 7, 2026), -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate() + 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Comparison Colour Code", '', DMY2Date(1, 8, 2026), -4);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'OTHER', DispoNOSLine."Comparison Colour Code", '', DMY2Date(1, 9, 2026), -8);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'OTHER', DispoNOSLine."Comparison Colour Code", '', WorkDate(), -3);

        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Use both completed comparison periods across variants, ignoring own out-of-window postings.');
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        PlanningLine.FindSet();
        repeat
            Assert.AreEqual(6, PlanningLine."Average Sales Quantity", 'Persist the selected comparison window in every plan period.');
        until PlanningLine.Next() = 0;
        DispoNOSHeader.Validate("Include Current Period", true);
        DispoNOSHeader.Modify();
        Assert.AreEqual(5, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Use the comparison colour consistently for all three selected periods through WorkDate.');
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        PlanningLine.FindSet();
        repeat
            Assert.AreEqual(5, PlanningLine."Average Sales Quantity", 'Recalculate the entire selected comparison window after including current actuals.');
        until PlanningLine.Next() = 0;
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 0, 0, 0);
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Existing own history prevents comparison data from filling individual empty periods.
    /// </summary>
    [Test]
    procedure NOSAverageNeverMixesOwnAndComparisonPeriods()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        DispoNOSLine."Comparison Colour Code" := 'NOS-COMP';
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(1, 9, 2026), -6);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Comparison Colour Code", '', DMY2Date(1, 8, 2026), -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Comparison Colour Code", '', DMY2Date(1, 9, 2026), -100);

        Assert.AreEqual(3, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'The empty August remains zero rather than taking comparison sales.');
        DispoNOSHeader.Validate("Count Zero Periods", false);
        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Exclude empty own periods without replacing them.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Offsetting own shipments and returns are real history, not a reason to use the comparison colour.
    /// </summary>
    [Test]
    procedure NOSAverageNetZeroDoesNotUseComparison()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSLine."Comparison Colour Code" := 'NOS-COMP';
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(1, 9, 2026), -5);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(30, 9, 2026), 5);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Comparison Colour Code", '', DMY2Date(1, 9, 2026), -100);

        Assert.AreEqual(0, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Existing zero-net postings block comparison replacement.');
        DispoNOSHeader.Validate("Count Zero Periods", false);
        Assert.AreEqual(0, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'An empty denominator after real net-zero periods still returns zero.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Own current postings affect source selection only when the current period is included.
    /// </summary>
    [Test]
    procedure NOSAverageCurrentPostingsControlComparison()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 1);
        DispoNOSLine."Comparison Colour Code" := 'NOS-COMP';
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Comparison Colour Code", '', DMY2Date(1, 9, 2026), -8);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -3);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate() + 1, -100);

        Assert.AreEqual(8, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Current own postings must not block comparison replacement for a completed-only window.');
        DispoNOSHeader.Validate("Include Current Period", true);
        Assert.AreEqual(1.5, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'An included own current posting selects own history for the entire window, without future postings or extrapolation.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// The average respects locations, SKU and colour while summing all customer head-establishment groups.
    /// </summary>
    [Test]
    procedure NOSAverageRespectsSKUAndLocationScope()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        OtherLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        OtherLocation: Record Location;
        OtherItem: Record Item;
        OtherVariant: Record "Item Variant";
        Customer: Record Customer;
        OtherCustomer: Record Customer;
        ItemLedgerEntry: Record "Item Ledger Entry";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        PostingDate: Date;
        VariantCode: Code[10];
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 1);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 2);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        LibraryWarehouse.CreateLocationWMS(OtherLocation, false, false, false, false, false);
        CreateHeadEstablishment(Customer);
        CreateHeadEstablishment(OtherCustomer);
        PostingDate := DMY2Date(1, 9, 2026);
        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.FindSet();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", PostingDate, -3);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", PostingDate, 1);
        LocationAssigned.Next();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, OtherCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", PostingDate, -4);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", OtherLocation.Code, PostingDate, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', PostingDate, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'OTHER', DispoNOSLine."Colour Code", LocationAssigned."Location Code", PostingDate, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", 'NOS-OTHER', LocationAssigned."Location Code", PostingDate, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", PostingDate, -100);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::"Positive Adjmt.";
        ItemLedgerEntry.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", PostingDate, -100);
        ItemLedgerEntry."Source Type" := ItemLedgerEntry."Source Type"::Vendor;
        ItemLedgerEntry.Modify();
        InventoryScenario.CreateItemWithSingleVariant(OtherItem, OtherVariant);
        OtherLine := DispoNOSLine;
        OtherLine."Item No." := OtherItem."No.";
        CreateNOSHistorySource(ItemLedgerEntry, OtherLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", PostingDate, -100);

        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, DispoNOSHeader.GetLocationFilter()), 'Sum net sales from both members and customer groups while excluding every distractor.');
        VariantCode := DispoNOSLine."Variant Code";
        DispoNOSLine."Variant Code" := '';
        Assert.AreEqual(106, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, DispoNOSHeader.GetLocationFilter()), 'Colour planning aggregates member variants rather than filtering for a blank variant.');
        DispoNOSLine."Variant Code" := VariantCode;
        SelectLocationGroup(DispoNOSHeader, '');
        Assert.AreEqual(206, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, DispoNOSHeader.GetLocationFilter()), 'Blank location selection includes both blank and unassigned locations without widening SKU or colour.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Projection persists the unrounded average, keeps both actual displays and protects manual and processed orders.
    /// </summary>
    [Test]
    procedure NOSAverageProjectionKeepsHistoryAndManualPlans()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        RecentItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        PeriodNo: Integer;
        ValueArray: array[100] of Decimal;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        DispoNOSHeader.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Planning Factor" := 1.2;
            DispoNOSLine."Automatic Plan Order" := PeriodNo <> 2;
            DispoNOSLine."Plan Order Processed" := PeriodNo = 3;
            if PeriodNo = 2 then
                DispoNOSLine."Plan Order Quantity" := 7;
            DispoNOSLine.Modify();
            CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', CalcDate('<-1Y>', DispoNOSLine."Start Date"), -99);
        end;
        CreateNOSHistorySource(RecentItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DMY2Date(1, 9, 2026), -4.8);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -99);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(2.4, DispoNOSLine."Average Sales Quantity", 'Every plan period uses the same independent calculation window.');
            Assert.AreEqual(99, DispoNOSLine."Ref. Sales Quantity", 'Do not overwrite previous-year actuals with the recent average.');
            Assert.AreEqual(2.4, DispoNOSLine."Plan Quantity Base", 'Keep the full average before applying the factor.');
            Assert.AreEqual(3, DispoNOSLine."Plan Sales Quantity", 'Multiply 2.4 by 1.2 before whole-piece rounding.');
        end;
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Whole-piece recalculation must not refill a completed automatic period.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Already processed periods must not be refilled.');
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 99, 99, 99, 297);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 4.8, 99, 0, 103.8);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        DispoNOSLine.Validate("Correction Quantity", 0.1);
        DispoNOSLine.Modify();
        Assert.AreEqual(2.4, DispoNOSLine."Average Sales Quantity", 'Manual correction keeps the stored unrounded average.');
        Assert.AreEqual(2.4, DispoNOSLine."Plan Quantity Base", 'Keep the average basis separate from the correction.');
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'A manual plan order survives correction recalculation.');
        RecentItemLedgerEntry.Quantity := -7.2;
        RecentItemLedgerEntry.Modify();
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(3.6, DispoNOSLine."Average Sales Quantity", 'A complete recalculation uses newly posted actual quantities.');
        Assert.AreEqual(0.1, DispoNOSLine."Correction Quantity", 'Recalculation preserves the manual correction.');
        Assert.AreEqual(1.2, DispoNOSLine."Planning Factor", 'Recalculation preserves the manual factor.');
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Recalculation preserves the manual order quantity.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Weekly calculation crosses the ISO-year boundary without shifting or duplicating completed weeks.
    /// </summary>
    [Test]
    procedure NOSAverageWeeklyYearBoundary()
    begin
        VerifyNOSAveragePeriodBoundaries(Enum::"Dispo NOS Period Type"::Week, DMY2Date(1, 1, 2027), DMY2Date(14, 12, 2026), DMY2Date(21, 12, 2026), DMY2Date(28, 12, 2026));
    end;

    /// <summary>
    /// Monthly calculation includes leap day and excludes the preceding month outside the window.
    /// </summary>
    [Test]
    procedure NOSAverageMonthlyLeapBoundary()
    begin
        VerifyNOSAveragePeriodBoundaries(Enum::"Dispo NOS Period Type"::Month, DMY2Date(1, 3, 2024), DMY2Date(1, 1, 2024), DMY2Date(1, 2, 2024), DMY2Date(1, 3, 2024));
    end;

    /// <summary>
    /// A February decade ends on leap day rather than assuming a fixed ten-day duration.
    /// </summary>
    [Test]
    procedure NOSAverageDecadeLeapBoundary()
    begin
        VerifyNOSAveragePeriodBoundaries(Enum::"Dispo NOS Period Type"::Decade, DMY2Date(1, 3, 2024), DMY2Date(11, 2, 2024), DMY2Date(21, 2, 2024), DMY2Date(1, 3, 2024));
    end;

    /// <summary>
    /// Year-end decades include December 31 exactly once and keep January current actuals optional.
    /// </summary>
    [Test]
    procedure NOSAverageDecadeYearBoundary()
    begin
        VerifyNOSAveragePeriodBoundaries(Enum::"Dispo NOS Period Type"::Decade, DMY2Date(1, 1, 2027), DMY2Date(11, 12, 2026), DMY2Date(21, 12, 2026), DMY2Date(1, 1, 2027));
    end;

    local procedure VerifyNOSAveragePeriodBoundaries(PeriodType: Enum "Dispo NOS Period Type"; CalculationWorkDate: Date; FirstPeriodStart: Date; SecondPeriodStart: Date; CurrentPeriodStart: Date)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, PeriodType);
        DispoNOSHeader.Validate("Calculation Periods", 2);
        WorkDate(CalculationWorkDate);
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', FirstPeriodStart - 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', FirstPeriodStart, -4);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', SecondPeriodStart - 1, -2);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', SecondPeriodStart, -8);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', CurrentPeriodStart - 1, 2);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', CurrentPeriodStart, -3);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate() + 1, -100);

        Assert.AreEqual(6, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Both completed periods net six, including their boundary dates exactly once.');
        DispoNOSHeader.Validate("Include Current Period", true);
        Assert.AreEqual(5, DispoPlanNOSMgt.CalcAverageSalesQuantity(DispoNOSHeader, DispoNOSLine, ''), 'Adding current actuals gives fifteen over three periods, capped at WorkDate.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Weekly actuals use their own posting periods and the work date, independently of the calculation switch.
    /// </summary>
    [Test]
    procedure NOSCurrentSalesUsesWeeklyPeriods()
    begin
        VerifyNOSCurrentSalesPeriods(Enum::"Dispo NOS Period Type"::Week);
    end;

    /// <summary>
    /// Monthly actuals include signed returns and keep raw fractions without a previous-year offset.
    /// </summary>
    [Test]
    procedure NOSCurrentSalesUsesMonthlyPeriods()
    begin
        VerifyNOSCurrentSalesPeriods(Enum::"Dispo NOS Period Type"::Month);
    end;

    /// <summary>
    /// Decade actuals respect both period boundaries and exclude postings after the work date.
    /// </summary>
    [Test]
    procedure NOSCurrentSalesUsesDecadePeriods()
    begin
        VerifyNOSCurrentSalesPeriods(Enum::"Dispo NOS Period Type"::Decade);
    end;

    /// <summary>
    /// Five direct sales plus four supplier transfers produce nine, while legacy group sales remain six.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSSupplyDemandCountsBoundaryOnce()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        BranchLocation: Record Location;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        SupplyingLocationCode: Code[10];
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSSupplyDemandFixture(DispoNOSHeader, DispoNOSLine, LocationGroup, SupplyingLocationCode, BranchLocation);
        CreateNOSHistoryCustomer(Customer, 'NOS-HQ');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            SupplyingLocationCode, WorkDate(), -5);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            BranchLocation.Code, WorkDate(), -1);
        CreateNOSSupplyTransfer(ItemLedgerEntry, DispoNOSLine, SupplyingLocationCode, BranchLocation.Code, WorkDate(), -4, false);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSSupplyTransfer(ItemLedgerEntry, DispoNOSLine, SupplyingLocationCode, BranchLocation.Code, WorkDate(), 4, true);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;
        AssignLocation(LocationGroup.Code, BranchLocation.Code);
        DispoNOSHeader."Include Transfer Demand" := false;
        DispoNOSHeader.Modify();

        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 6, 0, 6);

        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.SetRange("Location Code", BranchLocation.Code);
        LocationAssigned.DeleteAll(false);
        DispoNOSHeader."Include Transfer Demand" := true;
        DispoNOSHeader.Modify();
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 9, 0, 9);
        OpenNOSDetail(TempMatrix, 2, 9);
        WorkDate(PreviousWorkDate);
    end;

    local procedure CreateNOSSupplyDemandFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; var LocationGroup: Record "BET FN Location Group"; var SupplyingLocationCode: Code[10]; var BranchLocation: Record Location)
    var
        PlanningSetup: Record "BET FN Planning Setup";
        ItemVariant: Record "Item Variant";
        PeriodLine: Record "Dispo NOS Line";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        SupplyingLocationCode := GetSingleMember(LocationGroup.Code);
        LibraryWarehouse.CreateLocationWMS(BranchLocation, false, false, false, false, false);
        DispoNOSHeader."Include Transfer Demand" := true;
        DispoNOSHeader."Item No. Filter" := DispoNOSLine."Item No.";
        DispoNOSHeader."Location Group" := LocationGroup.Code;
        DispoNOSHeader.Modify();
        ItemVariant.Get(DispoNOSLine."Item No.", DispoNOSLine."Variant Code");
        PeriodLine.SetRange("Document No.", DispoNOSHeader."No.");
        PeriodLine.ModifyAll("Colour Code", ItemVariant."BET FN Colour");
        PeriodLine.ModifyAll("Planning Factor", 1);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
    end;

    local procedure CreateNOSSupplyTransfer(var ItemLedgerEntry: Record "Item Ledger Entry"; DispoNOSLine: Record "Dispo NOS Line"; FromLocationCode: Code[10]; ToLocationCode: Code[10]; PostingDate: Date; EntryQuantity: Decimal; IsReceipt: Boolean)
    var
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        DocumentNo: Code[20];
        LocationCode: Code[10];
    begin
        DocumentNo := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(DocumentNo));
        if IsReceipt then begin
            TransferReceiptHeader."No." := DocumentNo;
            TransferReceiptHeader."Transfer-from Code" := FromLocationCode;
            TransferReceiptHeader."Transfer-to Code" := ToLocationCode;
            TransferReceiptHeader.Insert(false);
            LocationCode := ToLocationCode;
        end else begin
            TransferShipmentHeader."No." := DocumentNo;
            TransferShipmentHeader."Transfer-from Code" := FromLocationCode;
            TransferShipmentHeader."Transfer-to Code" := ToLocationCode;
            TransferShipmentHeader.Insert(false);
            LocationCode := FromLocationCode;
        end;
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationCode, PostingDate, EntryQuantity);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Transfer;
        if IsReceipt then
            ItemLedgerEntry."Document Type" := ItemLedgerEntry."Document Type"::"Transfer Receipt"
        else
            ItemLedgerEntry."Document Type" := ItemLedgerEntry."Document Type"::"Transfer Shipment";
        ItemLedgerEntry."Document No." := DocumentNo;
        ItemLedgerEntry.Positive := EntryQuantity > 0;
        ItemLedgerEntry.Modify(false);
    end;

    local procedure VerifyNOSCurrentSalesPeriods(PeriodType: Enum "Dispo NOS Period Type")
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PastLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, PeriodType);
        CreateNOSHistoryCustomer(Customer, '');
        PastLine.Get(DispoNOSHeader."No.", 1);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        CreateNOSHistorySource(ItemLedgerEntry, PastLine, Customer."No.", PastLine."Variant Code", PastLine."Colour Code", '', PastLine."Start Date", -4);
        CreateNOSHistorySource(ItemLedgerEntry, PastLine, Customer."No.", PastLine."Variant Code", PastLine."Colour Code", '', PastLine."End Date", 1);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", -8);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -2);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), 1.5);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate() + 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, FutureLine, Customer."No.", FutureLine."Variant Code", FutureLine."Colour Code", '', FutureLine."Start Date", -200);
        CreateNOSHistorySource(ItemLedgerEntry, PastLine, Customer."No.", PastLine."Variant Code", PastLine."Colour Code", '', PastLine."Start Date" - 1, -1000);
        DispoNOSLine."Ref. Sales Quantity" := 99;
        DispoNOSLine."Plan Sales Quantity" := 77;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;

        Assert.IsFalse(DispoNOSHeader."Include Current Period", 'The calculation switch must be off for the first display check.');
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 3, 8.5, 0, 11.5);

        DispoNOSHeader.Validate("Include Current Period", true);
        DispoNOSHeader.Modify();
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 3, 8.5, 0, 11.5);

        WorkDate(WorkDate() + 1);
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 3, 108.5, 0, 111.5);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(99, DispoNOSLine."Ref. Sales Quantity", 'Displaying current actuals must not change previous-year history.');
        Assert.AreEqual(77, DispoNOSLine."Plan Sales Quantity", 'Displaying current actuals must not change the stored plan.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Current actuals and their physical detail keys share the location, variant, colour, type and work-date scope.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSCurrentSalesDetailsRespectScopeAndWorkDate()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        FirstCustomer: Record Customer;
        SecondCustomer: Record Customer;
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        NonmemberLocation: Record Location;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        CreateNOSHistoryCustomer(FirstCustomer, 'NOS-HQ-A');
        CreateNOSHistoryCustomer(SecondCustomer, 'NOS-HQ-B');
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 2);
        LibraryWarehouse.CreateLocationWMS(NonmemberLocation, false, false, false, false, false);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.FindSet();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", -10.5);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, SecondCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", WorkDate(), -4);
        ExpectNOSHistorySource(ItemLedgerEntry);
        LocationAssigned.Next();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", WorkDate(), 2);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", NonmemberLocation.Code, WorkDate(), -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", 'OTHER', DispoNOSLine."Colour Code", LocationAssigned."Location Code", WorkDate(), -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", 'OTHER', LocationAssigned."Location Code", WorkDate(), -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", WorkDate() + 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSHeader."Start Date" - 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", WorkDate(), -100);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Transfer;
        ItemLedgerEntry.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", WorkDate(), -100);
        ItemLedgerEntry."Source Type" := ItemLedgerEntry."Source Type"::Vendor;
        ItemLedgerEntry.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", WorkDate(), -100);
        ItemLedgerEntry."Item No." := 'OTHER';
        ItemLedgerEntry.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;

        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 12.5, 0, 12.5);
        OpenNOSDetail(TempMatrix, 2, 12.5);
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Colour summaries equal their planned variants and drill down to each physical posting exactly once.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSCurrentSalesColourSummaryMatchesVariants()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        SecondLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        OtherVariant: Record "Item Variant";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
        PeriodNo: Integer;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        CreateNOSHistoryCustomer(Customer, '');
        LibraryInventory.CreateItemVariant(OtherVariant, DispoNOSLine."Item No.");
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            SecondLine := DispoNOSLine;
            SecondLine."Line No." := 100 + PeriodNo;
            SecondLine."Variant Code" := OtherVariant.Code;
            SecondLine.Insert();
        end;
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -2);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), 0.75);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", OtherVariant.Code, DispoNOSLine."Colour Code", '', WorkDate(), -3.75);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'UNPLANNED', DispoNOSLine."Colour Code", '', WorkDate(), -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", OtherVariant.Code, 'OTHER', '', WorkDate(), -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", OtherVariant.Code, DispoNOSLine."Colour Code", '', WorkDate() + 1, -100);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;

        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 1.25, 0, 1.25);
        TempMatrix."Variant Code" := OtherVariant.Code;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 3.75, 0, 3.75);
        TempMatrix."Variant Code" := '';
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummaryActualSales;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 5, 0, 5);
        OpenNOSDetail(TempMatrix, 2, 5);

        DispoPlanNOSMgt.CreateTempNOSMatrix(DispoNOSHeader, TempMatrix, false, false);
        TempMatrix.SetRange("Line Type", TempMatrix."Line Type"::ActualSales);
        Assert.AreEqual(2, TempMatrix.Count(), 'Each planned variant must have its own current-actuals row.');
        TempMatrix.SetRange("Line Type", TempMatrix."Line Type"::ColourSummaryActualSales);
        Assert.AreEqual(1, TempMatrix.Count(), 'Each colour must have exactly one current-actuals summary.');
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Colour planning includes all variants of the selected colour without counting another colour.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSCurrentSalesColourPlanningIncludesMemberVariants()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        AllLines: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        CreateNOSHistoryCustomer(Customer, '');
        DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemColour;
        DispoNOSHeader.Modify();
        AllLines.SetRange("Document No.", DispoNOSHeader."No.");
        AllLines.ModifyAll("Variant Code", '');
        DispoNOSLine."Variant Code" := '';
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'FIRST', DispoNOSLine."Colour Code", '', WorkDate(), -2);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'SECOND', DispoNOSLine."Colour Code", '', WorkDate(), -3);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'SECOND', 'OTHER', '', WorkDate(), -100);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;

        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 5, 0, 5);
        OpenNOSDetail(TempMatrix, 2, 5);
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Zero current net sales stay zero even when comparison-colour sales and previous-year history exist.
    /// </summary>
    [Test]
    procedure NOSCurrentSalesNeverUsesComparisonColour()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        CreateNOSHistoryCustomer(Customer, '');
        DispoNOSLine."Comparison Colour Code" := 'NOS-OLD';
        DispoNOSLine."Ref. Sales Quantity" := 99;
        DispoNOSLine.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -2);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), 2);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'COMP', DispoNOSLine."Comparison Colour Code", '', WorkDate(), -100);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;

        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 0, 0, 0);
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// Variant and colour-summary actuals are present and readonly; future cells remain blank and do not navigate.
    /// </summary>
    [Test]
    procedure NOSCurrentSalesMatrixShowsReadOnlyRows()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        MatrixPage: Page "Dispo NOS Matrix";
        MatrixTest: TestPage "Dispo NOS Matrix";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        CreateNOSHistoryCustomer(Customer, '');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -5);
        CreateNOSHistorySource(ItemLedgerEntry, FutureLine, Customer."No.", FutureLine."Variant Code", FutureLine."Colour Code", '', FutureLine."Start Date", -100);
        MatrixPage.SetParameters(DispoNOSHeader."No.");
        MatrixTest.Trap();
        MatrixPage.Run();
        MatrixTest.Filter.SetFilter("Line Type", Format(TempMatrix."Line Type"::ActualSales));

        Assert.IsTrue(MatrixTest.First(), 'Current actuals must be shown even when current-period calculation is off.');
        MatrixTest.ValueArray_2.AssertEquals(5);
        Assert.IsFalse(MatrixTest.ValueArray_2.Editable(), 'Current actuals must not be editable.');
        Assert.IsTrue(MatrixTest.ValueArray_2.Enabled(), 'Current actuals must allow their physical drilldown.');
        Assert.AreEqual('', MatrixTest.ValueArray_3.Value(), 'A future actuals cell must be blank, not zero.');
        MatrixTest.ValueArray_3.Drilldown();
        MatrixTest.Filter.SetFilter("Line Type", Format(TempMatrix."Line Type"::ColourSummaryActualSales));
        Assert.IsTrue(MatrixTest.First(), 'The current-actuals colour summary must be present.');
        MatrixTest.ValueArray_2.AssertEquals(5);
        Assert.IsFalse(MatrixTest.ValueArray_2.Editable(), 'Current-actuals summaries must not be editable.');
        Assert.AreEqual('', MatrixTest.ValueArray_3.Value(), 'A future summary cell must also be blank.');
        MatrixTest.ValueArray_3.Drilldown();
        MatrixTest.Close();
        WorkDate(PreviousWorkDate);
    end;

    /// <summary>
    /// A stale current-actuals cell refuses navigation rather than presenting a different physical total.
    /// </summary>
    [Test]
    procedure NOSCurrentSalesDetailsRejectStaleValue()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        CreateNOSCurrentSalesFixture(DispoNOSHeader, DispoNOSLine, Enum::"Dispo NOS Period Type"::Month);
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -5);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        Assert.AreEqual(5, ValueArray[2], 'The displayed value must precede the additional posting.');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -1);

        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 2, DispoNOSLine."Start Date", DispoNOSLine."End Date", ValueArray[2]);
        Assert.ExpectedError('current source records do not explain this matrix cell exactly');
        WorkDate(PreviousWorkDate);
    end;

    local procedure CreateNOSCurrentSalesFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; PeriodType: Enum "Dispo NOS Period Type")
    var
        StartDates: array[3] of Date;
        EndDates: array[3] of Date;
        PeriodNo: Integer;
    begin
        WorkDate(DMY2Date(15, 10, 2026));
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        case PeriodType of
            PeriodType::Week:
                begin
                    StartDates[1] := DMY2Date(5, 10, 2026);
                    StartDates[2] := DMY2Date(12, 10, 2026);
                    StartDates[3] := DMY2Date(19, 10, 2026);
                    EndDates[1] := DMY2Date(11, 10, 2026);
                    EndDates[2] := DMY2Date(18, 10, 2026);
                    EndDates[3] := DMY2Date(25, 10, 2026);
                end;
            PeriodType::Month:
                begin
                    StartDates[1] := DMY2Date(1, 9, 2026);
                    StartDates[2] := DMY2Date(1, 10, 2026);
                    StartDates[3] := DMY2Date(1, 11, 2026);
                    EndDates[1] := DMY2Date(30, 9, 2026);
                    EndDates[2] := DMY2Date(31, 10, 2026);
                    EndDates[3] := DMY2Date(30, 11, 2026);
                end;
            PeriodType::Decade:
                begin
                    StartDates[1] := DMY2Date(1, 10, 2026);
                    StartDates[2] := DMY2Date(11, 10, 2026);
                    StartDates[3] := DMY2Date(21, 10, 2026);
                    EndDates[1] := DMY2Date(10, 10, 2026);
                    EndDates[2] := DMY2Date(20, 10, 2026);
                    EndDates[3] := DMY2Date(31, 10, 2026);
                end;
        end;
        DispoNOSHeader."NOS Period Type" := PeriodType;
        DispoNOSHeader."Start Date" := StartDates[1];
        DispoNOSHeader."End Date" := EndDates[3];
        DispoNOSHeader."Periods Before" := 1;
        DispoNOSHeader."Periods After" := 1;
        DispoNOSHeader.Validate("Calculation Periods", 6);
        DispoNOSHeader.Validate("Include Current Period", false);
        DispoNOSHeader.Validate("Count Zero Periods", true);
        DispoNOSHeader.Modify();
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine."Line No." := PeriodNo;
            DispoNOSLine."Period No." := PeriodNo;
            DispoNOSLine."Start Date" := StartDates[PeriodNo];
            DispoNOSLine."End Date" := EndDates[PeriodNo];
            if PeriodNo = 1 then
                DispoNOSLine.Modify()
            else
                DispoNOSLine.Insert();
        end;
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
    end;

    /// <summary>
    /// New and legacy setup defaults initialize once to six completed periods, current off and zero periods included.
    /// </summary>
    [Test]
    procedure NOSCalculationDefaultsInitializeOnce()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        NewSetupIndex: Integer;
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        PlanningSetup.FindLast();
        NewSetupIndex := PlanningSetup.Index + 1;
        PlanningSetup.Init();
        PlanningSetup.Index := NewSetupIndex;
        PlanningSetup.Insert(true);
        Assert.AreEqual(6, PlanningSetup."NOS Calculation Periods", 'New setup defaults to six completed periods.');
        Assert.IsFalse(PlanningSetup."NOS Include Current Period", 'Do not include the current period by default.');
        Assert.IsTrue(PlanningSetup."NOS Count Zero Periods", 'Include zero periods by default.');

        PlanningSetup."NOS Calc. Params. Initialized" := false;
        PlanningSetup."NOS Calculation Periods" := 0;
        PlanningSetup."NOS Include Current Period" := true;
        PlanningSetup."NOS Count Zero Periods" := false;
        Assert.IsTrue(PlanningSetup.InitializeNOSCalculationParameters(), 'Initialize legacy setup values on first use.');
        Assert.AreEqual(6, PlanningSetup."NOS Calculation Periods", 'Legacy setup receives the same six-period default.');
        Assert.IsFalse(PlanningSetup."NOS Include Current Period", 'Legacy setup starts without the current period.');
        Assert.IsTrue(PlanningSetup."NOS Count Zero Periods", 'Legacy setup must include zero periods despite the old Boolean value.');

        PlanningSetup.Validate("NOS Calculation Periods", 35);
        PlanningSetup.Validate("NOS Include Current Period", true);
        PlanningSetup.Validate("NOS Count Zero Periods", false);
        Assert.IsFalse(PlanningSetup.InitializeNOSCalculationParameters(), 'Initialization must be idempotent.');
        Assert.AreEqual(35, PlanningSetup."NOS Calculation Periods", 'Keep a configured calculation horizon.');
        Assert.IsTrue(PlanningSetup."NOS Include Current Period", 'Keep an explicitly enabled current period.');
        Assert.IsFalse(PlanningSetup."NOS Count Zero Periods", 'An explicit false must not be mistaken for an uninitialized value.');
    end;

    /// <summary>
    /// Creating a NOS document uses legacy defaults without modifying the saved planning setup.
    /// </summary>
    [Test]
    procedure NOSCalculationHeaderDoesNotModifySetup()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        DispoNOSHeader: Record "Dispo NOS Header";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        PlanningSetup."NOS Calc. Params. Initialized" := false;
        PlanningSetup."NOS Calculation Periods" := 0;
        PlanningSetup."NOS Include Current Period" := true;
        PlanningSetup."NOS Count Zero Periods" := false;
        PlanningSetup.Modify();

        DispoNOSHeader."No." := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(DispoNOSHeader."No."));
        DispoNOSHeader.Insert(true);

        Assert.AreEqual(6, DispoNOSHeader."Calculation Periods", 'New documents receive six completed periods from legacy defaults.');
        Assert.IsFalse(DispoNOSHeader."Include Current Period", 'Legacy defaults exclude the current period.');
        Assert.IsTrue(DispoNOSHeader."Count Zero Periods", 'Legacy defaults include zero periods.');
        PlanningSetup.Get(0);
        Assert.IsFalse(PlanningSetup."NOS Calc. Params. Initialized", 'Creating a document must not initialize the saved setup.');
        Assert.AreEqual(0, PlanningSetup."NOS Calculation Periods", 'Creating a document must not change the saved horizon.');
        Assert.IsTrue(PlanningSetup."NOS Include Current Period", 'Creating a document must not change the saved current-period setting.');
        Assert.IsFalse(PlanningSetup."NOS Count Zero Periods", 'Creating a document must not change the saved zero-period setting.');
    end;

    /// <summary>
    /// Opening setup displays legacy defaults without saving and preserves subsequent user changes.
    /// </summary>
    [Test]
    procedure NOSCalculationSetupPageInitializesLegacyDefaults()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        PlanningSetupPage: TestPage "BET FN Planning Setup";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        PlanningSetup."NOS Calc. Params. Initialized" := false;
        PlanningSetup."NOS Calculation Periods" := 0;
        PlanningSetup."NOS Include Current Period" := true;
        PlanningSetup."NOS Count Zero Periods" := false;
        PlanningSetup.Modify();

        PlanningSetupPage.OpenEdit();
        PlanningSetupPage."NOS Calculation Periods".AssertEquals(6);
        PlanningSetupPage."NOS Include Current Period".AssertEquals(false);
        PlanningSetupPage."NOS Count Zero Periods".AssertEquals(true);
        PlanningSetupPage.Close();

        PlanningSetup.Get(0);
        Assert.IsFalse(PlanningSetup."NOS Calc. Params. Initialized", 'Opening setup must not persist the initial defaults.');
        Assert.AreEqual(0, PlanningSetup."NOS Calculation Periods", 'Opening setup must not change the saved horizon.');
        Assert.IsTrue(PlanningSetup."NOS Include Current Period", 'Opening setup must not change the saved current-period setting.');
        Assert.IsFalse(PlanningSetup."NOS Count Zero Periods", 'Opening setup must not change the saved zero-period setting.');
        PlanningSetup.Validate("NOS Calculation Periods", 10);
        PlanningSetup.Validate("NOS Include Current Period", true);
        PlanningSetup.Validate("NOS Count Zero Periods", false);
        PlanningSetup.Modify();

        PlanningSetupPage.OpenEdit();
        PlanningSetupPage.Close();

        PlanningSetup.Get(0);
        Assert.AreEqual(10, PlanningSetup."NOS Calculation Periods", 'Reopening setup must preserve the configured horizon.');
        Assert.IsTrue(PlanningSetup."NOS Include Current Period", 'Reopening setup must preserve an enabled current period.');
        Assert.IsFalse(PlanningSetup."NOS Count Zero Periods", 'Reopening setup must preserve an explicitly disabled zero-period setting.');
    end;

    /// <summary>
    /// Setup permits one to 36 completed periods, or at most 35 when the current period is included.
    /// </summary>
    [Test]
    procedure NOSCalculationSetupEnforcesPeriodLimit()
    var
        PlanningSetup: Record "BET FN Planning Setup";
    begin
        PlanningSetup.Init();
        PlanningSetup.InitializeNOSCalculationParameters();
        PlanningSetup.Validate("NOS Calculation Periods", 1);
        PlanningSetup.Validate("NOS Calculation Periods", 36);
        Assert.AreEqual(36, PlanningSetup."NOS Calculation Periods", 'Allow all 36 completed periods when the current period is excluded.');
        asserterror PlanningSetup.Validate("NOS Include Current Period", true);
        Assert.ExpectedError('36 periods in total');

        PlanningSetup."NOS Calculation Periods" := 35;
        PlanningSetup.Validate("NOS Include Current Period", true);
        PlanningSetup.Validate("NOS Calculation Periods", 35);
        asserterror PlanningSetup.Validate("NOS Calculation Periods", 36);
        Assert.ExpectedError('36 periods in total');

        PlanningSetup."NOS Include Current Period" := false;
        PlanningSetup."NOS Calculation Periods" := 6;
        asserterror PlanningSetup.Validate("NOS Calculation Periods", 0);
        Assert.ExpectedError('Enter between 1 and 36 completed calculation periods.');
        PlanningSetup."NOS Calculation Periods" := 6;
        asserterror PlanningSetup.Validate("NOS Calculation Periods", -1);
        Assert.ExpectedError('Enter between 1 and 36 completed calculation periods.');
        PlanningSetup."NOS Calculation Periods" := 6;
        asserterror PlanningSetup.Validate("NOS Calculation Periods", 37);
        Assert.ExpectedError('Enter between 1 and 36 completed calculation periods.');
    end;

    /// <summary>
    /// Header validation enforces the same 36-period total in both field-validation orders.
    /// </summary>
    [Test]
    procedure NOSCalculationHeaderEnforcesPeriodLimit()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
    begin
        DispoNOSHeader.Init();
        DispoNOSHeader."Calc. Params. Initialized" := true;
        DispoNOSHeader.Validate("Calculation Periods", 1);
        DispoNOSHeader.Validate("Calculation Periods", 36);
        Assert.AreEqual(36, DispoNOSHeader."Calculation Periods", 'Allow 36 completed periods independently of the visible horizon.');
        asserterror DispoNOSHeader.Validate("Include Current Period", true);
        Assert.ExpectedError('36 periods in total');

        DispoNOSHeader."Calculation Periods" := 35;
        DispoNOSHeader.Validate("Include Current Period", true);
        DispoNOSHeader.Validate("Calculation Periods", 35);
        asserterror DispoNOSHeader.Validate("Calculation Periods", 36);
        Assert.ExpectedError('36 periods in total');

        DispoNOSHeader."Include Current Period" := false;
        DispoNOSHeader."Calculation Periods" := 6;
        asserterror DispoNOSHeader.Validate("Calculation Periods", 0);
        Assert.ExpectedError('Enter between 1 and 36 completed calculation periods.');
        DispoNOSHeader."Calculation Periods" := 6;
        asserterror DispoNOSHeader.Validate("Calculation Periods", -1);
        Assert.ExpectedError('Enter between 1 and 36 completed calculation periods.');
        DispoNOSHeader."Calculation Periods" := 6;
        asserterror DispoNOSHeader.Validate("Calculation Periods", 37);
        Assert.ExpectedError('Enter between 1 and 36 completed calculation periods.');
    end;

    /// <summary>
    /// New documents copy current setup, while later setup changes leave existing document parameters unchanged.
    /// </summary>
    [Test]
    procedure NOSNewDocumentCopiesCalculationSetup()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        PlanningSetup.Validate("NOS Calculation Periods", 12);
        PlanningSetup.Validate("NOS Include Current Period", true);
        PlanningSetup.Validate("NOS Count Zero Periods", false);
        PlanningSetup.Modify();
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine.Delete();
        DispoNOSHeader.Delete();

        DispoNOSHeader.Insert(true);

        DispoNOSHeader.Get(DispoNOSHeader."No.");
        Assert.IsTrue(DispoNOSHeader."Calc. Params. Initialized", 'New documents receive their parameters during insert.');
        Assert.AreEqual(12, DispoNOSHeader."Calculation Periods", 'Copy the configured horizon rather than the visible period count.');
        Assert.IsTrue(DispoNOSHeader."Include Current Period", 'Copy the configured current-period setting.');
        Assert.IsFalse(DispoNOSHeader."Count Zero Periods", 'Copy an explicitly disabled zero-period setting.');
        PlanningSetup.Validate("NOS Calculation Periods", 3);
        PlanningSetup.Validate("NOS Include Current Period", false);
        PlanningSetup.Validate("NOS Count Zero Periods", true);
        PlanningSetup.Modify();
        DispoNOSHeader.Get(DispoNOSHeader."No.");
        Assert.AreEqual(12, DispoNOSHeader."Calculation Periods", 'Changing setup must not rewrite existing documents.');
        Assert.IsTrue(DispoNOSHeader."Include Current Period", 'Existing current-period selection remains unchanged.');
        Assert.IsFalse(DispoNOSHeader."Count Zero Periods", 'Existing zero-period selection remains unchanged.');

        DispoNOSHeader.Delete();
        DispoNOSHeader.Insert(true);
        Assert.AreEqual(3, DispoNOSHeader."Calculation Periods", 'A newly inserted document receives the changed setup.');
        Assert.IsFalse(DispoNOSHeader."Include Current Period", 'New documents use the changed current-period default.');
        Assert.IsTrue(DispoNOSHeader."Count Zero Periods", 'New documents use the changed zero-period default.');
    end;

    /// <summary>
    /// First manual edits initialize the remaining parameters without replacing the value just entered.
    /// </summary>
    [Test]
    procedure NOSCalculationFirstEditPreservesEnteredValues()
    var
        PlanningSetup: Record "BET FN Planning Setup";
        DispoNOSHeader: Record "Dispo NOS Header";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        PlanningSetup.Validate("NOS Calculation Periods", 12);
        PlanningSetup.Validate("NOS Include Current Period", true);
        PlanningSetup.Validate("NOS Count Zero Periods", false);
        PlanningSetup.Modify();

        DispoNOSHeader.Init();
        DispoNOSHeader.Validate("Calculation Periods", 5);
        Assert.AreEqual(5, DispoNOSHeader."Calculation Periods", 'Preserve the first entered horizon instead of copying twelve over it.');
        Assert.IsTrue(DispoNOSHeader."Include Current Period", 'Initialize the remaining setting from setup.');
        Assert.IsFalse(DispoNOSHeader."Count Zero Periods", 'Initialize an explicitly disabled setup setting.');
        Assert.IsTrue(DispoNOSHeader."Calc. Params. Initialized", 'A manual override initializes the document as well.');

        DispoNOSHeader.Init();
        DispoNOSHeader.Validate("Include Current Period", false);
        Assert.AreEqual(12, DispoNOSHeader."Calculation Periods", 'Initialize the horizon when the current-period switch is edited first.');
        Assert.IsFalse(DispoNOSHeader."Include Current Period", 'Preserve the entered false rather than the setup true.');

        DispoNOSHeader.Init();
        DispoNOSHeader.Validate("Count Zero Periods", true);
        Assert.AreEqual(12, DispoNOSHeader."Calculation Periods", 'Initialize the horizon when zero-period handling is edited first.');
        Assert.IsTrue(DispoNOSHeader."Include Current Period", 'Initialize the current-period setting from setup.');
        Assert.IsTrue(DispoNOSHeader."Count Zero Periods", 'Preserve the entered true rather than the setup false.');
    end;

    /// <summary>
    /// Weekly refresh initializes only the selected legacy document and preserves overrides and manual planning values.
    /// Rebuilt averages follow the saved window and zero-period rules.
    /// The legacy display-only mode and subsequent document override survive setup changes and refresh.
    /// </summary>
    [Test]
    procedure NOSCalculationParametersSurviveWeeklyRefresh()
    begin
        VerifyNOSCalculationParametersAfterRefresh("Dispo NOS Period Type"::Week);
    end;

    /// <summary>
    /// Monthly refresh keeps calculation parameters independent of visible columns and later setup changes.
    /// Rebuilt averages follow the saved window and zero-period rules.
    /// The legacy display-only mode and subsequent document override survive setup changes and refresh.
    /// </summary>
    [Test]
    procedure NOSCalculationParametersSurviveMonthlyRefresh()
    begin
        VerifyNOSCalculationParametersAfterRefresh("Dispo NOS Period Type"::Month);
    end;

    /// <summary>
    /// Decade refresh initializes legacy settings once and preserves them after release and setup changes.
    /// Rebuilt averages follow the saved window and zero-period rules.
    /// The legacy display-only mode and subsequent document override survive setup changes and refresh.
    /// </summary>
    [Test]
    procedure NOSCalculationParametersSurviveDecadeRefresh()
    begin
        VerifyNOSCalculationParametersAfterRefresh("Dispo NOS Period Type"::Decade);
    end;

    local procedure VerifyNOSCalculationParametersAfterRefresh(PeriodType: Enum "Dispo NOS Period Type")
    var
        PlanningSetup: Record "BET FN Planning Setup";
        DispoNOSHeader: Record "Dispo NOS Header";
        OtherHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        OtherLine: Record "Dispo NOS Line";
        ItemVariant: Record "Item Variant";
        ColoursAssigned: Record "BET FN Colours Assigned";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ManualValueDate: Date;
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        PlanningSetup.Validate("NOS Calculation Periods", 12);
        PlanningSetup.Validate("NOS Include Current Period", true);
        PlanningSetup.Validate("NOS Count Zero Periods", false);
        PlanningSetup.Validate("NOS Previous Year Mode", PlanningSetup."NOS Previous Year Mode"::"Display and Calculate");
        PlanningSetup.Modify();
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        CreateFixture(OtherHeader, OtherLine, 1);
        ItemVariant.Get(DispoNOSLine."Item No.", DispoNOSLine."Variant Code");
        ColoursAssigned.SetRange("Item No.", ItemVariant."Item No.");
        ColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
        ColoursAssigned.FindFirst();
        ColoursAssigned.NOS := true;
        ColoursAssigned.Modify();
        CreateNOSHistoryCustomer(Customer, '');
        DispoNOSLine."Colour Code" := ItemVariant."BET FN Colour";
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", ItemVariant.Code, ItemVariant."BET FN Colour", '', WorkDate(), -6);
        DispoNOSHeader."Item No. Filter" := ItemVariant."Item No.";
        DispoNOSHeader."Colour Filter" := ItemVariant."BET FN Colour";
        DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemVariant;
        DispoNOSHeader."NOS Period Type" := PeriodType;
        DispoNOSHeader."Calculation Periods" := 0;
        DispoNOSHeader."Periods Before" := 1;
        DispoNOSHeader."Periods After" := 1;
        DispoNOSHeader.Modify();
        Assert.IsFalse(DispoNOSHeader."Calc. Params. Initialized", 'The legacy fixture must not run the new-document insert trigger.');

        DispoPlanNOSMgt.RefreshDocument(DispoNOSHeader);

        DispoNOSHeader.Get(DispoNOSHeader."No.");
        Assert.IsTrue(DispoNOSHeader."Calc. Params. Initialized", 'The first refresh must persist the parameter snapshot.');
        Assert.AreEqual(12, DispoNOSHeader."Calculation Periods", 'Twelve calculation periods must remain independent of one visible past period.');
        Assert.IsTrue(DispoNOSHeader."Include Current Period", 'The first refresh copies the current-period setting.');
        Assert.IsFalse(DispoNOSHeader."Count Zero Periods", 'The first refresh copies an explicitly disabled zero-period setting.');
        Assert.AreEqual(DispoNOSHeader."Previous Year Mode"::"Display Only", DispoNOSHeader."Previous Year Mode", 'Refreshing a legacy document retains its safe display-only mode.');
        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        Assert.AreEqual(3, DispoNOSLine.Count(), 'Calculation parameters must not enlarge the three visible periods.');
        DispoNOSLine.SetFilter("Start Date", '<=%1', WorkDate());
        DispoNOSLine.SetFilter("End Date", '>=%1', WorkDate());
        DispoNOSLine.FindFirst();
        Assert.AreEqual(6, DispoNOSLine."Average Sales Quantity", 'The first refresh uses current actuals and excludes the twelve empty completed periods.');
        ManualValueDate := DispoNOSLine."Start Date";
        DispoNOSLine.Validate("Correction Quantity", 4);
        DispoNOSLine.Validate("Plan Order Quantity", 7);
        DispoNOSLine.Modify();
        DispoNOSHeader.Validate("Calculation Periods", 35);
        DispoNOSHeader.Validate("Count Zero Periods", true);
        DispoNOSHeader.Validate("Previous Year Mode", DispoNOSHeader."Previous Year Mode"::Off);
        DispoNOSHeader.Status := DispoNOSHeader.Status::Released;
        DispoNOSHeader.Modify();
        PlanningSetup.Validate("NOS Calculation Periods", 8);
        PlanningSetup.Validate("NOS Include Current Period", false);
        PlanningSetup.Validate("NOS Previous Year Mode", PlanningSetup."NOS Previous Year Mode"::"Display Only");
        PlanningSetup.Modify();

        DispoPlanNOSMgt.RefreshDocument(DispoNOSHeader);

        DispoNOSHeader.Get(DispoNOSHeader."No.");
        Assert.AreEqual(35, DispoNOSHeader."Calculation Periods", 'A released refresh must keep the overridden horizon after setup changes.');
        Assert.IsTrue(DispoNOSHeader."Include Current Period", 'A released refresh must keep the document switch rather than the changed setup.');
        Assert.IsTrue(DispoNOSHeader."Count Zero Periods", 'A released refresh must preserve the document zero-period override.');
        Assert.AreEqual(DispoNOSHeader."Previous Year Mode"::Off, DispoNOSHeader."Previous Year Mode", 'A released refresh preserves the document mode rather than applying changed setup.');
        DispoNOSLine.SetRange("Start Date", ManualValueDate);
        DispoNOSLine.SetRange("End Date");
        DispoNOSLine.FindFirst();
        Assert.AreEqual(6 / 36, DispoNOSLine."Average Sales Quantity", 'The released refresh uses thirty-five completed periods plus current, not changed setup or visible columns.');
        Assert.AreEqual(4, DispoNOSLine."Correction Quantity", 'Parameter initialization must preserve manual corrections by absolute date.');
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Parameter initialization must preserve manual plan orders.');
        OtherHeader.Get(OtherHeader."No.");
        Assert.IsFalse(OtherHeader."Calc. Params. Initialized", 'Do not mass-initialize an unrelated legacy document.');
    end;

    local procedure PrepareNOSCalculationSetup(var PlanningSetup: Record "BET FN Planning Setup")
    begin
        Initialize();
        if not PlanningSetup.Get(0) then begin
            PlanningSetup.Init();
            PlanningSetup.Insert(true);
        end;
        PlanningSetup.InitializeNOSCalculationParameters();
        PlanningSetup.Validate("NOS Include Current Period", false);
        PlanningSetup.Validate("NOS Calculation Periods", 6);
        PlanningSetup.Validate("NOS Count Zero Periods", true);
        PlanningSetup."Dispo NOS Default Factor" := 1;
        PlanningSetup."NOS Keep Past Plan Values" := true;
        PlanningSetup.Modify();
    end;

    /// <summary>
    /// Unconfirmed legacy automatic quantities must not hide shortages after demand changes.
    /// Seed the independent average rather than previous-year actuals as the forecast input.
    /// </summary>
    [Test]
    procedure NOSAutomaticPlanOrdersFollowPlanChanges()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), 8);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Purchase;
        ItemLedgerEntry.Modify();
        DispoNOSLine."Automatic Plan Order" := true;
        DispoNOSLine."Init. Inventory" := 8;
        DispoNOSLine."Purch. Order Quantity" := 2;
        DispoNOSLine."Average Sales Quantity" := 10;

        DispoNOSLine.CalcPlanValue(false);

        Assert.AreEqual(10, DispoNOSLine."Plan Sales Quantity", 'Calculating the forecast still produces the full demand of ten.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Plan-only calculation must defer the proposal until inventory is projected.');
        Assert.AreEqual(8, DispoNOSLine."Init. Inventory", 'Do not change existing inventory during plan-only calculation.');
        Assert.AreEqual(2, DispoNOSLine."Purch. Order Quantity", 'Do not consume existing receipts while calculating demand.');
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(DispoNOSLine);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Eight stocked units and two expected receipts already cover demand ten.');
        Assert.AreEqual(0, DispoNOSLine."Closing Inventory", 'Covered demand must not create surplus automatic stock.');
        DispoNOSLine.Modify();
        DispoNOSLine.Validate("Correction Quantity", 3);
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSHeader."No.", DispoNOSLine."Line No.");
        Assert.AreEqual(13, DispoNOSLine."Plan Sales Quantity", 'Correction changes demand, not the available stock.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'The additional shortage must wait for the user to decide a purchase quantity.');
        Assert.AreEqual(-3, DispoNOSLine."Closing Inventory", 'Demand thirteen exceeds stocked and expected coverage ten.');
        DispoNOSLine.Validate("Correction Quantity", -1);
        DispoNOSLine.Modify();
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'A signed correction can remove the shortage without disabling automatic mode.');
        Assert.AreEqual(1, DispoNOSLine."Closing Inventory", 'Unused coverage remains available for subsequent periods.');
        ItemLedgerEntry.Quantity := 7.6;
        ItemLedgerEntry.Modify();
        DispoNOSLine.Validate("Correction Quantity", 1);
        DispoNOSLine.Modify();
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Even a fractional shortage must not create an automatic purchase.');
        Assert.AreEqual(-1.4, DispoNOSLine."Closing Inventory", 'Keep the uncovered fractional demand visible.');
        Assert.IsTrue(DispoNOSLine."Automatic Plan Order", 'Recalculation must not turn a legacy proposal into a confirmed manual value.');
    end;

    /// <summary>
    /// A manual order of 200 covers later demand until the carried stock falls below the next period demand.
    /// </summary>
    [Test]
    procedure NOSManualOrderCoversFollowingAutomaticPeriods()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PlanningSetup: Record "BET FN Planning Setup";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        Demand: array[6] of Decimal;
        ExpectedClosing: array[6] of Decimal;
        PeriodNo: Integer;
        RefreshNo: Integer;
    begin
        Initialize();
        PrepareNOSCalculationSetup(PlanningSetup);
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSHeader."End Date" := CalcDate('<6M-1D>', DispoNOSHeader."Start Date");
        DispoNOSHeader.Modify();
        Demand[1] := 120;
        Demand[2] := 19;
        Demand[3] := 25;
        Demand[4] := 17;
        Demand[5] := 19;
        Demand[6] := 100;
        ExpectedClosing[1] := 160;
        ExpectedClosing[2] := 141;
        ExpectedClosing[3] := 116;
        ExpectedClosing[4] := 99;
        ExpectedClosing[5] := 80;
        ExpectedClosing[6] := -20;
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), 80);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Purchase;
        ItemLedgerEntry.Modify();
        for PeriodNo := 1 to 6 do begin
            if PeriodNo > 3 then
                CreateLine(DispoNOSLine, DispoNOSHeader, DispoNOSLine."Item No.", DispoNOSLine."Variant Code", PeriodNo, PeriodNo, 1)
            else
                DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Correction Quantity" := Demand[PeriodNo];
            DispoNOSLine."Automatic Plan Order" := true;
            DispoNOSLine.Modify();
        end;
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Do not decide the initial missing forty units for the user.');
        Assert.AreEqual(-40, DispoNOSLine."Closing Inventory", 'Demand 120 less actual stock 80 must appear as shortage.');

        DispoNOSLine.Validate("Plan Order Quantity", 200);
        DispoNOSLine.Modify();

        for PeriodNo := 1 to 6 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(Demand[PeriodNo], DispoNOSLine."Plan Sales Quantity", 'Extra purchases must never lower planned demand.');
            Assert.AreEqual(ExpectedClosing[PeriodNo], DispoNOSLine."Closing Inventory", 'Carry surplus stock through each subsequent period.');
            case PeriodNo of
                1:
                    begin
                        Assert.AreEqual(200, DispoNOSLine."Plan Order Quantity", 'Keep the explicit manual quantity.');
                        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Manual entry protects the selected period.');
                    end;
                6:
                    Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Demand 100 exceeding stock 80 must not resume automatic procurement.');
                else
                    Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Stock covers demand without an additional purchase.');
            end;
            if PeriodNo > 1 then
                Assert.IsTrue(DispoNOSLine."Automatic Plan Order", 'Legacy proposal markers must not become confirmed receipts.');
        end;
        DispoPlanNOSMgt.CalcShortfall(DispoNOSHeader);
        Assert.IsTrue(DispoNOSHeader."Has Shortfall", 'The manual 200 units cover only until the remaining stock is exhausted.');
        for RefreshNo := 1 to 2 do begin
            DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
            for PeriodNo := 1 to 6 do begin
                DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
                Assert.AreEqual(Demand[PeriodNo], DispoNOSLine."Plan Sales Quantity", 'Refresh preserves the full corrected demand.');
                Assert.AreEqual(ExpectedClosing[PeriodNo], DispoNOSLine."Closing Inventory", 'Repeated refresh must not consume coverage twice.');
                case PeriodNo of
                    1:
                        Assert.AreEqual(200, DispoNOSLine."Plan Order Quantity", 'Refresh preserves the manual order.');
                    6:
                        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Refresh must preserve the final shortage instead of ordering twenty pieces.');
                    else
                        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Refresh must not refill covered automatic periods.');
                end;
            end;
        end;
        DispoNOSLine.Get(DispoNOSHeader."No.", 6);
        DispoNOSLine.Validate("Plan Order Quantity", 20);
        DispoNOSLine.Modify();
        DispoPlanNOSMgt.CalcShortfall(DispoNOSHeader);
        Assert.AreEqual(0, DispoNOSLine."Closing Inventory", 'The user can deliberately cover the final missing twenty pieces.');
        Assert.IsFalse(DispoNOSHeader."Has Shortfall", 'Only the explicit final purchase decision removes the last shortage.');
        DispoNOSLine."Plan Order Processed" := true;
        DispoNOSLine."Plan Order Quantity" := 7;
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        DispoNOSLine.Validate("Plan Order Quantity", 200);
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSHeader."No.", 6);
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Forward projection must preserve processed quantities instead of refilling the shortage.');
        Assert.IsTrue(DispoNOSLine."Plan Order Processed", 'Forward projection retains permanent processed-period protection.');
    end;

    /// <summary>
    /// Manual matrix entry asks once before clearing covered following orders; declining preserves all following quantities.
    /// Confirmation clears covered manual values but preserves uncovered and processed quantities.
    /// Current-period adjustments affect the projection, not the period opening stock.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSPlanOrderResetConfirmHandler')]
    procedure NOSManualEntryClearsCoveredManualPeriods()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        LocationAssigned: Record "BET FN Location Assigned";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        Demand: array[6] of Decimal;
        ExpectedClosing: array[6] of Decimal;
        PeriodNo: Integer;
    begin
        LibraryVariableStorage.Clear();
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        DispoNOSHeader."End Date" := CalcDate('<7M-1D>', DispoNOSHeader."Start Date");
        DispoNOSHeader.Modify();
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        if not LocationAssigned.FindFirst() then
            Error('The inventory fixture must assign a location.');
        CreateNOSHistorySource(ItemLedgerEntry, CurrentLine, '', CurrentLine."Variant Code", CurrentLine."Colour Code",
            LocationAssigned."Location Code", WorkDate(), -20);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::"Negative Adjmt.";
        ItemLedgerEntry.Modify();
        Demand[1] := 120;
        Demand[2] := 19;
        Demand[3] := 25;
        Demand[4] := 17;
        Demand[5] := 19;
        Demand[6] := 100;
        ExpectedClosing[1] := 160;
        ExpectedClosing[2] := 141;
        ExpectedClosing[3] := 116;
        ExpectedClosing[4] := 99;
        ExpectedClosing[5] := 80;
        ExpectedClosing[6] := 80;
        for PeriodNo := 2 to 7 do begin
            if PeriodNo > 3 then
                CreateLine(DispoNOSLine, DispoNOSHeader, CurrentLine."Item No.", CurrentLine."Variant Code", PeriodNo, PeriodNo, 1)
            else
                DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Colour Code" := CurrentLine."Colour Code";
            DispoNOSLine."Correction Quantity" := Demand[PeriodNo - 1];
            DispoNOSLine."Plan Sales Quantity" := Demand[PeriodNo - 1];
            DispoNOSLine."Automatic Plan Order" := false;
            DispoNOSLine."Plan Order Quantity" := Demand[PeriodNo - 1];
            if PeriodNo = 2 then
                DispoNOSLine."Plan Order Quantity" := 200;
            DispoNOSLine.Modify();
        end;
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(CurrentLine);
        CurrentLine.Modify();
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(19, DispoNOSLine."Plan Order Quantity", 'Ordinary projection must still preserve a later manual order.');
        Assert.AreEqual(160, DispoNOSLine."Closing Inventory", 'The fixture reproduces surplus replenishment before manual-entry clearing.');
        InitializeMatrix(TempMatrix, CurrentLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PlanOrder;

        LibraryVariableStorage.Enqueue(false);
        DispoPlanNOSMgt.StoreValues(TempMatrix, 2, 200, CurrentLine."Start Date");
        LibraryVariableStorage.AssertEmpty();
        for PeriodNo := 2 to 7 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            if PeriodNo = 2 then
                Assert.AreEqual(200, DispoNOSLine."Plan Order Quantity", 'Declining the reset must preserve the entered current quantity.')
            else
                Assert.AreEqual(Demand[PeriodNo - 1], DispoNOSLine."Plan Order Quantity", 'Declining the reset must preserve every following plan order.');
            Assert.AreEqual(160, DispoNOSLine."Closing Inventory", 'Declining the reset keeps every following receipt in the stock projection.');
        end;

        LibraryVariableStorage.Enqueue(true);
        DispoPlanNOSMgt.StoreValues(TempMatrix, 2, 200, CurrentLine."Start Date");
        LibraryVariableStorage.AssertEmpty();

        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(200, CurrentLine."Plan Order Quantity", 'The selected current quantity must remain unchanged.');
        Assert.AreEqual(100, CurrentLine."Init. Inventory", 'Opening stock excludes the twenty-unit current-period adjustment.');
        for PeriodNo := 2 to 7 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(Demand[PeriodNo - 1], DispoNOSLine."Plan Sales Quantity", 'Clearing orders must never alter planned demand.');
            Assert.AreEqual(ExpectedClosing[PeriodNo - 1], DispoNOSLine."Closing Inventory", 'Removed receipts must be excluded before carrying stock forward.');
            Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Clearing a manual quantity does not silently change its order mode.');
            case PeriodNo of
                2:
                    Assert.AreEqual(200, DispoNOSLine."Plan Order Quantity", 'Keep the current manual order.');
                7:
                    Assert.AreEqual(100, DispoNOSLine."Plan Order Quantity", 'An uncovered later manual order remains unchanged.');
                else
                    Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Covered later manual orders must be cleared immediately.');
            end;
        end;
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(CurrentLine);
        CurrentLine.Modify();
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Ordinary recalculation must not restore a cleared manual quantity.');
        Assert.AreEqual(141, DispoNOSLine."Closing Inventory", 'The corrected stock chain persists after recalculation.');

        DispoNOSLine."Plan Order Processed" := true;
        DispoNOSLine."Plan Order Quantity" := 7;
        DispoNOSLine.Modify();
        DispoPlanNOSMgt.StoreValues(TempMatrix, 2, 200, CurrentLine."Start Date");

        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Even a covered processed period must retain its saved quantity.');
        Assert.IsTrue(DispoNOSLine."Plan Order Processed", 'Keep permanent processed-period protection.');
        Assert.AreEqual(148, DispoNOSLine."Closing Inventory", 'Protected receipts remain included in subsequent stock.');
    end;

    [ConfirmHandler]
    procedure NOSPlanOrderResetConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Assert.IsTrue(Question.Contains('reset the covered, unprocessed plan orders to zero'), 'Ask before clearing covered following plan orders.');
        Reply := LibraryVariableStorage.DequeueBoolean();
    end;

    /// <summary>
    /// Uncovered demand stays visible while linked receipts count once and later advice is not used early.
    /// </summary>
    [Test]
    procedure NOSAutomaticShortageUsesUniqueTimedReceipts()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        PurchLine: Record "Purchase Line";
        CurrentAdvice: Record "BET FN Advice Line";
        FutureAdvice: Record "BET FN Advice Line";
        LocationAssigned: Record "BET FN Location Assigned";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        DispoNOSLine."Correction Quantity" := 120;
        DispoNOSLine."Automatic Plan Order" := true;
        DispoNOSLine.Modify();
        FutureLine."Correction Quantity" := 10;
        FutureLine."Automatic Plan Order" := true;
        FutureLine.Modify();
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        if not LocationAssigned.FindFirst() then
            Error('The inventory fixture must assign a location.');
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", DispoNOSLine."Start Date", 10);
        CreateNOSLinkedAdvice(CurrentAdvice, DispoNOSLine, PurchLine, 2);
        CreateNOSLinkedAdvice(FutureAdvice, FutureLine, PurchLine, 4);
        CreateAdviceLine(DispoNOSLine, LocationAssigned."Location Code", 3);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(120, DispoNOSLine."Plan Sales Quantity", 'Net purchasing does not change current demand.');
        Assert.AreEqual(10, DispoNOSLine."Purch. Order Quantity", 'Keep the full purchase source quantity for its drilldown.');
        Assert.AreEqual(5, DispoNOSLine."Advice Quantity", 'Current advice includes two linked and three independent units.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'The user must decide how to cover the current missing eleven units.');
        Assert.AreEqual(-11, DispoNOSLine."Closing Inventory", 'Count stock and unique current receipts without inventing an automatic purchase.');
        Assert.AreEqual(4, FutureLine."Advice Quantity", 'Later advice becomes available only in its own period.');
        Assert.AreEqual(0, FutureLine."Plan Order Quantity", 'Future demand must not create an automatic purchase.');
        Assert.AreEqual(-17, FutureLine."Closing Inventory", 'Carry the current shortage forward before deducting future demand and adding advice.');
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(DispoNOSLine);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Individual projection also leaves procurement to the user.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(-17, FutureLine."Closing Inventory", 'Individual projection propagates the same uncovered demand.');

        FutureAdvice."Expected Receipt Date" := DispoNOSLine."Start Date";
        FutureAdvice.Modify();
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(-7, DispoNOSLine."Closing Inventory", 'Moving four advised units earlier reduces the current shortage by four.');
        Assert.AreEqual(-17, FutureLine."Closing Inventory", 'Moving advice changes timing without increasing total horizon coverage.');
    end;

    /// <summary>
    /// Manual quantities, including an explicit zero, remain protected after subsequent plan changes.
    /// Seed the average forecast input before testing manual-order protection.
    /// </summary>
    [Test]
    procedure NOSManualZeroPlanOrderStaysProtected()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine."Automatic Plan Order" := true;
        DispoNOSLine."Average Sales Quantity" := 10;
        DispoNOSLine.CalcPlanValue();
        DispoNOSLine.Modify();

        DispoNOSLine.Validate("Plan Order Quantity", 0);
        DispoNOSLine.Modify();
        DispoNOSLine.Validate("Correction Quantity", 3);
        DispoNOSLine.Modify();
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'An explicit manual zero must not be refilled by a plan change.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Manual entry must disable automatic updates for this period.');

        DispoNOSLine.Validate("Plan Order Quantity", 7);
        DispoNOSLine.Modify();
        DispoNOSLine.Validate("Correction Quantity", 4);
        DispoNOSLine.Modify();
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'A manual nonzero quantity must remain protected as well.');
    end;

    /// <summary>
    /// Existing documents and unmarked quantities must not be silently switched to automatic planning.
    /// Recalculate from the average without changing the saved manual order.
    /// </summary>
    [Test]
    procedure NOSLegacyPlanOrdersRemainUnchanged()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine."Plan Order Quantity" := 7;
        DispoNOSLine.Modify();

        DispoNOSLine."Average Sales Quantity" := 10;
        DispoNOSLine.CalcPlanValue();
        DispoNOSLine.Modify();

        Assert.IsFalse(DispoNOSHeader."Automatic Plan Orders", 'Existing document flags default to false without a data migration.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Existing plan order values remain nonautomatic.');
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Keep the saved quantity until the user explicitly enables automatic planning.');
    end;

    /// <summary>
    /// Explicit calculation fills only the selected SKU period once and never resumes ongoing automatic procurement.
    /// Restoration uses the independent average forecast input.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSPlanOrderConfirmHandler')]
    procedure NOSRestoreAutomaticPlanOrderAffectsSelectedCell()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        LibraryVariableStorage.Clear();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine."Average Sales Quantity" := 10;
        DispoNOSLine."Plan Order Quantity" := 7;
        DispoNOSLine.Modify();
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PlanOrder;
        LibraryVariableStorage.Enqueue(true);

        DispoPlanNOSMgt.RestoreAutomaticPlanOrder(TempMatrix, DispoNOSHeader."Start Date");

        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(10, DispoNOSLine."Plan Order Quantity", 'Without stock or expected receipts the selected shortage equals demand ten.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Explicit calculation saves a deliberate quantity, not an ongoing automatic mode.');
        DispoNOSLine.Validate("Correction Quantity", 3);
        DispoNOSLine.Modify();
        Assert.AreEqual(10, DispoNOSLine."Plan Order Quantity", 'A later plan change must preserve the previously calculated purchase decision.');
        Assert.AreEqual(-3, DispoNOSLine."Closing Inventory", 'Additional demand must become visible as shortage.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Do not change other periods.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Do not activate automatic planning for other periods.');
        LibraryVariableStorage.AssertEmpty();
    end;

    /// <summary>
    /// Declining restoration preserves the manual quantity and its protected state.
    /// A populated average must not bypass cancellation.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSPlanOrderConfirmHandler')]
    procedure NOSRestoreAutomaticPlanOrderCanBeCancelled()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        LibraryVariableStorage.Clear();
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine."Average Sales Quantity" := 10;
        DispoNOSLine."Plan Order Quantity" := 7;
        DispoNOSLine.Modify();
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PlanOrder;
        LibraryVariableStorage.Enqueue(false);

        DispoPlanNOSMgt.RestoreAutomaticPlanOrder(TempMatrix, DispoNOSLine."Start Date");

        DispoNOSLine.Get(DispoNOSHeader."No.", DispoNOSLine."Line No.");
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Cancellation must preserve the manual quantity.');
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Cancellation must leave the period protected.');
        LibraryVariableStorage.AssertEmpty();
    end;

    /// <summary>
    /// A period already used for a purchase order must never be switched back to automatic proposals.
    /// </summary>
    [Test]
    procedure NOSRestoreAutomaticPlanOrderRejectsProcessedPeriod()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine."Plan Order Processed" := true;
        DispoNOSLine.Modify();
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PlanOrder;

        asserterror DispoPlanNOSMgt.RestoreAutomaticPlanOrder(TempMatrix, DispoNOSLine."Start Date");

        Assert.ExpectedError('already been used to create purchase orders');
    end;

    /// <summary>
    /// The legacy plan-copy path must not refill manual zeros or previously processed periods.
    /// Stored plans use the average forecast input, not previous-year actuals.
    /// </summary>
    [Test]
    procedure NOSPlanCopyPreservesManualAndProcessedPeriods()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
    begin
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Average Sales Quantity" := 10;
            DispoNOSLine."Plan Sales Quantity" := 10;
            DispoNOSLine."Automatic Plan Order" := PeriodNo = 1;
            DispoNOSLine."Plan Order Processed" := PeriodNo = 3;
            DispoNOSLine.Modify();

            DispoPlanNOSMgt.CopyPlanSalesToPlanOrder(DispoNOSHeader."No.", DispoNOSLine."Start Date");
        end;

        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'The legacy copy path must not turn demand into unconfirmed receipts.');
        Assert.IsTrue(DispoNOSLine."Automatic Plan Order", 'Do not silently confirm a legacy automatic marker.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'The copy path must preserve a manual zero.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'The copy path must not refill an ordered period.');
    end;

    /// <summary>
    /// New documents start without orders; the job exposes shortages and retains manual zeros and processed states across a weekly year change.
    /// </summary>
    [Test]
    procedure NOSPlanOrderModesSurviveWeeklyRefresh()
    begin
        VerifyPlanOrderModesAfterRefresh("Dispo NOS Period Type"::Week, DMY2Date(4, 1, 2027));
    end;

    /// <summary>
    /// Plan order modes remain tied to absolute dates when monthly periods roll forward.
    /// </summary>
    [Test]
    procedure NOSPlanOrderModesSurviveMonthlyRefresh()
    begin
        VerifyPlanOrderModesAfterRefresh("Dispo NOS Period Type"::Month, DMY2Date(2, 1, 2027));
    end;

    /// <summary>
    /// Decade refresh retains automatic, manual-zero and processed states without reactivating ordered quantities.
    /// </summary>
    [Test]
    procedure NOSPlanOrderModesSurviveDecadeRefresh()
    begin
        VerifyPlanOrderModesAfterRefresh("Dispo NOS Period Type"::Decade, DMY2Date(2, 1, 2027));
    end;

    local procedure VerifyPlanOrderModesAfterRefresh(PeriodType: Enum "Dispo NOS Period Type"; NextWorkDate: Date)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ColoursAssigned: Record "BET FN Colours Assigned";
        ItemVariant: Record "Item Variant";
        PlanningSetup: Record "BET FN Planning Setup";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        OriginalWorkDate: Date;
        AutomaticDate: Date;
        ManualDate: Date;
        ProcessedDate: Date;
        RebuildNo: Integer;
    begin
        OriginalWorkDate := WorkDate();
        WorkDate(DMY2Date(30, 12, 2026));
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        ItemVariant.Get(DispoNOSLine."Item No.", DispoNOSLine."Variant Code");
        ColoursAssigned.SetRange("Item No.", ItemVariant."Item No.");
        ColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
        ColoursAssigned.FindFirst();
        ColoursAssigned.NOS := true;
        ColoursAssigned.Modify();
        if not PlanningSetup.Get(0) then begin
            PlanningSetup.Init();
            PlanningSetup.Insert();
        end;
        PlanningSetup."Dispo NOS Default Factor" := 1;
        PlanningSetup."NOS Keep Past Plan Values" := true;
        PlanningSetup.Modify();
        DispoNOSLine.Delete();
        DispoNOSHeader.Delete();
        DispoNOSHeader.Insert(true);
        Assert.IsFalse(DispoNOSHeader."Automatic Plan Orders", 'The real insert trigger must leave procurement decisions to the user.');
        DispoNOSHeader."Item No. Filter" := ItemVariant."Item No.";
        DispoNOSHeader."Colour Filter" := ItemVariant."BET FN Colour";
        DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemVariant;
        DispoNOSHeader."NOS Period Type" := PeriodType;
        DispoNOSHeader."Periods Before" := 1;
        DispoNOSHeader."Periods After" := 2;
        DispoNOSHeader.Modify();
        DispoPlanNOSMgt.CreateDispoLinesNOS(DispoNOSHeader, false);

        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        Assert.AreEqual(4, DispoNOSLine.Count(), 'Create the configured four-period planning horizon.');
        DispoNOSLine.SetFilter("Start Date", '<=%1', WorkDate());
        DispoNOSLine.SetFilter("End Date", '>=%1', WorkDate());
        DispoNOSLine.FindFirst();
        AutomaticDate := DispoNOSLine."Start Date";
        DispoNOSLine.SetRange("End Date");
        DispoNOSLine.SetRange("Start Date", AutomaticDate);
        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'New persisted SKU lines must start without automatic orders.');
        DispoNOSLine."Automatic Plan Order" := true;
        DispoNOSLine.Validate("Correction Quantity", 10);
        DispoNOSLine.Modify();
        InitializeMatrix(TempMatrix, DispoNOSLine);
        DispoPlanNOSMgt.StoreValues(TempMatrix, 99, 2, AutomaticDate);
        DispoNOSLine.FindFirst();
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Matrix factor changes must not purchase a correction-only demand.');
        DispoNOSLine."Plan Order Quantity" := 100;
        DispoNOSLine.Modify();

        ManualDate := CalcDate('<1D>', DispoNOSLine."End Date");
        DispoNOSLine.SetRange("Start Date", ManualDate);
        DispoNOSLine.FindFirst();
        DispoNOSLine."Correction Quantity" := 10;
        DispoNOSLine.CalcPlanValue(false);
        DispoNOSLine.Validate("Plan Order Quantity", 0);
        DispoNOSLine.Modify();
        ProcessedDate := CalcDate('<1D>', DispoNOSLine."End Date");
        DispoNOSLine.SetRange("Start Date", ProcessedDate);
        DispoNOSLine.FindFirst();
        DispoNOSLine."Automatic Plan Order" := false;
        DispoNOSLine."Plan Order Processed" := true;
        DispoNOSLine.Modify();
        DispoNOSHeader.Status := DispoNOSHeader.Status::Released;
        DispoNOSHeader.Modify();

        for RebuildNo := 1 to 2 do begin
            DispoPlanNOSMgt.RefreshAllDocuments();
            DispoNOSHeader.Get(DispoNOSHeader."No.");
            Assert.IsTrue(DispoNOSHeader."Has Shortfall", 'The released-document job must surface uncovered demand for the activity cue.');
            DispoNOSLine.SetRange("Start Date", AutomaticDate);
            DispoNOSLine.FindFirst();
            Assert.IsTrue(DispoNOSLine."Automatic Plan Order", 'Retain the unconfirmed legacy marker at its absolute period date.');
            Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'The job must remove stale automatic receipts rather than refill shortage.');
            DispoNOSLine.SetRange("Start Date", ManualDate);
            DispoNOSLine.FindFirst();
            Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'A manual zero must remain protected even when its period has demand.');
            Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Do not refill a manual zero.');
            DispoNOSLine.SetRange("Start Date", ProcessedDate);
            DispoNOSLine.FindFirst();
            Assert.IsTrue(DispoNOSLine."Plan Order Processed", 'Retain the ordered marker even when every saved quantity is zero.');
            Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'Do not reactivate automatic proposals for an ordered period.');
            Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'An ordered period must not be proposed again.');
            WorkDate(NextWorkDate);
        end;
        WorkDate(OriginalWorkDate);
    end;

    [ConfirmHandler]
    procedure NOSPlanOrderConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Assert.IsTrue(Question.Contains('Replace the selected plan order quantity'), 'Restoring automation requires an explicit confirmation.');
        Reply := LibraryVariableStorage.DequeueBoolean();
    end;

    /// <summary>
    /// Copying a correction replaces following periods without changing the source or adding the value twice.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSCorrectionConfirmHandler')]
    procedure NOSCopyLineCorrectionsReplacesFollowingPeriods()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
    begin
        LibraryVariableStorage.Clear();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine.Validate("Correction Quantity", 4 + PeriodNo);
            DispoNOSLine.Modify();
        end;
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Correction;
        LibraryVariableStorage.Enqueue(true);

        DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(TempMatrix, DispoNOSHeader."Start Date", false);
        DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(TempMatrix, DispoNOSHeader."Start Date", false);

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(5, DispoNOSLine."Correction Quantity", 'Preserve the source and replace each following correction with five, without addition.');
            Assert.AreEqual(5, DispoNOSLine."Plan Sales Quantity", 'Recalculate every changed planning period.');
            Assert.AreEqual(-5 * PeriodNo, DispoNOSLine."Closing Inventory", 'Carry the recalculated inventory through all following periods.');
        end;
        LibraryVariableStorage.AssertEmpty();
    end;

    /// <summary>
    /// The document action uses each SKU own source, ignores matrix filters and leaves zero-source and customer lines unchanged.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSCorrectionConfirmHandler')]
    procedure NOSCopyAllCorrectionsUsesOwnSourcesAndSkipsZero()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        OtherHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        OtherLine: Record "Dispo NOS Line";
        CustomerLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
    begin
        LibraryVariableStorage.Clear();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        SetCorrectionSeries(DispoNOSHeader, DispoNOSLine."Item No.", DispoNOSLine."Variant Code", '', 0, 5, 9);
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummaryCorrection;
        TempMatrix.SetRange("Item No.", DispoNOSLine."Item No.");
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        SetCorrectionSeries(DispoNOSHeader, Item."No.", ItemVariant.Code, '', 10, 2, 9);
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        SetCorrectionSeries(DispoNOSHeader, Item."No.", ItemVariant.Code, '', 20, 0, 9);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        CustomerLine := DispoNOSLine;
        CustomerLine."Line No." := 100;
        CustomerLine."Line Type" := CustomerLine."Line Type"::Customer;
        CustomerLine."Correction Quantity" := 77;
        CustomerLine.Insert();
        CreateFixture(OtherHeader, OtherLine, 1);
        OtherLine."Correction Quantity" := 11;
        OtherLine.Modify();
        LibraryVariableStorage.Enqueue(true);

        DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(TempMatrix, DispoNOSHeader."Start Date", true);

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(5, DispoNOSLine."Correction Quantity", 'The first SKU must keep its own source value of five.');
            DispoNOSLine.Get(DispoNOSHeader."No.", 10 + PeriodNo);
            Assert.AreEqual(2, DispoNOSLine."Correction Quantity", 'The filtered-out SKU must use its own source value of two.');
            DispoNOSLine.Get(DispoNOSHeader."No.", 20 + PeriodNo);
            if PeriodNo = 1 then
                Assert.AreEqual(0, DispoNOSLine."Correction Quantity", 'The zero source must remain unchanged.')
            else
                Assert.AreEqual(9, DispoNOSLine."Correction Quantity", 'A zero source must not clear existing future corrections.');
        end;
        CustomerLine.Get(DispoNOSHeader."No.", 100);
        Assert.AreEqual(77, CustomerLine."Correction Quantity", 'Only persisted SKU values may be changed, not customer details.');
        OtherLine.Get(OtherHeader."No.", OtherLine."Line No.");
        Assert.AreEqual(11, OtherLine."Correction Quantity", 'Other documents must not be changed.');
        LibraryVariableStorage.AssertEmpty();
    end;

    /// <summary>
    /// Declining the overwrite confirmation leaves all source and target quantities and projected inventory unchanged.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSCorrectionConfirmHandler')]
    procedure NOSCopyCorrectionsCancellationPreservesValues()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
    begin
        LibraryVariableStorage.Clear();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine.Validate("Correction Quantity", 4 + PeriodNo);
            DispoNOSLine.Modify();
        end;
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Correction;
        LibraryVariableStorage.Enqueue(false);

        DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(TempMatrix, DispoNOSHeader."Start Date", false);

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(4 + PeriodNo, DispoNOSLine."Correction Quantity", 'Cancellation must preserve every correction.');
            Assert.AreEqual(4 + PeriodNo, DispoNOSLine."Plan Sales Quantity", 'Cancellation must preserve every plan.');
        end;
        Assert.AreEqual(-18, DispoNOSLine."Closing Inventory", 'Cancellation must preserve the complete inventory projection.');
        LibraryVariableStorage.AssertEmpty();
    end;

    /// <summary>
    /// Explicit single-line copying may clear following corrections with a zero source after confirmation.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSCorrectionConfirmHandler')]
    procedure NOSCopySingleZeroCorrectionClearsTargets()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
    begin
        LibraryVariableStorage.Clear();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        SetCorrectionSeries(DispoNOSHeader, DispoNOSLine."Item No.", DispoNOSLine."Variant Code", '', 0, 0, 9);
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Correction;
        LibraryVariableStorage.Enqueue(true);

        DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(TempMatrix, DispoNOSHeader."Start Date", false);

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(0, DispoNOSLine."Correction Quantity", 'Explicit single-line zero copying must clear following corrections.');
            Assert.AreEqual(0, DispoNOSLine."Plan Sales Quantity", 'Clearing a correction must recalculate planned sales.');
        end;
        LibraryVariableStorage.AssertEmpty();
    end;

    /// <summary>
    /// Colour planning copies only the chosen persisted colour, without touching another colour or a summary row twice.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSCorrectionConfirmHandler')]
    procedure NOSCopyCorrectionsKeepsColoursSeparate()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
    begin
        LibraryVariableStorage.Clear();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemColour;
        DispoNOSHeader.Modify();
        SetCorrectionSeries(DispoNOSHeader, DispoNOSLine."Item No.", '', 'BLUE', 0, 5, 9);
        SetCorrectionSeries(DispoNOSHeader, DispoNOSLine."Item No.", '', 'RED', 10, 2, 9);
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Correction;
        LibraryVariableStorage.Enqueue(true);

        DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(TempMatrix, DispoNOSHeader."Start Date", false);

        for PeriodNo := 2 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(5, DispoNOSLine."Correction Quantity", 'Only the chosen colour may receive its source correction.');
            DispoNOSLine.Get(DispoNOSHeader."No.", 10 + PeriodNo);
            Assert.AreEqual(9, DispoNOSLine."Correction Quantity", 'A different colour must retain its future corrections.');
        end;
        LibraryVariableStorage.AssertEmpty();
    end;

    /// <summary>
    /// Negative corrections are copied unchanged and affect only the following planned sales.
    /// </summary>
    [Test]
    procedure NOSCopyCorrectionsAcceptsNegativeSource()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
    begin
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine."Correction Quantity" := -1;
        DispoNOSLine.Modify();
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Correction;

        DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(TempMatrix, DispoNOSHeader."Start Date", false);

        for PeriodNo := 2 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(-1, DispoNOSLine."Correction Quantity", 'Copy the signed source correction without normalization.');
            Assert.AreEqual(0, DispoNOSLine.GetForecastQuantity(), 'Copying correction must not change forecast.');
            Assert.AreEqual(-1, DispoNOSLine."Plan Sales Quantity", 'Apply the copied correction once to planned sales.');
            AssertInventoryEquation(DispoNOSLine);
        end;
    end;

    /// <summary>
    /// Released documents remain protected against correction-copy actions.
    /// </summary>
    [Test]
    procedure NOSCopyCorrectionsRejectsReleasedDocument()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSHeader.Status := DispoNOSHeader.Status::Released;
        DispoNOSHeader.Modify();
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Correction;

        asserterror DispoPlanNOSMgt.CopyCorrectionsToFollowingPeriods(TempMatrix, DispoNOSHeader."Start Date", false);

        Assert.ExpectedError(DispoNOSHeader.FieldCaption(Status));
    end;

    local procedure SetCorrectionSeries(DispoNOSHeader: Record "Dispo NOS Header"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; LineNoOffset: Integer; SourceQuantity: Decimal; TargetQuantity: Decimal)
    var
        DispoNOSLine: Record "Dispo NOS Line";
        PeriodNo: Integer;
    begin
        for PeriodNo := 1 to 3 do begin
            if not DispoNOSLine.Get(DispoNOSHeader."No.", LineNoOffset + PeriodNo) then
                CreateLine(DispoNOSLine, DispoNOSHeader, ItemNo, VariantCode, LineNoOffset + PeriodNo, PeriodNo, 1);
            DispoNOSLine."Variant Code" := VariantCode;
            DispoNOSLine."Colour Code" := ColourCode;
            if PeriodNo = 1 then
                DispoNOSLine."Correction Quantity" := SourceQuantity
            else
                DispoNOSLine."Correction Quantity" := TargetQuantity;
            DispoNOSLine.Modify();
        end;
    end;

    [ConfirmHandler]
    procedure NOSCorrectionConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Assert.IsTrue(Question.Contains('Replace existing correction quantities'), 'Ask before replacing existing corrections.');
        Reply := LibraryVariableStorage.DequeueBoolean();
    end;

    /// <summary>
    /// The unrounded average is multiplied before whole-piece rounding, independently of previous-year actuals.
    /// </summary>
    [Test]
    procedure FinalProductIsRoundedAfterMultiplication()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1.2);

        DispoNOSLine."Ref. Sales Quantity" := 99;
        DispoNOSLine."Average Sales Quantity" := 2.4;
        DispoNOSLine.CalcPlanValue();
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");

        Assert.AreEqual(3, DispoNOSLine."Plan Sales Quantity", 'Round the full product, not its inputs.');
        Assert.AreEqual(99, DispoNOSLine."Ref. Sales Quantity", 'Keep previous-year actuals separate from the average.');
        Assert.AreEqual(2.4, DispoNOSLine."Average Sales Quantity", 'Keep the unrounded average.');
        Assert.AreEqual(2.4, DispoNOSLine."Plan Quantity Base", 'Keep the decimal planning base.');
        Assert.AreEqual(1.2, DispoNOSLine."Planning Factor", 'Keep the decimal planning factor.');
        Assert.AreEqual(-3, DispoNOSLine."Closing Inventory", 'Project the stored whole-piece demand.');
        AssertInventoryEquation(DispoNOSLine);
    end;

    [Test]
    procedure RecreateDeclinedCopyClearsManualValues()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Month, DMY2Date(31, 12, 2026), false, true, false);
    end;

    [Test]
    procedure ReleasedRefreshPreservesManualValuesAcrossWeeks()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Week, DMY2Date(4, 1, 2027), true, true, false);
    end;

    [Test]
    procedure ReleasedRefreshPreservesManualValuesAcrossMonths()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Month, DMY2Date(4, 1, 2027), true, true, false);
    end;

    [Test]
    procedure ReleasedRefreshPreservesManualValuesAcrossDecades()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Decade, DMY2Date(4, 1, 2027), true, true, false);
    end;

    [Test]
    procedure RecreateSkipsPastPlanValuesWhenDisabled()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Month, DMY2Date(31, 12, 2026), false, false, false);
    end;

    [Test]
    procedure ReleasedRefreshSkipsPastPlanValuesAcrossWeeks()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Week, DMY2Date(4, 1, 2027), true, false, false);
    end;

    [Test]
    procedure ReleasedRefreshSkipsPastPlanValuesAcrossMonths()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Month, DMY2Date(4, 1, 2027), true, false, false);
    end;

    [Test]
    procedure ReleasedRefreshSkipsPastPlanValuesAcrossDecades()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Decade, DMY2Date(4, 1, 2027), true, false, false);
    end;

    [Test]
    procedure PreviousDocumentPreservesPastPlanValuesWhenEnabled()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Month, DMY2Date(4, 1, 2027), false, true, true);
    end;

    [Test]
    procedure PreviousDocumentSkipsPastPlanValuesWhenDisabled()
    begin
        VerifyManualValuesAfterRebuild("Dispo NOS Period Type"::Month, DMY2Date(4, 1, 2027), false, false, true);
    end;

    local procedure VerifyManualValuesAfterRebuild(PeriodType: Enum "Dispo NOS Period Type"; NextWorkDate: Date; RefreshReleased: Boolean; KeepPastPlanValues: Boolean; CopyPreviousDocument: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempExpectedValues: Record "Dispo NOS Line" temporary;
        ColoursAssigned: Record "BET FN Colours Assigned";
        ItemVariant: Record "Item Variant";
        PlanningSetup: Record "BET FN Planning Setup";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
        RebuildNo: Integer;
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        ItemVariant.Get(DispoNOSLine."Item No.", DispoNOSLine."Variant Code");
        ColoursAssigned.SetRange("Item No.", ItemVariant."Item No.");
        ColoursAssigned.SetRange("Colour Code", ItemVariant."BET FN Colour");
        ColoursAssigned.FindFirst();
        ColoursAssigned.NOS := true;
        ColoursAssigned.Modify();

        if not PlanningSetup.Get(0) then begin
            PlanningSetup.Init();
            PlanningSetup.Insert();
        end;
        PlanningSetup."Dispo NOS Default Factor" := 1;
        PlanningSetup."NOS Keep Past Plan Values" := KeepPastPlanValues;
        PlanningSetup.Modify();

        DispoNOSHeader."Item No. Filter" := ItemVariant."Item No.";
        DispoNOSHeader."Colour Filter" := ItemVariant."BET FN Colour";
        DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemVariant;
        DispoNOSHeader."NOS Period Type" := PeriodType;
        DispoNOSHeader."Periods After" := 2;
        if RefreshReleased then
            DispoNOSHeader.Status := DispoNOSHeader.Status::Released;
        DispoNOSHeader.Modify();

        PreviousWorkDate := WorkDate();
        WorkDate(DMY2Date(31, 12, 2026));
        DispoPlanNOSMgt.CreateDispoLinesNOS(DispoNOSHeader, false);

        DispoNOSLine.Reset();
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.SetRange("Line Type", DispoNOSLine."Line Type"::SKU);
        Assert.AreEqual(4, DispoNOSLine.Count(), 'Create one past, one current and two future periods.');
        DispoNOSLine.FindSet();
        repeat
            DispoNOSLine."Plan Order Quantity" := 10 * DispoNOSLine."Period No.";
            DispoNOSLine."Correction Quantity" := 0.5 * DispoNOSLine."Period No.";
            if DispoNOSLine."Period No." = 3 then
                DispoNOSLine."Plan Order Quantity" := 0;
            if DispoNOSLine."Period No." = 4 then
                DispoNOSLine."Correction Quantity" := 0;
            DispoNOSLine."Plan Order Processed" := DispoNOSLine."Period No." = 4;
            DispoNOSLine.Modify();
            TempExpectedValues := DispoNOSLine;
            TempExpectedValues.Insert();
        until DispoNOSLine.Next() = 0;

        WorkDate(NextWorkDate);
        if CopyPreviousDocument then begin
            DispoNOSHeader."No." := LibraryUtility.GenerateGUID();
            DispoNOSHeader.Insert();
            DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        end;

        for RebuildNo := 1 to 2 do begin
            if RefreshReleased then
                DispoPlanNOSMgt.RefreshDocument(DispoNOSHeader)
            else
                DispoPlanNOSMgt.CreateDispoLinesNOS(DispoNOSHeader, CopyPreviousDocument);

            Assert.AreEqual(4, DispoNOSLine.Count(), 'Keep the configured rolling planning horizon.');
            DispoNOSLine.FindSet();
            repeat
                TempExpectedValues.Reset();
                TempExpectedValues.SetRange("Item No.", DispoNOSLine."Item No.");
                TempExpectedValues.SetRange("Variant Code", DispoNOSLine."Variant Code");
                TempExpectedValues.SetRange("Colour Code", DispoNOSLine."Colour Code");
                TempExpectedValues.SetRange("Start Date", DispoNOSLine."Start Date");
                if TempExpectedValues.FindFirst() and (RefreshReleased or CopyPreviousDocument) and
                    (KeepPastPlanValues or (DispoNOSLine."End Date" >= NextWorkDate)) then begin
                    Assert.AreEqual(TempExpectedValues."Plan Order Quantity", DispoNOSLine."Plan Order Quantity", 'Preserve planned orders by absolute period date, not period number.');
                    Assert.AreEqual(TempExpectedValues."Correction Quantity", DispoNOSLine."Correction Quantity", 'Preserve corrections for every retained period, including past periods.');
                end else begin
                    Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Declined copying, new periods and excluded past periods must not inherit planned orders.');
                    Assert.AreEqual(0, DispoNOSLine."Correction Quantity", 'Declined copying, new periods and excluded past periods must not inherit corrections.');
                end;
                if TempExpectedValues.FindFirst() then
                    Assert.AreEqual(TempExpectedValues."Plan Order Processed", DispoNOSLine."Plan Order Processed", 'Clearing quantities must not lose permanent processed-period protection.');
            until DispoNOSLine.Next() = 0;
        end;
        WorkDate(PreviousWorkDate);

        DispoNOSHeader.Get(DispoNOSHeader."No.");
        if RefreshReleased then
            Assert.AreEqual(DispoNOSHeader.Status::Released, DispoNOSHeader.Status, 'Refreshing must keep the document released.');
    end;

    [Test]
    procedure PlanValuesWithoutProjectionPreserveInventory()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
    begin
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1.2);
        FutureLine.Get(DispoNOSHeader."No.", 2);
        FutureLine."Init. Inventory" := 100;
        FutureLine."Closing Inventory" := 200;
        FutureLine.Modify();
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        DispoNOSLine."Ref. Depot Quantity" := 2.4;
        DispoNOSLine."Plan Order Quantity" := 3.6;
        DispoNOSLine."Init. Inventory" := 50;
        DispoNOSLine."Closing Inventory" := 60;

        DispoNOSLine.CalcPlanValue(false);
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);

        Assert.AreEqual(2.4, DispoNOSLine."Plan Quantity Base", 'Keep the decimal planning base without projecting inventory.');
        Assert.AreEqual(3, DispoNOSLine."Plan Sales Quantity", 'Round the full product without projecting inventory.');
        Assert.AreEqual(4, DispoNOSLine."Plan Order Quantity", 'Round planned receipts without projecting inventory.');
        Assert.AreEqual(50, DispoNOSLine."Init. Inventory", 'Do not re-anchor inventory during plan-only calculation.');
        Assert.AreEqual(60, DispoNOSLine."Closing Inventory", 'Leave closing inventory to the complete projection.');
        FutureLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(100, FutureLine."Init. Inventory", 'Do not carry inventory into future periods during plan-only calculation.');
        Assert.AreEqual(200, FutureLine."Closing Inventory", 'Do not recalculate future periods during plan-only calculation.');
    end;

    [Test]
    procedure ManualPlanOrdersRoundPositiveAndNegativeTies()
    begin
        VerifyManualPlanOrder(2.5, 3);
        VerifyManualPlanOrder(-2.5, -3);
    end;

    /// <summary>
    /// Keep signed source quantities but compare the rounded forecast with outstanding sales, including zero.
    /// </summary>
    [Test]
    procedure FinalProductRoundsBoundariesAndSignedQuantities()
    begin
        VerifyPlannedSales(2.49, 2);
        VerifyPlannedSales(2.5, 3);
        VerifyPlannedSales(2.51, 3);
        VerifyPlannedSales(-2.5, 0);
        VerifyPlannedSales(0, 0);
        VerifyPlannedSales(4, 4);
    end;

    /// <summary>
    /// Preserve decimal depot and correction inputs, but factor only the forecast before adding correction.
    /// </summary>
    [Test]
    procedure DepotAndCorrectionValidationKeepDecimalInputs()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1.2);
        DispoNOSLine.Validate("Ref. Depot Quantity", 2.4);
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");

        Assert.AreEqual(3, DispoNOSLine."Plan Sales Quantity", 'Depot validation must round the final product.');
        Assert.AreEqual(2.4, DispoNOSLine."Ref. Depot Quantity", 'Keep decimal depot inputs.');
        Assert.AreEqual(2.4, DispoNOSLine."Plan Quantity Base", 'Do not round the depot-based planning base.');
        Assert.AreEqual(1.2, DispoNOSLine."Planning Factor", 'Do not round the planning factor.');
        AssertInventoryEquation(DispoNOSLine);

        CreateFixture(DispoNOSHeader, DispoNOSLine, 1.2);
        DispoNOSLine.Validate("Correction Quantity", 2.4);
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");

        Assert.AreEqual(2, DispoNOSLine."Plan Sales Quantity", 'Round the correction after the maximum without multiplying it by the factor.');
        Assert.AreEqual(2.4, DispoNOSLine."Correction Quantity", 'Keep decimal correction inputs.');
        Assert.AreEqual(0, DispoNOSLine."Plan Quantity Base", 'A correction must not become part of the factored forecast basis.');
        Assert.AreEqual(1.2, DispoNOSLine."Planning Factor", 'Do not round the planning factor.');
        AssertInventoryEquation(DispoNOSLine);
    end;

    [Test]
    procedure MatrixFactorEditRoundsAllPersistedPeriods()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
        ValueArray: array[100] of Decimal;
    begin
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Ref. Depot Quantity" := 2.4;
            DispoNOSLine.Modify();
        end;
        InitializeMatrix(TempDispoNOSMatrix, DispoNOSLine);
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Base;

        DispoPlanNOSMgt.StoreValues(TempDispoNOSMatrix, 99, 1.2, DispoNOSHeader."Start Date");

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(1.2, DispoNOSLine."Planning Factor", 'Persist the factor before calculating its FlowField.');
            Assert.AreEqual(2.4, DispoNOSLine."Ref. Depot Quantity", 'Factor edits must preserve depot inputs.');
            Assert.AreEqual(2.4, DispoNOSLine."Plan Quantity Base", 'Factor edits must preserve the decimal base.');
            Assert.AreEqual(3, DispoNOSLine."Plan Sales Quantity", 'Every period must use the rounded full product.');
            Assert.AreEqual(-3 * (PeriodNo - 1), DispoNOSLine."Init. Inventory", 'Carry forward normalized demand.');
            Assert.AreEqual(-3 * PeriodNo, DispoNOSLine."Closing Inventory", 'Do not retain hidden fractional demand.');
            AssertInventoryEquation(DispoNOSLine);
        end;
        DispoPlanNOSMgt.CalcTempValueArray(TempDispoNOSMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 2.88, 2.88, 2.88, 8.64);
        Assert.AreEqual(1.2, ValueArray[99], 'The planning factor belongs to the forecast row.');
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Plan;
        DispoPlanNOSMgt.CalcTempValueArray(TempDispoNOSMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 3, 3, 3, 9);
        Assert.AreEqual(0, ValueArray[99], 'Planned sales must not display a second planning factor.');
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryBase;
        DispoPlanNOSMgt.CalcTempValueArray(TempDispoNOSMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 2.88, 2.88, 2.88, 8.64);
    end;

    [Test]
    procedure MatrixForecastFactorAndPlanningRowOrder()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        MatrixPage: Page "Dispo NOS Matrix";
        MatrixTest: TestPage "Dispo NOS Matrix";
        ExpectedLineTypes: array[8] of Enum "Dispo NOS Matrix Line Type";
        PeriodNo: Integer;
        RowNo: Integer;
    begin
        Initialize();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 2);
        DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemVariant;
        DispoNOSHeader.Modify();
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Colour Code" := 'BLUE';
            DispoNOSLine."Ref. Depot Quantity" := 10;
            DispoNOSLine."Correction Quantity" := -3;
            DispoNOSLine.Modify();
        end;
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine.CalcPlanValue(false);
            DispoNOSLine.Modify();
        end;
        DispoPlanNOSMgt.CreateTempNOSMatrix(DispoNOSHeader, TempMatrix, false, false);
        ExpectedLineTypes[1] := TempMatrix."Line Type"::ColourSummaryBase;
        ExpectedLineTypes[2] := TempMatrix."Line Type"::ColourSummarySalesOrder;
        ExpectedLineTypes[3] := TempMatrix."Line Type"::ColourSummaryCorrection;
        ExpectedLineTypes[4] := TempMatrix."Line Type"::ColourSummaryPlan;
        ExpectedLineTypes[5] := TempMatrix."Line Type"::Base;
        ExpectedLineTypes[6] := TempMatrix."Line Type"::SalesOrder;
        ExpectedLineTypes[7] := TempMatrix."Line Type"::Correction;
        ExpectedLineTypes[8] := TempMatrix."Line Type"::Plan;
        TempMatrix.SetFilter("Line Type", '%1|%2|%3|%4|%5|%6|%7|%8',
            ExpectedLineTypes[1], ExpectedLineTypes[2], ExpectedLineTypes[3], ExpectedLineTypes[4],
            ExpectedLineTypes[5], ExpectedLineTypes[6], ExpectedLineTypes[7], ExpectedLineTypes[8]);
        Assert.AreEqual(8, TempMatrix.Count(), 'Both colour summary and SKU must contain exactly four planning rows.');
        if TempMatrix.FindSet() then
            repeat
                RowNo += 1;
                Assert.AreEqual(ExpectedLineTypes[RowNo], TempMatrix."Line Type", 'Use forecast, sales order, correction and planned sales order in both blocks.');
            until TempMatrix.Next() = 0;

        MatrixPage.SetParameters(DispoNOSHeader."No.");
        MatrixTest.Trap();
        MatrixPage.Run();
        MatrixTest.Filter.SetFilter("Line Type", Format(TempMatrix."Line Type"::Base));
        Assert.IsTrue(MatrixTest.First(), 'The forecast row must be available.');
        Assert.IsTrue(MatrixTest.Factor.Editable(), 'The forecast row owns the editable planning factor.');
        MatrixTest.Factor.AssertEquals(2);
        MatrixTest.ValueArray_1.AssertEquals(20);
        MatrixTest.Factor.SetValue(3);
        MatrixTest.ValueArray_1.AssertEquals(30);
        MatrixTest.Filter.SetFilter("Line Type", Format(TempMatrix."Line Type"::Plan));
        Assert.IsTrue(MatrixTest.First(), 'The planned-sales row must be available.');
        Assert.IsFalse(MatrixTest.Factor.Editable(), 'Planned sales must not offer a second factor input.');
        MatrixTest.Factor.AssertEquals(0);
        MatrixTest.ValueArray_1.AssertEquals(27);
        MatrixTest.Close();
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(3, DispoNOSLine."Planning Factor", 'A forecast-row factor edit must update every period of the SKU.');
            Assert.AreEqual(30, DispoNOSLine.GetForecastQuantity(), 'The selected factor changes only forecast.');
            Assert.AreEqual(-3, DispoNOSLine."Correction Quantity", 'A factor edit must preserve the signed correction.');
            Assert.AreEqual(27, DispoNOSLine."Plan Sales Quantity", 'Add the correction after the factored forecast exactly once.');
        end;
    end;

    [Test]
    procedure VariantProjectionCarriesWholePiecesWithoutDrift()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        IsolatedDispoNOSLine: Record "Dispo NOS Line";
        ItemVariant: Record "Item Variant";
        PeriodNo: Integer;
        RecalculationNo: Integer;
    begin
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1.2);
        LibraryInventory.CreateItemVariant(ItemVariant, DispoNOSLine."Item No.");
        CreateLine(IsolatedDispoNOSLine, DispoNOSHeader, ItemVariant."Item No.", ItemVariant.Code, 4, 1, 1.2);
        IsolatedDispoNOSLine.Validate("Ref. Depot Quantity", 1.4);
        IsolatedDispoNOSLine.Modify();

        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Plan Order Quantity" := 2;
            DispoNOSLine."Purch. Order Quantity" := 4;
            DispoNOSLine."Advice Quantity" := 1;
            DispoNOSLine.Validate("Ref. Depot Quantity", 2.4);
            DispoNOSLine.Modify();
        end;

        for RecalculationNo := 1 to 2 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", 1);
            DispoNOSLine.Validate("Ref. Depot Quantity", 2.4);
            DispoNOSLine.Modify();

            for PeriodNo := 1 to 3 do begin
                DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
                Assert.AreEqual(3, DispoNOSLine."Plan Sales Quantity", 'Keep whole-piece planned sales on revalidation.');
                Assert.AreEqual(2, DispoNOSLine."Plan Order Quantity", 'Preserve integral planned receipts.');
                Assert.AreEqual(4, DispoNOSLine."Purch. Order Quantity", 'Preserve transaction-derived purchase quantities.');
                Assert.AreEqual(1, DispoNOSLine."Advice Quantity", 'Preserve transaction-derived advice quantities.');
                Assert.AreEqual(4 * (PeriodNo - 1), DispoNOSLine."Init. Inventory", 'Opening must equal the previous closing.');
                Assert.AreEqual(4 * PeriodNo, DispoNOSLine."Closing Inventory", 'Repeated validation must not introduce drift.');
                AssertInventoryEquation(DispoNOSLine);
            end;

            IsolatedDispoNOSLine.Get(DispoNOSHeader."No.", 4);
            Assert.AreEqual(2, IsolatedDispoNOSLine."Plan Sales Quantity", 'Do not change another variant.');
            Assert.AreEqual(0, IsolatedDispoNOSLine."Init. Inventory", 'Do not carry inventory into another variant.');
            Assert.AreEqual(-2, IsolatedDispoNOSLine."Closing Inventory", 'Keep the other variant inventory isolated.');
            AssertInventoryEquation(IsolatedDispoNOSLine);
        end;
    end;

    [Test]
    procedure CompleteProjectionNormalizesLegacyAndMatchesVariant()
    var
        VariantHeader: Record "Dispo NOS Header";
        LegacyHeader: Record "Dispo NOS Header";
        VariantLine: Record "Dispo NOS Line";
        LegacyLine: Record "Dispo NOS Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PeriodNo: Integer;
        RecalculationNo: Integer;
    begin
        CreateThreePeriodFixture(VariantHeader, VariantLine, 1.2);
        CreateThreePeriodFixture(LegacyHeader, LegacyLine, 1.2);
        for PeriodNo := 1 to 3 do begin
            VariantLine.Get(VariantHeader."No.", PeriodNo);
            VariantLine."Correction Quantity" := 0.1;
            VariantLine."Plan Order Quantity" := 4;
            VariantLine.Validate("Ref. Depot Quantity", 2.4);
            VariantLine.Modify();

            LegacyLine.Get(LegacyHeader."No.", PeriodNo);
            LegacyLine."Ref. Depot Quantity" := 2.4;
            LegacyLine."Correction Quantity" := 0.1;
            LegacyLine."Plan Sales Quantity" := 2.88;
            LegacyLine."Plan Order Quantity" := 4;
            if PeriodNo = 1 then
                LegacyLine."Plan Order Quantity" := 3.6;
            LegacyLine.Modify();
        end;

        for RecalculationNo := 1 to 2 do begin
            DispoPlanNOSMgt.CalcInventoryProjectionComplete(LegacyHeader);

            for PeriodNo := 1 to 3 do begin
                VariantLine.Get(VariantHeader."No.", PeriodNo);
                LegacyLine.Get(LegacyHeader."No.", PeriodNo);
                Assert.AreEqual(3, LegacyLine."Plan Sales Quantity", 'Complete must normalize legacy fractional demand.');
                Assert.AreEqual(4, LegacyLine."Plan Order Quantity", 'Normalize legacy orders and preserve integral orders.');
                Assert.AreEqual(0, LegacyLine."Ref. Sales Quantity", 'The fixture must have no historical sales.');
                Assert.AreEqual(2.4, LegacyLine."Ref. Depot Quantity", 'Complete must preserve decimal depot inputs.');
                Assert.AreEqual(0.1, LegacyLine."Correction Quantity", 'Complete must preserve manual corrections.');
                Assert.AreEqual(2.4, LegacyLine."Plan Quantity Base", 'Complete must retain the unrounded basis without correction.');
                Assert.AreEqual(1.2, LegacyLine."Planning Factor", 'Complete must preserve decimal planning factors.');
                Assert.AreEqual(VariantLine."Plan Sales Quantity", LegacyLine."Plan Sales Quantity", 'Projection paths must agree on demand.');
                Assert.AreEqual(VariantLine."Plan Order Quantity", LegacyLine."Plan Order Quantity", 'Projection paths must agree on planned receipts.');
                Assert.AreEqual(VariantLine."Init. Inventory", LegacyLine."Init. Inventory", 'Projection paths must agree on carry-forward.');
                Assert.AreEqual(VariantLine."Closing Inventory", LegacyLine."Closing Inventory", 'Projection paths must agree on closing inventory.');
                Assert.AreEqual(PeriodNo - 1, LegacyLine."Init. Inventory", 'Complete must carry the previous closing forward.');
                Assert.AreEqual(PeriodNo, LegacyLine."Closing Inventory", 'Repeated Complete calculation must be idempotent.');
                AssertInventoryEquation(VariantLine);
                AssertInventoryEquation(LegacyLine);
            end;
        end;
    end;

    [Test]
    procedure MatrixUsesStoredPlansAndUnroundedInventoryAverages()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        SecondVariantLine: Record "Dispo NOS Line";
        SecondItemVariant: Record "Item Variant";
        TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        DepotQuantity: Decimal;
        PeriodNo: Integer;
    begin
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        LibraryInventory.CreateItemVariant(SecondItemVariant, DispoNOSLine."Item No.");
        for PeriodNo := 1 to 3 do
            CreateLine(SecondVariantLine, DispoNOSHeader, SecondItemVariant."Item No.", SecondItemVariant.Code, PeriodNo + 3, PeriodNo, 1);

        for PeriodNo := 1 to 3 do begin
            DepotQuantity := 1.4;
            if PeriodNo = 3 then
                DepotQuantity := 0.4;
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine.Validate("Ref. Depot Quantity", DepotQuantity);
            DispoNOSLine.Modify();
            SecondVariantLine.Get(DispoNOSHeader."No.", PeriodNo + 3);
            SecondVariantLine.Validate("Ref. Depot Quantity", DepotQuantity);
            SecondVariantLine.Modify();
        end;

        Assert.AreEqual(3, DispoPlanNOSMgt.GetTotalPeriodColumns(DispoNOSHeader), 'Use the configured period divisor.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        SecondVariantLine.Get(DispoNOSHeader."No.", 4);
        Assert.AreEqual(1, DispoNOSLine."Plan Sales Quantity", 'Persist the first rounded SKU demand.');
        Assert.AreEqual(1, SecondVariantLine."Plan Sales Quantity", 'Persist the second rounded SKU demand.');
        InitializeMatrix(TempDispoNOSMatrix, DispoNOSLine);

        DispoPlanNOSMgt.CalcTempValueArray(TempDispoNOSMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 1, 1, 0, 2);

        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::StartInv;
        DispoPlanNOSMgt.CalcTempValueArray(TempDispoNOSMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, -1, -2, -1);

        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ClosInv;
        DispoPlanNOSMgt.CalcTempValueArray(TempDispoNOSMatrix, ValueArray);
        AssertMatrixValues(ValueArray, -1, -2, -2, -5 / 3);
        Assert.AreNotEqual(Round(ValueArray[100], 1), ValueArray[100], 'Keep the fractional inventory average.');
        Assert.AreNotEqual(ValueArray[3], ValueArray[100], 'Inventory total is not the final closing balance.');

        TempDispoNOSMatrix."Variant Code" := '';
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryPlan;
        DispoPlanNOSMgt.CalcTempValueArray(TempDispoNOSMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 2, 2, 0, 4);
        Assert.AreNotEqual(Round(1.4 + 1.4, 1), ValueArray[1], 'Sum rounded lines, not raw colour demand.');

        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::ColourSummaryClosInv;
        DispoPlanNOSMgt.CalcTempValueArray(TempDispoNOSMatrix, ValueArray);
        AssertMatrixValues(ValueArray, -2, -4, -4, -10 / 3);
        Assert.AreNotEqual(Round(ValueArray[100], 1), ValueArray[100], 'Do not round the colour inventory average.');
    end;

    local procedure VerifyPlannedSales(Quantity: Decimal; ExpectedQuantity: Decimal)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);
        DispoNOSLine.Validate("Ref. Depot Quantity", Quantity);
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");

        Assert.AreEqual(ExpectedQuantity, DispoNOSLine."Plan Sales Quantity", 'Compare the rounded forecast with zero outstanding sales before the final plan.');
        Assert.AreEqual(Quantity, DispoNOSLine."Ref. Depot Quantity", 'Keep the decimal source quantity.');
        Assert.AreEqual(Quantity, DispoNOSLine."Plan Quantity Base", 'Keep the full planning base.');
        Assert.AreEqual(1, DispoNOSLine."Planning Factor", 'Keep the persisted planning factor.');
        Assert.AreEqual(-ExpectedQuantity, DispoNOSLine."Closing Inventory", 'Project exactly the stored planned quantity.');
        AssertInventoryEquation(DispoNOSLine);
    end;

    local procedure VerifyManualPlanOrder(Quantity: Decimal; ExpectedQuantity: Decimal)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, 1);

        DispoNOSLine.Validate("Plan Order Quantity", Quantity);
        DispoNOSLine.Modify();
        DispoNOSLine.Get(DispoNOSLine."Document No.", DispoNOSLine."Line No.");

        Assert.AreEqual(ExpectedQuantity, DispoNOSLine."Plan Order Quantity", 'Persist whole-piece manual orders.');
        Assert.AreEqual(ExpectedQuantity, DispoNOSLine."Closing Inventory", 'Project the rounded manual order.');
        AssertInventoryEquation(DispoNOSLine);
    end;

    local procedure CreateFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; PlanningFactor: Decimal)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        DispoNOSHeader.Init();
        DispoNOSHeader."No." := Item."No.";
        DispoNOSHeader."NOS Period Type" := DispoNOSHeader."NOS Period Type"::Month;
        DispoNOSHeader."Start Date" := CalcDate('<CM+1D>', WorkDate());
        DispoNOSHeader."End Date" := CalcDate('<3M-1D>', DispoNOSHeader."Start Date");
        DispoNOSHeader."Periods Before" := 1;
        DispoNOSHeader."Periods After" := 1;
        DispoNOSHeader.Insert();

        CreateLine(DispoNOSLine, DispoNOSHeader, Item."No.", ItemVariant.Code, 1, 1, PlanningFactor);
    end;

    local procedure CreateThreePeriodFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; PlanningFactor: Decimal)
    var
        ItemNo: Code[20];
        VariantCode: Code[10];
        PeriodNo: Integer;
    begin
        CreateFixture(DispoNOSHeader, DispoNOSLine, PlanningFactor);
        ItemNo := DispoNOSLine."Item No.";
        VariantCode := DispoNOSLine."Variant Code";
        for PeriodNo := 2 to 3 do
            CreateLine(DispoNOSLine, DispoNOSHeader, ItemNo, VariantCode, PeriodNo, PeriodNo, PlanningFactor);
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
    end;

    local procedure CreateLine(var DispoNOSLine: Record "Dispo NOS Line"; DispoNOSHeader: Record "Dispo NOS Header"; ItemNo: Code[20]; VariantCode: Code[10]; LineNo: Integer; PeriodNo: Integer; PlanningFactor: Decimal)
    var
        MonthOffsetLbl: Label '<%1M>', Locked = true, Comment = '%1 = number of months after the first period';
    begin
        DispoNOSLine.Init();
        DispoNOSLine."Document No." := DispoNOSHeader."No.";
        DispoNOSLine."Line No." := LineNo;
        DispoNOSLine."Line Type" := DispoNOSLine."Line Type"::SKU;
        DispoNOSLine."Item No." := ItemNo;
        DispoNOSLine."Variant Code" := VariantCode;
        DispoNOSLine."Period No." := PeriodNo;
        DispoNOSLine."Start Date" := CalcDate(StrSubstNo(MonthOffsetLbl, PeriodNo - 1), DispoNOSHeader."Start Date");
        DispoNOSLine."End Date" := CalcDate('<CM>', DispoNOSLine."Start Date");
        DispoNOSLine."Planning Factor" := PlanningFactor;
        DispoNOSLine.Insert();
    end;

    local procedure InitializeMatrix(var TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary; DispoNOSLine: Record "Dispo NOS Line")
    begin
        TempDispoNOSMatrix.Init();
        TempDispoNOSMatrix."Document No." := DispoNOSLine."Document No.";
        TempDispoNOSMatrix."Item No." := DispoNOSLine."Item No.";
        TempDispoNOSMatrix."Variant Code" := DispoNOSLine."Variant Code";
        TempDispoNOSMatrix."Colour Code" := DispoNOSLine."Colour Code";
        TempDispoNOSMatrix."Line Type" := TempDispoNOSMatrix."Line Type"::Plan;
    end;

    local procedure AssertMatrixValues(ValueArray: array[100] of Decimal; FirstPeriod: Decimal; SecondPeriod: Decimal; ThirdPeriod: Decimal; Total: Decimal)
    begin
        Assert.AreEqual(FirstPeriod, ValueArray[1], 'First matrix period must use stored quantities.');
        Assert.AreEqual(SecondPeriod, ValueArray[2], 'Second matrix period must use stored quantities.');
        Assert.AreEqual(ThirdPeriod, ValueArray[3], 'Third matrix period must use stored quantities.');
        Assert.AreEqual(Total, ValueArray[100], 'Matrix total must use the documented sum or exact inventory average.');
    end;

    local procedure AssertInventoryEquation(DispoNOSLine: Record "Dispo NOS Line")
    begin
        Assert.AreEqual(
            DispoNOSLine."Init. Inventory" - DispoNOSLine."Plan Sales Quantity" +
            DispoNOSLine."Plan Order Quantity" + DispoNOSLine."Purch. Order Quantity" + DispoNOSLine."Advice Quantity",
            DispoNOSLine."Closing Inventory", 'Stored quantities must satisfy the inventory equation exactly.');
    end;

    /// <summary>
    /// Scoped average sales drive every plan period, including the forecast deducted from future inventory.
    /// </summary>
    [Test]
    procedure CompleteProjectionIncludesOnlyAssignedLocations()
    begin
        VerifyCompleteProjection(false);
    end;

    /// <summary>
    /// Colour-level averages aggregate member variants and remain the forecast input in future periods.
    /// </summary>
    [Test]
    procedure ColourProjectionIncludesAllMemberVariants()
    begin
        VerifyCompleteProjection(true);
    end;

    local procedure VerifyCompleteProjection(PlanByColour: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        SourceSkuLine: Record "Dispo NOS Line";
        AllSkuLines: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        CustomerDetailLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        NonmemberLocation: Record Location;
        Location: Record Location;
        Customer: Record Customer;
        OtherVariant: Record "Item Variant";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 2);
        Assert.IsFalse(Location.Get(LocationGroup.Code), 'The group code must not be a Location code.');
        LibraryWarehouse.CreateLocationWMS(NonmemberLocation, false, false, false, false, false);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);

        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.FindSet();
        CreateSourceQuantities(DispoNOSLine, Customer."No.", LocationAssigned."Location Code", 10, 4, 1, 2, 2);
        LocationAssigned.Next();
        SourceSkuLine := DispoNOSLine;
        if PlanByColour then begin
            CreateVariantForColour(OtherVariant, SourceSkuLine."Item No.", SourceSkuLine."Colour Code");
            SourceSkuLine."Variant Code" := OtherVariant.Code;
        end;
        CreateSourceQuantities(SourceSkuLine, Customer."No.", LocationAssigned."Location Code", 20, 6, 2, 3, 3);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", NonmemberLocation.Code, 100, 70, 60, 50, 50);
        SetAdviceTargets(DispoNOSHeader."No.", LocationAssigned."Location Code", NonmemberLocation.Code);
        CreateExcludedSources(DispoNOSLine, Customer."No.", LocationAssigned."Location Code");

        if PlanByColour then begin
            DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemColour;
            DispoNOSHeader.Modify();
            AllSkuLines.SetRange("Document No.", DispoNOSHeader."No.");
            AllSkuLines.ModifyAll("Variant Code", '');
        end;

        CalculateProjection(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        AssertQuantities(DispoNOSLine, 30, 10, 3, 5, 5, 40);
        AssertFilteredHistory(DispoNOSHeader, DispoNOSLine, Customer."No.", 5);
        FutureLine.Get(DispoNOSHeader."No.", 20000);
        Assert.AreEqual(40, FutureLine."Init. Inventory", 'Future inventory must carry forward the scoped closing inventory.');

        DispoPlanNOSMgt.CreateCustomerLines(DispoNOSHeader);
        CreateCustomerDetails(DispoNOSHeader."No.");
        CustomerDetailLine.Get(DispoNOSHeader."No.", 10001);
        Assert.AreEqual(5, CustomerDetailLine."Ref. Sales Quantity", 'Customer primary-colour history must use the same members.');

        PreviousWorkDate := WorkDate();
        WorkDate(DMY2Date(15, 10, 2026));
        DispoNOSLine.Validate("Plan Order Quantity", 4);
        DispoNOSLine.Modify();
        WorkDate(PreviousWorkDate);
        AssertQuantities(DispoNOSLine, 30, 10, 3, 5, 5, 44);
        FutureLine.Get(DispoNOSHeader."No.", 20000);
        Assert.AreEqual(44, FutureLine."Init. Inventory", 'Order-quantity validation must update future inventory.');
        Assert.AreEqual(5, FutureLine."Average Sales Quantity", 'The same scoped calculation window applies to the future period.');
        Assert.AreEqual(5, FutureLine."Plan Sales Quantity", 'Deduct the future forecast independently of its previous-year history.');
        Assert.AreEqual(39, FutureLine."Closing Inventory", 'Future closing inventory is the scoped carry-forward minus its forecast.');
        AssertInventoryEquation(FutureLine);

        WorkDate(DMY2Date(15, 10, 2026));
        DispoNOSLine.Validate("Correction Quantity", 1);
        DispoNOSLine.Modify();
        WorkDate(PreviousWorkDate);
        Assert.AreEqual(30, DispoNOSLine."Init. Inventory", 'CalcPlanValue must retain the member-scoped inventory anchor.');
        Assert.AreEqual(6, DispoNOSLine."Plan Sales Quantity", 'The existing correction calculation must remain in effect.');
        Assert.AreEqual(43, DispoNOSLine."Closing Inventory", 'Correction validation must use member-scoped inventory.');
        FutureLine.Get(DispoNOSHeader."No.", 20000);
        Assert.AreEqual(43, FutureLine."Init. Inventory", 'Correction validation must carry forward to future periods.');
        Assert.AreEqual(38, FutureLine."Closing Inventory", 'The future period still deducts its own five-unit forecast after a current correction.');
        AssertInventoryEquation(FutureLine);
    end;

    [Test]
    procedure BlankSelectionIncludesBlankLocationRecords()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        Customer: Record Customer;
        Location: Record Location;
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", Location.Code, 10, 4, 1, 2, 2);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", '', 20, 6, 2, 3, 3);

        CalculateProjection(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        Assert.AreEqual('', DispoNOSHeader.GetLocationFilter(), 'Blank selection must remain unfiltered.');
        AssertQuantities(DispoNOSLine, 30, 10, 3, 5, 5, 40);
        AssertFilteredHistory(DispoNOSHeader, DispoNOSLine, Customer."No.", 5);
    end;

    [Test]
    procedure EmptyGroupDoesNotMatchBlankLocations()
    begin
        VerifyEmptyGroup(false);
    end;

    [Test]
    procedure OrphanOnlyGroupDoesNotMatchBlankLocations()
    begin
        VerifyEmptyGroup(true);
    end;

    local procedure VerifyEmptyGroup(OrphanOnly: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        DispoNOSCustomer: Record "Dispo NOS Customer";
        LocationGroup: Record "BET FN Location Group";
        Location: Record Location;
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        OrphanCode: Code[10];
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 0);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", Location.Code, 100, 70, 60, 50, 50);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", '', 100, 70, 60, 50, 50);
        if OrphanOnly then begin
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
            OrphanCode := Location.Code;
            Location.Delete(false);
            AssignLocation(LocationGroup.Code, OrphanCode);
            CreateSourceQuantities(DispoNOSLine, Customer."No.", OrphanCode, 100, 70, 60, 50, 50);
        end;
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);

        CalculateProjection(DispoNOSHeader);
        DispoPlanNOSMgt.CreateCustomerLines(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        AssertQuantities(DispoNOSLine, 0, 0, 0, 0, 0, 0);
        AssertFilteredHistory(DispoNOSHeader, DispoNOSLine, Customer."No.", 0);
        DispoNOSCustomer.SetRange("Document No.", DispoNOSHeader."No.");
        Assert.IsTrue(DispoNOSCustomer.IsEmpty(), 'An empty set of valid members must not discover customers.');
    end;

    [Test]
    procedure MissingGroupFailsBeforeCalculatedValuesChange()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        Location: Record Location;
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 0);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        if not Location.Get(LocationGroup.Code) then begin
            Location.Init();
            Location.Code := LocationGroup.Code;
            Location.Insert();
        end;
        CreateSourceQuantities(DispoNOSLine, Customer."No.", Location.Code, 100, 70, 60, 50, 50);
        LocationGroup.Delete();
        DispoNOSLine."Init. Inventory" := 123;
        DispoNOSLine."Ref. Sales Quantity" := 456;
        DispoNOSLine.Modify();
        Commit();

        PreviousWorkDate := WorkDate();
        WorkDate(DMY2Date(15, 10, 2026));
        asserterror DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        WorkDate(PreviousWorkDate);

        Assert.ExpectedError(LocationGroup.TableCaption());
        Assert.ExpectedError(LocationGroup.Code);
        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        Assert.AreEqual(123, DispoNOSLine."Init. Inventory", 'An unknown group must fail before writing inventory.');
        Assert.AreEqual(456, DispoNOSLine."Ref. Sales Quantity", 'An unknown group must fail before writing history.');
    end;

    [Test]
    procedure GroupCodeLocationIsNotAnImplicitMember()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        Location: Record Location;
        Customer: Record Customer;
        MemberCode: Code[10];
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        MemberCode := GetSingleMember(LocationGroup.Code);
        Assert.AreNotEqual(LocationGroup.Code, MemberCode, 'The identically named location must not be assigned.');
        if not Location.Get(LocationGroup.Code) then begin
            Location.Init();
            Location.Code := LocationGroup.Code;
            Location.Insert();
        end;
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", MemberCode, 10, 4, 1, 2, 2);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", Location.Code, 100, 70, 60, 50, 50);

        CalculateProjection(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        AssertQuantities(DispoNOSLine, 10, 4, 1, 2, 2, 14);
        AssertFilteredHistory(DispoNOSHeader, DispoNOSLine, Customer."No.", 2);
    end;

    [Test]
    procedure MembershipChangesApplyOnNextFullCalculation()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        NewLocation: Record Location;
        Customer: Record Customer;
        OriginalMemberCode: Code[10];
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        OriginalMemberCode := GetSingleMember(LocationGroup.Code);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        LibraryWarehouse.CreateLocationWMS(NewLocation, false, false, false, false, false);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", OriginalMemberCode, 10, 4, 1, 2, 2);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", NewLocation.Code, 20, 6, 2, 3, 3);
        CalculateProjection(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        AssertQuantities(DispoNOSLine, 10, 4, 1, 2, 2, 14);

        AssignLocation(LocationGroup.Code, NewLocation.Code);
        CalculateProjection(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        AssertQuantities(DispoNOSLine, 30, 10, 3, 5, 5, 40);

        LocationAssigned.Get(LocationGroup.Code, OriginalMemberCode);
        LocationAssigned.Delete();
        CalculateProjection(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        AssertQuantities(DispoNOSLine, 20, 6, 2, 3, 3, 26);
    end;

    [Test]
    procedure LiteralMemberCodesMatchOnlyExactLocations()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        MemberLocation: Record Location;
        NonmemberLocation: Record Location;
        FilteredLocation: Record Location;
        Customer: Record Customer;
        LiteralSuffixes: List of [Text];
        Suffix: Text;
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 0);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        LiteralSuffixes.Add('|');
        LiteralSuffixes.Add('*');
        LiteralSuffixes.Add('&');
        LiteralSuffixes.Add('()');
        LiteralSuffixes.Add('''');
        foreach Suffix in LiteralSuffixes do begin
            LibraryWarehouse.CreateLocationWMS(NonmemberLocation, false, false, false, false, false);
            MemberLocation.Init();
            MemberLocation.Code := CopyStr(CopyStr(NonmemberLocation.Code, 1, 8) + Suffix, 1, MaxStrLen(MemberLocation.Code));
            MemberLocation.Insert();
            AssignLocation(LocationGroup.Code, MemberLocation.Code);
            CreateSourceQuantities(DispoNOSLine, Customer."No.", MemberLocation.Code, 1, 1, 1, 1, 1);
            CreateSourceQuantities(DispoNOSLine, Customer."No.", NonmemberLocation.Code, 100, 100, 100, 100, 100);
        end;

        CalculateProjection(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        FilteredLocation.SetFilter(Code, DispoNOSHeader.GetLocationFilter());
        Assert.AreEqual(5, FilteredLocation.Count(), 'Filter operators and apostrophes must be literal location-code characters.');
        AssertQuantities(DispoNOSLine, 5, 5, 5, 5, 5, 10);
        AssertFilteredHistory(DispoNOSHeader, DispoNOSLine, Customer."No.", 5);
    end;

    [Test]
    procedure LongFilterIncludesEveryMemberWithoutTruncation()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        FilteredLocation: Record Location;
        NonmemberLocation: Record Location;
        Customer: Record Customer;
        LocationFilter: Text;
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 64);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.FindSet();
        repeat
            CreateSourceQuantities(DispoNOSLine, Customer."No.", LocationAssigned."Location Code", 1, 1, 1, 1, 1);
        until LocationAssigned.Next() = 0;
        LibraryWarehouse.CreateLocationWMS(NonmemberLocation, false, false, false, false, false);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", NonmemberLocation.Code, 100, 100, 100, 100, 100);

        CalculateProjection(DispoNOSHeader);

        LocationFilter := DispoNOSHeader.GetLocationFilter();
        Assert.IsTrue(StrLen(LocationFilter) > 250, 'The fixture must exceed the former short-filter boundary.');
        FilteredLocation.SetFilter(Code, LocationFilter);
        Assert.AreEqual(64, FilteredLocation.Count(), 'All assigned locations must survive filter expansion.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        AssertQuantities(DispoNOSLine, 64, 64, 64, 64, 64, 128);
        AssertFilteredHistory(DispoNOSHeader, DispoNOSLine, Customer."No.", 64);
    end;

    [Test]
    procedure ComparisonHistoryAndCustomerDiscoveryUseMembers()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        ComparisonSkuLine: Record "Dispo NOS Line";
        AllSkuLines: Record "Dispo NOS Line";
        CustomerDetailLine: Record "Dispo NOS Line";
        DispoNOSCustomer: Record "Dispo NOS Customer";
        LocationGroup: Record "BET FN Location Group";
        NonmemberLocation: Record Location;
        Customer: Record Customer;
        OutsideOnlyCustomer: Record Customer;
        ManualActiveCustomer: Record Customer;
        ManualInactiveCustomer: Record Customer;
        Item: Record Item;
        ComparisonColour: Record "BET FN Colour";
        AssignedColour: Record "BET FN Colours Assigned";
        ComparisonVariant: Record "Item Variant";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        MemberCode: Code[10];
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        MemberCode := GetSingleMember(LocationGroup.Code);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        LibraryWarehouse.CreateLocationWMS(NonmemberLocation, false, false, false, false, false);
        Item.Get(DispoNOSLine."Item No.");
        InventoryScenario.CreateColour(ComparisonColour);
        InventoryScenario.CreateAssignedColour(AssignedColour, Item, ComparisonColour);
        CreateVariantForColour(ComparisonVariant, Item."No.", ComparisonColour.Code);
        ComparisonSkuLine := DispoNOSLine;
        ComparisonSkuLine."Colour Code" := ComparisonColour.Code;
        ComparisonSkuLine."Variant Code" := ComparisonVariant.Code;
        AllSkuLines.SetRange("Document No.", DispoNOSHeader."No.");
        AllSkuLines.ModifyAll("Comparison Colour Code", ComparisonColour.Code);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", NonmemberLocation.Code, 0, 0, 0, 0, 50);
        CreateSourceQuantities(ComparisonSkuLine, Customer."No.", MemberCode, 0, 0, 0, 0, 5);
        CreateHeadEstablishment(OutsideOnlyCustomer);
        CreateHeadEstablishment(ManualActiveCustomer);
        CreateHeadEstablishment(ManualInactiveCustomer);
        CreateSourceQuantities(DispoNOSLine, OutsideOnlyCustomer."No.", NonmemberLocation.Code, 0, 0, 0, 0, 60);
        CreateSourceQuantities(DispoNOSLine, ManualActiveCustomer."No.", NonmemberLocation.Code, 0, 0, 0, 0, 70);
        CreateSourceQuantities(DispoNOSLine, ManualInactiveCustomer."No.", NonmemberLocation.Code, 0, 0, 0, 0, 80);
        CreateCustomerAssignment(DispoNOSHeader."No.", ManualActiveCustomer."No.", true);
        CreateCustomerAssignment(DispoNOSHeader."No.", ManualInactiveCustomer."No.", false);

        CalculateProjection(DispoNOSHeader);
        DispoPlanNOSMgt.CreateCustomerLines(DispoNOSHeader);
        CreateCustomerDetails(DispoNOSHeader."No.");

        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        Assert.AreEqual(5, DispoNOSLine."Ref. Sales Quantity", 'An outside-only primary sale must not suppress member comparison-colour history.');
        Assert.AreEqual(5, DispoNOSLine."Plan Sales Quantity", 'Scoped comparison-colour history must drive SKU planning.');
        CustomerDetailLine.SetRange("Document No.", DispoNOSHeader."No.");
        CustomerDetailLine.SetRange("Line Type", CustomerDetailLine."Line Type"::Customer);
        CustomerDetailLine.SetRange("Start Date", DispoNOSHeader."Start Date");
        CustomerDetailLine.SetRange("Customer No.", Customer."No.");
        CustomerDetailLine.FindFirst();
        Assert.AreEqual(5, CustomerDetailLine."Ref. Sales Quantity", 'Customer detail fallback must apply the same member filter.');
        CustomerDetailLine.SetRange("Customer No.", ManualActiveCustomer."No.");
        CustomerDetailLine.FindFirst();
        Assert.AreEqual(0, CustomerDetailLine."Ref. Sales Quantity", 'A manually active outside customer must have zero scoped history.');
        CustomerDetailLine.SetRange("Customer No.", ManualInactiveCustomer."No.");
        Assert.IsTrue(CustomerDetailLine.IsEmpty(), 'Inactive assignments must remain excluded from detail creation.');

        DispoNOSCustomer.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSCustomer.SetRange("Customer No.", OutsideOnlyCustomer."No.");
        Assert.IsTrue(DispoNOSCustomer.IsEmpty(), 'Outside-only sales must not discover a new customer.');
        DispoNOSCustomer.SetRange("Customer No.", ManualActiveCustomer."No.");
        DispoNOSCustomer.FindFirst();
        Assert.IsTrue(DispoNOSCustomer.Active, 'Existing manual active assignments must not be pruned.');
        DispoNOSCustomer.SetRange("Customer No.", ManualInactiveCustomer."No.");
        DispoNOSCustomer.FindFirst();
        Assert.IsFalse(DispoNOSCustomer.Active, 'Existing inactive assignments must not be reactivated.');
    end;

    /// <summary>
    /// Historical boundaries and the current work-date anchor retain the exact assigned-location scope.
    /// Current-period receipts affect the closing projection, not the period opening stock.
    /// </summary>
    [Test]
    procedure PeriodStartAndWorkDateAnchorsRemainScoped()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        NonmemberLocation: Record Location;
        Customer: Record Customer;
        VariantCode: Code[10];
        ColourCode: Code[35];
        MemberCode: Code[10];
        CurrentStartDate: Date;
        PreviousWorkDate: Date;
    begin
        CreateLocationGroupFixture(DispoNOSHeader, DispoNOSLine, Customer);
        VariantCode := DispoNOSLine."Variant Code";
        ColourCode := DispoNOSLine."Colour Code";
        CurrentStartDate := DispoNOSHeader."Start Date";
        DispoNOSHeader."Start Date" := CalcDate('<-1M>', CurrentStartDate);
        DispoNOSHeader.Modify();
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.DeleteAll();
        DispoNOSLine.Reset();
        CreateSkuLine(DispoNOSLine, DispoNOSHeader, VariantCode, ColourCode, DispoNOSHeader."Start Date", 10000);
        CreateSkuLine(DispoNOSLine, DispoNOSHeader, VariantCode, ColourCode, CurrentStartDate, 20000);
        CreateSkuLine(DispoNOSLine, DispoNOSHeader, VariantCode, ColourCode, CalcDate('<1M>', CurrentStartDate), 30000);
        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        InventoryItemRequestHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        MemberCode := GetSingleMember(LocationGroup.Code);
        SelectLocationGroup(DispoNOSHeader, LocationGroup.Code);
        LibraryWarehouse.CreateLocationWMS(NonmemberLocation, false, false, false, false, false);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", MemberCode, 10, 4, 1, 2, 2);
        CreateSourceQuantities(DispoNOSLine, Customer."No.", NonmemberLocation.Code, 100, 70, 60, 50, 50);
        CreateLedgerEntry(DispoNOSLine, Customer."No.", MemberCode, DispoNOSHeader."Start Date", 7, false);
        CreateLedgerEntry(DispoNOSLine, Customer."No.", MemberCode, DMY2Date(15, 10, 2026), 3, false);
        CreateLedgerEntry(DispoNOSLine, Customer."No.", MemberCode, DMY2Date(16, 10, 2026), 100, false);

        CalculateProjection(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        Assert.AreEqual(0, DispoNOSLine."Average Sales Quantity", 'Sales from August must not enter the completed September forecast window.');
        Assert.AreEqual(0, DispoNOSLine."Plan Quantity Base", 'Previous-year display quantities must not replace the recent forecast basis.');
        AssertQuantities(DispoNOSLine, 10, 4, 0, 2, 2, 0, 17);
        DispoNOSLine.Get(DispoNOSHeader."No.", 20000);
        AssertQuantities(DispoNOSLine, 17, 0, 1, 0, 0, 1, 19);
        DispoNOSLine.Get(DispoNOSHeader."No.", 30000);
        AssertQuantities(DispoNOSLine, 19, 0, 0, 0, 0, 0, 19);

        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
        PreviousWorkDate := WorkDate();
        WorkDate(DMY2Date(15, 10, 2026));
        DispoNOSLine.Validate("Plan Order Quantity", 4);
        DispoNOSLine.Modify();
        WorkDate(PreviousWorkDate);
        AssertQuantities(DispoNOSLine, 10, 4, 0, 2, 2, 0, 17);
        Assert.AreEqual(4, DispoNOSLine."Plan Order Quantity", 'Preserve the historical manual proposal without turning it into posted inventory.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 20000);
        AssertQuantities(DispoNOSLine, 17, 0, 1, 0, 0, 1, 19);
        DispoNOSLine.Get(DispoNOSHeader."No.", 30000);
        Assert.AreEqual(19, DispoNOSLine."Init. Inventory", 'Past-period edits must carry forward the scoped current-period anchor after its planned sales.');
    end;

    /// <summary>
    /// Location-only scenarios use one completed month so recent sales are an independent forecast input.
    /// </summary>
    local procedure CreateLocationGroupFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line"; var Customer: Record Customer)
    var
        PlanningSetup: Record "BET FN Planning Setup";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        PrepareNOSCalculationSetup(PlanningSetup);
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        CreateHeadEstablishment(Customer);

        DispoNOSHeader.Init();
        DispoNOSHeader."No." := Item."No.";
        DispoNOSHeader."Item No. Filter" := Item."No.";
        DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemVariant;
        DispoNOSHeader."NOS Period Type" := DispoNOSHeader."NOS Period Type"::Month;
        DispoNOSHeader."Start Date" := CalcDate('<-CM>', DMY2Date(15, 10, 2026));
        DispoNOSHeader."End Date" := CalcDate('<CM+1M>', DispoNOSHeader."Start Date");
        DispoNOSHeader."Periods Before" := 1;
        DispoNOSHeader."Periods After" := 1;
        DispoNOSHeader.Insert();
        DispoNOSHeader.Validate("Calculation Periods", 1);
        DispoNOSHeader.Validate("Include Current Period", false);
        DispoNOSHeader.Validate("Count Zero Periods", true);
        DispoNOSHeader.Modify();

        CreateSkuLine(DispoNOSLine, DispoNOSHeader, ItemVariant.Code, ItemVariant."BET FN Colour", DispoNOSHeader."Start Date", 10000);
        CreateSkuLine(DispoNOSLine, DispoNOSHeader, ItemVariant.Code, ItemVariant."BET FN Colour", CalcDate('<1M>', DispoNOSHeader."Start Date"), 20000);
        DispoNOSLine.Get(DispoNOSHeader."No.", 10000);
    end;

    local procedure CreateSkuLine(var DispoNOSLine: Record "Dispo NOS Line"; DispoNOSHeader: Record "Dispo NOS Header"; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; LineNo: Integer)
    begin
        DispoNOSLine.Init();
        DispoNOSLine."Document No." := DispoNOSHeader."No.";
        DispoNOSLine."Line No." := LineNo;
        DispoNOSLine."Line Type" := DispoNOSLine."Line Type"::SKU;
        DispoNOSLine."Item No." := DispoNOSHeader."Item No. Filter";
        DispoNOSLine."Variant Code" := VariantCode;
        DispoNOSLine."Colour Code" := ColourCode;
        DispoNOSLine."Start Date" := StartDate;
        DispoNOSLine."End Date" := CalcDate('<CM>', StartDate);
        DispoNOSLine."Period No." := LineNo div 10000;
        DispoNOSLine."Planning Factor" := 1;
        DispoNOSLine.Insert();
    end;

    local procedure CalculateProjection(DispoNOSHeader: Record "Dispo NOS Header")
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        WorkDate(DMY2Date(15, 10, 2026));
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        WorkDate(PreviousWorkDate);
    end;

    local procedure SelectLocationGroup(var DispoNOSHeader: Record "Dispo NOS Header"; LocationGroupCode: Code[10])
    begin
        DispoNOSHeader."Location Group" := LocationGroupCode;
        DispoNOSHeader.Modify();
    end;

    local procedure CreateCustomerDetails(DocumentNo: Code[20])
    var
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        PreviousWorkDate: Date;
    begin
        PreviousWorkDate := WorkDate();
        WorkDate(DMY2Date(15, 10, 2026));
        DispoPlanNOSMgt.CreateCustomerDetailLines(DocumentNo, false);
        WorkDate(PreviousWorkDate);
    end;

    local procedure AssignLocation(LocationGroupCode: Code[10]; LocationCode: Code[10])
    var
        LocationAssigned: Record "BET FN Location Assigned";
    begin
        LocationAssigned."Location Group Code" := LocationGroupCode;
        LocationAssigned."Location Code" := LocationCode;
        LocationAssigned.Insert();
    end;

    local procedure GetSingleMember(LocationGroupCode: Code[10]): Code[10]
    var
        LocationAssigned: Record "BET FN Location Assigned";
    begin
        LocationAssigned.SetRange("Location Group Code", LocationGroupCode);
        Assert.AreEqual(1, LocationAssigned.Count(), 'The fixture requires exactly one assignment.');
        LocationAssigned.FindFirst();
        exit(LocationAssigned."Location Code");
    end;

    local procedure CreateVariantForColour(var ItemVariant: Record "Item Variant"; ItemNo: Code[20]; ColourCode: Code[35])
    begin
        LibraryInventory.CreateItemVariant(ItemVariant, ItemNo);
        ItemVariant."BET FN Colour" := ColourCode;
        ItemVariant.Modify();
    end;

    local procedure CreateHeadEstablishment(var Customer: Record Customer)
    begin
        LibrarySales.CreateCustomer(Customer);
        Customer."BET FN Head Establishment No" := Customer."No.";
        Customer.Modify();
    end;

    local procedure CreateCustomerAssignment(DocumentNo: Code[20]; CustomerNo: Code[20]; Active: Boolean)
    var
        DispoNOSCustomer: Record "Dispo NOS Customer";
    begin
        DispoNOSCustomer."Document No." := DocumentNo;
        DispoNOSCustomer."Customer No." := CustomerNo;
        DispoNOSCustomer.Active := Active;
        DispoNOSCustomer.Insert(true);
    end;

    local procedure SetAdviceTargets(DocumentNo: Code[20]; MemberCode: Code[10]; NonmemberCode: Code[10])
    var
        AdviceLine: Record "BET FN Advice Line";
    begin
        AdviceLine.SetRange("Document No.", DocumentNo);
        AdviceLine.SetRange("Location Code", MemberCode);
        AdviceLine.FindFirst();
        AdviceLine."Target Location Code" := NonmemberCode;
        AdviceLine.Modify();
        AdviceLine.SetRange("Location Code", NonmemberCode);
        AdviceLine.FindFirst();
        AdviceLine."Target Location Code" := MemberCode;
        AdviceLine.Modify();
    end;

    local procedure CreateExcludedSources(SkuLine: Record "Dispo NOS Line"; CustomerNo: Code[20]; LocationCode: Code[10])
    var
        OtherSkuLine: Record "Dispo NOS Line";
        Item: Record Item;
        OtherItem: Record Item;
        OtherVariant: Record "Item Variant";
        OtherColour: Record "BET FN Colour";
        AssignedColour: Record "BET FN Colours Assigned";
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        LineNo: Integer;
    begin
        Item.Get(SkuLine."Item No.");
        InventoryScenario.CreateColour(OtherColour);
        InventoryScenario.CreateAssignedColour(AssignedColour, Item, OtherColour);
        CreateVariantForColour(OtherVariant, Item."No.", OtherColour.Code);
        OtherSkuLine := SkuLine;
        OtherSkuLine."Variant Code" := OtherVariant.Code;
        OtherSkuLine."Colour Code" := OtherColour.Code;
        CreateSourceQuantities(OtherSkuLine, CustomerNo, LocationCode, 100, 100, 100, 100, 100);

        InventoryScenario.CreateItemWithSingleVariant(OtherItem, OtherVariant);
        OtherSkuLine := SkuLine;
        OtherSkuLine."Item No." := OtherItem."No.";
        OtherSkuLine."Variant Code" := OtherVariant.Code;
        OtherSkuLine."Colour Code" := OtherVariant."BET FN Colour";
        CreateSourceQuantities(OtherSkuLine, CustomerNo, LocationCode, 100, 100, 100, 100, 100);

        OtherSkuLine := SkuLine;
        OtherSkuLine."Start Date" := CalcDate('<2M>', SkuLine."Start Date");
        CreatePurchaseLine(OtherSkuLine, LocationCode, 100);
        CreateSalesLine(OtherSkuLine, CustomerNo, LocationCode, 100);
        CreateAdviceLine(OtherSkuLine, LocationCode, 100);
        CreateLedgerEntry(SkuLine, CustomerNo, LocationCode, CalcDate('<-1Y-1D>', SkuLine."Start Date"), 100, false);
        CreateLedgerEntry(SkuLine, CustomerNo, LocationCode, CalcDate('<-1Y-1D>', SkuLine."Start Date"), -100, true);
        CreateLedgerEntry(SkuLine, CustomerNo, LocationCode, DMY2Date(16, 10, 2026), 100, false);

        LineNo := CreatePurchaseLine(SkuLine, LocationCode, 100);
        PurchaseLine.Get(PurchaseLine."Document Type"::Order, SkuLine."Document No.", LineNo);
        PurchaseLine.Delete(false);
        PurchaseLine."Document Type" := PurchaseLine."Document Type"::Quote;
        PurchaseLine.Insert();
        LineNo := CreatePurchaseLine(SkuLine, LocationCode, 100);
        PurchaseLine.Get(PurchaseLine."Document Type"::Order, SkuLine."Document No.", LineNo);
        PurchaseLine.Type := PurchaseLine.Type::" ";
        PurchaseLine.Modify();
        LineNo := CreateSalesLine(SkuLine, CustomerNo, LocationCode, 100);
        SalesLine.Get(SalesLine."Document Type"::Order, SkuLine."Document No.", LineNo);
        SalesLine.Delete(false);
        SalesLine."Document Type" := SalesLine."Document Type"::Quote;
        SalesLine.Insert();
        LineNo := CreateSalesLine(SkuLine, CustomerNo, LocationCode, 100);
        SalesLine.Get(SalesLine."Document Type"::Order, SkuLine."Document No.", LineNo);
        SalesLine.Type := SalesLine.Type::" ";
        SalesLine.Modify();
    end;

    local procedure AssertFilteredHistory(DispoNOSHeader: Record "Dispo NOS Header"; SkuLine: Record "Dispo NOS Line"; CustomerNo: Code[20]; ExpectedQuantity: Decimal)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        DispoNOSHistSales: Query "Dispo NOS Hist Sales";
        LocationFilter: Text;
        QueryQuantity: Decimal;
    begin
        LocationFilter := DispoNOSHeader.GetLocationFilter();
        ItemLedgerEntry.SetRange("Item No.", SkuLine."Item No.");
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
        ItemLedgerEntry.SetRange("Source Type", ItemLedgerEntry."Source Type"::Customer);
        ItemLedgerEntry.SetRange("Source No.", CustomerNo);
        ItemLedgerEntry.SetRange("BET FN Colour", SkuLine."Colour Code");
        if SkuLine."Variant Code" <> '' then
            ItemLedgerEntry.SetRange("Variant Code", SkuLine."Variant Code");
        ItemLedgerEntry.SetRange("Posting Date", CalcDate('<-1Y>', SkuLine."Start Date"), CalcDate('<-1Y>', SkuLine."End Date"));
        ItemLedgerEntry.SetFilter("Location Code", LocationFilter);
        ItemLedgerEntry.CalcSums(Quantity);
        Assert.AreEqual(ExpectedQuantity, -ItemLedgerEntry.Quantity, 'The resolved filter must scope actual Record sources.');

        DispoNOSHistSales.SetRange(Entry_Type_Filter, ItemLedgerEntry."Entry Type"::Sale);
        DispoNOSHistSales.SetRange(Source_Type_Filter, ItemLedgerEntry."Source Type"::Customer);
        DispoNOSHistSales.SetRange(Item_No_Filter, SkuLine."Item No.");
        DispoNOSHistSales.SetRange(Colour_Filter, SkuLine."Colour Code");
        if SkuLine."Variant Code" <> '' then
            DispoNOSHistSales.SetRange(Variant_Code_Filter, SkuLine."Variant Code");
        DispoNOSHistSales.SetRange(Head_Establishment_Filter, CustomerNo);
        DispoNOSHistSales.SetRange(Posting_Date_Filter, CalcDate('<-1Y>', SkuLine."Start Date"), CalcDate('<-1Y>', SkuLine."End Date"));
        DispoNOSHistSales.SetFilter(Location_Code_Filter, LocationFilter);
        DispoNOSHistSales.Open();
        while DispoNOSHistSales.Read() do
            QueryQuantity -= DispoNOSHistSales.Sum_Quantity;
        DispoNOSHistSales.Close();
        Assert.AreEqual(ExpectedQuantity, QueryQuantity, 'The resolved filter must scope actual Query sources.');
    end;

    /// <summary>
    /// Pair recent forecast sales with an inventory-neutral adjustment, keeping previous-year history separate.
    /// </summary>
    local procedure CreateSourceQuantities(SkuLine: Record "Dispo NOS Line"; CustomerNo: Code[20]; LocationCode: Code[10]; InventoryQuantity: Decimal; PurchaseQuantity: Decimal; SalesQuantity: Decimal; AdviceQuantity: Decimal; HistoryQuantity: Decimal)
    begin
        CreateLedgerEntry(SkuLine, CustomerNo, LocationCode, CalcDate('<-1Y-1D>', SkuLine."Start Date"), InventoryQuantity + HistoryQuantity, false);
        CreateLedgerEntry(SkuLine, CustomerNo, LocationCode, CalcDate('<-1Y>', SkuLine."Start Date"), -HistoryQuantity, true);
        CreateLedgerEntry(SkuLine, CustomerNo, LocationCode, CalcDate('<-1M>', SkuLine."Start Date"), HistoryQuantity, false);
        CreateLedgerEntry(SkuLine, CustomerNo, LocationCode, CalcDate('<-1M>', SkuLine."Start Date"), -HistoryQuantity, true);
        CreatePurchaseLine(SkuLine, LocationCode, PurchaseQuantity);
        CreateSalesLine(SkuLine, CustomerNo, LocationCode, SalesQuantity);
        CreateAdviceLine(SkuLine, LocationCode, AdviceQuantity);
    end;

    local procedure CreateLedgerEntry(SkuLine: Record "Dispo NOS Line"; CustomerNo: Code[20]; LocationCode: Code[10]; PostingDate: Date; Quantity: Decimal; IsSale: Boolean)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        EntryNo: Integer;
    begin
        if ItemLedgerEntry.FindLast() then
            EntryNo := ItemLedgerEntry."Entry No.";
        ItemLedgerEntry.Init();
        ItemLedgerEntry."Entry No." := EntryNo + 1;
        ItemLedgerEntry."Item No." := SkuLine."Item No.";
        ItemLedgerEntry."Variant Code" := SkuLine."Variant Code";
        ItemLedgerEntry."BET FN Colour" := SkuLine."Colour Code";
        ItemLedgerEntry."Location Code" := LocationCode;
        ItemLedgerEntry."Posting Date" := PostingDate;
        ItemLedgerEntry.Quantity := Quantity;
        ItemLedgerEntry.Positive := Quantity > 0;
        if IsSale then begin
            ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Sale;
            ItemLedgerEntry."Source Type" := ItemLedgerEntry."Source Type"::Customer;
            ItemLedgerEntry."Source No." := CustomerNo;
        end else
            ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::"Positive Adjmt.";
        ItemLedgerEntry.Insert();
    end;

    local procedure CreatePurchaseLine(SkuLine: Record "Dispo NOS Line"; LocationCode: Code[10]; Quantity: Decimal): Integer
    var
        PurchaseLine: Record "Purchase Line";
        LineNo: Integer;
    begin
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", SkuLine."Document No.");
        if PurchaseLine.FindLast() then
            LineNo := PurchaseLine."Line No.";
        PurchaseLine.Init();
        PurchaseLine."Document Type" := PurchaseLine."Document Type"::Order;
        PurchaseLine."Document No." := SkuLine."Document No.";
        PurchaseLine."Line No." := LineNo + 10000;
        PurchaseLine.Type := PurchaseLine.Type::Item;
        PurchaseLine."No." := SkuLine."Item No.";
        PurchaseLine."Variant Code" := SkuLine."Variant Code";
        PurchaseLine."BET FN Colour" := SkuLine."Colour Code";
        PurchaseLine."Location Code" := LocationCode;
        PurchaseLine."Expected Receipt Date" := SkuLine."Start Date";
        PurchaseLine.Quantity := Quantity;
        PurchaseLine."Outstanding Quantity" := Quantity;
        PurchaseLine.Insert();
        exit(PurchaseLine."Line No.");
    end;

    local procedure CreateSalesLine(SkuLine: Record "Dispo NOS Line"; CustomerNo: Code[20]; LocationCode: Code[10]; Quantity: Decimal): Integer
    var
        SalesLine: Record "Sales Line";
        LineNo: Integer;
    begin
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", SkuLine."Document No.");
        if SalesLine.FindLast() then
            LineNo := SalesLine."Line No.";
        SalesLine.Init();
        SalesLine."Document Type" := SalesLine."Document Type"::Order;
        SalesLine."Document No." := SkuLine."Document No.";
        SalesLine."Line No." := LineNo + 10000;
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := SkuLine."Item No.";
        SalesLine."Variant Code" := SkuLine."Variant Code";
        SalesLine."BET FN Colour" := SkuLine."Colour Code";
        SalesLine."Sell-to Customer No." := CustomerNo;
        SalesLine."Location Code" := LocationCode;
        SalesLine."Shipment Date" := SkuLine."Start Date";
        SalesLine.Quantity := Quantity;
        SalesLine."Outstanding Quantity" := Quantity;
        SalesLine.Insert();
        exit(SalesLine."Line No.");
    end;

    local procedure CreateAdviceLine(SkuLine: Record "Dispo NOS Line"; LocationCode: Code[10]; Quantity: Decimal)
    var
        AdviceLine: Record "BET FN Advice Line";
        LineNo: Integer;
    begin
        AdviceLine.SetRange("Document No.", SkuLine."Document No.");
        if AdviceLine.FindLast() then
            LineNo := AdviceLine."Line No.";
        AdviceLine.Init();
        AdviceLine."Document No." := SkuLine."Document No.";
        AdviceLine."Line No." := LineNo + 10000;
        AdviceLine."Item No." := SkuLine."Item No.";
        AdviceLine."Variant Code" := SkuLine."Variant Code";
        AdviceLine.Colour := SkuLine."Colour Code";
        AdviceLine."Location Code" := LocationCode;
        AdviceLine."Expected Receipt Date" := SkuLine."Start Date";
        AdviceLine.Quantity := Quantity;
        AdviceLine."Outstanding Quantity" := Quantity;
        AdviceLine.Insert();
    end;

    /// <summary>
    /// Historical inventory uses posted stock rather than outstanding purchases or planned movements.
    /// </summary>
    [Test]
    procedure NOSPastInventoryUsesPostedStock()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(100, DispoNOSLine."Init. Inventory", 'Past periods start from posted inventory through the preceding day.');
        Assert.AreEqual(100, DispoNOSLine."Closing Inventory", 'Past periods end with posted inventory through their final day.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(100, DispoNOSLine."Init. Inventory", 'The current period must start from actual stock.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(100, DispoNOSLine."Init. Inventory", 'Future periods must carry forward the current projection.');
    end;

    /// <summary>
    /// A historical plan edit changes neither posted historical stock nor the current work-date anchor.
    /// </summary>
    [Test]
    procedure NOSPastEditKeepsCurrentInventoryBasis()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine."Plan Order Quantity" := 7;

        DispoPlanNOSMgt.CalcInventoryProjectionVariant(DispoNOSLine);

        Assert.AreEqual(100, DispoNOSLine."Init. Inventory", 'A historical edit retains the posted opening inventory.');
        Assert.AreEqual(100, DispoNOSLine."Closing Inventory", 'A historical plan order is not a posted receipt.');
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(100, CurrentLine."Init. Inventory", 'A historical edit must not replace actual current stock with a past projection.');
        CurrentLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(100, CurrentLine."Init. Inventory", 'Future periods must remain based on current actual stock.');
    end;

    /// <summary>
    /// Current opening stock equals the previous posted closing; three posted sales reduce the projection from 34 to 31 only once.
    /// </summary>
    [Test]
    procedure NOSCurrentOpeningMatchesPreviousClosing()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        PastLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        SalesLine: Record "Sales Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
    begin
        CreateNOSCurrentSalesFixture(DispoNOSHeader, PastLine, Enum::"Dispo NOS Period Type"::Week);
        PastLine.Get(DispoNOSHeader."No.", 1);
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        CreateNOSHistorySource(ItemLedgerEntry, PastLine, '', PastLine."Variant Code", PastLine."Colour Code", '', PastLine."Start Date" - 1, 34);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Purchase;
        ItemLedgerEntry.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, CurrentLine, '', CurrentLine."Variant Code", CurrentLine."Colour Code", '', WorkDate(), -3);
        CreateNOSSalesSource(SalesLine, CurrentLine, CurrentLine."Variant Code", CurrentLine."Colour Code", '', WorkDate(), 45);
        CreateNOSSalesSource(SalesLine, FutureLine, FutureLine."Variant Code", FutureLine."Colour Code", '', FutureLine."Start Date", 6);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        PastLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(34, PastLine."Closing Inventory", 'The previous week ends with thirty-four posted units.');
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(PastLine."Closing Inventory", CurrentLine."Init. Inventory", 'Current opening stock must equal the previous posted closing.');
        Assert.AreEqual(45, CurrentLine."Plan Sales Quantity", 'All forty-five outstanding units remain planned demand.');
        Assert.AreEqual(-14, CurrentLine."Closing Inventory", 'Current stock thirty-one less remaining demand forty-five closes at minus fourteen.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(-14, FutureLine."Init. Inventory", 'Future opening stock carries the unchanged current projection.');
        Assert.AreEqual(-20, FutureLine."Closing Inventory", 'The following week deducts its six-unit demand.');

        InitializeMatrix(TempMatrix, CurrentLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::StartInv;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        Assert.AreEqual(34, ValueArray[2], 'The current matrix opening shows the week-start stock, not live stock thirty-one.');
        TempMatrix."Line Type" := TempMatrix."Line Type"::ClosInv;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        Assert.AreEqual(34, ValueArray[1], 'The previous matrix closing matches the current opening.');
        Assert.AreEqual(-14, ValueArray[2], 'The current matrix closing still includes posted sales and all remaining demand.');
        TempMatrix."Line Type" := TempMatrix."Line Type"::ActualSales;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        Assert.AreEqual(3, ValueArray[2], 'Already posted sales remain visible separately from opening stock.');
    end;

    /// <summary>
    /// Historical purchase display settings never replace posted historical inventory.
    /// </summary>
    [Test]
    procedure NOSHistoricalPurchaseBasisIsConfigurable()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        PastLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        PurchLine: Record "Purchase Line";
        ReceiptLine: Record "Purch. Rcpt. Line";
        LocationAssigned: Record "BET FN Location Assigned";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        QuantityBasis: Enum "Dispo NOS Hist. Purch. Qty.";
        ExpectedQuantity: Decimal;
        BasisNo: Integer;
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, PastLine);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."Start Date", 4);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."End Date", 0);
        CreateNOSPurchaseSource(PurchLine, CurrentLine, CurrentLine."Variant Code", CurrentLine."Colour Code", LocationAssigned."Location Code", CurrentLine."Start Date", 6);
        CreateNOSPurchaseSource(PurchLine, FutureLine, FutureLine."Variant Code", FutureLine."Colour Code", LocationAssigned."Location Code", FutureLine."Start Date", 8);
        CreateNOSReceiptSource(ReceiptLine, PastLine, LocationAssigned."Location Code", PastLine."Start Date", 2.5);
        CreateNOSReceiptSource(ReceiptLine, PastLine, LocationAssigned."Location Code", PastLine."Start Date" - 1, 50);
        CreateNOSReceiptSource(ReceiptLine, PastLine, LocationAssigned."Location Code", CurrentLine."Start Date", 50);

        for BasisNo := 0 to 2 do begin
            QuantityBasis := Enum::"Dispo NOS Hist. Purch. Qty.".FromInteger(BasisNo);
            SetNOSInventorySetup(QuantityBasis, false);
            case QuantityBasis of
                QuantityBasis::Outstanding:
                    ExpectedQuantity := 4;
                QuantityBasis::Ordered:
                    ExpectedQuantity := 6;
                QuantityBasis::Received:
                    ExpectedQuantity := 2.5;
            end;

            DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

            PastLine.Get(DispoNOSHeader."No.", 1);
            Assert.AreEqual(ExpectedQuantity, PastLine."Purch. Order Quantity", 'Past purchases must use the selected quantity basis.');
            Assert.AreEqual(100, PastLine."Init. Inventory", 'The purchase display setting cannot change posted opening stock.');
            Assert.AreEqual(100, PastLine."Closing Inventory", 'Past inventory must use posted stock, independently of purchase display settings.');
            CurrentLine.Get(DispoNOSHeader."No.", 2);
            Assert.AreEqual(100, CurrentLine."Init. Inventory", 'The historical setting must not change actual current stock.');
            Assert.AreEqual(6, CurrentLine."Purch. Order Quantity", 'Current purchases must always use outstanding quantities.');
            FutureLine.Get(DispoNOSHeader."No.", 3);
            Assert.AreEqual(8, FutureLine."Purch. Order Quantity", 'Future purchases must always use outstanding quantities.');
        end;
    end;

    /// <summary>
    /// Weekly opening and closing stock use inclusive posting boundaries without planned movements.
    /// Current opening stock equals the previous posted closing, excluding current-week postings.
    /// </summary>
    [Test]
    procedure NOSPostedInventoryUsesWeeklyBoundaries()
    begin
        VerifyNOSPostedInventoryBoundaries(Enum::"Dispo NOS Period Type"::Week);
    end;

    /// <summary>
    /// Monthly opening and closing stock use inclusive posting boundaries without planned movements.
    /// Current opening stock equals the previous posted closing, excluding current-month postings.
    /// </summary>
    [Test]
    procedure NOSPostedInventoryUsesMonthlyBoundaries()
    begin
        VerifyNOSPostedInventoryBoundaries(Enum::"Dispo NOS Period Type"::Month);
    end;

    /// <summary>
    /// Decade opening and closing stock use inclusive posting boundaries without planned movements.
    /// Current opening stock equals the previous posted closing, excluding current-decade postings.
    /// </summary>
    [Test]
    procedure NOSPostedInventoryUsesDecadeBoundaries()
    begin
        VerifyNOSPostedInventoryBoundaries(Enum::"Dispo NOS Period Type"::Decade);
    end;

    local procedure VerifyNOSPostedInventoryBoundaries(PeriodType: Enum "Dispo NOS Period Type")
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        PastLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSCurrentSalesFixture(DispoNOSHeader, PastLine, PeriodType);
        PastLine.Get(DispoNOSHeader."No.", 1);
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        CreateNOSHistorySource(ItemLedgerEntry, PastLine, '', PastLine."Variant Code", PastLine."Colour Code", '', PastLine."Start Date" - 1, 100);
        CreateNOSHistorySource(ItemLedgerEntry, PastLine, '', PastLine."Variant Code", PastLine."Colour Code", '', PastLine."Start Date", -4);
        CreateNOSHistorySource(ItemLedgerEntry, PastLine, '', PastLine."Variant Code", PastLine."Colour Code", '', PastLine."End Date", -6);
        CreateNOSHistorySource(ItemLedgerEntry, CurrentLine, '', CurrentLine."Variant Code", CurrentLine."Colour Code", '', CurrentLine."Start Date", 3);
        CreateNOSHistorySource(ItemLedgerEntry, CurrentLine, '', CurrentLine."Variant Code", CurrentLine."Colour Code", '', WorkDate(), -2);
        CreateNOSHistorySource(ItemLedgerEntry, CurrentLine, '', CurrentLine."Variant Code", CurrentLine."Colour Code", '', WorkDate() + 1, 50);
        PastLine."Correction Quantity" := 5;
        PastLine."Plan Order Quantity" := 7;
        PastLine.Modify();
        CreateAdviceLine(PastLine, '', 11);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        PastLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(100, PastLine."Init. Inventory", 'Opening stock excludes the first day of the historical period.');
        Assert.AreEqual(90, PastLine."Closing Inventory", 'Closing stock includes both historical boundary days, without planned receipts or demand.');
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(90, CurrentLine."Init. Inventory", 'Current opening stock excludes all postings from its first day onward.');

        PastLine."Plan Order Quantity" := 99;
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(PastLine);

        Assert.AreEqual(100, PastLine."Init. Inventory", 'An individual historical edit uses the same posted opening boundary.');
        Assert.AreEqual(90, PastLine."Closing Inventory", 'An individual historical edit cannot project planned receipts into posted stock.');
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(90, CurrentLine."Init. Inventory", 'Historical edits preserve current opening stock at the period boundary.');
    end;

    /// <summary>
    /// Deduct actual sales only from the forecast, retaining open sales and the correction in full.
    /// Opening stock excludes current-period sales while the closing projection includes them exactly once.
    /// </summary>
    [Test]
    procedure NOSCurrentRestForecastPreservesSalesMinimum()
    begin
        VerifyNOSRemainingForecast(10, 1, 4, 8, 0, 10, 8);
        VerifyNOSRemainingForecast(10, 1, 4, 2, 0, 10, 6);
        VerifyNOSRemainingForecast(10, 1, 12, 0, 0, 10, 0);
        VerifyNOSRemainingForecast(10, 1, 12, 8, 3, 13, 11);
        VerifyNOSRemainingForecast(10, 1, -2, 0, 0, 10, 12);
        VerifyNOSRemainingForecast(0, 0, 6, 4, 0, 4, 4);
    end;

    /// <summary>
    /// Round the factored forecast before deducting actuals, then round the corrected sales minimum.
    /// Fractional current-period postings do not change period opening stock.
    /// </summary>
    [Test]
    procedure NOSCurrentRestForecastUsesApprovedRounding()
    begin
        VerifyNOSRemainingForecast(10.49, 1, 0.6, 0, 0, 10, 9);
        VerifyNOSRemainingForecast(10.5, 1, 0.25, 10.6, 0.5, 12, 11);
        VerifyNOSRemainingForecast(2.4, 1.2, 0.5, 0, 0, 3, 3);
        VerifyNOSRemainingForecast(10, 1, 4, 8.25, 0.25, 10, 9);
    end;

    local procedure VerifyNOSRemainingForecast(ForecastBasis: Decimal; PlanningFactor: Decimal; ActualSales: Decimal; OpenSales: Decimal; Correction: Decimal; ExpectedPlan: Decimal; ExpectedRemaining: Decimal)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        LocationAssigned: Record "BET FN Location Assigned";
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.ModifyAll("Planning Factor", PlanningFactor);
        DispoNOSLine.Reset();
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", WorkDate(), -ActualSales);
        DispoNOSLine."Average Sales Quantity" := ForecastBasis;
        DispoNOSLine."Actual Order Quantity" := OpenSales;
        DispoNOSLine."Correction Quantity" := Correction;
        DispoNOSLine.Modify();

        DispoNOSLine.CalcPlanValue();

        Assert.AreEqual(ExpectedPlan, DispoNOSLine."Plan Sales Quantity", 'The visible plan remains the full-period maximum plus correction.');
        Assert.AreEqual(100, DispoNOSLine."Init. Inventory", 'Current opening stock excludes signed sales posted inside the period.');
        Assert.AreEqual(100 - ActualSales - ExpectedRemaining, DispoNOSLine."Closing Inventory", 'Deduct exactly the rounded remaining forecast, not the full-period plan.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(DispoNOSLine."Closing Inventory", FutureLine."Init. Inventory", 'Future stock starts at the remaining current projection.');
    end;

    /// <summary>
    /// Automatic shortages use remaining demand while manual zeroes and processed quantities remain protected.
    /// </summary>
    [Test]
    procedure NOSCurrentRestForecastPreservesOrderModes()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LocationAssigned: Record "BET FN Location Assigned";
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", WorkDate(), -4);
        DispoNOSLine."Average Sales Quantity" := 10;
        DispoNOSLine."Planning Factor" := 1;
        DispoNOSLine."Automatic Plan Order" := true;
        DispoNOSLine.Modify();

        DispoNOSLine.CalcPlanValue();
        DispoNOSLine.Modify();

        Assert.AreEqual(10, DispoNOSLine."Plan Sales Quantity", 'Keep the full-period sales plan visible.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Stock 96 already covers the remaining demand six.');
        Assert.AreEqual(90, DispoNOSLine."Closing Inventory", 'Automatic planning does not replenish demand already covered by stock.');
        DispoNOSLine."Actual Order Quantity" := 120;
        DispoNOSLine.CalcPlanValue();
        DispoNOSLine.Modify();
        Assert.AreEqual(120, DispoNOSLine."Plan Sales Quantity", 'Outstanding demand remains the full sales maximum.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Demand 120 less current stock 96 must not trigger an automatic purchase.');
        Assert.AreEqual(-24, DispoNOSLine."Closing Inventory", 'Keep the uncovered 24 units visible without deducting posted sales twice.');
        DispoNOSLine."Actual Order Quantity" := 0;
        DispoNOSLine.CalcPlanValue();
        DispoNOSLine.Modify();

        DispoNOSLine.Validate("Plan Order Quantity", 0);
        DispoNOSLine.Modify();

        Assert.IsFalse(DispoNOSLine."Automatic Plan Order", 'An explicit manual zero remains manual.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Do not replace a manual zero with remaining demand.');
        Assert.AreEqual(90, DispoNOSLine."Closing Inventory", 'A manual zero removes only the planned receipt.');

        DispoNOSLine."Plan Order Processed" := true;
        DispoNOSLine."Plan Order Quantity" := 3;
        DispoNOSLine.Validate("Correction Quantity", 2);

        Assert.IsTrue(DispoNOSLine."Plan Order Processed", 'Do not remove permanent repeat-order protection.');
        Assert.AreEqual(12, DispoNOSLine."Plan Sales Quantity", 'Correction still belongs to the full visible plan.');
        Assert.AreEqual(3, DispoNOSLine."Plan Order Quantity", 'A processed period never returns to automatic ordering.');
        Assert.AreEqual(91, DispoNOSLine."Closing Inventory", 'Stock is 96 less remaining demand eight plus the protected order three.');
    end;

    /// <summary>
    /// Complete refresh and individual correction use the same posted anchor and remaining-demand chain.
    /// Current opening stock equals the historical closing while current sales remain in the live-stock projection.
    /// </summary>
    [Test]
    procedure NOSCompleteProjectionUsesRemainingForecast()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        SalesLine: Record "Sales Line";
        LocationAssigned: Record "BET FN Location Assigned";
        ItemLedgerEntry: Record "Item Ledger Entry";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSHeader.Validate("Calculation Periods", 1);
        DispoNOSHeader.Validate("Include Current Period", false);
        DispoNOSHeader.Modify();
        DispoNOSLine.SetRange("Document No.", DispoNOSHeader."No.");
        DispoNOSLine.ModifyAll("Planning Factor", 1);
        DispoNOSLine.Reset();
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", DispoNOSLine."Start Date", -10);
        CreateNOSHistorySource(ItemLedgerEntry, CurrentLine, '', CurrentLine."Variant Code", CurrentLine."Colour Code",
            LocationAssigned."Location Code", WorkDate(), -4);
        CreateNOSSalesSource(SalesLine, CurrentLine, CurrentLine."Variant Code", CurrentLine."Colour Code",
            LocationAssigned."Location Code", WorkDate(), 8);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(100, DispoNOSLine."Init. Inventory", 'Historical opening inventory uses postings before its first day.');
        Assert.AreEqual(90, DispoNOSLine."Closing Inventory", 'Historical closing inventory includes its actual sales, never the forecast.');
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(10, CurrentLine."Average Sales Quantity", 'The independently derived completed-period average is ten.');
        Assert.AreEqual(10, CurrentLine."Plan Sales Quantity", 'The full visible plan remains ten.');
        Assert.AreEqual(8, CurrentLine."Actual Order Quantity", 'Keep all eight outstanding sales units as the remaining-demand minimum.');
        Assert.AreEqual(90, CurrentLine."Init. Inventory", 'Current opening stock includes past sales but excludes four sales from the current period.');
        Assert.AreEqual(78, CurrentLine."Closing Inventory", 'Deduct eight, not six or the full forecast ten.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(78, FutureLine."Init. Inventory", 'Carry the current remaining projection forward.');
        Assert.AreEqual(68, FutureLine."Closing Inventory", 'Future periods still consume their full-period forecast.');

        CurrentLine.Validate("Correction Quantity", 2);
        CurrentLine.Modify();

        Assert.AreEqual(12, CurrentLine."Plan Sales Quantity", 'The visible plan includes correction without deducting actuals.');
        Assert.AreEqual(90, CurrentLine."Init. Inventory", 'An individual correction preserves the period opening boundary.');
        Assert.AreEqual(76, CurrentLine."Closing Inventory", 'Add correction once after the outstanding-sales minimum.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(76, FutureLine."Init. Inventory", 'An individual correction updates the same future chain.');
        Assert.AreEqual(66, FutureLine."Closing Inventory", 'Future demand is not reduced by current actuals.');

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(90, CurrentLine."Init. Inventory", 'Repeated refresh retains the period opening stock.');
        Assert.AreEqual(76, CurrentLine."Closing Inventory", 'A repeated refresh does not deduct actual sales twice.');
        Assert.AreEqual(66, FutureLine."Closing Inventory", 'Complete and individual recalculation are identical.');
    end;

    /// <summary>
    /// Remaining demand uses only the selected SKU, assigned locations and current postings through WorkDate.
    /// Opening stock excludes current and future postings while retaining selected prior-period movements.
    /// </summary>
    [Test]
    procedure NOSRestForecastRespectsScopeAndWorkDate()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        LocationAssigned: Record "BET FN Location Assigned";
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", DispoNOSLine."Start Date" - 1, -3);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", WorkDate(), -4);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", WorkDate() + 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', 'OTHER', DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", WorkDate(), -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', WorkDate(), -100);
        DispoNOSLine."Average Sales Quantity" := 10;
        DispoNOSLine."Planning Factor" := 1;
        DispoNOSLine.Modify();

        DispoNOSLine.CalcPlanValue();

        Assert.AreEqual(10, DispoNOSLine."Plan Sales Quantity", 'Distractors cannot change the visible full-period forecast.');
        Assert.AreEqual(97, DispoNOSLine."Init. Inventory", 'Opening stock includes only selected postings before the current period.');
        Assert.AreEqual(87, DispoNOSLine."Closing Inventory", 'Deduct six remaining units: prior-period sales and future or out-of-scope postings do not reduce demand.');
    end;

    /// <summary>
    /// Linked partial advices replace the same purchase receipt; unrelated advice remains additional coverage.
    /// </summary>
    [Test]
    procedure NOSProjectionCountsLinkedAdviceOnce()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        PurchLine: Record "Purchase Line";
        AdviceLine: Record "BET FN Advice Line";
        LocationAssigned: Record "BET FN Location Assigned";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", DispoNOSLine."Start Date", 10);
        CreateNOSLinkedAdvice(AdviceLine, DispoNOSLine, PurchLine, 2);
        CreateNOSLinkedAdvice(AdviceLine, DispoNOSLine, PurchLine, 2);
        CreateAdviceLine(DispoNOSLine, LocationAssigned."Location Code", 3);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(10, DispoNOSLine."Purch. Order Quantity", 'Preserve the purchase source quantity and its existing drilldown.');
        Assert.AreEqual(7, DispoNOSLine."Advice Quantity", 'Show both linked and unrelated outstanding advices.');
        Assert.AreEqual(113, DispoNOSLine."Closing Inventory", 'Ten purchased units plus three independent advice units contribute once, not seventeen.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(113, FutureLine."Init. Inventory", 'Carry only the unique expected receipts forward.');

        DispoPlanNOSMgt.CalcInventoryProjectionVariant(DispoNOSLine);
        Assert.AreEqual(113, DispoNOSLine."Closing Inventory", 'Individual projection uses the same linked-receipt deduction.');

        CreateNOSLinkedAdvice(AdviceLine, DispoNOSLine, PurchLine, 12);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(119, DispoNOSLine."Closing Inventory", 'Cap overlap at the purchase remainder; never invent a negative unadvised receipt.');
    end;

    /// <summary>
    /// Advice moves its linked receipt to the advice period and received quantities are not added to actual stock twice.
    /// Current receipts affect the closing projection without changing period opening stock.
    /// </summary>
    [Test]
    procedure NOSProjectionUsesAdviceReceiptPeriod()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        PurchLine: Record "Purchase Line";
        AdviceLine: Record "BET FN Advice Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        LocationAssigned: Record "BET FN Location Assigned";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", DispoNOSLine."Start Date", 10);
        CreateNOSLinkedAdvice(AdviceLine, FutureLine, PurchLine, 4);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(106, DispoNOSLine."Closing Inventory", 'Only six unadvised purchase units arrive in the purchase period.');
        Assert.AreEqual(106, FutureLine."Init. Inventory", 'The advised portion is not available before its expected receipt period.');
        Assert.AreEqual(4, FutureLine."Advice Quantity", 'The linked advice arrives in its own period.');
        Assert.AreEqual(110, FutureLine."Closing Inventory", 'The combined horizon receives all ten units exactly once.');

        AdviceLine."Expected Receipt Date" := DispoNOSLine."Start Date";
        AdviceLine.Modify();
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(110, DispoNOSLine."Closing Inventory", 'Moving advice earlier changes timing, not total coverage.');

        AdviceLine."Quantity Received Total" := 4;
        AdviceLine."Outstanding Quantity" := 0;
        AdviceLine.Modify();
        PurchLine."Quantity Received" := 5;
        PurchLine."Outstanding Quantity" := 6;
        PurchLine.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", WorkDate(), 4);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Purchase;
        ItemLedgerEntry.Modify();

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(100, DispoNOSLine."Init. Inventory", 'The current-period receipt does not change opening stock.');
        Assert.AreEqual(6, DispoNOSLine."Purch. Order Quantity", 'Only the unreceived purchase remainder remains expected.');
        Assert.AreEqual(0, DispoNOSLine."Advice Quantity", 'Fully received advice contributes no second receipt.');
        Assert.AreEqual(110, DispoNOSLine."Closing Inventory", 'Receiving advice does not inflate total coverage.');
        Assert.AreEqual(110, FutureLine."Closing Inventory", 'Future coverage remains unchanged after actual receipt.');
    end;

    /// <summary>
    /// Only advice included in the projected SKU, location scope and horizon can replace a purchase receipt.
    /// </summary>
    [Test]
    procedure NOSAdviceOverlapRespectsScopeAndHorizon()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        PastLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        PurchLine: Record "Purchase Line";
        AdviceLine: Record "BET FN Advice Line";
        LocationAssigned: Record "BET FN Location Assigned";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, PastLine);
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CreateNOSPurchaseSource(PurchLine, CurrentLine, CurrentLine."Variant Code", CurrentLine."Colour Code",
            LocationAssigned."Location Code", CurrentLine."Start Date", 10);
        CreateNOSLinkedAdvice(AdviceLine, FutureLine, PurchLine, 4);
        CreateNOSLinkedAdvice(AdviceLine, FutureLine, PurchLine, 50);
        AdviceLine."Variant Code" := 'OTHER';
        AdviceLine.Modify();
        CreateNOSLinkedAdvice(AdviceLine, FutureLine, PurchLine, 50);
        AdviceLine."Location Code" := '';
        AdviceLine.Modify();
        CreateNOSLinkedAdvice(AdviceLine, PastLine, PurchLine, 50);
        CreateNOSLinkedAdvice(AdviceLine, FutureLine, PurchLine, 50);
        AdviceLine."Expected Receipt Date" := DispoNOSHeader."End Date" + 1;
        AdviceLine.Modify();
        CreateNOSLinkedAdvice(AdviceLine, CurrentLine, PurchLine, 0);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        PastLine.Get(DispoNOSHeader."No.", 1);
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(100, PastLine."Closing Inventory", 'Historical advice is not a posted historical receipt.');
        Assert.AreEqual(106, CurrentLine."Closing Inventory", 'Exclude only the four units actually advised inside projected scope.');
        Assert.AreEqual(4, FutureLine."Advice Quantity", 'Out-of-scope and zero advice cannot become future receipts.');
        Assert.AreEqual(110, FutureLine."Closing Inventory", 'Wrong SKU, unassigned location and outside-horizon advice cannot reduce or inflate coverage.');
    end;

    local procedure CreateNOSLinkedAdvice(var AdviceLine: Record "BET FN Advice Line"; DispoNOSLine: Record "Dispo NOS Line"; PurchLine: Record "Purchase Line"; OutstandingQuantity: Decimal)
    begin
        CreateAdviceLine(DispoNOSLine, PurchLine."Location Code", OutstandingQuantity);
        AdviceLine.Reset();
        AdviceLine.SetRange("Document No.", DispoNOSLine."Document No.");
        AdviceLine.FindLast();
        AdviceLine."Source No." := PurchLine."Document No.";
        AdviceLine."Source Line No." := PurchLine."Line No.";
        AdviceLine.Modify();
    end;

    [Test]
    procedure NOSOverduePurchasesAreConfigurable()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        PastLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        FutureLine: Record "Dispo NOS Line";
        PurchLine: Record "Purchase Line";
        LocationAssigned: Record "BET FN Location Assigned";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, PastLine);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        FutureLine.Get(DispoNOSHeader."No.", 3);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."Start Date" - 1, 3);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."End Date", 4);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."End Date", 0);
        CreateNOSPurchaseSource(PurchLine, CurrentLine, CurrentLine."Variant Code", CurrentLine."Colour Code", LocationAssigned."Location Code", CurrentLine."Start Date", 6);
        CreateNOSPurchaseSource(PurchLine, FutureLine, FutureLine."Variant Code", FutureLine."Colour Code", LocationAssigned."Location Code", FutureLine."Start Date", 8);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", 0D, 100);
        CreateNOSPurchaseSource(PurchLine, PastLine, 'OTHER', PastLine."Colour Code", LocationAssigned."Location Code", PastLine."End Date", 100);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", '', PastLine."End Date", 100);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(6, CurrentLine."Purch. Order Quantity", 'Overdue purchases must stay excluded when the setting is disabled.');

        SetNOSInventorySetup(Enum::"Dispo NOS Hist. Purch. Qty."::Outstanding, true);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        PastLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(0, PastLine."Purch. Order Quantity", 'Outstanding overdue purchases must not be counted in both past and current periods.');
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(13, CurrentLine."Purch. Order Quantity", 'Move all outstanding overdue purchases into the current period.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(113, FutureLine."Init. Inventory", 'Carry outstanding overdue purchases forward exactly once.');

        SetNOSInventorySetup(Enum::"Dispo NOS Hist. Purch. Qty."::Ordered, true);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        CurrentLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(13, CurrentLine."Purch. Order Quantity", 'Include only outstanding overdue quantities, even from before the document horizon.');
        Assert.AreEqual(100, CurrentLine."Init. Inventory", 'Received quantities must not be added again to actual stock.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(8, FutureLine."Purch. Order Quantity", 'Overdue quantities must not be added again in future periods.');
        Assert.AreEqual(113, FutureLine."Init. Inventory", 'Carry overdue quantities forward exactly once.');

        CurrentLine."Plan Order Quantity" := 2;
        DispoPlanNOSMgt.CalcInventoryProjectionVariant(CurrentLine);
        Assert.AreEqual(13, CurrentLine."Purch. Order Quantity", 'Manual changes must use the same overdue calculation.');
        FutureLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(115, FutureLine."Init. Inventory", 'Manual changes must preserve the current actual-stock basis.');
    end;

    [Test]
    [HandlerFunctions('NOSPurchaseLinesHandler,NOSReceiptLinesHandler')]
    procedure NOSHistoricalPurchaseDetailsFollowSetup()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        PastLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        PurchLine: Record "Purchase Line";
        ReceiptLine: Record "Purch. Rcpt. Line";
        LocationAssigned: Record "BET FN Location Assigned";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        QuantityBasis: Enum "Dispo NOS Hist. Purch. Qty.";
        BasisNo: Integer;
        SourceNo: Integer;
    begin
        for BasisNo := 0 to 2 do begin
            CreateNOSInventoryFixture(DispoNOSHeader, PastLine);
            QuantityBasis := Enum::"Dispo NOS Hist. Purch. Qty.".FromInteger(BasisNo);
            SetNOSInventorySetup(QuantityBasis, false);
            NOSExpectOrderedQuantity := QuantityBasis = QuantityBasis::Ordered;
            LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
            LocationAssigned.FindFirst();
            CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."Start Date", 4);
            if QuantityBasis <> QuantityBasis::Received then
                ExpectNOSPurchaseSource(PurchLine);
            for SourceNo := 2 to 60 do begin
                PurchLine."Line No." := SourceNo * 10000;
                PurchLine.Insert();
                if QuantityBasis <> QuantityBasis::Received then
                    ExpectNOSPurchaseSource(PurchLine);
            end;
            CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."End Date", 0);
            if QuantityBasis <> QuantityBasis::Received then
                ExpectNOSPurchaseSource(PurchLine);
            CreateNOSReceiptSource(ReceiptLine, PastLine, LocationAssigned."Location Code", PastLine."Start Date", 2.5);
            if QuantityBasis = QuantityBasis::Received then begin
                TempNOSExpectedReceipt := ReceiptLine;
                TempNOSExpectedReceipt.Insert();
                NOSExpectedQuantity := ReceiptLine.Quantity;
            end;
            for SourceNo := 2 to 60 do begin
                ReceiptLine."Line No." := SourceNo * 10000;
                ReceiptLine.Insert();
                if QuantityBasis = QuantityBasis::Received then begin
                    TempNOSExpectedReceipt := ReceiptLine;
                    TempNOSExpectedReceipt.Insert();
                    NOSExpectedQuantity += ReceiptLine.Quantity;
                end;
            end;
            CreateNOSReceiptSource(ReceiptLine, PastLine, LocationAssigned."Location Code", PastLine."Start Date" - 1, 50);
            CreateNOSReceiptSource(ReceiptLine, PastLine, LocationAssigned."Location Code", PastLine."End Date" + 1, 50);
            CreateNOSReceiptSource(ReceiptLine, PastLine, '', PastLine."Start Date", 50);
            CreateNOSReceiptSource(ReceiptLine, PastLine, LocationAssigned."Location Code", PastLine."Start Date", 50);
            ReceiptLine."Variant Code" := 'OTHER';
            ReceiptLine.Modify();

            DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

            PastLine.Get(DispoNOSHeader."No.", 1);
            Assert.AreEqual(NOSExpectedQuantity, PastLine."Purch. Order Quantity", 'The historical cell must use the selected source quantity.');
            InitializeNOSDetailMatrix(TempMatrix, PastLine);
            TempMatrix."Line Type" := TempMatrix."Line Type"::PurchOrder;
            OpenNOSDetail(TempMatrix, 1, NOSExpectedQuantity);
        end;
    end;

    [Test]
    [HandlerFunctions('NOSPurchaseLinesHandler,NOSDrilldownMessageHandler')]
    procedure NOSOverduePurchaseDetailsFollowSetup()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        PastLine: Record "Dispo NOS Line";
        CurrentLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        PurchLine: Record "Purchase Line";
        LocationAssigned: Record "BET FN Location Assigned";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSInventoryFixture(DispoNOSHeader, PastLine);
        SetNOSInventorySetup(Enum::"Dispo NOS Hist. Purch. Qty."::Ordered, true);
        LocationAssigned.SetRange("Location Group Code", DispoNOSHeader."Location Group");
        LocationAssigned.FindFirst();
        CurrentLine.Get(DispoNOSHeader."No.", 2);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."Start Date" - 1, 3);
        ExpectNOSPurchaseSource(PurchLine);
        CreateNOSPurchaseSource(PurchLine, PastLine, PastLine."Variant Code", PastLine."Colour Code", LocationAssigned."Location Code", PastLine."End Date", 4);
        ExpectNOSPurchaseSource(PurchLine);
        CreateNOSPurchaseSource(PurchLine, CurrentLine, CurrentLine."Variant Code", CurrentLine."Colour Code", LocationAssigned."Location Code", CurrentLine."Start Date", 6);
        ExpectNOSPurchaseSource(PurchLine);
        CreateNOSPurchaseSource(PurchLine, CurrentLine, CurrentLine."Variant Code", CurrentLine."Colour Code", LocationAssigned."Location Code", CurrentLine."End Date" + 1, 100);
        CreateNOSPurchaseSource(PurchLine, CurrentLine, CurrentLine."Variant Code", CurrentLine."Colour Code", LocationAssigned."Location Code", 0D, 100);

        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);

        CurrentLine.Get(DispoNOSHeader."No.", 2);
        InitializeNOSDetailMatrix(TempMatrix, CurrentLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PurchOrder;
        OpenNOSDetail(TempMatrix, 2, NOSExpectedQuantity);

        SetNOSInventorySetup(Enum::"Dispo NOS Hist. Purch. Qty."::Outstanding, true);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        OpenNOSDetail(TempMatrix, 2, NOSExpectedQuantity);

        PastLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(0, PastLine."Purch. Order Quantity", 'Historical outstanding quantities must move to the current period only.');
        InitializeNOSDetailMatrix(TempMatrix, PastLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PurchOrder;
        LibraryVariableStorage.Enqueue('No source records explain this matrix cell');
        OpenNOSDetail(TempMatrix, 1, 0);
        LibraryVariableStorage.AssertEmpty();
    end;

    local procedure SetNOSInventorySetup(QuantityBasis: Enum "Dispo NOS Hist. Purch. Qty."; IncludeOverdue: Boolean)
    var
        PlanningSetup: Record "BET FN Planning Setup";
    begin
        if not PlanningSetup.Get(0) then begin
            PlanningSetup.Init();
            PlanningSetup.Insert();
        end;
        PlanningSetup."NOS Hist. Purch. Qty. Basis" := QuantityBasis;
        PlanningSetup."NOS Include Overdue Purch." := IncludeOverdue;
        PlanningSetup.Modify();
    end;

    local procedure CreateNOSReceiptSource(var ReceiptLine: Record "Purch. Rcpt. Line"; DispoNOSLine: Record "Dispo NOS Line"; LocationCode: Code[10]; PostingDate: Date; ReceiptQuantity: Decimal)
    var
        ReceiptHeader: Record "Purch. Rcpt. Header";
    begin
        ReceiptHeader.Init();
        ReceiptHeader."No." := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(ReceiptHeader."No."));
        ReceiptHeader."Posting Date" := PostingDate;
        ReceiptHeader.Insert();
        ReceiptLine.Init();
        ReceiptLine."Document No." := ReceiptHeader."No.";
        ReceiptLine."Line No." := 10000;
        ReceiptLine.Type := ReceiptLine.Type::Item;
        ReceiptLine."No." := DispoNOSLine."Item No.";
        ReceiptLine."Variant Code" := DispoNOSLine."Variant Code";
        ReceiptLine."BET FN Colour" := DispoNOSLine."Colour Code";
        ReceiptLine."Location Code" := LocationCode;
        ReceiptLine."Posting Date" := PostingDate;
        ReceiptLine."Expected Receipt Date" := CalcDate('<1M>', PostingDate);
        ReceiptLine.Quantity := ReceiptQuantity;
        ReceiptLine.Insert();
    end;

    local procedure CreateNOSInventoryFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line")
    var
        PeriodLine: Record "Dispo NOS Line";
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        ItemLedgerEntry: Record "Item Ledger Entry";
        LocationGroupHelper: Codeunit InventoryItemRequestHelper;
        PeriodNo: Integer;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        LocationGroupHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.FindFirst();
        DispoNOSHeader."Location Group" := LocationGroup.Code;
        DispoNOSHeader."Start Date" := CalcDate('<-CM-1M>', WorkDate());
        DispoNOSHeader."End Date" := CalcDate('<CM+1M>', WorkDate());
        DispoNOSHeader.Modify();
        DispoNOSLine."Start Date" := DispoNOSHeader."Start Date";
        DispoNOSLine."End Date" := CalcDate('<CM>', DispoNOSLine."Start Date");
        DispoNOSLine.Modify();
        PeriodLine := DispoNOSLine;
        for PeriodNo := 2 to 3 do begin
            PeriodLine."Line No." := PeriodNo;
            PeriodLine."Period No." := PeriodNo;
            PeriodLine."Start Date" := PeriodLine."End Date" + 1;
            PeriodLine."End Date" := CalcDate('<CM>', PeriodLine."Start Date");
            PeriodLine.Insert();
        end;
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, '', DispoNOSLine."Variant Code", DispoNOSLine."Colour Code",
            LocationAssigned."Location Code", DispoNOSLine."Start Date" - 1, 100);
    end;

    /// <summary>
    /// Item No. 2 is hidden by default and follows the central setup for every NOS document without resetting saved settings.
    /// </summary>
    [Test]
    procedure NOSItemNo2UsesCentralSetupForAllDocuments()
    var
        FirstHeader: Record "Dispo NOS Header";
        SecondHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        PlanningSetup: Record "BET FN Planning Setup";
        Item: Record Item;
        PlanningSetupTest: TestPage "BET FN Planning Setup";
        OriginalShowItemNo2: Boolean;
    begin
        Initialize();
        PlanningSetup.Init();
        Assert.IsFalse(PlanningSetup."NOS Show Item No. 2", 'A new planning setup must hide Item No. 2 by default.');
        if not PlanningSetup.Get(0) then
            PlanningSetup.Insert();
        OriginalShowItemNo2 := PlanningSetup."NOS Show Item No. 2";

        CreateFixture(FirstHeader, DispoNOSLine, 1);
        Item.Get(DispoNOSLine."Item No.");
        Item."No. 2" := 'NOS-1785-A';
        Item.Modify();
        CreateFixture(SecondHeader, DispoNOSLine, 1);
        Item.Get(DispoNOSLine."Item No.");
        Item."No. 2" := 'NOS-1785-B';
        Item.Modify();

        PlanningSetupTest.OpenEdit();
        PlanningSetupTest."NOS Show Item No. 2".SetValue(false);
        PlanningSetupTest.Close();
        VerifyNOSItemNo2Visibility(FirstHeader."No.", 'NOS-1785-A', false);
        VerifyNOSItemNo2Visibility(SecondHeader."No.", 'NOS-1785-B', false);

        PlanningSetupTest.OpenEdit();
        PlanningSetupTest."NOS Show Item No. 2".AssertEquals(false);
        PlanningSetupTest."NOS Show Item No. 2".SetValue(true);
        PlanningSetupTest.Close();
        VerifyNOSItemNo2Visibility(FirstHeader."No.", 'NOS-1785-A', true);
        VerifyNOSItemNo2Visibility(SecondHeader."No.", 'NOS-1785-B', true);

        PlanningSetupTest.OpenEdit();
        PlanningSetupTest."NOS Show Item No. 2".AssertEquals(true);
        PlanningSetupTest."NOS Show Item No. 2".SetValue(false);
        PlanningSetupTest.Close();
        VerifyNOSItemNo2Visibility(FirstHeader."No.", 'NOS-1785-A', false);
        VerifyNOSItemNo2Visibility(SecondHeader."No.", 'NOS-1785-B', false);

        PlanningSetup.Get(0);
        Assert.IsFalse(PlanningSetup."NOS Show Item No. 2", 'Opening NOS matrices must preserve the saved central setting.');
        PlanningSetup."NOS Show Item No. 2" := OriginalShowItemNo2;
        PlanningSetup.Modify();
    end;

    local procedure VerifyNOSItemNo2Visibility(DocumentNo: Code[20]; ExpectedItemNo2: Code[20]; ExpectedVisible: Boolean)
    var
        MatrixPage: Page "Dispo NOS Matrix";
        MatrixTest: TestPage "Dispo NOS Matrix";
    begin
        MatrixPage.SetParameters(DocumentNo);
        MatrixTest.Trap();
        MatrixPage.Run();
        Assert.IsTrue(MatrixTest.First(), 'The NOS matrix must contain the document item.');
        Assert.AreEqual(ExpectedVisible, MatrixTest."Item No 2".Visible(), 'Every NOS matrix must use the current central visibility setting.');
        if ExpectedVisible then
            MatrixTest."Item No 2".AssertEquals(ExpectedItemNo2);
        MatrixTest.Close();
    end;

    [Test]
    [HandlerFunctions('NOSDrilldownMessageHandler')]
    procedure NOSReadonlyMetricLookupIsHandled()
    begin
        VerifyNOSReadonlyMetricLookup(false);
    end;

    [Test]
    [HandlerFunctions('NOSDrilldownMessageHandler')]
    procedure NOSReleasedMetricLookupIsHandled()
    begin
        VerifyNOSReadonlyMetricLookup(true);
    end;

    local procedure VerifyNOSReadonlyMetricLookup(Released: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempDispoNOSMatrix: Record "Dispo NOS Matrix" temporary;
        MatrixPage: Page "Dispo NOS Matrix";
        MatrixTest: TestPage "Dispo NOS Matrix";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        if Released then
            DispoNOSHeader.Status := DispoNOSHeader.Status::Released;
        DispoNOSHeader.Modify();

        MatrixPage.SetParameters(DispoNOSHeader."No.");
        MatrixTest.Trap();
        MatrixPage.Run();
        MatrixTest.Filter.SetFilter("Line Type", Format(TempDispoNOSMatrix."Line Type"::SalesOrder));
        Assert.IsTrue(MatrixTest.First(), 'The sales-order metric must be present.');
        Assert.IsFalse(MatrixTest.ValueArray_1.Editable(), 'The transaction metric must remain readonly.');
        Assert.IsTrue(MatrixTest.ValueArray_1.Enabled(), 'Source metrics must remain enabled for drilldown, including released documents.');
        LibraryVariableStorage.Enqueue('No source records');
        MatrixTest.ValueArray_1.Drilldown();
        LibraryVariableStorage.AssertEmpty();
        MatrixTest.ValueArray_1.AssertEquals(0);
        MatrixTest.Filter.SetFilter("Line Type", Format(TempDispoNOSMatrix."Line Type"::Correction));
        Assert.IsTrue(MatrixTest.First(), 'The correction row must be present.');
        Assert.AreEqual(not Released, MatrixTest.ValueArray_1.Enabled(), 'Correction cells must only be enabled when they are editable.');
        MatrixTest.ValueArray_1.AssertEquals(0);
        MatrixTest.Filter.SetFilter("Line Type", Format(TempDispoNOSMatrix."Line Type"::Plan));
        Assert.IsTrue(MatrixTest.First(), 'The forecast row must be present.');
        Assert.IsFalse(MatrixTest.ValueArray_1.Enabled(), 'Calculated forecast quantities must not offer source navigation.');
        MatrixTest.Close();
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(0, DispoNOSLine."Actual Order Quantity", 'Navigation must not write planning values.');
        Assert.AreEqual(0, DispoNOSLine."Correction Quantity", 'Navigation must preserve manual corrections.');
    end;

    [MessageHandler]
    procedure NOSDrilldownMessageHandler(Message: Text[1024])
    begin
        Assert.IsTrue(StrPos(Message, LibraryVariableStorage.DequeueText()) > 0, 'The drilldown must explain why no records are opened.');
    end;


    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSSalesOrdersCarryOverInWeeks()
    begin
        VerifyNOSSalesOrderPeriodAllocation("Dispo NOS Period Type"::Week, false);
    end;


    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSSalesOrdersCarryOverInMonths()
    begin
        VerifyNOSSalesOrderPeriodAllocation("Dispo NOS Period Type"::Month, true);
    end;


    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSSalesOrdersCarryOverInDecades()
    begin
        VerifyNOSSalesOrderPeriodAllocation("Dispo NOS Period Type"::Decade, false);
    end;

    local procedure VerifyNOSSalesOrderPeriodAllocation(PeriodType: Enum "Dispo NOS Period Type"; PlanByColour: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        CurrentSalesLine: Record "Sales Line";
        PastSalesLine: Record "Sales Line";
        FutureSalesLine: Record "Sales Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        StartDates: array[3] of Date;
        EndDates: array[3] of Date;
        PreviousWorkDate: Date;
        SourceVariantCode: Code[10];
        ValueArray: array[100] of Decimal;
        PeriodNo: Integer;
    begin
        PreviousWorkDate := WorkDate();
        WorkDate(DMY2Date(30, 12, 2026));
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        SourceVariantCode := DispoNOSLine."Variant Code";
        case PeriodType of
            PeriodType::Week:
                begin
                    StartDates[1] := DMY2Date(21, 12, 2026);
                    StartDates[2] := DMY2Date(28, 12, 2026);
                    StartDates[3] := DMY2Date(4, 1, 2027);
                    EndDates[3] := DMY2Date(10, 1, 2027);
                end;
            PeriodType::Month:
                begin
                    StartDates[1] := DMY2Date(1, 11, 2026);
                    StartDates[2] := DMY2Date(1, 12, 2026);
                    StartDates[3] := DMY2Date(1, 1, 2027);
                    EndDates[3] := DMY2Date(31, 1, 2027);
                end;
            PeriodType::Decade:
                begin
                    StartDates[1] := DMY2Date(11, 12, 2026);
                    StartDates[2] := DMY2Date(21, 12, 2026);
                    StartDates[3] := DMY2Date(1, 1, 2027);
                    EndDates[3] := DMY2Date(10, 1, 2027);
                end;
        end;
        EndDates[1] := StartDates[2] - 1;
        EndDates[2] := StartDates[3] - 1;
        DispoNOSHeader."NOS Period Type" := PeriodType;
        DispoNOSHeader."Start Date" := StartDates[1];
        DispoNOSHeader."End Date" := EndDates[3];
        DispoNOSHeader."Periods Before" := 1;
        DispoNOSHeader."Periods After" := 1;
        if PlanByColour then begin
            DispoNOSHeader."NOS Planning Type" := DispoNOSHeader."NOS Planning Type"::ItemColour;
            DispoNOSLine."Variant Code" := '';
        end;
        DispoNOSHeader.Modify();
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine."Line No." := PeriodNo;
            DispoNOSLine."Period No." := PeriodNo;
            DispoNOSLine."Start Date" := StartDates[PeriodNo];
            DispoNOSLine."End Date" := EndDates[PeriodNo];
            if PeriodNo = 1 then
                DispoNOSLine.Modify()
            else
                DispoNOSLine.Insert();
        end;

        CreateNOSSalesSource(SalesLine, DispoNOSLine, SourceVariantCode, DispoNOSLine."Colour Code", '', StartDates[1] - 30, 7);
        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
        SalesHeader.Status := SalesHeader.Status::Open;
        SalesHeader.Modify();
        CreateNOSSalesSource(CurrentSalesLine, DispoNOSLine, SourceVariantCode, DispoNOSLine."Colour Code", '', EndDates[2], 3);
        SalesHeader.Get(CurrentSalesLine."Document Type", CurrentSalesLine."Document No.");
        SalesHeader.Status := SalesHeader.Status::Released;
        SalesHeader.Modify();
        CreateNOSSalesSource(FutureSalesLine, DispoNOSLine, SourceVariantCode, DispoNOSLine."Colour Code", '', StartDates[3], 11);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(10, DispoNOSLine."Actual Order Quantity", 'Seven overdue and three current units must belong to the WorkDate period, regardless of release status.');

        CreateNOSSalesSource(PastSalesLine, DispoNOSLine, SourceVariantCode, DispoNOSLine."Colour Code", '', EndDates[1], 5);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, SourceVariantCode, DispoNOSLine."Colour Code", '', 0D, 2);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, SourceVariantCode, DispoNOSLine."Colour Code", '', WorkDate(), 0);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(0, DispoNOSLine."Actual Order Quantity", 'Past columns must not retain outstanding sales that now belong to the current period.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(17, DispoNOSLine."Actual Order Quantity", 'Include overdue quantities before and inside the visible range plus undated and current quantities once.');
        Assert.AreEqual(17, DispoNOSLine."Plan Sales Quantity", 'The current plan must retain the full open demand, including overdue and undated orders once.');
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 5, 3, 11, 19);
        ExpectNOSSalesSource(CurrentSalesLine);
        OpenNOSDetail(TempMatrix, 2, 3);
        ClearNOSExpectedDetails();
        ExpectNOSSalesSource(PastSalesLine);
        OpenNOSDetail(TempMatrix, 1, 5);
        ClearNOSExpectedDetails();
        ExpectNOSSalesSource(CurrentSalesLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummarySalesOrder;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 5, 3, 11, 19);
        OpenNOSDetail(TempMatrix, 2, 3);
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(11, DispoNOSLine."Actual Order Quantity", 'Future shipments must remain in their own period.');

        WorkDate(StartDates[3]);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 2);
        Assert.AreEqual(0, DispoNOSLine."Actual Order Quantity", 'A period that has become past must not retain outstanding quantities.');
        DispoNOSLine.Get(DispoNOSHeader."No.", 3);
        Assert.AreEqual(28, DispoNOSLine."Actual Order Quantity", 'The new current period must receive seventeen carried units plus eleven newly current units exactly once.');
        Assert.AreEqual(28, DispoNOSLine."Plan Sales Quantity", 'Rolling WorkDate forward must carry the backlog into the plan exactly once.');
        ClearNOSExpectedDetails();
        ExpectNOSSalesSource(FutureSalesLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 5, 3, 11, 19);
        OpenNOSDetail(TempMatrix, 3, 11);
        WorkDate(PreviousWorkDate);
    end;

    [Test]
    procedure PastForecastAndPlanOnlyChangeDisplay()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
        PeriodNo: Integer;
    begin
        Initialize();
        PreviousWorkDate := WorkDate();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        WorkDate(CalcDate('<CM+1D>', DispoNOSHeader."Start Date"));
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Plan Quantity Base" := PeriodNo * 10 + 0.4;
            DispoNOSLine."Plan Sales Quantity" := PeriodNo * 10 + 1;
            DispoNOSLine."Ref. Sales Quantity" := PeriodNo + 5;
            DispoNOSLine."Init. Inventory" := PeriodNo + 100;
            DispoNOSLine."Closing Inventory" := PeriodNo + 90;
            DispoNOSLine.Modify();
        end;
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Base;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 20.4, 30.4, 50.8);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Plan;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 21, 31, 52);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummaryBase;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 20.4, 30.4, 50.8);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummaryPlan;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 21, 31, 52);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 6, 7, 8, 21);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummaryHist;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 6, 7, 8, 21);
        TempMatrix."Line Type" := TempMatrix."Line Type"::StartInv;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 101, 102, 103, 102);
        TempMatrix."Line Type" := TempMatrix."Line Type"::ClosInv;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 91, 92, 93, 92);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            Assert.AreEqual(PeriodNo * 10 + 0.4, DispoNOSLine."Plan Quantity Base", 'Hiding past forecast cells must not change stored forecast quantities.');
            Assert.AreEqual(PeriodNo * 10 + 1, DispoNOSLine."Plan Sales Quantity", 'Hiding past plan cells must not change stored plan quantities.');
            Assert.AreEqual(PeriodNo + 5, DispoNOSLine."Ref. Sales Quantity", 'Historical sales values must remain unchanged.');
            Assert.AreEqual(PeriodNo + 100, DispoNOSLine."Init. Inventory", 'Historical opening stock must remain unchanged.');
            Assert.AreEqual(PeriodNo + 90, DispoNOSLine."Closing Inventory", 'Historical closing stock must remain unchanged.');
        end;
        WorkDate(CalcDate('<CM>', DispoNOSHeader."Start Date"));
        TempMatrix."Line Type" := TempMatrix."Line Type"::Base;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 10.4, 20.4, 30.4, 61.2);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Plan;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 11, 21, 31, 63);
        WorkDate(PreviousWorkDate);
    end;

    [Test]
    procedure PastPlanOrdersAreHiddenAndExcluded()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ValueArray: array[100] of Decimal;
        PreviousWorkDate: Date;
        PastStartDate: Date;
        PastEndDate: Date;
        PeriodNo: Integer;
    begin
        Initialize();
        PreviousWorkDate := WorkDate();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        PastStartDate := DispoNOSHeader."Start Date";
        PastEndDate := CalcDate('<CM>', PastStartDate);
        WorkDate(PastEndDate + 1);
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Plan Order Quantity" := 5 + PeriodNo * 2;
            DispoNOSLine."Automatic Plan Order" := false;
            DispoNOSLine.Modify();
        end;
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        InitializeMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PlanOrder;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 9, 11, 20);
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Hiding a past manual value must not delete it.');
        Assert.IsFalse(DispoPlanNOSMgt.HasPlanOrderQuantity(DispoNOSHeader."No.", PastStartDate), 'Past manual orders must not be selectable for purchasing.');
        Assert.IsTrue(DispoPlanNOSMgt.HasPlanOrderQuantity(DispoNOSHeader."No.", PastEndDate + 1), 'Current-period manual quantities remain orderable.');
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummaryPlanOrder;
        DispoPlanNOSMgt.CalcTempValueArray(TempMatrix, ValueArray);
        AssertMatrixValues(ValueArray, 0, 9, 11, 20);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PlanOrder;
        Commit();
        asserterror DispoPlanNOSMgt.StoreValues(TempMatrix, 1, 9, PastStartDate);
        Assert.ExpectedError('Plan orders cannot be changed for a completed planning period');
        asserterror DispoPlanNOSMgt.RestoreAutomaticPlanOrder(TempMatrix, PastStartDate);
        Assert.ExpectedError('Plan orders cannot be changed for a completed planning period');
        asserterror DispoPlanNOSMgt.CreatePurchaseOrder(DispoNOSHeader, PastStartDate, PastEndDate);
        Assert.ExpectedError('Purchase orders cannot be created for a completed planning period');
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Rejected past-period actions must preserve the existing manual value.');
        DispoNOSLine."Ref. Depot Quantity" := 9;
        DispoNOSLine."Automatic Plan Order" := true;
        DispoNOSLine.CalcPlanValue(false);
        Assert.AreEqual(9, DispoNOSLine."Plan Sales Quantity", 'Past demand remains available independently of the purchase proposal.');
        Assert.AreEqual(0, DispoNOSLine."Plan Order Quantity", 'Automatic past-period purchase proposals must be zero.');
        WorkDate(PreviousWorkDate);
    end;

    [Test]
    procedure PastPlanOrderCellsAreReadOnly()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        MatrixPage: Page "Dispo NOS Matrix";
        MatrixTest: TestPage "Dispo NOS Matrix";
        PreviousWorkDate: Date;
        PeriodNo: Integer;
    begin
        Initialize();
        PreviousWorkDate := WorkDate();
        CreateThreePeriodFixture(DispoNOSHeader, DispoNOSLine, 1);
        WorkDate(CalcDate('<CM+1D>', DispoNOSHeader."Start Date"));
        for PeriodNo := 1 to 3 do begin
            DispoNOSLine.Get(DispoNOSHeader."No.", PeriodNo);
            DispoNOSLine."Plan Order Quantity" := 7;
            DispoNOSLine.Modify();
        end;
        MatrixPage.SetParameters(DispoNOSHeader."No.");
        MatrixTest.Trap();
        MatrixPage.Run();
        MatrixTest.Filter.SetFilter("Line Type", Format(TempMatrix."Line Type"::PlanOrder));
        Assert.IsTrue(MatrixTest.First(), 'The planned purchase row must be present.');
        MatrixTest.ValueArray_1.AssertEquals(0);
        Assert.IsFalse(MatrixTest.ValueArray_1.Editable(), 'A past planned purchase cell must be readonly.');
        Assert.IsTrue(MatrixTest.ValueArray_2.Editable(), 'The current planned purchase cell must remain editable.');
        Assert.IsTrue(MatrixTest.ValueArray_3.Editable(), 'Future planned purchase cells must remain editable.');
        MatrixTest.Filter.SetFilter("Line Type", Format(TempMatrix."Line Type"::Correction));
        Assert.IsTrue(MatrixTest.First(), 'The correction row must be present.');
        Assert.IsTrue(MatrixTest.ValueArray_1.Editable(), 'The purchase restriction must not change correction editability.');
        MatrixTest.Close();
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(7, DispoNOSLine."Plan Order Quantity", 'Opening the matrix must preserve hidden manual history.');
        WorkDate(PreviousWorkDate);
    end;


    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSSalesDetailsRespectFiltersAndRawQuantity()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        OtherLocation: Record Location;
        OtherItem: Record Item;
        LocationGroupHelper: Codeunit InventoryItemRequestHelper;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        LocationGroupHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.FindFirst();
        LibraryWarehouse.CreateLocationWMS(OtherLocation, false, false, false, false, false);
        DispoNOSHeader."Location Group" := LocationGroup.Code;
        DispoNOSHeader.Modify();
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", 'OTHER-COLOUR', LocationAssigned."Location Code", DispoNOSLine."Start Date", 2.4);
        ExpectNOSSalesSource(SalesLine);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."End Date", 1.6);
        ExpectNOSSalesSource(SalesLine);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 0);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, 'OTHER', DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 50);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", OtherLocation.Code, DispoNOSLine."Start Date", 50);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date" - 1, 50);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."End Date" + 1, 50);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 50);
        SalesLine.Delete();
        SalesLine."Document Type" := SalesLine."Document Type"::Quote;
        SalesLine.Insert();
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 50);
        SalesLine.Type := SalesLine.Type::"G/L Account";
        SalesLine.Modify();
        LibraryInventory.CreateItem(OtherItem);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 50);
        SalesLine."No." := OtherItem."No.";
        SalesLine.Modify();
        DispoNOSLine."Actual Order Quantity" := NOSExpectedQuantity;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        OpenNOSDetail(TempMatrix, 1, NOSExpectedQuantity);
    end;

    [Test]
    [HandlerFunctions('NOSPurchaseLinesHandler')]
    procedure NOSPurchaseDetailsRespectFiltersAndRawQuantity()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        PurchLine: Record "Purchase Line";
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        OtherLocation: Record Location;
        LocationGroupHelper: Codeunit InventoryItemRequestHelper;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        LocationGroupHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.FindFirst();
        LibraryWarehouse.CreateLocationWMS(OtherLocation, false, false, false, false, false);
        DispoNOSHeader."Location Group" := LocationGroup.Code;
        DispoNOSHeader.Modify();
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", 'OTHER-COLOUR', LocationAssigned."Location Code", DispoNOSLine."Start Date", 2.25);
        ExpectNOSPurchaseSource(PurchLine);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."End Date", 4);
        ExpectNOSPurchaseSource(PurchLine);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 0);
        ExpectNOSPurchaseSource(PurchLine);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, 'OTHER', DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 50);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", OtherLocation.Code, DispoNOSLine."Start Date", 50);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date" - 1, 50);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."End Date" + 1, 50);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 50);
        PurchLine.Delete();
        PurchLine."Document Type" := PurchLine."Document Type"::Invoice;
        PurchLine.Insert();
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", DispoNOSLine."Start Date", 50);
        PurchLine.Type := PurchLine.Type::"G/L Account";
        PurchLine.Modify();
        DispoNOSLine."Purch. Order Quantity" := NOSExpectedQuantity;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PurchOrder;
        OpenNOSDetail(TempMatrix, 1, NOSExpectedQuantity);
    end;

    [Test]
    [HandlerFunctions('NOSSalesLinesHandler,NOSPurchaseLinesHandler')]
    procedure NOSColourRowsDoNotRequireBlankSourceVariants()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
        PurchLine: Record "Purchase Line";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine."Variant Code" := '';
        DispoNOSLine."Actual Order Quantity" := 5;
        DispoNOSLine."Purch. Order Quantity" := 5;
        DispoNOSLine.Modify();
        CreateNOSSalesSource(SalesLine, DispoNOSLine, 'VAR-A', DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 2);
        ExpectNOSSalesSource(SalesLine);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, 'VAR-B', DispoNOSLine."Colour Code", '', DispoNOSLine."End Date", 3);
        ExpectNOSSalesSource(SalesLine);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, '', 'OTHER', '', DispoNOSLine."Start Date", 100);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        OpenNOSDetail(TempMatrix, 1, 5);
        ClearNOSExpectedDetails();
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, 'VAR-A', DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 2);
        ExpectNOSPurchaseSource(PurchLine);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, 'VAR-B', DispoNOSLine."Colour Code", '', DispoNOSLine."End Date", 3);
        ExpectNOSPurchaseSource(PurchLine);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, '', 'OTHER', '', DispoNOSLine."Start Date", 100);
        TempMatrix."Line Type" := TempMatrix."Line Type"::PurchOrder;
        OpenNOSDetail(TempMatrix, 1, 5);
    end;

    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSColourSummaryIncludesOnlyDocumentContributors()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        SecondLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
        ItemVariant: Record "Item Variant";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine."Actual Order Quantity" := 2;
        DispoNOSLine.Modify();
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 2);
        ExpectNOSSalesSource(SalesLine);
        LibraryInventory.CreateItemVariant(ItemVariant, DispoNOSLine."Item No.");
        SecondLine := DispoNOSLine;
        SecondLine."Line No." := 2;
        SecondLine."Variant Code" := ItemVariant.Code;
        SecondLine."Actual Order Quantity" := 3;
        SecondLine.Insert();
        CreateNOSSalesSource(SalesLine, SecondLine, SecondLine."Variant Code", SecondLine."Colour Code", '', SecondLine."End Date", 3);
        ExpectNOSSalesSource(SalesLine);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, 'UNPLANNED', DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 100);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."End Date" + 1, 100);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Variant Code" := '';
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummarySalesOrder;
        OpenNOSDetail(TempMatrix, 1, 5);
    end;

    [Test]
    procedure NOSOrderCellsRefuseStaleAmounts()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
        PurchLine: Record "Purchase Line";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 2.4);
        CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 2.4);
        DispoNOSLine."Actual Order Quantity" := 2.49;
        DispoNOSLine."Purch. Order Quantity" := 2.49;
        DispoNOSLine.Modify();
        Commit();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date", DispoNOSLine."End Date", 2.49);
        Assert.ExpectedError('do not explain this matrix cell exactly');
        TempMatrix."Line Type" := TempMatrix."Line Type"::PurchOrder;
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date", DispoNOSLine."End Date", 2.49);
        Assert.ExpectedError('do not explain this matrix cell exactly');
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(2.49, DispoNOSLine."Actual Order Quantity", 'Do not replace stale planning values.');
        Assert.AreEqual(2.49, DispoNOSLine."Purch. Order Quantity", 'Do not replace stale planning values.');
    end;

    [Test]
    procedure NOSUnsupportedRowsAndInvalidPeriodsDoNotNavigate()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Plan;
        DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 99, 0D, 0D, 0);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Correction;
        DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 100, 0D, 0D, 0);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Customer;
        DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, 0D, 0D, 0);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 37, DispoNOSLine."Start Date", DispoNOSLine."End Date", 0);
        Assert.ExpectedError('cannot be mapped');
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, 0D, 0D, 0);
        Assert.ExpectedError('cannot be mapped');
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date" + 1, DispoNOSLine."End Date", 0);
        Assert.ExpectedError('cannot be mapped');
    end;

    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSSalesFilterEventMatchesCalculationAndDetails()
    begin
        VerifyNOSFilterEvent(false);
    end;

    [Test]
    [HandlerFunctions('NOSPurchaseLinesHandler')]
    procedure NOSPurchaseFilterEventMatchesCalculationAndDetails()
    begin
        VerifyNOSFilterEvent(true);
    end;

    local procedure VerifyNOSFilterEvent(Purchase: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
        PurchLine: Record "Purchase Line";
        Location: Record Location;
        OtherLocation: Record Location;
        Subscriber: Codeunit "NOS Dispo Planning ITest";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibraryWarehouse.CreateLocationWMS(OtherLocation, false, false, false, false, false);
        if Purchase then begin
            CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", Location.Code, DispoNOSLine."Start Date", 3);
            ExpectNOSPurchaseSource(PurchLine);
            CreateNOSPurchaseSource(PurchLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", OtherLocation.Code, DispoNOSLine."Start Date", 100);
        end else begin
            CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", Location.Code, DispoNOSLine."Start Date", 3);
            ExpectNOSSalesSource(SalesLine);
            CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", OtherLocation.Code, DispoNOSLine."Start Date", 100);
        end;
        Subscriber.ConfigureNOSDrilldownSubscribers(Location.Code, 0, false);
        BindSubscription(Subscriber);
        DispoPlanNOSMgt.CalcInventoryProjectionComplete(DispoNOSHeader);
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        if Purchase then begin
            Assert.AreEqual(3, DispoNOSLine."Purch. Order Quantity", 'Calculation must retain the event filter.');
            TempMatrix."Line Type" := TempMatrix."Line Type"::PurchOrder;
            OpenNOSDetail(TempMatrix, 1, 3);
        end else begin
            Assert.AreEqual(3, DispoNOSLine."Actual Order Quantity", 'Calculation must retain the event filter.');
            TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
            OpenNOSDetail(TempMatrix, 1, 3);
        end;
        Assert.AreEqual(3, Subscriber.NOSDrilldownFilterCallCount(), 'One sales and purchase calculation plus one navigation selection must invoke each filter event once.');
        UnbindSubscription(Subscriber);
    end;

    [Test]
    procedure NOSResultOnlyCustomizationRefusesNavigation()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
        Subscriber: Codeunit "NOS Dispo Planning ITest";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 2);
        DispoNOSLine."Actual Order Quantity" := 2;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        Subscriber.ConfigureNOSDrilldownSubscribers('', 1, false);
        BindSubscription(Subscriber);
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date", DispoNOSLine."End Date", 2);
        Assert.ExpectedError('do not explain this matrix cell exactly');
        UnbindSubscription(Subscriber);
    end;

    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSExactSelectionIsNotLimitedByFilterLength()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
        SourceNo: Integer;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 1);
        ExpectNOSSalesSource(SalesLine);
        for SourceNo := 2 to 60 do begin
            SalesLine."Line No." := SourceNo * 10000;
            SalesLine.Insert();
            ExpectNOSSalesSource(SalesLine);
        end;
        CreateNOSSalesSource(SalesLine, DispoNOSLine, 'OTHER', DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 100);
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."End Date" + 1, 100);
        DispoNOSLine."Actual Order Quantity" := NOSExpectedQuantity;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        OpenNOSDetail(TempMatrix, 1, NOSExpectedQuantity);
    end;

    local procedure CreateNOSDetailFixture(var DispoNOSHeader: Record "Dispo NOS Header"; var DispoNOSLine: Record "Dispo NOS Line")
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        Initialize();
        ClearNOSExpectedDetails();
        SetNOSInventorySetup(Enum::"Dispo NOS Hist. Purch. Qty."::Outstanding, false);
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
    end;

    local procedure ClearNOSExpectedDetails()
    begin
        TempNOSExpectedSales.Reset();
        TempNOSExpectedSales.DeleteAll();
        TempNOSExpectedPurchase.Reset();
        TempNOSExpectedPurchase.DeleteAll();
        TempNOSExpectedReceipt.Reset();
        TempNOSExpectedReceipt.DeleteAll();
        TempNOSExpectedHistory.Reset();
        TempNOSExpectedHistory.DeleteAll();
        NOSExpectedQuantity := 0;
        NOSExpectOrderedQuantity := false;
    end;

    local procedure InitializeNOSDetailMatrix(var TempMatrix: Record "Dispo NOS Matrix" temporary; DispoNOSLine: Record "Dispo NOS Line")
    begin
        TempMatrix.Init();
        TempMatrix."Document No." := DispoNOSLine."Document No.";
        TempMatrix."Line No." := 1;
        TempMatrix."Item No." := DispoNOSLine."Item No.";
        TempMatrix."Variant Code" := DispoNOSLine."Variant Code";
        TempMatrix."Colour Code" := DispoNOSLine."Colour Code";
    end;

    local procedure OpenNOSDetail(TempMatrix: Record "Dispo NOS Matrix" temporary; ColumnNo: Integer; ExpectedValue: Decimal)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        StartDates: array[100] of Date;
        EndDates: array[100] of Date;
        Captions: array[100] of Text;
    begin
        DispoNOSHeader.Get(TempMatrix."Document No.");
        DispoPlanNOSMgt.GetDateArrays(DispoNOSHeader, StartDates, EndDates, Captions);
        DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, ColumnNo, StartDates[ColumnNo], EndDates[ColumnNo], ExpectedValue);
        LibraryVariableStorage.AssertEmpty();
    end;

    local procedure CreateNOSSalesSource(var SalesLine: Record "Sales Line"; DispoNOSLine: Record "Dispo NOS Line"; VariantCode: Code[10]; ColourCode: Code[35]; LocationCode: Code[10]; ShipmentDate: Date; OutstandingQuantity: Decimal)
    var
        SalesHeader: Record "Sales Header";
    begin
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, '');
        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := 10000;
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := DispoNOSLine."Item No.";
        SalesLine."Sell-to Customer No." := SalesHeader."Sell-to Customer No.";
        SalesLine."Variant Code" := VariantCode;
        SalesLine."BET FN Colour" := ColourCode;
        SalesLine."Location Code" := LocationCode;
        SalesLine."Shipment Date" := ShipmentDate;
        SalesLine.Quantity := OutstandingQuantity + 1;
        SalesLine."Quantity Shipped" := 1;
        SalesLine."Outstanding Quantity" := OutstandingQuantity;
        SalesLine."Qty. per Unit of Measure" := 2;
        SalesLine."Outstanding Qty. (Base)" := OutstandingQuantity * 2;
        SalesLine.Insert();
    end;

    local procedure CreateNOSPurchaseSource(var PurchLine: Record "Purchase Line"; DispoNOSLine: Record "Dispo NOS Line"; VariantCode: Code[10]; ColourCode: Code[35]; LocationCode: Code[10]; ReceiptDate: Date; OutstandingQuantity: Decimal)
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, '');
        PurchLine.Init();
        PurchLine."Document Type" := PurchaseHeader."Document Type";
        PurchLine."Document No." := PurchaseHeader."No.";
        PurchLine."Line No." := 10000;
        PurchLine.Type := PurchLine.Type::Item;
        PurchLine."No." := DispoNOSLine."Item No.";
        PurchLine."Buy-from Vendor No." := PurchaseHeader."Buy-from Vendor No.";
        PurchLine."Variant Code" := VariantCode;
        PurchLine."BET FN Colour" := ColourCode;
        PurchLine."Location Code" := LocationCode;
        PurchLine."Expected Receipt Date" := ReceiptDate;
        PurchLine.Quantity := OutstandingQuantity + 1;
        PurchLine."Quantity Received" := 1;
        PurchLine."Outstanding Quantity" := OutstandingQuantity;
        PurchLine."Qty. per Unit of Measure" := 2;
        PurchLine."Outstanding Qty. (Base)" := OutstandingQuantity * 2;
        PurchLine.Insert();
    end;

    local procedure ExpectNOSSalesSource(SalesLine: Record "Sales Line")
    begin
        TempNOSExpectedSales := SalesLine;
        TempNOSExpectedSales.Insert();
        NOSExpectedQuantity += SalesLine."Outstanding Quantity";
    end;

    local procedure ExpectNOSPurchaseSource(PurchLine: Record "Purchase Line")
    begin
        TempNOSExpectedPurchase := PurchLine;
        TempNOSExpectedPurchase.Insert();
        if NOSExpectOrderedQuantity then
            NOSExpectedQuantity += PurchLine.Quantity
        else
            NOSExpectedQuantity += PurchLine."Outstanding Quantity";
    end;

    [ModalPageHandler]
    procedure NOSSalesLinesHandler(var SalesLines: TestPage "Sales Lines")
    var
        ActualCount: Integer;
        ActualQuantity: Decimal;
    begin
        if SalesLines.First() then
            repeat
                ActualCount += 1;
                ActualQuantity += SalesLines."Outstanding Quantity".AsDecimal();
            until not SalesLines.Next();
        Assert.AreEqual(TempNOSExpectedSales.Count(), ActualCount, 'The final sales page must exclude every distractor.');
        Assert.AreEqual(NOSExpectedQuantity, ActualQuantity, 'The page must show outstanding document units, not base units.');
        TempNOSExpectedSales.FindSet();
        repeat
            Assert.IsTrue(SalesLines.GoToKey(TempNOSExpectedSales."Document Type", TempNOSExpectedSales."Document No.", TempNOSExpectedSales."Line No."), 'Every expected sales primary key must be present.');
            SalesLines."Outstanding Quantity".AssertEquals(TempNOSExpectedSales."Outstanding Quantity");
        until TempNOSExpectedSales.Next() = 0;
    end;

    [ModalPageHandler]
    procedure NOSPurchaseLinesHandler(var PurchaseLines: TestPage "Purchase Lines")
    var
        ActualCount: Integer;
        ActualQuantity: Decimal;
    begin
        if PurchaseLines.First() then
            repeat
                ActualCount += 1;
                if NOSExpectOrderedQuantity then
                    ActualQuantity += PurchaseLines.Quantity.AsDecimal()
                else
                    ActualQuantity += PurchaseLines."Outstanding Quantity".AsDecimal();
            until not PurchaseLines.Next();
        Assert.AreEqual(TempNOSExpectedPurchase.Count(), ActualCount, 'The final purchase page must exclude every distractor.');
        Assert.AreEqual(NOSExpectedQuantity, ActualQuantity, 'The page must explain the selected purchase quantity in document units.');
        TempNOSExpectedPurchase.FindSet();
        repeat
            Assert.IsTrue(PurchaseLines.GoToKey(TempNOSExpectedPurchase."Document Type", TempNOSExpectedPurchase."Document No.", TempNOSExpectedPurchase."Line No."), 'Every expected purchase primary key must be present.');
            if NOSExpectOrderedQuantity then
                PurchaseLines.Quantity.AssertEquals(TempNOSExpectedPurchase.Quantity)
            else
                PurchaseLines."Outstanding Quantity".AssertEquals(TempNOSExpectedPurchase."Outstanding Quantity");
        until TempNOSExpectedPurchase.Next() = 0;
    end;

    [ModalPageHandler]
    procedure NOSReceiptLinesHandler(var ReceiptLines: TestPage "Posted Purchase Receipt Lines")
    var
        ActualCount: Integer;
        ActualQuantity: Decimal;
    begin
        if ReceiptLines.First() then
            repeat
                ActualCount += 1;
                ActualQuantity += ReceiptLines.Quantity.AsDecimal();
            until not ReceiptLines.Next();
        Assert.AreEqual(TempNOSExpectedReceipt.Count(), ActualCount, 'The receipt page must exclude every distractor.');
        Assert.AreEqual(NOSExpectedQuantity, ActualQuantity, 'The receipt page must explain the historical quantity exactly.');
        TempNOSExpectedReceipt.FindSet();
        repeat
            Assert.IsTrue(ReceiptLines.GoToKey(TempNOSExpectedReceipt."Document No.", TempNOSExpectedReceipt."Line No."), 'Every expected receipt primary key must be present.');
            ReceiptLines.Quantity.AssertEquals(TempNOSExpectedReceipt.Quantity);
        until TempNOSExpectedReceipt.Next() = 0;
    end;

    internal procedure ConfigureNOSCalculationSubscribers(AverageSalesAdjustment: Decimal; ForecastAdjustment: Decimal; InventoryAdjustment: Decimal; CurrentSalesLocationCode: Code[10])
    begin
        NOSAverageSalesAdjustment := AverageSalesAdjustment;
        NOSForecastAdjustment := ForecastAdjustment;
        NOSInventoryAdjustment := InventoryAdjustment;
        NOSCurrentSalesLocationCode := CurrentSalesLocationCode;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Dispo Plan NOS Mgt", OnAfterCalcAverageSalesQuantity, '', false, false)]
    local procedure NOSCustomizeAverageSales(DispoNOSHeader: Record "Dispo NOS Header"; DispoNOSLine: Record "Dispo NOS Line"; LocFilter: Text; var Result: Decimal)
    begin
        Result += NOSAverageSalesAdjustment;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Dispo NOS Line", OnAfterGetForecastQuantity, '', false, false)]
    local procedure NOSCustomizeForecast(DispoNOSLine: Record "Dispo NOS Line"; var ForecastQuantity: Decimal)
    begin
        ForecastQuantity += NOSForecastAdjustment;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Dispo Plan NOS Mgt", OnAfterCalcInventoryProjectionLine, '', false, false)]
    local procedure NOSCustomizeInventoryProjection(var DispoNOSLine: Record "Dispo NOS Line"; DispoNOSHeader: Record "Dispo NOS Header"; PreviousClosingInventory: Decimal; LocFilter: Text)
    begin
        DispoNOSLine."Closing Inventory" += NOSInventoryAdjustment;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Dispo Plan NOS Mgt", OnAfterSetCurrentSalesFilters, '', false, false)]
    local procedure NOSCustomizeCurrentSalesFilters(var ItemLedgerEntry: Record "Item Ledger Entry"; DispoNOSLine: Record "Dispo NOS Line"; LocFilter: Text)
    begin
        if NOSCurrentSalesLocationCode <> '' then
            ItemLedgerEntry.SetRange("Location Code", NOSCurrentSalesLocationCode);
    end;

    internal procedure ConfigureNOSDrilldownSubscribers(LocationCode: Code[10]; ResultAdjustment: Decimal; HandleHistory: Boolean)
    begin
        NOSFilterLocationCode := LocationCode;
        NOSResultAdjustment := ResultAdjustment;
        NOSHandleHistory := HandleHistory;
        NOSFilterEventCount := 0;
    end;

    internal procedure NOSDrilldownFilterCallCount(): Integer
    begin
        exit(NOSFilterEventCount);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Dispo Plan NOS Mgt", OnAfterSetFiltersOnSalesLine, '', false, false)]
    local procedure NOSFilterSalesLine(var SalesLine: Record "Sales Line"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text)
    begin
        NOSFilterEventCount += 1;
        if NOSFilterLocationCode <> '' then
            SalesLine.SetRange("Location Code", NOSFilterLocationCode);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Dispo Plan NOS Mgt", OnAfterSetFiltersOnPurchLine, '', false, false)]
    local procedure NOSFilterPurchaseLine(var PurchLine: Record "Purchase Line"; ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text)
    begin
        NOSFilterEventCount += 1;
        if NOSFilterLocationCode <> '' then
            PurchLine.SetRange("Location Code", NOSFilterLocationCode);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Dispo Plan NOS Mgt", OnAfterCalcSalesOrderQuantity, '', false, false)]
    local procedure NOSChangeSalesResult(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; StartDate: Date; EndDate: Date; LocFilter: Text; var Result: Decimal)
    begin
        Result += NOSResultAdjustment;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Dispo Plan NOS Mgt", OnBeforeQueryHistSales, '', false, false)]
    local procedure NOSHandleHistoricalResult(ItemNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; HeadEstablishment: Code[20]; StartDate: Date; EndDate: Date; var Result: Decimal; var IsHandled: Boolean)
    begin
        if NOSHandleHistory then begin
            Result := 0;
            IsHandled := true;
        end;
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistorySelectsSignedSalesWithVariantAndColour()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        FirstLocation: Record Location;
        SecondLocation: Record Location;
        ReferenceStart: Date;
        ReferenceEnd: Date;
        SourceNo: Integer;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(Customer, '');
        LibraryWarehouse.CreateLocationWMS(FirstLocation, false, false, false, false, false);
        LibraryWarehouse.CreateLocationWMS(SecondLocation, false, false, false, false, false);
        ReferenceStart := CalcDate('<-1Y>', DispoNOSLine."Start Date");
        ReferenceEnd := CalcDate('<CM>', ReferenceStart);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", FirstLocation.Code, ReferenceStart, -8);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", SecondLocation.Code, ReferenceEnd, 2);
        ExpectNOSHistorySource(ItemLedgerEntry);
        for SourceNo := 1 to 60 do begin
            CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", FirstLocation.Code, ReferenceStart, -1);
            ExpectNOSHistorySource(ItemLedgerEntry);
        end;
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'OTHER', DispoNOSLine."Colour Code", '', ReferenceStart, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", 'OTHER', '', ReferenceStart, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart - 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceEnd + 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -100);
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Purchase;
        ItemLedgerEntry.Modify();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -100);
        ItemLedgerEntry."Source Type" := ItemLedgerEntry."Source Type"::Vendor;
        ItemLedgerEntry.Modify();
        DispoNOSLine."Ref. Sales Quantity" := NOSExpectedQuantity;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        OpenNOSDetail(TempMatrix, 1, NOSExpectedQuantity);
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryUsesExistingLocationGroupContract()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        LocationGroup: Record "BET FN Location Group";
        LocationAssigned: Record "BET FN Location Assigned";
        OtherLocation: Record Location;
        LocationGroupHelper: Codeunit InventoryItemRequestHelper;
        ReferenceStart: Date;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(Customer, '');
        LocationGroupHelper.CreateLocationGroupWithAssignments(LocationGroup, 1);
        LocationAssigned.SetRange("Location Group Code", LocationGroup.Code);
        LocationAssigned.FindFirst();
        LibraryWarehouse.CreateLocationWMS(OtherLocation, false, false, false, false, false);
        DispoNOSHeader."Location Group" := LocationGroup.Code;
        DispoNOSHeader.Modify();
        ReferenceStart := CalcDate('<-1Y>', DispoNOSLine."Start Date");
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", LocationAssigned."Location Code", ReferenceStart, -2);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", OtherLocation.Code, ReferenceStart, -100);
        DispoNOSLine."Ref. Sales Quantity" := NOSExpectedQuantity;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        OpenNOSDetail(TempMatrix, 1, 2);
    end;

    /// <summary>
    /// True own net-zero history keeps its own physical provenance instead of falling back to comparison data.
    /// </summary>
    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryZeroNetOriginalKeepsOwnEntries()
    begin
        VerifyNOSHistoryComparisonColour(true);
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryNonzeroOriginalDoesNotUseComparisonColour()
    begin
        VerifyNOSHistoryComparisonColour(false);
    end;

    local procedure VerifyNOSHistoryComparisonColour(ZeroNetOriginal: Boolean)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        ReferenceStart: Date;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(Customer, '');
        DispoNOSLine."Comparison Colour Code" := 'NOS-OLD';
        ReferenceStart := CalcDate('<-1Y>', DispoNOSLine."Start Date");
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -5);
        ExpectNOSHistorySource(ItemLedgerEntry);
        if ZeroNetOriginal then begin
            CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, 5);
            ExpectNOSHistorySource(ItemLedgerEntry);
        end;
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'OTHER', DispoNOSLine."Comparison Colour Code", '', ReferenceStart, -7);
        DispoNOSLine."Ref. Sales Quantity" := NOSExpectedQuantity;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        OpenNOSDetail(TempMatrix, 1, NOSExpectedQuantity);
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryMonthReferenceKeepsRawFractions()
    begin
        VerifyNOSHistoryReferencePeriod(1);
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryDecadeReferenceHandlesLeapFebruary()
    begin
        VerifyNOSHistoryReferencePeriod(2);
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryISOWeek53UsesPreviousWeek52()
    begin
        VerifyNOSHistoryReferencePeriod(3);
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryReferenceRepeatsUntilPastWorkDate()
    begin
        VerifyNOSHistoryReferencePeriod(4);
    end;

    local procedure VerifyNOSHistoryReferencePeriod(ScenarioNo: Integer)
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        PreviousWorkDate: Date;
        ReferenceStart: Date;
        ReferenceEnd: Date;
    begin
        PreviousWorkDate := WorkDate();
        WorkDate(DMY2Date(15, 10, 2026));
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(Customer, '');
        case ScenarioNo of
            1:
                begin
                    ReferenceStart := DMY2Date(1, 10, 2025);
                    ReferenceEnd := DMY2Date(31, 10, 2025);
                end;
            2:
                begin
                    DispoNOSHeader."NOS Period Type" := DispoNOSHeader."NOS Period Type"::Decade;
                    DispoNOSHeader."Start Date" := DMY2Date(21, 2, 2024);
                    DispoNOSHeader."End Date" := DMY2Date(29, 2, 2024);
                    ReferenceStart := DMY2Date(21, 2, 2023);
                    ReferenceEnd := DMY2Date(28, 2, 2023);
                end;
            3:
                begin
                    DispoNOSHeader."NOS Period Type" := DispoNOSHeader."NOS Period Type"::Week;
                    DispoNOSHeader."Start Date" := DWY2Date(1, 53, 2020);
                    DispoNOSHeader."End Date" := DWY2Date(7, 53, 2020);
                    ReferenceStart := DWY2Date(1, 52, 2019);
                    ReferenceEnd := DWY2Date(7, 52, 2019);
                end;
            4:
                begin
                    DispoNOSHeader."Start Date" := DMY2Date(1, 1, 2029);
                    DispoNOSHeader."End Date" := DMY2Date(31, 1, 2029);
                    ReferenceStart := DMY2Date(1, 1, 2026);
                    ReferenceEnd := DMY2Date(31, 1, 2026);
                end;
        end;
        DispoNOSHeader.Modify();
        DispoNOSLine."Start Date" := DispoNOSHeader."Start Date";
        DispoNOSLine."End Date" := DispoNOSHeader."End Date";
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -2);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceEnd, 0.5);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart - 1, -100);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceEnd + 1, -100);
        DispoNOSLine."Ref. Sales Quantity" := NOSExpectedQuantity;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        OpenNOSDetail(TempMatrix, 1, 1.5);
        WorkDate(PreviousWorkDate);
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryPreservesNativeFirstQueryGroup()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        FirstEntry: Record "Item Ledger Entry";
        SecondEntry: Record "Item Ledger Entry";
        FirstCustomer: Record Customer;
        SecondCustomer: Record Customer;
        SelectedGroup: Code[20];
        NativeQuantity: Decimal;
        ReferenceStart: Date;
        ReferenceEnd: Date;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(FirstCustomer, 'NOS-GROUP-A');
        CreateNOSHistoryCustomer(SecondCustomer, 'NOS-GROUP-B');
        ReferenceStart := CalcDate('<-1Y>', DispoNOSLine."Start Date");
        ReferenceEnd := CalcDate('<CM>', ReferenceStart);
        CreateNOSHistorySource(FirstEntry, DispoNOSLine, FirstCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -2);
        CreateNOSHistorySource(SecondEntry, DispoNOSLine, SecondCustomer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -7);
        NativeQuantity := ReadNOSNativeHistoryGroup(DispoNOSLine, ReferenceStart, ReferenceEnd, SelectedGroup);
        if SelectedGroup = FirstCustomer."BET FN Head Establishment No" then
            ExpectNOSHistorySource(FirstEntry)
        else begin
            Assert.AreEqual(SecondCustomer."BET FN Head Establishment No", SelectedGroup, 'The query must select an actual group.');
            ExpectNOSHistorySource(SecondEntry);
        end;
        Assert.AreEqual(NativeQuantity, NOSExpectedQuantity, 'Do not replace the existing first group by an all-group total.');
        DispoNOSLine."Ref. Sales Quantity" := NativeQuantity;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        OpenNOSDetail(TempMatrix, 1, NativeQuantity);
    end;

    [Test]
    procedure NOSHistoryRefusesAmbiguousBlankAndMissingCustomers()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        MissingCustomer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        OrphanNo: Code[20];
        SelectedGroup: Code[20];
        ReferenceStart: Date;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(Customer, '');
        OrphanNo := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(OrphanNo));
        Assert.IsFalse(MissingCustomer.Get(OrphanNo), 'The orphan fixture must have no customer record.');
        ReferenceStart := CalcDate('<-1Y>', DispoNOSLine."Start Date");
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -2);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, OrphanNo, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -3);
        DispoNOSLine."Ref. Sales Quantity" := ReadNOSNativeHistoryGroup(DispoNOSLine, ReferenceStart, CalcDate('<CM>', ReferenceStart), SelectedGroup);
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date", DispoNOSLine."End Date", DispoNOSLine."Ref. Sales Quantity");
        Assert.ExpectedError('cannot be identified unambiguously');
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistorySummaryUsesEachSKUEffectiveBranch()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        SecondLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        ReferenceStart: Date;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(Customer, '');
        ReferenceStart := CalcDate('<-1Y>', DispoNOSLine."Start Date");
        DispoNOSLine."Comparison Colour Code" := 'NOS-OLD';
        DispoNOSLine."Ref. Sales Quantity" := 2;
        DispoNOSLine.Modify();
        LibraryInventory.CreateItemVariant(ItemVariant, DispoNOSLine."Item No.");
        SecondLine := DispoNOSLine;
        SecondLine."Line No." := 2;
        SecondLine."Variant Code" := ItemVariant.Code;
        SecondLine."Ref. Sales Quantity" := 3;
        SecondLine.Insert();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', ReferenceStart, -2);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'COMP', DispoNOSLine."Comparison Colour Code", '', ReferenceStart, -3);
        ExpectNOSHistorySource(ItemLedgerEntry);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'UNPLANNED', DispoNOSLine."Colour Code", '', ReferenceStart, -100);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Variant Code" := '';
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummaryHist;
        OpenNOSDetail(TempMatrix, 1, 5);
    end;

    [Test]
    procedure NOSHistorySummaryRefusesDuplicateZeroNetContributions()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        SecondLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemVariant: Record "Item Variant";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
        ReferenceStart: Date;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(Customer, '');
        ReferenceStart := CalcDate('<-1Y>', DispoNOSLine."Start Date");
        DispoNOSLine."Comparison Colour Code" := 'NOS-OLD';
        DispoNOSLine.Modify();
        LibraryInventory.CreateItemVariant(ItemVariant, DispoNOSLine."Item No.");
        SecondLine := DispoNOSLine;
        SecondLine."Line No." := 2;
        SecondLine."Variant Code" := ItemVariant.Code;
        SecondLine.Insert();
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'COMP', DispoNOSLine."Comparison Colour Code", '', ReferenceStart, -3);
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", 'COMP', DispoNOSLine."Comparison Colour Code", '', ReferenceStart, 3);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Variant Code" := '';
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummaryHist;
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date", DispoNOSLine."End Date", 0);
        Assert.ExpectedError('contributes more than once');
    end;

    [Test]
    procedure NOSManuallyEditedHistoryDoesNotNavigateOrRecalculate()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        CreateNOSHistoryCustomer(Customer, '');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, Customer."No.", DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', CalcDate('<-1Y>', DispoNOSLine."Start Date"), -2.4);
        DispoNOSLine."Ref. Sales Quantity" := 2.49;
        DispoNOSLine.Modify();
        Commit();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date", DispoNOSLine."End Date", 2.49);
        Assert.ExpectedError('do not explain this matrix cell exactly');
        DispoNOSLine.Get(DispoNOSHeader."No.", 1);
        Assert.AreEqual(2.49, DispoNOSLine."Ref. Sales Quantity", 'Do not overwrite manually edited history.');
    end;

    [Test]
    procedure NOSHandledHistoryDoesNotClaimPhysicalProvenance()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        Subscriber: Codeunit "NOS Dispo Planning ITest";
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        Subscriber.ConfigureNOSDrilldownSubscribers('', 0, true);
        BindSubscription(Subscriber);
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date", DispoNOSLine."End Date", 0);
        Assert.ExpectedError('no exact physical-record provenance');
        UnbindSubscription(Subscriber);
    end;

    local procedure CreateNOSHistoryCustomer(var Customer: Record Customer; HeadEstablishment: Code[20])
    begin
        LibrarySales.CreateCustomer(Customer);
        Customer."BET FN Head Establishment No" := HeadEstablishment;
        Customer.Modify();
    end;

    local procedure CreateNOSHistorySource(var ItemLedgerEntry: Record "Item Ledger Entry"; DispoNOSLine: Record "Dispo NOS Line"; SourceNo: Code[20]; VariantCode: Code[10]; ColourCode: Code[35]; LocationCode: Code[10]; PostingDate: Date; EntryQuantity: Decimal)
    var
        NextEntryNo: Integer;
    begin
        ItemLedgerEntry.Reset();
        if ItemLedgerEntry.FindLast() then
            NextEntryNo := ItemLedgerEntry."Entry No.";
        ItemLedgerEntry.Init();
        ItemLedgerEntry."Entry No." := NextEntryNo + 1;
        ItemLedgerEntry."Entry Type" := ItemLedgerEntry."Entry Type"::Sale;
        ItemLedgerEntry."Source Type" := ItemLedgerEntry."Source Type"::Customer;
        ItemLedgerEntry."Source No." := SourceNo;
        ItemLedgerEntry."Item No." := DispoNOSLine."Item No.";
        ItemLedgerEntry."Variant Code" := VariantCode;
        ItemLedgerEntry."BET FN Colour" := ColourCode;
        ItemLedgerEntry."Location Code" := LocationCode;
        ItemLedgerEntry."Posting Date" := PostingDate;
        ItemLedgerEntry.Quantity := EntryQuantity;
        ItemLedgerEntry.Insert();
    end;

    local procedure ExpectNOSHistorySource(ItemLedgerEntry: Record "Item Ledger Entry")
    begin
        TempNOSExpectedHistory := ItemLedgerEntry;
        TempNOSExpectedHistory.Insert();
        NOSExpectedQuantity -= ItemLedgerEntry.Quantity;
    end;

    local procedure ReadNOSNativeHistoryGroup(DispoNOSLine: Record "Dispo NOS Line"; ReferenceStart: Date; ReferenceEnd: Date; var SelectedGroup: Code[20]): Decimal
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        DispoNOSHistSales: Query "Dispo NOS Hist Sales";
        NativeQuantity: Decimal;
    begin
        DispoNOSHistSales.SetRange(Entry_Type_Filter, ItemLedgerEntry."Entry Type"::Sale);
        DispoNOSHistSales.SetRange(Source_Type_Filter, ItemLedgerEntry."Source Type"::Customer);
        DispoNOSHistSales.SetRange(Item_No_Filter, DispoNOSLine."Item No.");
        if DispoNOSLine."Variant Code" <> '' then
            DispoNOSHistSales.SetRange(Variant_Code_Filter, DispoNOSLine."Variant Code");
        DispoNOSHistSales.SetRange(Colour_Filter, DispoNOSLine."Colour Code");
        DispoNOSHistSales.SetRange(Posting_Date_Filter, ReferenceStart, ReferenceEnd);
        DispoNOSHistSales.Open();
        Assert.IsTrue(DispoNOSHistSales.Read(), 'The fixture must produce a native query group.');
        SelectedGroup := DispoNOSHistSales.Head_Establishment;
        NativeQuantity := -DispoNOSHistSales.Sum_Quantity;
        DispoNOSHistSales.Close();
        exit(NativeQuantity);
    end;

    [ModalPageHandler]
    procedure NOSItemLedgerEntriesHandler(var ItemLedgerEntries: TestPage "Item Ledger Entries")
    var
        ActualCount: Integer;
        ActualQuantity: Decimal;
    begin
        if ItemLedgerEntries.First() then
            repeat
                ActualCount += 1;
                ActualQuantity -= ItemLedgerEntries.Quantity.AsDecimal();
            until not ItemLedgerEntries.Next();
        Assert.AreEqual(TempNOSExpectedHistory.Count(), ActualCount, 'The final item ledger page must exclude every distractor.');
        Assert.AreEqual(NOSExpectedQuantity, ActualQuantity, 'History must use the negative signed quantity in base units.');
        TempNOSExpectedHistory.FindSet();
        repeat
            Assert.IsTrue(ItemLedgerEntries.GoToKey(TempNOSExpectedHistory."Entry No."), 'Every expected physical item ledger primary key must be present.');
            ItemLedgerEntries.Quantity.AssertEquals(TempNOSExpectedHistory.Quantity);
        until TempNOSExpectedHistory.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSPeriodLookupsDispatchColumns4_5_36()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        FourthSalesLine: Record "Sales Line";
        FifthSalesLine: Record "Sales Line";
        LastSalesLine: Record "Sales Line";
        MatrixPage: Page "Dispo NOS Matrix";
        MatrixTest: TestPage "Dispo NOS Matrix";
        PeriodNo: Integer;
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSHeader."NOS Period Type" := DispoNOSHeader."NOS Period Type"::Week;
        DispoNOSHeader."Start Date" := CalcDate('<-CW>', WorkDate());
        DispoNOSHeader."End Date" := DispoNOSHeader."Start Date" + 251;
        DispoNOSHeader."Periods Before" := 1;
        DispoNOSHeader."Periods After" := 34;
        DispoNOSHeader.Modify();
        for PeriodNo := 1 to 36 do begin
            DispoNOSLine."Line No." := PeriodNo;
            DispoNOSLine."Period No." := PeriodNo;
            DispoNOSLine."Start Date" := DispoNOSHeader."Start Date" + (PeriodNo - 1) * 7;
            DispoNOSLine."End Date" := DispoNOSLine."Start Date" + 6;
            DispoNOSLine."Actual Order Quantity" := 0;
            if PeriodNo in [4, 5, 36] then
                DispoNOSLine."Actual Order Quantity" := PeriodNo;
            if PeriodNo = 1 then
                DispoNOSLine.Modify()
            else
                DispoNOSLine.Insert();
            case PeriodNo of
                4:
                    CreateNOSSalesSource(FourthSalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 4);
                5:
                    CreateNOSSalesSource(FifthSalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 5);
                36:
                    CreateNOSSalesSource(LastSalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 36);
            end;
        end;
        MatrixPage.SetParameters(DispoNOSHeader."No.");
        MatrixTest.Trap();
        MatrixPage.Run();
        MatrixTest.Filter.SetFilter("Line Type", Format(TempMatrix."Line Type"::SalesOrder));
        Assert.IsTrue(MatrixTest.First(), 'The readonly sales row must be present.');
        ExpectNOSSalesSource(FourthSalesLine);
        MatrixTest.ValueArray_4.Drilldown();
        LibraryVariableStorage.AssertEmpty();
        ClearNOSExpectedDetails();
        ExpectNOSSalesSource(FifthSalesLine);
        MatrixTest.ValueArray_5.Drilldown();
        LibraryVariableStorage.AssertEmpty();
        ClearNOSExpectedDetails();
        ExpectNOSSalesSource(LastSalesLine);
        MatrixTest.ValueArray_36.Drilldown();
        LibraryVariableStorage.AssertEmpty();
        MatrixTest.Close();
        DispoNOSLine.Get(DispoNOSHeader."No.", 36);
        Assert.AreEqual(36, DispoNOSLine."Actual Order Quantity", 'Drilldown must not change the last stored period.');
    end;

    [Test]
    [HandlerFunctions('NOSSalesLinesHandler')]
    procedure NOSOrdinaryCellUsesExistingEnumeration()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        SalesLine: Record "Sales Line";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        DispoNOSLine."Period No." := 9;
        DispoNOSLine."Actual Order Quantity" := 2;
        DispoNOSLine.Modify();
        CreateNOSSalesSource(SalesLine, DispoNOSLine, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', DispoNOSLine."Start Date", 2);
        ExpectNOSSalesSource(SalesLine);
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::SalesOrder;
        OpenNOSDetail(TempMatrix, 1, 2);
    end;

    [Test]
    procedure NOSSummaryWithInconsistentDatesDoesNotNavigate()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        SecondLine: Record "Dispo NOS Line";
        ItemVariant: Record "Item Variant";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        LibraryInventory.CreateItemVariant(ItemVariant, DispoNOSLine."Item No.");
        SecondLine := DispoNOSLine;
        SecondLine."Line No." := 2;
        SecondLine."Variant Code" := ItemVariant.Code;
        SecondLine."Start Date" := DispoNOSLine."Start Date" + 1;
        SecondLine.Insert();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Variant Code" := '';
        TempMatrix."Line Type" := TempMatrix."Line Type"::ColourSummarySalesOrder;
        asserterror DispoPlanNOSMgt.ShowMatrixCellDetails(TempMatrix, 1, DispoNOSLine."Start Date", DispoNOSLine."End Date", 0);
        Assert.ExpectedError('SKU contributions or their dates');
    end;

    [Test]
    [HandlerFunctions('NOSItemLedgerEntriesHandler')]
    procedure NOSHistoryPreservesOrphanOnlyOuterJoinGroup()
    var
        DispoNOSHeader: Record "Dispo NOS Header";
        DispoNOSLine: Record "Dispo NOS Line";
        TempMatrix: Record "Dispo NOS Matrix" temporary;
        ItemLedgerEntry: Record "Item Ledger Entry";
        Customer: Record Customer;
        OrphanNo: Code[20];
    begin
        CreateNOSDetailFixture(DispoNOSHeader, DispoNOSLine);
        OrphanNo := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(OrphanNo));
        Assert.IsFalse(Customer.Get(OrphanNo), 'The fixture must contain a genuine missing customer.');
        CreateNOSHistorySource(ItemLedgerEntry, DispoNOSLine, OrphanNo, DispoNOSLine."Variant Code", DispoNOSLine."Colour Code", '', CalcDate('<-1Y>', DispoNOSLine."Start Date"), -2);
        ExpectNOSHistorySource(ItemLedgerEntry);
        DispoNOSLine."Ref. Sales Quantity" := 2;
        DispoNOSLine.Modify();
        InitializeNOSDetailMatrix(TempMatrix, DispoNOSLine);
        TempMatrix."Line Type" := TempMatrix."Line Type"::Hist;
        OpenNOSDetail(TempMatrix, 1, 2);
    end;

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        if isInitialized then
            exit;

        BETFNLazySetup.Run();
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();
        BETFNHelpersSetup.DeleteItemJournalLines();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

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

    local procedure AssertQuantities(DispoNOSLine: Record "Dispo NOS Line"; InventoryQuantity: Decimal; PurchaseQuantity: Decimal; SalesQuantity: Decimal; AdviceQuantity: Decimal; HistoryQuantity: Decimal; ClosingInventory: Decimal)
    begin
        AssertQuantities(DispoNOSLine, InventoryQuantity, PurchaseQuantity, SalesQuantity, AdviceQuantity, HistoryQuantity, HistoryQuantity, ClosingInventory);
    end;

    local procedure AssertQuantities(DispoNOSLine: Record "Dispo NOS Line"; InventoryQuantity: Decimal; PurchaseQuantity: Decimal; SalesQuantity: Decimal; AdviceQuantity: Decimal; HistoryQuantity: Decimal; PlanQuantity: Decimal; ClosingInventory: Decimal)
    begin
        Assert.AreEqual(InventoryQuantity, DispoNOSLine."Init. Inventory", 'Inventory must include exactly the assigned locations.');
        Assert.AreEqual(PurchaseQuantity, DispoNOSLine."Purch. Order Quantity", 'Purchase orders must include exactly the assigned locations.');
        Assert.AreEqual(SalesQuantity, DispoNOSLine."Actual Order Quantity", 'Sales orders must include exactly the assigned locations.');
        Assert.AreEqual(AdviceQuantity, DispoNOSLine."Advice Quantity", 'Advices must include exactly the assigned locations.');
        Assert.AreEqual(HistoryQuantity, DispoNOSLine."Ref. Sales Quantity", 'Historical sales must include exactly the assigned locations.');
        Assert.AreEqual(PlanQuantity, DispoNOSLine."Plan Sales Quantity", 'The plan must match the independent forecast and outstanding sales expectation.');
        Assert.AreEqual(ClosingInventory, DispoNOSLine."Closing Inventory", 'Closing inventory must use the scoped source quantities.');
    end;
}