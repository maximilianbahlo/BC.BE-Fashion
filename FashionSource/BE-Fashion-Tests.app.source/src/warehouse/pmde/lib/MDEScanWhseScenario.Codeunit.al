namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Purchase;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;

/// <summary>
/// This codeunit provides a library for the MDE Scan Whse. Receipt process
/// (recording scanned GTIN quantities against an unposted Warehouse Receipt via
/// the BET FN Scan Check mechanism - not to be confused with the physical
/// bin-movement processes FreeTake/PutAway/FreePutAway, which this codeunit's
/// structure otherwise mirrors).
///
/// Scans are routed through the Interface BETFNScanProcessDefinition (see
/// BET FN MDE Scan Whse Pro Def), so the dispatch path of the Universal Scan
/// Page is part of what is under test, not bypassed.
///
/// Unlike the other three MDE processes, this one operates on the Warehouse
/// Receipt Header/Line BEFORE posting - ReceiveStockForScanWhse deliberately
/// does not post the receipt (no PurchaseScenario.ReceiveWarehouseDocument_FN
/// call), since BET FN MDE Post Documents.ProcessInputWhseReceipt records
/// scanned quantities against BET FN Scan Check Mgt.CreateScanDocument's
/// Warehouse Receipt Line-derived "Qty. Expected"/"Qty. Recorded"
/// (BET FN Scan Check Mgt.AddFieldsFromWhseReceiptLine sets "Qty. Expected"
/// from the Warehouse Receipt Line's "Qty. Outstanding" - confirmed from
/// BET FN Scan Check Mgt.CreateDocumentFromWarehouseReceipt's own source,
/// which unconditionally pre-creates a SKU-type Scan Check Line per Warehouse
/// Receipt Line for non-ident-tracked items) - it does not move any Bin
/// Content itself the way FreeTake/PutAway/FreePutAway do.
///
/// "Warehouse Receipt Line" has no "BET FN GTIN Code" field (unlike
/// "Posted Whse. Receipt Line", confirmed from
/// BETFNWarehouseRcptLnExt.TableExt.al), so a scannable GTIN is created
/// separately via MDEItemFactory - the same technique
/// MDEFreeTakeScenario/MDEPutAwayScenario/MDEFreePutAwayScenario use, and
/// confirmed compatible here from BET FN Barcode Scan Mgt.CheckBarcodeEx's own
/// source (it checks the same GTIN-type Item Reference filter first).
///
/// A "BET FN Scan Check Source Table" setup record for
/// Database::"Warehouse Receipt Header" is a hard prerequisite - see
/// WarehouseHelper.InitScanCheckMgtForWhseReceipt's own documentation comment
/// for why (BET FN Scan Check Mgt.ControlScan errors immediately without it).
///
/// [FEATURE] [mde]
/// </summary>
codeunit 92146 MDEScanWhseScenario
{
    Access = Public;

    var
        ScanWhseLocation: Record Location;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        MDEScenarioLib: Codeunit MDEScenario;
        WarehouseHelperLib: Codeunit WarehouseHelper;
        PurchaseScenarioLib: Codeunit PurchaseScenario;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        ScanProcessDefinition: Interface BETFNScanProcessDefinition;
        EnvironmentIsInitialized: Boolean;
        ScanProcessIsInitialized: Boolean;
        ScanFailedWithoutTextErr: Label 'The scan of value "%1" failed without returning an error text.', Comment = '%1 = scanned value';
        ReceivedItemHasNoVariantErr: Label 'CreateSingleLinePurchaseOrder created item "%1" without a variant. Scan Whse. Receipt''s GTIN lookup (GetItemVariantFromItemReferenceBarcode/CheckBarcodeEx) requires one - this scenario needs a Fashion item with at least one variant.', Comment = '%1 = item no.';

    #region Setup Test Data

    /// <summary>
    /// Prepares the bin mandatory MDE location (shared with FreeTake, PutAway,
    /// FreePutAway and "MDE ITest"), a Warehouse Employee record for the
    /// current user (needed so scanning the location code resolves through
    /// BET FN MDE General Mgt.LookupWarehouseEmployee without a lookup page),
    /// and the "BET FN Scan Check Source Table" setup record required by
    /// BET FN Scan Check Mgt.ControlScan.
    /// </summary>
    /// <returns>The prepared location.</returns>
    procedure SetupScanWhseEnvironment(): Record Location
    begin
        if EnvironmentIsInitialized then
            exit(ScanWhseLocation);

        ScanWhseLocation := MDEScenarioLib.GetBinMandatoryLocationForMDE();
        EnsureWarehouseEmployeeForCurrentUser(ScanWhseLocation.Code);
        WarehouseHelperLib.InitScanCheckMgtForWhseReceipt();

        EnvironmentIsInitialized := true;
        exit(ScanWhseLocation);
    end;

    /// <summary>
    /// Creates a purchase order and its Warehouse Receipt Header/Line, WITHOUT
    /// posting it - this process scans against the unposted receipt (see this
    /// codeunit's documentation comment). A GTIN reference is attached to the
    /// received item/variant afterwards, so it can be scanned by the Scan
    /// Whse. Receipt flow under test.
    /// </summary>
    /// <param name="WarehouseReceiptHeader">Receives the created (unposted) Warehouse Receipt Header.</param>
    /// <param name="Item">Receives the item on the Warehouse Receipt Line.</param>
    /// <param name="ItemVariant">Receives the item variant on the Warehouse Receipt Line.</param>
    /// <param name="GTINCode">Receives the GTIN code that can be scanned for the received item/variant.</param>
    /// <returns>The line's "Qty. Outstanding" - what BET FN Scan Check Mgt.CreateDocumentFromWarehouseReceipt sets as "Qty. Expected" on the corresponding Scan Check Line.</returns>
    procedure ReceiveStockForScanWhse(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var Item: Record Item; var ItemVariant: Record "Item Variant"; var GTINCode: Code[20]): Decimal
    var
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        MDEItemFactoryLib: Codeunit MDEItemFactory;
    begin
        PurchaseScenarioLib.CreateSingleLinePurchaseOrder(PurchaseHeader, ScanWhseLocation.Code, '');
        PurchaseScenarioLib.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);

        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindFirst();

        Item.Get(WarehouseReceiptLine."Item No.");
        if WarehouseReceiptLine."Variant Code" = '' then
            Error(ReceivedItemHasNoVariantErr, Item."No.");
        ItemVariant.Get(WarehouseReceiptLine."Item No.", WarehouseReceiptLine."Variant Code");

        GTINCode := MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant);
        exit(WarehouseReceiptLine."Qty. Outstanding");
    end;

    /// <summary>
    /// Looks up the "BET FN Scan Check Header" that
    /// BET FN Scan Check Mgt.CreateScanDocument creates for a Warehouse
    /// Receipt - not returned by the Process() interface call chain, so tests
    /// need to resolve it independently for assertions.
    ///
    /// Returns a blank (zeroed) record rather than erroring when no header
    /// exists yet - notably the case right after a scan BET FN Scan Check
    /// Mgt.ControlScan rejects (e.g. Overship), since that rejection is
    /// raised inside the same Codeunit.Run call CreateScanDocument's
    /// Insert()/Modify() calls happened in, without an intervening Commit() -
    /// so the whole call, header included, is rolled back together with it.
    /// </summary>
    /// <param name="WarehouseReceiptNo">The Warehouse Receipt's "No.".</param>
    /// <returns>The Scan Check Header, with Qty. Expected/Qty. Recorded already calculated (both 0 if no header exists).</returns>
    procedure GetScanCheckHeader(WarehouseReceiptNo: Code[20]) ScanCheckHeader: Record "BET FN Scan Check Header"
    begin
        ScanCheckHeader.SetCurrentKey("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
        ScanCheckHeader.SetRange("Source Type", Database::"Warehouse Receipt Header");
        ScanCheckHeader.SetRange("Source No.", WarehouseReceiptNo);
        if not ScanCheckHeader.FindFirst() then
            exit;
        ScanCheckHeader.CalcFields("Qty. Expected", "Qty. Recorded");
    end;

    #endregion Setup Test Data

    #region MDE Processing Helper

    /// <summary>
    /// Starts a fresh Scan Whse. Receipt process on a new interface instance
    /// and scans the location code.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="LocationCode">The location to scan.</param>
    procedure StartScanWhseProcess(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; LocationCode: Code[10])
    begin
        Clear(TempBETFNMDEProcess);
        TempBETFNMDEProcess.Init();
        InitializeScanProcess();
        ScanOrError(TempBETFNMDEProcess, LocationCode);
    end;

    /// <summary>
    /// Scans a single value through the Scan Whse. Receipt interface implementation.
    /// </summary>
    /// <param name="TempBETFNMDEProcess">MDE Buffer Table.</param>
    /// <param name="Value">The scanned value.</param>
    /// <param name="ErrorText">Receives the error text when the scan is rejected.</param>
    /// <returns>true when the scan was processed, false when it was rejected.</returns>
    procedure Scan(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text; var ErrorText: Text): Boolean
    begin
        InitializeScanProcess();
        ErrorText := '';
        // Mirrors WarehouseHelper.ScanPutAwayValueOrError: the EAN path runs
        // BET FN MDE Post Documents via Codeunit.Run, so pending changes are
        // committed first.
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

        ScanProcessDefinition := ScanWhseProcessDef;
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
