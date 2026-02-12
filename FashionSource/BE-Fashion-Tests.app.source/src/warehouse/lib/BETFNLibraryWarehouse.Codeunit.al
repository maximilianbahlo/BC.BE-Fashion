namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Structure;
using Microsoft.Inventory.Item;
using Microsoft.Warehouse.Journal;
using Microsoft.Inventory.Journal;
using Microsoft.Foundation.NoSeries;
using Microsoft.Warehouse.Activity;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Document;
using BeTerna.Fashion.Test.Purchase;
/// <summary>
/// This codeunit provides a library for warehouse related functionality.
/// 
/// [FEATURE] [whs]
/// </summary>
codeunit 92057 "BET FN Library - Warehouse"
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
        PostWhseAdjustment(Item, ItemVariant);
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

    procedure PostWhseAdjustment(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
    begin
        LibraryAssembly.SetupItemJournal(ItemJournalTemplate, ItemJournalBatch);
        CalculateWhseAdjustment(Item, ItemVariant, ItemJournalBatch);
        LibraryInventory.PostItemJournalLine(ItemJournalBatch."Journal Template Name", ItemJournalBatch.Name);
    end;

    procedure CalculateWhseAdjustmentItemJournal(var Item: Record Item; VariantCode: Code[10]; NewPostingDate: Date; DocumentNo: Text[20])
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

        Commit();
        CalculateWhseAdjustmentRep.SetItemJnlLine(ItemJournalLine);
        if DocumentNo = '' then
            DocumentNo := NoSeries.PeekNextNo(ItemJournalBatch."No. Series");
        CalculateWhseAdjustmentRep.InitializeRequest(NewPostingDate, DocumentNo);
        if Item.HasFilter then
            TmpItem.CopyFilters(Item)
        else begin
            Item.Get(Item."No.");
            TmpItem.SetRange("No.", Item."No.");
        end;

        CalculateWhseAdjustmentRep.SetTableView(TmpItem);
        CalculateWhseAdjustmentRep.UseRequestPage(false);
        CalculateWhseAdjustmentRep.RunModal();
    end;

    procedure CalculateWhseAdjustment(var Item: Record Item; var ItemVariant: Record "Item Variant"; ItemJournalBatch: Record "Item Journal Batch")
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

        Commit();
        CalculateWhseAdjustmentRep.SetItemJnlLine(ItemJournalLine);
        if (DocumentNo = '') and (ItemJournalBatch."No. Series" <> '') then
            DocumentNo := NoSeries.PeekNextNo(ItemJournalBatch."No. Series");
        CalculateWhseAdjustmentRep.InitializeRequest(WorkDate(), DocumentNo);
        if Item.HasFilter then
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

    #region Warehouse Receipt
    procedure CreateAndPostWhseReceipt4PO(CreatedPOs: List of [Code[20]]; LocationCode: Code[10]): List of [Code[20]]
    var
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        CreatedWhseReceipts: List of [Code[20]];
        PurchOrderNo: Code[20];
    begin
        Clear(CreatedWhseReceipts);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, LocationCode, false);

        foreach PurchOrderNo in CreatedPOs do begin
            PurchaseHeader.Get("Purchase Document Type"::Order, PurchOrderNo);
            WarehouseReceiptHeader := CreateWhseReceiptAndPrepareForPosting(PurchaseHeader);
            CreatedWhseReceipts.Add(WarehouseReceiptHeader."No.");
            PrepareWhseReceiptLine4Posting(WarehouseReceiptHeader);
            BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        end;

        exit(CreatedWhseReceipts);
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
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet(true);
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;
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
    #endregion Setup Zones and Bins
}