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
/// This codeunit provides a library for the MDE Free Take process.
///
/// Scans are routed through the Interface BETFNScanProcessDefinition rather than
/// calling BET FN MDE Free Movement Mgt directly, so tests exercise the same
/// dispatch path the Universal Scan Page uses. The interface instance is held as
/// a field and assigned once per process, because
/// BET FN MDE FreeTake Pro Def keeps per-instance state
/// (ProcessInitialized, ScanFieldCaptionRequestedOnce).
///
/// Scan order for a complete Free Take movement (enforced by the Scan State
/// machine in BET FN MDE Post Documents.ProcessInputFreeTake):
///   location -> target bin -> source bin -> GTIN
///
/// Stock is created via the same Purchase Order -> Warehouse Receipt -> PutAway
/// flow used by the existing "MDE ITest" codeunit's PutAway test (confirmed
/// there to populate Bin Content correctly, including its own verification
/// step) rather than a direct Warehouse Item Journal posting onto a bare bin,
/// which never produced queryable Bin Content in this project - the root cause
/// was never found. Since PurchaseScenario.CreateSingleLinePurchaseOrder does
/// not expose a quantity parameter, the received quantity is not fixed - it is
/// read back off the Posted Whse. Receipt Line, the same way
/// "MDE ITest".VerifyBinContentForPutAway does, instead of being assumed.
///
/// [FEATURE] [mde]
/// </summary>
codeunit 92136 MDEFreeTakeScenario
{
    Access = Public;

    var
        FreeTakeLocation: Record Location;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
        MDEScenarioLib: Codeunit MDEScenario;
        WarehouseHelperLib: Codeunit WarehouseHelper;
        PurchaseScenarioLib: Codeunit PurchaseScenario;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        ScanProcessDefinition: Interface BETFNScanProcessDefinition;
        EnvironmentIsInitialized: Boolean;
        ScanProcessIsInitialized: Boolean;
        ScanFailedWithoutTextErr: Label 'The scan of value "%1" failed without returning an error text.', Comment = '%1 = scanned value';
        ReceivedItemHasNoVariantErr: Label 'CreateSingleLinePurchaseOrder created item "%1" without a variant. Free Take''s GTIN lookup (GetItemVariantFromItemReferenceBarcode) requires one - this scenario needs a Fashion item with at least one variant.', Comment = '%1 = item no.';

    #region Setup Test Data

    /// <summary>
    /// Prepares a bin mandatory MDE location that is ready for Free Take:
    /// zones and bins, the MDE warehouse journal template/batch required by
    /// RegisterBinMovement, and a Warehouse Employee record for the current user
    /// (needed so scanning the location code resolves through
    /// BET FN MDE General Mgt.LookupWarehouseEmployee without a lookup page).
    /// </summary>
    /// <returns>The prepared location.</returns>
    procedure SetupFreeTakeEnvironment(): Record Location
    begin
        if EnvironmentIsInitialized then
            exit(FreeTakeLocation);

        FreeTakeLocation := MDEScenarioLib.GetBinMandatoryLocationForMDE();
        WarehouseHelperLib.InitMDEWhseJournal(FreeTakeLocation.Code);
        EnsureWarehouseEmployeeForCurrentUser(FreeTakeLocation.Code);

        EnvironmentIsInitialized := true;
        exit(FreeTakeLocation);
    end;

    /// <summary>
    /// Creates an additional picking bin on the prepared Free Take location.
    /// </summary>
    /// <returns>The created bin.</returns>
    procedure CreateFreeTakeBin(): Record Bin
    begin
        exit(MDEScenarioLib.CreatePickingBin(FreeTakeLocation.Code));
    end;

    /// <summary>
    /// Creates a purchase order, posts its warehouse receipt, and puts the
    /// received item away into the given bin - the same real business process
    /// "MDE ITest".PutAway uses, so Bin Content is populated the way the
    /// warehouse posting engine actually expects, rather than via a direct
    /// journal posting onto a bin with no prior Item/Variant assignment.
    /// A GTIN reference is attached to the received item/variant afterwards, so
    /// it can be scanned by the Free Take flow under test.
    /// </summary>
    /// <param name="Item">Receives the received item.</param>
    /// <param name="ItemVariant">Receives the received item variant.</param>
    /// <param name="SourceBin">The bin to put the received stock away into.</param>
    /// <param name="GTINCode">Receives the GTIN code that can be scanned for the received item/variant.</param>
    /// <returns>The received quantity, read back off the Posted Whse. Receipt Line rather than assumed.</returns>
    procedure ReceiveAndPutAwayStock(var Item: Record Item; var ItemVariant: Record "Item Variant"; SourceBin: Record Bin; var GTINCode: Code[20]): Decimal
    var
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        MDEItemFactoryLib: Codeunit MDEItemFactory;
    begin
        PurchaseScenarioLib.CreateSingleLinePurchaseOrder(PurchaseHeader, FreeTakeLocation.Code, '');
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

        MDEScenarioLib.ProcessPutAway(PostedWhseReceiptHeader, SourceBin.Code);

        GTINCode := MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant);
        exit(PostedWhseReceiptLine.Quantity);
    end;

    #endregion Setup Test Data

    #region MDE Processing Helper

    /// <summary>
    /// Starts a fresh Free Take process on a new interface instance and scans the
    /// location code, which sets Process Type to Free Take and the Location Code.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="LocationCode">The location to scan.</param>
    procedure StartFreeTakeProcess(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; LocationCode: Code[10])
    begin
        Clear(TempBETFNMDEProcess);
        TempBETFNMDEProcess.Init();
        InitializeScanProcess();
        ScanOrError(TempBETFNMDEProcess, LocationCode);
    end;

    /// <summary>
    /// Runs the remaining scans of a complete Free Take movement.
    /// Quantity is set after the source bin scan on purpose, because
    /// ClearMDEProcessFieldsAfterBinScan resets it to 1 on every bin scan.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="TargetBinCode">Bin the stock is moved to.</param>
    /// <param name="SourceBinCode">Bin the stock is taken from.</param>
    /// <param name="GTINCode">GTIN of the item variant to move.</param>
    /// <param name="Quantity">Quantity to move.</param>
    procedure ExecuteFreeTakeMovement(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; TargetBinCode: Code[20]; SourceBinCode: Code[20]; GTINCode: Code[20]; Quantity: Decimal)
    begin
        ScanOrError(TempBETFNMDEProcess, TargetBinCode);
        ScanOrError(TempBETFNMDEProcess, SourceBinCode);
        TempBETFNMDEProcess.Quantity := Quantity;
        ScanOrError(TempBETFNMDEProcess, GTINCode);
    end;

    /// <summary>
    /// Scans a single value through the Free Take interface implementation.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="Value">The scanned value.</param>
    /// <param name="ErrorText">Receives the error text when the scan is rejected.</param>
    /// <returns>true when the scan was processed, false when it was rejected.</returns>
    procedure Scan(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    begin
        InitializeScanProcess();
        ErrorText := '';
        // Mirrors WarehouseHelper.ScanPutAwayValueOrError: BET FN MDE Post Documents
        // is invoked via Codeunit.Run, so pending changes are committed first.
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

        ScanProcessDefinition := FreeTakeProcessDef;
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
