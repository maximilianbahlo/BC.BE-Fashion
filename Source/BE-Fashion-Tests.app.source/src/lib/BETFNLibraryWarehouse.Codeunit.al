codeunit 92057 "BET FN Library - Warehouse"
{
    trigger OnRun()
    begin
    end;

    var
        LibraryUtility: Codeunit "Library - Utility";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryAssembly: Codeunit "Library - Assembly";
        LibraryInventory: Codeunit "Library - Inventory";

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
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        LibraryAssembly.SetupItemJournal(ItemJournalTemplate, ItemJournalBatch);
        ItemJournalLine.Validate("Journal Template Name", ItemJournalBatch."Journal Template Name");
        ItemJournalLine.Validate("Journal Batch Name", ItemJournalBatch.Name);

        Commit();
        CalculateWhseAdjustmentRep.SetItemJnlLine(ItemJournalLine);
        if DocumentNo = '' then
            DocumentNo := NoSeriesManagement.GetNextNo(ItemJournalBatch."No. Series", NewPostingDate, false);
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
        NoSeriesManagement: Codeunit NoSeriesManagement;
        DocumentNo: Text[20];
    begin
        Clear(ItemJournalLine);
        ItemJournalLine.Init();
        ItemJournalLine.Validate("Journal Template Name", ItemJournalBatch."Journal Template Name");
        ItemJournalLine.Validate("Journal Batch Name", ItemJournalBatch.Name);

        Commit();
        CalculateWhseAdjustmentRep.SetItemJnlLine(ItemJournalLine);
        if (DocumentNo = '') and (ItemJournalBatch."No. Series" <> '') then
            DocumentNo := NoSeriesManagement.GetNextNo(ItemJournalBatch."No. Series", WorkDate(), false);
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
        // beterna SKe 29.05.2019
        // Vorgabelänge für Lagerplatzcode deaktivieren
        BETFNBEWarehouseSetup.Get();
        LibraryWarehouse.CreateWhseJournalTemplate(WarehouseJournalTemplate, WarehouseJournalTemplate.Type::Item);
        LibraryWarehouse.CreateWhseJournalBatch(WarehouseJournalBatch, WarehouseJournalTemplate.Name, LocationCode);
        BETFNBEWarehouseSetup."MDE Whse. J. Template" := WarehouseJournalTemplate.Name;
        BETFNBEWarehouseSetup."MDE Whse. J. Batch Name" := WarehouseJournalBatch.Name;
        BETFNBEWarehouseSetup.Modify();
    end;
}