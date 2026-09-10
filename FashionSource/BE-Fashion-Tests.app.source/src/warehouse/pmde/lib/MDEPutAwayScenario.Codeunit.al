namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Purchase;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Setup;

/// <summary>
/// This codeunit provides a library for the MDE PutAway (from Receipt) process.
///
/// Scans are routed through the Interface BETFNScanProcessDefinition rather than
/// calling BET FN MDE Put Away Mgt directly, so tests exercise the same dispatch
/// path the Universal Scan Page uses. Structure mirrors MDEFreeTakeScenario.
///
/// Location note: the shared MDEScenario.GetBinMandatoryLocationForMDE() location
/// (used here, by FreeTake, and by "MDE ITest") has "Use Put-away Worksheet" =
/// true (confirmed in WarehouseHelper.SetupBinMandatoryMDELocation). This shapes
/// the whole flow:
///   - BET FN MDE Put Away Mgt.NeedsPutAwayDocSelection is always false with
///     this flag set, so HandleScanFieldValidate never routes into
///     ScanPutAwayDocument's document-selection page.
///   - BET FN MDE Post Documents.ProcessInputPutAwayWhseReceipt's final
///     "Source Document No. is not blank" check is therefore always false
///     too, so RegisterBinMovement runs (not RegisterPutAwayDocument).
///   - RegisterBinMovement's "Put-away from Receipt" case moves stock FROM the
///     location's "Receipt Bin Code" TO the scanned target bin (confirmed in
///     BET FN MDE Post Documents.RegisterBinMovement's own source). That
///     Receipt Bin Code is set explicitly by WarehouseHelper.CreateAndSetMDEBins
///     during test environment setup (SetupBinMandatoryMDELocation ->
///     CreateAndSetMDEBins - confirmed from that helper's own source), well
///     before any purchase order or warehouse receipt exists here - it is not
///     something Warehouse Receipt posting establishes. What posting the
///     warehouse receipt does contribute is the standard Business Central
///     behavior of defaulting a Bin Mandatory location's Warehouse Receipt
///     Line "Bin Code" to the location's already-set "Receipt Bin Code" (not
///     confirmed from Microsoft's own source in this workspace - only the
///     compiled Base Application package is available here, not its AL
///     source - but this is well-established, standard behavior for such
///     locations). So posting a warehouse receipt alone is enough to seed
///     stock in the right place. Unlike FreeTake, no separate "put into a
///     source bin first" step is needed here.
///
/// Each GTIN+Bin scan cycle moves exactly 1 unit
/// (BET FN MDE Post Documents.GetInitQuantity() = 1 - PutAway has no dedicated
/// quantity-scan step, unlike Scan Whse Receipt's "Quantity" classification).
/// To move more than 1 unit, repeat the cycle - the same technique
/// MDEScenario.ProcessPutAway itself uses
/// ("for I := 1 to PostedWhseReceiptLine.Quantity do").
///
/// The received item's own "BET FN GTIN Code" field (Posted Whse. Receipt Line)
/// is used as the scan value directly - the same field
/// MDEScenario.ProcessPutAway already scans successfully - rather than
/// attaching a second, separate GTIN reference to the same item via
/// MDEItemFactory, which could create ambiguity for
/// BET FN MDE General Mgt.WhatIsScanned's classification (two GTIN-type Item
/// References for the same item/variant).
///
/// [FEATURE] [mde]
/// </summary>
codeunit 92142 MDEPutAwayScenario
{
    Access = Public;

    var
        PutAwayLocation: Record Location;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        MDEScenarioLib: Codeunit MDEScenario;
        WarehouseHelperLib: Codeunit WarehouseHelper;
        PurchaseScenarioLib: Codeunit PurchaseScenario;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        ScanProcessDefinition: Interface BETFNScanProcessDefinition;
        EnvironmentIsInitialized: Boolean;
        ScanProcessIsInitialized: Boolean;
        ScanFailedWithoutTextErr: Label 'The scan of value "%1" failed without returning an error text.', Comment = '%1 = scanned value';
        ReceivedItemHasNoVariantErr: Label 'CreateSingleLinePurchaseOrder created item "%1" without a variant. PutAway''s GTIN lookup (GetItemVariantFromItemReferenceBarcode) requires one - this scenario needs a Fashion item with at least one variant.', Comment = '%1 = item no.';
        ReceivedItemHasNoGtinErr: Label 'Posted Whse. Receipt Line for item "%1" has no "BET FN GTIN Code" - MDEScenario.ProcessPutAway relies on this same field, so without it neither approach can scan the item.', Comment = '%1 = item no.';

    #region Setup Test Data

    /// <summary>
    /// Prepares the bin mandatory MDE location (shared with FreeTake and
    /// "MDE ITest"): the MDE warehouse journal template/batch required by
    /// RegisterBinMovement, and a Warehouse Employee record for the current user
    /// (needed so scanning the location code resolves through
    /// BET FN MDE General Mgt.LookupWarehouseEmployee without a lookup page).
    /// </summary>
    /// <returns>The prepared location.</returns>
    procedure SetupPutAwayEnvironment(): Record Location
    begin
        if EnvironmentIsInitialized then
            exit(PutAwayLocation);

        PutAwayLocation := MDEScenarioLib.GetBinMandatoryLocationForMDE();
        WarehouseHelperLib.InitMDEWhseJournal(PutAwayLocation.Code);
        EnsureWarehouseEmployeeForCurrentUser(PutAwayLocation.Code);

        EnvironmentIsInitialized := true;
        exit(PutAwayLocation);
    end;

    /// <summary>
    /// Creates a target bin to put stock away into.
    /// </summary>
    /// <returns>The created bin.</returns>
    procedure CreatePutAwayTargetBin(): Record Bin
    begin
        exit(MDEScenarioLib.CreatePickingBin(PutAwayLocation.Code));
    end;

    /// <summary>
    /// Creates a purchase order and posts its warehouse receipt - the same real
    /// business process "MDE ITest".PutAway uses. For a Bin Mandatory location,
    /// this alone puts the received stock into the location's Receipt Bin Code
    /// (see this codeunit's documentation comment), ready to be put away by the
    /// scans under test.
    /// </summary>
    /// <param name="Item">Receives the received item.</param>
    /// <param name="ItemVariant">Receives the received item variant.</param>
    /// <param name="GTINCode">Receives the GTIN code that can be scanned for the received item/variant.</param>
    /// <returns>The received quantity, read back off the Posted Whse. Receipt Line rather than assumed.</returns>
    procedure ReceiveStockForPutAway(var Item: Record Item; var ItemVariant: Record "Item Variant"; var GTINCode: Code[50]): Decimal
    var
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
    begin
        PurchaseScenarioLib.CreateSingleLinePurchaseOrder(PurchaseHeader, PutAwayLocation.Code, '');
        PurchaseScenarioLib.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        PurchaseScenarioLib.SetQtyToReceive(WarehouseReceiptHeader);
        PurchaseScenarioLib.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        PostedWhseReceiptHeader := PurchaseScenarioLib.GetLastPostedWhseReceipt(WarehouseReceiptHeader."No.");

        PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");
        PostedWhseReceiptLine.FindFirst();

        Item.Get(PostedWhseReceiptLine."Item No.");
        if PostedWhseReceiptLine."Variant Code" = '' then
            Error(ReceivedItemHasNoVariantErr, Item."No.");
        ItemVariant.Get(PostedWhseReceiptLine."Item No.", PostedWhseReceiptLine."Variant Code");

        if PostedWhseReceiptLine."BET FN GTIN Code" = '' then
            Error(ReceivedItemHasNoGtinErr, Item."No.");
        GTINCode := PostedWhseReceiptLine."BET FN GTIN Code";

        exit(PostedWhseReceiptLine.Quantity);
    end;

    #endregion Setup Test Data

    #region MDE Processing Helper

    /// <summary>
    /// Starts a fresh PutAway process on a new interface instance and scans the
    /// location code, which sets Process Type to "Put-away from Receipt" and
    /// the Location Code.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="LocationCode">The location to scan.</param>
    procedure StartPutAwayProcess(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; LocationCode: Code[10])
    begin
        Clear(TempBETFNMDEProcess);
        TempBETFNMDEProcess.Init();
        InitializeScanProcess();
        ScanOrError(TempBETFNMDEProcess, LocationCode);
    end;

    /// <summary>
    /// Runs one GTIN+Bin scan cycle, moving exactly 1 unit into TargetBinCode
    /// (BET FN MDE Post Documents.GetInitQuantity() = 1 for every cycle).
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="GTINCode">GTIN of the item variant to put away.</param>
    /// <param name="TargetBinCode">Bin the stock is moved to.</param>
    procedure ExecutePutAwayCycle(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; GTINCode: Code[50]; TargetBinCode: Code[20])
    begin
        ScanOrError(TempBETFNMDEProcess, GTINCode);
        ScanOrError(TempBETFNMDEProcess, TargetBinCode);
    end;

    /// <summary>
    /// Scans a single value through the PutAway interface implementation.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="Value">The scanned value.</param>
    /// <param name="ErrorText">Receives the error text when the scan is rejected.</param>
    /// <returns>true when the scan was processed, false when it was rejected.</returns>
    procedure Scan(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    begin
        InitializeScanProcess();
        ErrorText := '';
        // Mirrors WarehouseHelper.ScanPutAwayValueOrError: BET FN MDE Post
        // Documents is invoked via Codeunit.Run for both Bin and EAN scans
        // (ScanEANAndBin), so pending changes are committed first.
        Commit();
        exit(ScanProcessDefinition.Process(TempBETFNMDEProcess, Value, ErrorText));
    end;

    /// <summary>
    /// Scans a single value and raises the returned error text as an error.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="Value">The scanned value.</param>
    procedure ScanOrError(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text)
    var
        ErrorText: Text;
    begin
        if Scan(TempBETFNMDEProcess, Value, ErrorText) then
            exit;

        if ErrorText = '' then
            Error(ScanFailedWithoutTextErr, Value);
        Error(ErrorText);
    end;

    #endregion MDE Processing Helper

    #region Initialize MDE Process

    local procedure InitializeScanProcess()
    begin
        if ScanProcessIsInitialized then
            exit;

        ScanProcessDefinition := PutAwayProcessDef;
        ScanProcessIsInitialized := true;
    end;

    local procedure EnsureWarehouseEmployeeForCurrentUser(LocationCode: Code[10])
    var
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        if WarehouseEmployee.Get(UserId(), LocationCode) then
            exit;

        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, LocationCode, false);
    end;

    #endregion Initialize MDE Process
}
