namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Structure;
using Microsoft.Inventory.Item;
using Microsoft.Warehouse.Journal;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Transfer;
using Microsoft.Inventory.Tracking;
using Microsoft.Foundation.NoSeries;
using Microsoft.Foundation.Shipping;
using Microsoft.Warehouse.Activity;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Document;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Inventory;
using Microsoft.Purchases.Vendor;
/// <summary>
/// This codeunit provides a library for warehouse related functionality.
/// 
/// [FEATURE] [whs]
/// </summary>
codeunit 92057 WarehouseHelper
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryAssembly: Codeunit "Library - Assembly";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryRandom: Codeunit "Library - Random";
        PurchaseScenarioLib: Codeunit "PurchaseScenario";

    /// <summary>
    /// Create a location and define it as "Central Warehouse Retail" in the Fashion Setup.
    /// </summary>
    /// <param name="BinMandatory"></param>
    /// <param name="RequirePutAway"></param>
    /// <param name="RequirePick"></param>
    /// <param name="RequireReceive"></param>
    /// <param name="RequireShipment"></param>
    procedure SetupCentralWarehouseRetail(BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    var
        Location: Record Location;
    begin
        SetupCentralWarehouseRetail(Location, BinMandatory, RequirePutAway, RequirePick, RequireReceive, RequireShipment);
    end;

    /// <summary>
    /// Create a location and define it as "Central Warehouse Retail" in the Fashion Setup.
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="BinMandatory"></param>
    /// <param name="RequirePutAway"></param>
    /// <param name="RequirePick"></param>
    /// <param name="RequireReceive"></param>
    /// <param name="RequireShipment"></param>
    procedure SetupCentralWarehouseRetail(var Location: Record Location; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        LibraryWarehouse.CreateLocationWMS(Location, BinMandatory, RequirePutAway, RequirePick, RequireReceive, RequireShipment);
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Central Warehouse Retail" := Location.Code;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Create a location and define it as "Central Warehouse Whole Sale" in the Fashion Setup.
    /// </summary>
    /// <param name="BinMandatory"></param>
    /// <param name="RequirePutAway"></param>
    /// <param name="RequirePick"></param>
    /// <param name="RequireReceive"></param>
    /// <param name="RequireShipment"></param>
    procedure SetupCentralWarehouseWholeSale(BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    var
        Location: Record Location;
    begin
        SetupCentralWarehouseWholeSale(Location, BinMandatory, RequirePutAway, RequirePick, RequireReceive, RequireShipment);
    end;

    /// <summary>
    /// Create a location and define it as "Central Warehouse Whole Sale" in the Fashion Setup.
    /// </summary>
    /// <param name="Location"></param>
    /// <param name="BinMandatory"></param>
    /// <param name="RequirePutAway"></param>
    /// <param name="RequirePick"></param>
    /// <param name="RequireReceive"></param>
    /// <param name="RequireShipment"></param>
    procedure SetupCentralWarehouseWholeSale(var Location: Record Location; BinMandatory: Boolean; RequirePutAway: Boolean; RequirePick: Boolean; RequireReceive: Boolean; RequireShipment: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        LibraryWarehouse.CreateLocationWMS(Location, BinMandatory, RequirePutAway, RequirePick, RequireReceive, RequireShipment);
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Central Warehouse Whole Sale" := Location.Code;
        BETFNFashionSetup.Modify();
    end;

    procedure UpdateInventoryOnLocationWithDirectedPutAwayAndPick(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Quantity: Decimal; WithItemTracking: Boolean)
    var
        Zone: Record Zone;
        Bin: Record Bin;
    begin
        LibraryWarehouse.FindZone(Zone, LocationCode, LibraryWarehouse.SelectBinType(false, false, true, true), false);
        LibraryWarehouse.FindBin(Bin, LocationCode, Zone.Code, 1);
        UpdateInventoryInBinUsingWhseJournal(Bin, ItemNo, VariantCode, Quantity, WithItemTracking);
    end;

    procedure UpdateInventoryInBinUsingWhseJournal(Bin: Record Bin; ItemNo: Code[20]; VariantCode: Code[10]; Quantity: Decimal; WithItemTracking: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        UpdateWarehouseStockOnBin(Bin, ItemNo, VariantCode, Quantity, WithItemTracking);

        Item.Get(ItemNo);
        ItemVariant.Get(ItemNo, VariantCode);
        PostWhseAdjustment(Item, ItemVariant, true);
    end;

    procedure UpdateWarehouseStockOnBin(Bin: Record Bin; ItemNo: Code[20]; VariantCode: Code[20]; Quantity: Decimal; WithItemTracking: Boolean)
    var
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        WarehouseJournalLine: Record "Warehouse Journal Line";
    begin
        LibraryWarehouse.SelectWhseJournalTemplateName(WarehouseJournalTemplate, WarehouseJournalTemplate.Type::Item);
        WarehouseJournalTemplate.Validate("No. Series", LibraryUtility.GetGlobalNoSeriesCode());
        WarehouseJournalTemplate.Modify(true);
        LibraryWarehouse.SelectWhseJournalBatchName(
          WarehouseJournalBatch, WarehouseJournalTemplate.Type, WarehouseJournalTemplate.Name, Bin."Location Code");
        WarehouseJournalBatch.Validate("No. Series", LibraryUtility.GetGlobalNoSeriesCode());
        WarehouseJournalBatch.Modify(true);

        LibraryWarehouse.CreateWhseJournalLine(
          WarehouseJournalLine, WarehouseJournalBatch."Journal Template Name", WarehouseJournalBatch.Name,
          Bin."Location Code", Bin."Zone Code", Bin.Code,
          WarehouseJournalLine."Entry Type"::"Positive Adjmt.", ItemNo, Quantity);

        // BE-terna Fashion ..
        WarehouseJournalLine.Validate("Variant Code", VariantCode);
        WarehouseJournalLine.Modify(true);
        // .. BE-terna Fashion

        if WithItemTracking then
            WarehouseJournalLine.OpenItemTrackingLines();

        LibraryWarehouse.RegisterWhseJournalLine(
          WarehouseJournalBatch."Journal Template Name", WarehouseJournalBatch.Name, Bin."Location Code", true);
    end;

    procedure PostWhseAdjustment(var Item: Record Item; var ItemVariant: Record "Item Variant"; CommitBeforeCalculate: Boolean)
    var
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
    begin
        LibraryAssembly.SetupItemJournal(ItemJournalTemplate, ItemJournalBatch);
        CalculateWhseAdjustment(Item, ItemVariant, ItemJournalBatch, CommitBeforeCalculate);
        LibraryInventory.PostItemJournalLine(ItemJournalBatch."Journal Template Name", ItemJournalBatch.Name);
    end;

    procedure CalculateWhseAdjustmentItemJournal(var Item: Record Item; VariantCode: Code[10]; NewPostingDate: Date; DocumentNo: Text[20]; CommitBeforeRun: Boolean)
    var
        ItemJournalLine: Record "Item Journal Line";
        TmpItem: Record Item;
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
        CalculateWhseAdjustmentRep: Report "Calculate Whse. Adjustment";
        NoSeries: Codeunit "No. Series";
    begin
        LibraryAssembly.SetupItemJournal(ItemJournalTemplate, ItemJournalBatch);
        ItemJournalLine.Validate("Journal Template Name", ItemJournalBatch."Journal Template Name");
        ItemJournalLine.Validate("Journal Batch Name", ItemJournalBatch.Name);

        if CommitBeforeRun then
            Commit();
        CalculateWhseAdjustmentRep.SetItemJnlLine(ItemJournalLine);
        if DocumentNo = '' then
            DocumentNo := NoSeries.PeekNextNo(ItemJournalBatch."No. Series");
        CalculateWhseAdjustmentRep.InitializeRequest(NewPostingDate, DocumentNo);
        if Item.HasFilter() then
            TmpItem.CopyFilters(Item)
        else begin
            Item.Get(Item."No.");
            TmpItem.SetRange("No.", Item."No.");
        end;

        CalculateWhseAdjustmentRep.SetTableView(TmpItem);
        CalculateWhseAdjustmentRep.UseRequestPage(false);
        CalculateWhseAdjustmentRep.RunModal();
    end;

    procedure CalculateWhseAdjustment(var Item: Record Item; var ItemVariant: Record "Item Variant"; ItemJournalBatch: Record "Item Journal Batch"; CommitBeforeRun: Boolean)
    var
        ItemJournalLine: Record "Item Journal Line";
        TmpItem: Record Item;
        CalculateWhseAdjustmentRep: Report "Calculate Whse. Adjustment";
        NoSeries: Codeunit "No. Series";
        DocumentNo: Text[20];
    begin
        Clear(ItemJournalLine);
        ItemJournalLine.Init();
        ItemJournalLine.Validate("Journal Template Name", ItemJournalBatch."Journal Template Name");
        ItemJournalLine.Validate("Journal Batch Name", ItemJournalBatch.Name);

        if CommitBeforeRun then
            Commit();
        CalculateWhseAdjustmentRep.SetItemJnlLine(ItemJournalLine);
        if (DocumentNo = '') and (ItemJournalBatch."No. Series" <> '') then
            DocumentNo := NoSeries.PeekNextNo(ItemJournalBatch."No. Series");
        CalculateWhseAdjustmentRep.InitializeRequest(WorkDate(), DocumentNo);
        if Item.HasFilter() then
            TmpItem.CopyFilters(Item)
        else begin
            Item.Get(Item."No.");
            TmpItem.SetRange("No.", Item."No.");
            TmpItem.SetRange("Variant Filter", ItemVariant.Code);
        end;

        CalculateWhseAdjustmentRep.SetTableView(TmpItem);
        CalculateWhseAdjustmentRep.UseRequestPage(false);
        CalculateWhseAdjustmentRep.RunModal();
    end;

    procedure RegisterWarehouseActivity(SourceNo: Code[20]; Type: Option)
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
    begin
        WarehouseActivityLine.SetRange("Source No.", SourceNo);
        WarehouseActivityLine.SetRange("Activity Type", Type);
        WarehouseActivityLine.FindFirst();

        WarehouseActivityHeader.SetRange(Type, Type);
        WarehouseActivityHeader.SetRange("No.", WarehouseActivityLine."No.");
        WarehouseActivityHeader.FindFirst();
        LibraryWarehouse.RegisterWhseActivity(WarehouseActivityHeader);
    end;

    procedure GetWarehouseShipmentLineBySource(DocumentNo: Code[20]; LineNo_P: Integer; var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindFirst();
    end;

    procedure EnsureShippingAgentOnWarehouseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        ShippingAgent: Record "Shipping Agent";
    begin
        if WarehouseShipmentHeader."Shipping Agent Code" <> '' then
            exit;

        LibraryInventory.CreateShippingAgent(ShippingAgent);
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify();
    end;

    procedure GetLastPickDocFromShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header") WarehouseActivityHeader: Record "Warehouse Activity Header"
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetCurrentKey("Activity Type", "No.", "Whse. Document Type", "Whse. Document No.", "Whse. Document Line No.");

        WarehouseActivityLine.SetRange("Activity Type", "Warehouse Activity Type"::Pick);
        WarehouseActivityLine.SetRange("Whse. Document Type", "Warehouse ACtivity Document Type"::Shipment);
        WarehouseActivityLine.SetRange("Whse. Document No.", WarehouseShipmentHeader."No.");

        if WarehouseActivityLine.FindLast() then
            WarehouseActivityHeader.Get(WarehouseActivityLine."Activity Type", WarehouseActivityLine."No.")
        else
            Clear(WarehouseActivityHeader);

        exit(WarehouseActivityHeader);
    end;

    procedure CreateInventoryForSalesHeader(SalesHeader: Record "Sales Header")
    var
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
        ItemJournalTemplate: Record "Item Journal Template";
        SalesLine: Record "Sales Line";
        ItemLedgerEntryType: Enum "Item Ledger Entry Type";
    begin
        GetOrCreateItemJournalTemplateAndBatch(ItemJournalTemplate, ItemJournalBatch);
        ClearItemJournalBatchLines(ItemJournalTemplate.Name, ItemJournalBatch.Name);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("Outstanding Quantity", '<>%1', 0);
        SalesLine.FindSet(false);
        repeat
            LibraryInventory.CreateItemJournalLine(ItemJournalLine, ItemJournalTemplate.Name, ItemJournalBatch.Name, ItemLedgerEntryType::"Positive Adjmt.", SalesLine."No.", SalesLine.Quantity);
            ItemJournalLine.Validate("Variant Code", SalesLine."Variant Code");
            ItemJournalLine.Validate("Location Code", SalesLine."Location Code");
            ItemJournalLine.Validate("Unit Cost", 10);
            ItemJournalLine.Modify();
        until SalesLine.Next() = 0;
        LibraryInventory.PostItemJournalBatch(ItemJournalBatch);
    end;

    /// <summary>
    /// Create warehouse journal template and batch name for be-warehouse setup.
    /// </summary>
    procedure InitMDEWhseJournal(LocationCode: Code[10])
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
    begin
        // Vorgabelänge für Lagerplatzcode deaktivieren
        BETFNBEWarehouseSetup.Get();
        LibraryWarehouse.CreateWhseJournalTemplate(WarehouseJournalTemplate, WarehouseJournalTemplate.Type::Item);
        LibraryWarehouse.CreateWhseJournalBatch(WarehouseJournalBatch, WarehouseJournalTemplate.Name, LocationCode);
        BETFNBEWarehouseSetup."MDE Whse. J. Template" := WarehouseJournalTemplate.Name;
        BETFNBEWarehouseSetup."MDE Whse. J. Batch Name" := WarehouseJournalBatch.Name;
        BETFNBEWarehouseSetup.Modify();
    end;

    procedure SetupBinMandatoryMDELocation(var Location: Record Location; var CreatedZones: Dictionary of [Code[10], Code[10]])
    var
        BETFNZoneGroup: Record "BET FN Zone Group";
    begin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, true);
        Location."Directed Put-away and Pick" := true;
        Location."Use Put-away Worksheet" := true;
        Location.Modify();

        CreateMDEZonesForLocation(Location, CreatedZones);
        CreateAndSetMDEBins(Location, CreatedZones);

        BETFNZoneGroup := CreateZoneGroup();
        AssignZone2Group(BETFNZoneGroup, Location.Code, CreatedZones.Get('Picking'));

        Location.Validate("BET FN Allocation Zone Group", BETFNZoneGroup.Code);
        Location.Modify();
    end;

    procedure CreateMDEPickingBin(LocationCode: Code[10]; CreatedZones: Dictionary of [Code[10], Code[10]]): Record Bin
    var
        Zone: Record Zone;
    begin
        if CreatedZones.ContainsKey('Picking') then
            Zone.Get(LocationCode, CreatedZones.Get('Picking'))
        else begin
            Zone.Reset();
            Zone.SetRange("Location Code", LocationCode);
            Zone.SetRange("Bin Type Code", LibraryWarehouse.SelectBinType(false, false, true, true));
            Zone.FindFirst();
        end;

        exit(CreateMDEPickingBin(LocationCode, Zone));
    end;

    procedure CreateMDEPickingBin(LocationCode: Code[10]; Zone: Record Zone): Record Bin
    var
        Bin: Record Bin;
    begin
        LibraryWarehouse.CreateBin(Bin, LocationCode, CreateMDERandomBinCode(), Zone.Code, Zone."Bin Type Code");
        exit(Bin);
    end;

    procedure CreateMDERandomBinCode(): Code[20]
    var
        BinCodeBuffer: Code[20];
    begin
        // "Field Length Bin Level 1-6" on "BET FN BE Warehouse Setup" are pending removal (#37876); size directly by the buffer's own length instead.
        BinCodeBuffer := CopyStr(LibraryRandom.RandText(MaxStrLen(BinCodeBuffer)), 1, MaxStrLen(BinCodeBuffer));
        exit(BinCodeBuffer);
    end;

    procedure CreateLocationCodeWithAdivce(var Location: Record Location)
    var
        Location2: Record Location;
    begin
        LibraryWarehouse.CreateLocationWMS(Location2, false, false, false, true, false);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        Location."BET FN Advice Location" := true;
        Location."BET FN Advice Def Target Loc" := Location2.Code;
        Location.Modify();
    end;

    procedure SetupAdviceProcess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Dif. AdviceGenB. Posting Group" := 'INLAND';
        BETFNFashionSetup."Dif. Advice Reason Code" := 'AVISDIFF';
        BETFNFashionSetup.Modify();
    end;

    procedure CreateVendorWithAdviceLocation(var Vendor: Record Vendor)
    var
        Location: Record Location;
    begin
        Vendor.Get(PurchaseScenarioLib.CreateVendorNo());
        CreateLocationCodeWithAdivce(Location);
        Vendor."Location Code" := Location.Code;
        Vendor.Modify();
    end;

    procedure ShipWarehouseDocumentCronusWithoutRelease(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
    begin
        GetWarehouseShipmentLineBySource(DocumentNo, LineNo_P, WarehouseShipmentLine);
        WhsePostShipment.Run(WarehouseShipmentLine);
    end;

    procedure PostWarehouseShipment(DocumentNo: Code[20]; CreateInvoice_P: Boolean)
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
    begin
        WarehouseShipmentHeader.Get(DocumentNo);
        EnsureShippingAgentOnWarehouseShipment(WarehouseShipmentHeader);
        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", DocumentNo);
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", DocumentNo);
        WarehouseShipmentLine.FindFirst();
        BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice_P);
        WhsePostShipment.Run(WarehouseShipmentLine);
    end;

    procedure ShipWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        GetWarehouseShipmentLineBySource(DocumentNo, LineNo_P, WarehouseShipmentLine);

        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        EnsureShippingAgentOnWarehouseShipment(WarehouseShipmentHeader);

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);
    end;

    procedure ShipWarehouseDocumentCronus(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhsePostShipment: Codeunit "Whse.-Post Shipment";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
    begin
        GetWarehouseShipmentLineBySource(DocumentNo, LineNo_P, WarehouseShipmentLine);

        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        EnsureShippingAgentOnWarehouseShipment(WarehouseShipmentHeader);

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWhsePostShptFlags.SetCreateInvoice(CreateInvoice_P);
        BETFNWhsePostShptFlags.SetPrintDocuments(false);
        WhsePostShipment.SetPostingSettings(CreateInvoice_P);
        WhsePostShipment.Run(WarehouseShipmentLine);
        BETFNWhsePostShptFlags.ClearBufferAndFlags();
    end;

    procedure GetPickingPackageCode(): Code[5]
    var
        PickPackBuffer: Code[5];
    begin
        PickPackBuffer := 'PAK' + Format(LibraryRandom.RandIntInRange(0, 99));
        exit(PickPackBuffer);
    end;

    procedure CreatePickingDoc(WarehouseShipmentHeader: Record "Warehouse Shipment Header"): Record "Warehouse Activity Header"
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhseShipmentCreatePick: Report "Whse.-Shipment - Create Pick";
    begin
        WarehouseShipmentHeader.TestField(Status, WarehouseShipmentHeader.Status::Released);
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.SetFilter(Quantity, '>0');
        WarehouseShipmentLine.SetRange("Completely Picked", false);
        if WarehouseShipmentLine.Find('-') then begin
            WhseShipmentCreatePick.Initialize('', "Whse. Activity Sorting Method"::"Bin Ranking", false, true, false);
            WhseShipmentCreatePick.SetWhseShipmentLine(WarehouseShipmentLine, WarehouseShipmentHeader);
            WhseShipmentCreatePick.SetHideValidationDialog(true);
            WhseShipmentCreatePick.UseRequestPage(false);
            WhseShipmentCreatePick.RunModal();
            WhseShipmentCreatePick.GetResultMessage();
            Clear(WhseShipmentCreatePick);
        end;

        exit(GetLastPickDocFromShipment(WarehouseShipmentHeader));
    end;

    procedure SetupMDESingleOrderPickingLimits()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
    begin
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."Mulit Order Max.No.Of.Pos.Whse" := 0;
        BETFNBEWarehouseSetup."Mulit Order Max.No.Of.Qty.Whse" := 0;
        BETFNBEWarehouseSetup.Modify();
    end;

    procedure ScanValueSingleOrderPicking(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; Value: Text[50]; CommitAfterScan: Boolean)
    var
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        ErrorText: Text;
    begin
        if not BETFNMDEPickWhseMgt.HandleScanFieldValidatePickWhseActivity(TempBETFNMDEProcess
                                                                        , WarehouseActivityHeader
                                                                        , WarehouseActivityLine
                                                                        , Value
                                                                        , ErrorText)
        then
            Error(ErrorText);

        if CommitAfterScan then
            Commit();
    end;

    procedure InitiMDESingleOrderPickingProcess(var WarehouseActivityHeader: Record "Warehouse Activity Header"; var WarehouseActivityLine: Record "Warehouse Activity Line"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        BETFNMDEPickWhseMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        ErrorText: Text;
    begin
        WarehouseActivityHeader.Validate("Assigned User ID", UserId());
        WarehouseActivityHeader.Modify();

        if not BETFNMDEPickWhseMgt.GetWarehouseActivityLine(WarehouseActivityHeader, WarehouseActivityLine, ErrorText) then
            Error(ErrorText);

        BETFNMDEPickWhseMgt.InitMDEProcessFromPick(TempBETFNMDEProcess, WarehouseActivityHeader, WarehouseActivityLine."Whse. Document No.");
    end;

    procedure InitMDEPutAwayProcess(LocationCode: Code[10]; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNMDEPutAwayMgt: Codeunit "BET FN MDE Put Away Mgt";
    begin
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."MDE Disable Sound Feedback" := true;
        BETFNBEWarehouseSetup.Modify();

        TempBETFNMDEProcess."Location Code" := LocationCode;
        BETFNMDEPutAwayMgt.InitMDEProcessForPutAwayFromReceipt(TempBETFNMDEProcess);
    end;

    procedure ScanPutAwayValueOrError(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Value: Text[50]; CommitBeforeScan: Boolean)
    var
        BETFNMDEPutAwayMgt: Codeunit "BET FN MDE Put Away Mgt";
        ErrorText: Text;
    begin
        if CommitBeforeScan then
            Commit();
        BETFNMDEPutAwayMgt.HandleScanFieldValidate(TempBETFNMDEProcess, Value, ErrorText);
        if ErrorText <> '' then
            Error(ErrorText);
    end;

    procedure ProposeQuantitiesForManualPackage(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        BETFNGeneralScanMgt: Codeunit "BET FN General Scan Mgt";
    begin
        BETFNGeneralScanMgt.PropposalQtyManualPackage(WarehouseShipmentHeader, false);
    end;

    procedure CreateManualPackageForWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        BETFNGeneralScanMgt: Codeunit "BET FN General Scan Mgt";
    begin
        BETFNGeneralScanMgt.CreateManualPackage(WarehouseShipmentHeader, false, false);
    end;

    procedure InitScanCheckMgt()
    begin
        InitScanCheckMgtForTransferOrder();
    end;

    procedure CreateScanDocument(SourceDocumentHeader: Variant; var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        ScanCheckHeaderCode: Code[20];
    begin
        ScanCheckHeaderCode := ScanCheckMgt.CreateScanDocument(SourceDocumentHeader, true);
        ScanCheckHeader.Get(ScanCheckHeaderCode);
    end;

    procedure CreateStockQtysForTransferLines(var TransferHeader: Record "Transfer Header"; var FromLocation: Record Location)
    var
        TransferLine: Record "Transfer Line";
        ItemJournalLine: Record "Item Journal Line";
        TransferScenarioLib: Codeunit "TransferScenario";
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        if TransferLine.FindSet(false) then
            repeat
                Clear(ItemJournalLine);
#pragma warning disable AL0603
                TransferScenarioLib.CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine."Entry Type"::"Positive Adjmt.", TransferLine."Item No.", TransferLine.Quantity, 0.0, FromLocation.Code, TransferLine."Variant Code");
#pragma warning restore AL0603
            until TransferLine.Next() = 0;
    end;

    procedure CreateScanLinesForAllQty(var ScanCheckHeader: Record "BET FN Scan Check Header")
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        Item: Record Item;
        ItemTrackingCode: Record "Item Tracking Code";
        ItemLedgerEntry: Record "Item Ledger Entry";
        CreatedLineNo: Integer;
        LineLoop: Integer;
        QtyToScan_L: Integer;
        QtyCurrentScan_L: Integer;
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Scan Line Type", ScanCheckLine."Scan Line Type"::SKU);
        if ScanCheckLine.FindSet(false) then
            repeat
                QtyToScan_L := ScanCheckLine."Qty. Expected";
                if Item."No." <> ScanCheckLine."Item No." then
                    Item.Get(ScanCheckLine."Item No.");
                if Item."Item Tracking Code" = '' then
                    for LineLoop := 1 to QtyToScan_L do
                        ScanLine(ScanCheckHeader, false, ScanCheckLine."GTIN Code", CreatedLineNo)
                else begin
                    ItemTrackingCode.Get(Item."Item Tracking Code");
                    if ItemTrackingCode."SN Pos. Adjmt. Inb. Tracking" then begin
                        ItemLedgerEntry.Reset();
                        ItemLedgerEntry.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Lot No.", "Serial No.", "Package No.");
                        ItemLedgerEntry.SetRange("Item No.", ScanCheckLine."Item No.");
                        ItemLedgerEntry.SetRange("Variant Code", ScanCheckLine."Variant Code");
                        ItemLedgerEntry.SetRange(Open, true);
                        ItemLedgerEntry.SetFilter(Quantity, '>0');
                        ItemLedgerEntry.SetRange("Location Code", ScanCheckLine."Location Code");
                        if ItemLedgerEntry.Find('-') then
                            repeat
                                if QtyToScan_L >= ItemLedgerEntry.Quantity then
                                    QtyCurrentScan_L := ItemLedgerEntry.Quantity
                                else
                                    QtyCurrentScan_L := QtyToScan_L;
                                for LineLoop := 1 to QtyCurrentScan_L do
                                    ScanLine(ScanCheckHeader, false, ItemLedgerEntry."Serial No.", CreatedLineNo);
                                QtyToScan_L -= QtyCurrentScan_L;
                            until ((ItemLedgerEntry.Next() = 0) or (QtyToScan_L = 0));

                    end else
                        if ItemTrackingCode."Lot Pos. Adjmt. Inb. Tracking" then begin
                            ItemLedgerEntry.Reset();
                            ItemLedgerEntry.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Lot No.", "Serial No.", "Package No.");
                            ItemLedgerEntry.SetRange("Item No.", ScanCheckLine."Item No.");
                            ItemLedgerEntry.SetRange("Variant Code", ScanCheckLine."Variant Code");
                            ItemLedgerEntry.SetRange(Open, true);
                            ItemLedgerEntry.SetFilter(Quantity, '>0');
                            ItemLedgerEntry.SetRange("Location Code", ScanCheckLine."Location Code");
                            if ItemLedgerEntry.Find('-') then
                                repeat
                                    if QtyToScan_L >= ItemLedgerEntry.Quantity then
                                        QtyCurrentScan_L := ItemLedgerEntry.Quantity
                                    else
                                        QtyCurrentScan_L := QtyToScan_L;
                                    for LineLoop := 1 to QtyCurrentScan_L do
                                        ScanLine(ScanCheckHeader, false, ItemLedgerEntry."Lot No.", CreatedLineNo);
                                    QtyToScan_L -= QtyCurrentScan_L;
                                until ((ItemLedgerEntry.Next() = 0) or (QtyToScan_L = 0));

                        end;
                end;
            until ScanCheckLine.Next() = 0;
    end;

    procedure ScanLine(var ScanCheckHeader: Record "BET FN Scan Check Header"; Cancel: Boolean; BarcodeValue: Text; var LineNo: Integer)
    var
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        Barcode: Code[20];
    begin
        Barcode := CopyStr(BarcodeValue, 1, 20);
        Clear(ScanCheckMgt);
        LineNo := ScanCheckMgt.ControlScan(Barcode, Cancel, 0, ScanCheckHeader);
    end;

    local procedure InitScanCheckMgtForTransferOrder()
    var
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
    begin
        if not ScanCheckSourceTable.Get(Database::"Transfer Header") then begin
            ScanCheckSourceTable.Init();
            ScanCheckSourceTable.Validate("Source Table No.", Database::"Transfer Header");
            ScanCheckSourceTable."Scan Check Sum Item" := true;
            ScanCheckSourceTable."Scan Check Sum Item Colour" := true;
            ScanCheckSourceTable."Scan Check Sum Item Variant" := true;
            ScanCheckSourceTable.Insert(true);
        end;
    end;

    /// <summary>
    /// Ensures a "BET FN Scan Check Source Table" setup record exists for
    /// Database::"Warehouse Receipt Header" - a hard prerequisite for
    /// BET FN Scan Check Mgt.ControlScan, which calls a plain
    /// "BET FN Scan Check Source Table".Get(SourceType) (not the safer
    /// GetScanCheckSourceTable helper) and errors immediately if it is
    /// missing. Only the demo app (Fashion Warehouse Demo Setup) seeds this
    /// today, and even then with "Allow unknown SKU" = OptionalNo, which the
    /// Test app never installs anyway.
    ///
    /// Also ensures "BET FN Fashion Setup"."Scan Check Nos." is set - another
    /// hard prerequisite not seeded by LazySetupFixture, required by
    /// "BET FN Scan Check Header".OnInsert to assign a "Document No." (mirrors
    /// "Scan Check ITest".Initialize()'s own setup for the same field).
    ///
    /// Deliberately left at field defaults otherwise, mirroring
    /// InitScanCheckMgtForTransferOrder's minimal pattern:
    ///   - "Allow unknown SKU" defaults to its first Option member (Yes), so
    ///     BET FN Scan Check Mgt.CreateDocumentHeader sets
    ///     "Add new Lines allowed" := true - not actually required for a
    ///     normal (non-ident-tracked) Warehouse Receipt Line scan, since
    ///     BET FN Scan Check Mgt.CreateDocumentFromWarehouseReceipt already
    ///     pre-creates its SKU-type Scan Check Line unconditionally, but kept
    ///     permissive for consistency.
    ///   - "Allow Overship" defaults to false, which is required for the
    ///     integration tests that assert the Overship rejection.
    /// </summary>
    procedure InitScanCheckMgtForWhseReceipt()
    begin
        InitScanCheckMgtForWarehouseReceipt();
    end;

    local procedure InitScanCheckMgtForWarehouseReceipt()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LibraryERM: Codeunit "Library - ERM";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
    begin
        if not ScanCheckSourceTable.Get(Database::"Warehouse Receipt Header") then begin
            ScanCheckSourceTable.Init();
            ScanCheckSourceTable.Validate("Source Table No.", Database::"Warehouse Receipt Header");
            ScanCheckSourceTable.Insert(true);
        end;

        // "BET FN Scan Check Header".OnInsert requires this No. Series to
        // assign a "Document No." - not seeded by LazySetupFixture, mirrors
        // "Scan Check ITest".Initialize()'s own setup for the same field.
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Scan Check Nos." = '' then begin
            BETFNFashionSetup.Validate("Scan Check Nos.", LibraryERM.CreateNoSeriesCode());
            BETFNFashionSetup.Modify();
        end;
    end;

    #region Warehouse Receipt
    procedure CreateAndPostWhseReceipt4PO(CreatedPOs: List of [Code[20]]; LocationCode: Code[10]): List of [Code[20]]
    var
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PurchaseScenarioLib: Codeunit "PurchaseScenario";
        CreatedWhseReceipts: List of [Code[20]];
        PurchOrderNo: Code[20];
    begin
        Clear(CreatedWhseReceipts);
        EnsureWarehouseEmployeeExists(LocationCode);

        foreach PurchOrderNo in CreatedPOs do begin
            PurchaseHeader.Get("Purchase Document Type"::Order, PurchOrderNo);
            WarehouseReceiptHeader := CreateWhseReceiptAndPrepareForPosting(PurchaseHeader);
            CreatedWhseReceipts.Add(WarehouseReceiptHeader."No.");
            PrepareWhseReceiptLine4Posting(WarehouseReceiptHeader);
            PurchaseScenarioLib.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        end;

        exit(CreatedWhseReceipts);
    end;

    local procedure GetOrCreateItemJournalTemplateAndBatch(var ItemJournalTemplate: Record "Item Journal Template"; var ItemJournalBatch: Record "Item Journal Batch")
    var
        ItemJournalTemplateType: Enum "Item Journal Template Type";
    begin
        ItemJournalTemplate.Reset();
        ItemJournalTemplate.SetRange(Type, ItemJournalTemplateType::Item);
        if not ItemJournalTemplate.FindFirst() then begin
            LibraryInventory.CreateItemJournalTemplate(ItemJournalTemplate);
            LibraryInventory.CreateItemJournalTemplateByType(ItemJournalTemplate, ItemJournalTemplateType::Item);
        end;

        ItemJournalBatch.Reset();
        ItemJournalBatch.SetRange("Journal Template Name", ItemJournalTemplate.Name);
        if not ItemJournalBatch.FindFirst() then
            LibraryInventory.CreateItemJournalBatch(ItemJournalBatch, ItemJournalTemplate.Name);
    end;

    local procedure ClearItemJournalBatchLines(JournalTemplateName: Code[10]; JournalBatchName: Code[10])
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        ItemJournalLine.Reset();
        ItemJournalLine.SetRange("Journal Template Name", JournalTemplateName);
        ItemJournalLine.SetRange("Journal Batch Name", JournalBatchName);
        if not ItemJournalLine.IsEmpty() then
            ItemJournalLine.DeleteAll();
    end;

    local procedure EnsureWarehouseEmployeeExists(LocationCode: Code[10])
    var
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        WarehouseEmployee.Reset();
        WarehouseEmployee.SetRange("Location Code", LocationCode);
        if WarehouseEmployee.IsEmpty() then
            LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, LocationCode, false);
    end;

    procedure CreateWhseReceiptAndPrepareForPosting(PurchaseHeader: Record "Purchase Header"): Record "Warehouse Receipt Header"
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        WarehouseReceiptHeader := FindWarehouseReceiptForPO(PurchaseHeader);
        WarehouseReceiptHeader.Validate("BET FN Expected Receipt Date", WorkDate());
        WarehouseReceiptHeader."Vendor Shipment No." := LibraryUtility.GenerateRandomCode(WarehouseReceiptHeader.FieldNo("Vendor Shipment No."), Database::"Warehouse Receipt Header");
        WarehouseReceiptHeader.Modify();
        exit(WarehouseReceiptHeader);
    end;

    procedure FindWarehouseReceiptForPO(PurchaseHeader: Record "Purchase Header"): Record "Warehouse Receipt Header"
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
        WarehouseReceiptLine.SetRange("Source Type", Database::"Purchase Line");
        WarehouseReceiptLine.SetRange("Source Subtype", PurchaseHeader."Document Type");
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");

        WarehouseReceiptLine.FindLast();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");

        exit(WarehouseReceiptHeader);
    end;

    procedure PrepareWhseReceiptLine4Posting(WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        PurchaseScenarioLib.SetQtyToReceive(WarehouseReceiptHeader);
    end;
    #endregion Warehouse Receipt

    #region Setup Zones and Bins
    procedure CreateZoneGroup(): Record "BET FN Zone Group"
    var
        BETFNZoneGroup: Record "BET FN Zone Group";
    begin
        BETFNZoneGroup.Init();
        BETFNZoneGroup.Code := LibraryUtility.GenerateRandomCodeWithLength(BETFNZoneGroup.FieldNo(Code), Database::"BET FN Zone Group", MaxStrLen(BETFNZoneGroup.Code));
        BETFNZoneGroup.Description := CopyStr(LibraryUtility.GenerateRandomAlphabeticText(MaxStrLen(BETFNZoneGroup.Description), 0), 1, MaxStrLen(BETFNZoneGroup.Description));
        BETFNZoneGroup.Insert();

        exit(BETFNZoneGroup);
    end;

    procedure AssignZone2Group(BETFNZoneGroup: Record "BET FN Zone Group"; LocationCode: Code[10]; ZoneCode: Code[10])
    var
        BETFNZoneAssigned: Record "BET FN Zone Assigned";
    begin
        BETFNZoneAssigned.Init();
        BETFNZoneAssigned."Location Code" := LocationCode;
        BETFNZoneAssigned."Zone Group" := BETFNZoneGroup.Code;
        BETFNZoneAssigned."Zone Code" := ZoneCode;
        BETFNZoneAssigned.Insert();
    end;

    local procedure CreateMDEZonesForLocation(Location: Record Location; var CreatedZones: Dictionary of [Code[10], Code[10]])
    var
        BinType: Record "Bin Type";
        Zone: Record Zone;
        BinTypeBuffer: Code[10];
    begin
        Clear(CreatedZones);

        BinTypeBuffer := LibraryWarehouse.SelectBinType(true, false, false, false);
        if BinTypeBuffer = '' then
            LibraryWarehouse.CreateBinType(BinType, true, false, false, false)
        else
            BinType.Get(BinTypeBuffer);
        LibraryWarehouse.CreateZone(Zone, '', Location.Code, BinType.Code, '', '', 0, false);
        CreatedZones.Add('Receipt', Zone.Code);

        Clear(BinTypeBuffer);
        Clear(BinType);
        Clear(Zone);

        BinTypeBuffer := LibraryWarehouse.SelectBinType(false, false, true, true);
        if BinTypeBuffer = '' then
            LibraryWarehouse.CreateBinType(BinType, false, false, true, true)
        else
            BinType.Get(BinTypeBuffer);
        LibraryWarehouse.CreateZone(Zone, '', Location.Code, BinType.Code, '', '', 0, false);
        CreatedZones.Add('Picking', Zone.Code);

        Clear(BinTypeBuffer);
        Clear(BinType);
        Clear(Zone);

        BinTypeBuffer := LibraryWarehouse.SelectBinType(false, true, false, false);
        if BinTypeBuffer = '' then
            LibraryWarehouse.CreateBinType(BinType, false, true, false, false)
        else
            BinType.Get(BinTypeBuffer);
        LibraryWarehouse.CreateZone(Zone, '', Location.Code, BinType.Code, '', '', 0, false);
        CreatedZones.Add('Shipment', Zone.Code);

        Clear(BinTypeBuffer);
        Clear(BinType);
        Clear(Zone);

        BinTypeBuffer := LibraryWarehouse.SelectBinType(false, false, false, false);
        if BinTypeBuffer = '' then
            LibraryWarehouse.CreateBinType(BinType, false, false, false, false)
        else
            BinType.Get(BinTypeBuffer);
        LibraryWarehouse.CreateZone(Zone, '', Location.Code, BinType.Code, '', '', 0, false);
        CreatedZones.Add('Adjustment', Zone.Code);
    end;

    local procedure CreateAndSetMDEBins(var Location: Record Location; CreatedZones: Dictionary of [Code[10], Code[10]])
    var
        Bin: Record Bin;
        Zone: Record Zone;
    begin
        Zone.Get(Location.Code, CreatedZones.Get('Receipt'));
        LibraryWarehouse.CreateBin(Bin, Location.Code, CreateMDERandomBinCode(), Zone.Code, Zone."Bin Type Code");
        Location.Validate("Receipt Bin Code", Bin.Code);

        Clear(Bin);

        Zone.Get(Location.Code, CreatedZones.Get('Shipment'));
        LibraryWarehouse.CreateBin(Bin, Location.Code, CreateMDERandomBinCode(), Zone.Code, Zone."Bin Type Code");
        Location.Validate("Shipment Bin Code", Bin.Code);

        Clear(Bin);

        Zone.Get(Location.Code, CreatedZones.Get('Adjustment'));
        LibraryWarehouse.CreateBin(Bin, Location.Code, CreateMDERandomBinCode(), Zone.Code, Zone."Bin Type Code");
        Location.Validate("Adjustment Bin Code", Bin.Code);
    end;
    #endregion Setup Zones and Bins
}
