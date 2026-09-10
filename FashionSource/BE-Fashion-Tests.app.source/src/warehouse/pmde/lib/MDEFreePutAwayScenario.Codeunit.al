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
/// This codeunit provides a library for the MDE Free Put-away process.
///
/// Scans are routed through the Interface BETFNScanProcessDefinition rather than
/// calling BET FN MDE Free Movement Mgt directly, so tests exercise the same
/// dispatch path the Universal Scan Page uses. Structure mirrors
/// MDEFreeTakeScenario / MDEPutAwayScenario.
///
/// Scan order for a complete Free Put-away movement (enforced by the Scan State
/// machine in BET FN MDE Post Documents.ProcessInputFreePutAway):
///   location -> source bin -> GTIN -> target bin
/// "Transfer Bin Code" holds the SOURCE and "Bin Code" holds the TARGET for
/// this process - confirmed from RegisterBinMovement's "Free Put-away" case
/// (FromBin = Transfer Bin Code, ToBin = Bin Code when not cancelling) - the
/// reverse of what those same two fields mean for Free Take.
///
/// Like PutAway (see MDEPutAwayScenario's documentation comment) and unlike
/// FreeTake, no separate "put into a source bin first" step is needed: the
/// shared location's Receipt Bin Code is set explicitly by
/// WarehouseHelper.CreateAndSetMDEBins during test environment setup (not by
/// posting a warehouse receipt - see MDEPutAwayScenario's documentation
/// comment for the confirmed mechanism and what remains an unconfirmed,
/// standard-BC assumption), and that Receipt Bin is used directly as the Free
/// Put-away source (GetReceiptBin below). Each GTIN+TargetBin cycle moves
/// exactly 1 unit (BET FN MDE Post Documents.GetInitQuantity() = 1). After a
/// registered movement the Scan State resets to 1 (expects the next GTIN)
/// while the source bin (Transfer Bin Code) is deliberately kept - the
/// "nach Buchung soll nur die Quelle stehen bleiben!" comment in
/// BET FN MDE Post Documents describes this, mirroring FreeTake's equivalent
/// behavior for its own two bins.
///
/// The received item's own "BET FN GTIN Code" field (Posted Whse. Receipt Line)
/// is used as the scan value, the same technique established in
/// MDEPutAwayScenario - see that codeunit's documentation comment for why.
/// ReceiveStockForFreePutAway duplicates
/// MDEPutAwayScenario.ReceiveStockForPutAway's purchase-order-and-receipt
/// logic; this was kept local to each process-specific Scenario codeunit for
/// now, consistent with how MDEFreeTakeScenario and MDEPutAwayScenario are
/// each self-contained - extracting a shared "MDEReceivingScenario" would be a
/// reasonable follow-up if a further process needs the same stocking approach.
///
/// [FEATURE] [mde]
/// </summary>
codeunit 92144 MDEFreePutAwayScenario
{
    Access = Public;

    var
        FreePutAwayLocation: Record Location;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
        MDEScenarioLib: Codeunit MDEScenario;
        WarehouseHelperLib: Codeunit WarehouseHelper;
        PurchaseScenarioLib: Codeunit PurchaseScenario;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        ScanProcessDefinition: Interface BETFNScanProcessDefinition;
        EnvironmentIsInitialized: Boolean;
        ScanProcessIsInitialized: Boolean;
        ScanFailedWithoutTextErr: Label 'The scan of value "%1" failed without returning an error text.', Comment = '%1 = scanned value';
        ReceivedItemHasNoVariantErr: Label 'CreateSingleLinePurchaseOrder created item "%1" without a variant. Free Put-away''s GTIN lookup (GetItemVariantFromItemReferenceBarcode) requires one - this scenario needs a Fashion item with at least one variant.', Comment = '%1 = item no.';
        ReceivedItemHasNoGtinErr: Label 'Posted Whse. Receipt Line for item "%1" has no "BET FN GTIN Code" - MDEScenario.ProcessPutAway relies on this same field for the (document-based) PutAway process, so without it neither approach can scan the item.', Comment = '%1 = item no.';

    #region Setup Test Data

    /// <summary>
    /// Prepares the bin mandatory MDE location (shared with FreeTake, PutAway
    /// and "MDE ITest"): the MDE warehouse journal template/batch required by
    /// RegisterBinMovement, and a Warehouse Employee record for the current user
    /// (needed so scanning the location code resolves through
    /// BET FN MDE General Mgt.LookupWarehouseEmployee without a lookup page).
    /// </summary>
    /// <returns>The prepared location.</returns>
    procedure SetupFreePutAwayEnvironment(): Record Location
    begin
        if EnvironmentIsInitialized then
            exit(FreePutAwayLocation);

        FreePutAwayLocation := MDEScenarioLib.GetBinMandatoryLocationForMDE();
        WarehouseHelperLib.InitMDEWhseJournal(FreePutAwayLocation.Code);
        EnsureWarehouseEmployeeForCurrentUser(FreePutAwayLocation.Code);

        EnvironmentIsInitialized := true;
        exit(FreePutAwayLocation);
    end;

    /// <summary>
    /// Creates a target bin to put stock away into.
    /// </summary>
    /// <returns>The created bin.</returns>
    procedure CreateFreePutAwayTargetBin(): Record Bin
    begin
        exit(MDEScenarioLib.CreatePickingBin(FreePutAwayLocation.Code));
    end;

    /// <summary>
    /// Returns the prepared location's Receipt Bin, used directly as the Free
    /// Put-away source bin - see this codeunit's documentation comment for why
    /// no separate "put into a bin first" step is needed here.
    /// </summary>
    /// <returns>The location's Receipt Bin.</returns>
    procedure GetReceiptBin(): Record Bin
    var
        ReceiptBin: Record Bin;
    begin
        ReceiptBin.Get(FreePutAwayLocation.Code, FreePutAwayLocation."Receipt Bin Code");
        exit(ReceiptBin);
    end;

    /// <summary>
    /// Creates a purchase order and posts its warehouse receipt - the same real
    /// business process "MDE ITest".PutAway and MDEPutAwayScenario use. For a
    /// Bin Mandatory location, this alone puts the received stock into the
    /// location's Receipt Bin Code.
    /// </summary>
    /// <param name="Item">Receives the received item.</param>
    /// <param name="ItemVariant">Receives the received item variant.</param>
    /// <param name="GTINCode">Receives the GTIN code that can be scanned for the received item/variant.</param>
    /// <returns>The received quantity, read back off the Posted Whse. Receipt Line rather than assumed.</returns>
    procedure ReceiveStockForFreePutAway(var Item: Record Item; var ItemVariant: Record "Item Variant"; var GTINCode: Code[50]): Decimal
    var
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
    begin
        PurchaseScenarioLib.CreateSingleLinePurchaseOrder(PurchaseHeader, FreePutAwayLocation.Code, '');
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
    /// Starts a fresh Free Put-away process on a new interface instance and
    /// scans the location code, which sets Process Type to "Free Put-away" and
    /// the Location Code.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="LocationCode">The location to scan.</param>
    procedure StartFreePutAwayProcess(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; LocationCode: Code[10])
    begin
        Clear(TempBETFNMDEProcess);
        TempBETFNMDEProcess.Init();
        InitializeScanProcess();
        ScanOrError(TempBETFNMDEProcess, LocationCode);
    end;

    /// <summary>
    /// Runs one GTIN+TargetBin scan cycle, moving exactly 1 unit from the
    /// already-scanned source bin into TargetBinCode. Scan the source bin once
    /// (via ScanOrError) before the first cycle.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="GTINCode">GTIN of the item variant to put away.</param>
    /// <param name="TargetBinCode">Bin the stock is moved to.</param>
    procedure ExecuteFreePutAwayCycle(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; GTINCode: Code[50]; TargetBinCode: Code[20])
    begin
        ScanOrError(TempBETFNMDEProcess, GTINCode);
        ScanOrError(TempBETFNMDEProcess, TargetBinCode);
    end;

    /// <summary>
    /// Scans a single value through the Free Put-away interface implementation.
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
        // (ScanEANOrBin), so pending changes are committed first.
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

        ScanProcessDefinition := FreePutAwayProcessDef;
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
