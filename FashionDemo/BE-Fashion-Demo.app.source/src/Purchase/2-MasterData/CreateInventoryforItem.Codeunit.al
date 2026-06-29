namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Demo.Warehouse;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Posting;
using Microsoft.Purchases.Vendor;
using Microsoft.Warehouse.Journal;
using Microsoft.Warehouse.Structure;

codeunit 5594426 "Create Inventory for Item"
{
    Access = Internal;
    Permissions = tabledata Bin = ri,
    tabledata "Bin Type" = r,
        tabledata Item = r,
        tabledata "Item Journal Line" = rimd,
        tabledata "Item Ledger Entry" = r,
        tabledata "Item Variant" = r,
        tabledata Location = rm,
        tabledata Vendor = r,
        tabledata "Warehouse Journal Batch" = ri,
        tabledata "Warehouse Journal Line" = ri;

    var
        // Record variables
        ItemGlobal: Record Item;
        ItemJournalLineGlobal: Record "Item Journal Line";
        LocationGlobal: Record Location;

        // Codeunit variables
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        ItemModule: Codeunit "Create Fashion Item";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        WarehouseLabels: Codeunit "Warehouse Labels";
        LibraryUtility: Codeunit "Library - Utility";

        // RecordRef variables
        RecordRef: RecordRef;

        IsFirstInventoryPosting: Boolean;

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        IsFirstInventoryPosting := true;

        CreateInventoryForItemPantsSlimRift();
        CreateInventoryForItemPantPerfectSlimQuasar();
        CreateInventoryForItemJeggingsSlimFitEnigma();
        CreateInventoryForItemSkirtSapporoCrest();
        CreateInventoryForItemSkirtAlinaMirage();
        CreateInventoryForItemSkirtPeggNebula();
        CreateInventoryForItemBlousePeruVerve();
        CreateInventoryForItemBlousePeggyNebula();
        CreateInventoryForItemPantQuasar();
        CreateInventoryForItemCarolinePulse();
        CreateInventoryForItemJeansPantheon();
        CreateInventoryForItemPantBrendaPulse();
        CreateInventoryForItemSweatshirtVortex();
        CreateInventoryForItemTshirtShirtRift();
        CreateInventoryForItemLongtopRhapsody();
        CreateInventoryForItemVestRadiant();
        CreateInventoryForItemVestKopenhagenCrest();
        CreateInventoryForItemJacketNoir();
        CreateInventoryForItemBlazerVortex();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    //CreateInventory
    procedure CreateInventoryForItemPantsSlimRift()
    begin
        CreateInventoryForItem(ItemModule.CreateItemPantsSlimRift());
    end;

    procedure CreateInventoryForItemPantPerfectSlimQuasar()
    begin
        CreateInventoryForItem(ItemModule.CreateItemPantPerfectSlimQuasar());
    end;

    procedure CreateInventoryForItemJeggingsSlimFitEnigma()
    begin
        CreateInventoryForItem(ItemModule.CreateItemJeggingsSlimFitEnigma());
    end;

    procedure CreateInventoryForItemSkirtSapporoCrest()
    begin
        CreateInventoryForItem(ItemModule.CreateItemSkirtSapporoCrest());
    end;

    procedure CreateInventoryForItemSkirtAlinaMirage()
    begin
        CreateInventoryForItem(ItemModule.CreateItemSkirtAlinaMirage());
    end;

    procedure CreateInventoryForItemSkirtPeggNebula()
    begin
        CreateInventoryForItem(ItemModule.CreateItemSkirtPeggNebula());
    end;

    procedure CreateInventoryForItemBlousePeruVerve()
    begin
        CreateInventoryForItem(ItemModule.CreateItemBlousePeruVerve());
    end;

    procedure CreateInventoryForItemBlousePeggyNebula()
    begin
        CreateInventoryForItem(ItemModule.CreateItemBlousePeggyNebula());
    end;

    procedure CreateInventoryForItemPantQuasar()
    begin
        CreateInventoryForItem(ItemModule.CreateItemPantQuasar());
    end;

    procedure CreateInventoryForItemCarolinePulse()
    begin
        CreateInventoryForItem(ItemModule.CreateItemCarolinePulse());
    end;

    procedure CreateInventoryForItemJeansPantheon()
    begin
        CreateInventoryForItem(ItemModule.CreateItemJeansPantheon());
    end;

    procedure CreateInventoryForItemPantBrendaPulse()
    begin
        CreateInventoryForItem(ItemModule.CreateItemPantBrendaPulse());
    end;

    procedure CreateInventoryForItemSweatshirtVortex()
    begin
        CreateInventoryForItem(ItemModule.CreateSweatshirtVortex());
    end;

    procedure CreateInventoryForItemTshirtShirtRift()
    begin
        CreateInventoryForItem(ItemModule.CreateItemTshirtShirtRift());
    end;

    procedure CreateInventoryForItemLongtopRhapsody()
    begin
        CreateInventoryForItem(ItemModule.CreateItemLongtopRhapsody());
    end;

    procedure CreateInventoryForItemVestRadiant()
    begin
        CreateInventoryForItem(ItemModule.CreateItemVestRadiant());
    end;

    procedure CreateInventoryForItemVestKopenhagenCrest()
    begin
        CreateInventoryForItem(ItemModule.CreateItemVestKopenhagenCrest());
    end;

    procedure CreateInventoryForItemJacketNoir()
    begin
        CreateInventoryForItem(ItemModule.CreateItemJacketNoir());
    end;

    procedure CreateInventoryForItemBlazerVortex()
    begin
        CreateInventoryForItem(ItemModule.CreateItemBlazerVortex());
    end;

    local procedure CreateInventoryForItem(ItemNo: Code[20])
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if LocationGlobal.FindSet() then
            repeat
                // Only create inventory for Fashion-specific locations (exclude standard locations like BLAU, GELB, GRÜN, ROT, WEISS, etc.)
                if not (DemoToolHelper.GetCronousLocationCodes().Contains(LocationGlobal.Code)) then begin
                    // On first inventory posting, ensure Fashion Setup is committed
                    if IsFirstInventoryPosting then
                        IsFirstInventoryPosting := false;

                    Clear(ItemJournalLineGlobal);
                    CreateSimpleInventory(ItemJournalLineGlobal, ItemNo, LocationGlobal.Code);
                end;
            until LocationGlobal.Next() = 0;
    end;

    local procedure CreateSimpleInventory(var ItemJournalLine: Record "Item Journal Line"; ItemNo: Code[20]; LocationCode: Code[10])
    var
        Location: Record Location;
        ItemVariant: Record "Item Variant";
    begin
        if not Location.Get(LocationCode) then
            exit;
        if not IsLocationEligibleForInventory(Location) then
            exit;

        if IsConsignmentItem(ItemNo) then
            exit;

        EnsureAdjustmentBin(Location, LocationCode);

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetLoadFields("Code");
        if ItemVariant.FindSet() then
            repeat
                PostInventoryForVariant(ItemJournalLine, ItemNo, ItemVariant.Code, Location);
            until ItemVariant.Next() = 0;
    end;

    local procedure PostInventoryForVariant(var ItemJournalLine: Record "Item Journal Line"; ItemNo: Code[20]; VariantCode: Code[10]; Location: Record Location)
    begin
        if ExistsPostedDemoInventory(ItemNo, VariantCode, Location.Code) then
            exit;

        if Location."Directed Put-away and Pick" then
            PostInventoryViaWhseItemJournal(ItemNo, VariantCode, Location)
        else
            PostItemJournalLine(ItemJournalLine, ItemNo, VariantCode, Location);
    end;

    local procedure EnsureAdjustmentBin(var Location: Record Location; LocationCode: Code[10])
    begin
        if not Location."Bin Mandatory" then
            exit;

        if Location."Adjustment Bin Code" = '' then
            CreateAdjustmentBin(Location);

        if not Location.Get(LocationCode) then
            exit;
    end;

    local procedure IsLocationEligibleForInventory(Location: Record Location): Boolean
    begin
        if Location."Use As In-Transit" then
            exit(false);
        if Location.Code = 'FREMD LOG' then
            exit(false);
        exit(true);
    end;

    local procedure IsConsignmentItem(ItemNo: Code[20]): Boolean
    var
        Vendor: Record Vendor;
    begin
        if not ItemGlobal.Get(ItemNo) then
            exit(false);
        if ItemGlobal."Vendor No." = '' then
            exit(false);
        Vendor.SetLoadFields("BET FN Retail Consignment Type");
        if not Vendor.Get(ItemGlobal."Vendor No.") then
            exit(false);
        exit(Vendor."BET FN Retail Consignment Type" <> Vendor."BET FN Retail Consignment Type"::" ");
    end;

    local procedure PostItemJournalLine(var ItemJournalLine: Record "Item Journal Line"; ItemNo: Code[20]; VariantCode: Code[10]; Location: Record Location)
    var
        PostingBinCode: Code[20];
    begin
        ItemJournalLine.Init();
        ItemJournalLine.Validate("Journal Template Name", LabelMgmt.GetItemJournalTemplateTok());
        ItemJournalLine.Validate("Journal Batch Name", LabelMgmt.GetDefaultBatchTok());
        RecordRef.GetTable(ItemJournalLine);
        ItemJournalLine.Validate("Line No.", LibraryUtility.GetNewLineNo(RecordRef, ItemJournalLine.FieldNo("Line No.")));
        ItemJournalLine.Validate("Posting Date", WorkDate());
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.Validate("Document No.", LabelMgmt.GetFNDemoDataDocNoTok());
        ItemJournalLine.Validate("Item No.", ItemNo);
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Gen. Bus. Posting Group", LabelMgmt.GetFNDemoGenPostingGroupTok());
        ItemJournalLine.Validate("Location Code", Location.Code);
        if Location."Bin Mandatory" then begin
            PostingBinCode := GetInventoryPostingBinCode(Location);
            ItemJournalLine.Validate("Bin Code", PostingBinCode);
        end;
        ItemJournalLine.Validate(Quantity, GetQuantityFromItemVariant());
        ItemJournalLine.Validate("Unit Cost", ItemGlobal."Unit Cost");
        ItemJournalLine.Insert(false);
        Clear(ItemJnlPostLine);
        ItemJnlPostLine.Run(ItemJournalLine);
        if ItemJournalLine.Get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No.") then
            ItemJournalLine.Delete(true);
    end;

    local procedure GetInventoryPostingBinCode(Location: Record Location): Code[20]
    var
        Bin: Record Bin;
        PostingBinCode: Code[20];
    begin
        if not Location."Bin Mandatory" then
            exit('');

        PostingBinCode := GetPreferredOperationalBinCode(Location);
        if PostingBinCode <> '' then
            exit(PostingBinCode);

        Bin.SetRange("Location Code", Location.Code);
        Bin.SetLoadFields(Code);
        if Bin.FindSet() then
            repeat
                if Bin.Code <> Location."Adjustment Bin Code" then
                    exit(Bin.Code);
            until Bin.Next() = 0;

        exit(Location."Adjustment Bin Code");
    end;

    local procedure GetPreferredOperationalBinCode(Location: Record Location): Code[20]
    begin
        if (Location."Receipt Bin Code" <> '') and (Location."Receipt Bin Code" <> Location."Adjustment Bin Code") then
            exit(Location."Receipt Bin Code");
        if (Location."Shipment Bin Code" <> '') and (Location."Shipment Bin Code" <> Location."Adjustment Bin Code") then
            exit(Location."Shipment Bin Code");
        if (Location."Cross-Dock Bin Code" <> '') and (Location."Cross-Dock Bin Code" <> Location."Adjustment Bin Code") then
            exit(Location."Cross-Dock Bin Code");

        exit('');
    end;

    local procedure FindPickableBin(var Bin: Record Bin; Location: Record Location): Boolean
    var
        BinType: Record "Bin Type";
    begin
        // Find a bin whose type allows Put-Away + Pick (and is not a Receive/Ship/Cross-Dock/Adjustment bin).
        BinType.SetRange("Put Away", true);
        BinType.SetRange(Pick, true);
        BinType.SetRange(Receive, false);
        BinType.SetRange(Ship, false);
        BinType.SetLoadFields(Code);

        if not BinType.FindSet() then
            exit(false);

        repeat
            Bin.Reset();
            Bin.SetRange("Location Code", Location.Code);
            Bin.SetRange("Bin Type Code", BinType.Code);
            Bin.SetFilter("Cross-Dock Bin", '=%1', false);
            Bin.SetFilter(Code, '<>%1&<>%2&<>%3&<>%4',
                Location."Adjustment Bin Code",
                Location."Receipt Bin Code",
                Location."Shipment Bin Code",
                Location."Cross-Dock Bin Code");
            if Bin.FindFirst() then
                exit(true);
        until BinType.Next() = 0;

        exit(false);
    end;

    local procedure PostInventoryViaWhseItemJournal(ItemNo: Code[20]; VariantCode: Code[10]; Location: Record Location)
    var
        PickBin: Record Bin;
        WarehouseJournalLine: Record "Warehouse Journal Line";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
        Quantity: Decimal;
    begin
        // Standard BC flow for directed put-away+pick: post via Whse. Item Journal positive adjustment
        // into a pickable bin, then align Item Ledger via Calculate Whse. Adjustment + single-line posting.
        if not FindPickableBin(PickBin, Location) then
            exit;
        Quantity := GetQuantityFromItemVariant();
        if Quantity <= 0 then
            exit;

        InsertPositiveAdjmtWhseJournalLine(WarehouseJournalLine, Location, PickBin, ItemNo, VariantCode, Quantity);
        WhseJnlRegisterLine.Run(WarehouseJournalLine);

        AlignItemLedgerWithWhseAdjustment(ItemNo, VariantCode, Location.Code);
    end;

    local procedure InsertPositiveAdjmtWhseJournalLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; Location: Record Location; ToBin: Record Bin; ItemNo: Code[20]; VariantCode: Code[10]; Quantity: Decimal)
    var
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        TemplateName: Code[10];
        BatchName: Code[10];
    begin
        TemplateName := WarehouseLabels.GetMDEWarehouseJournal();
        BatchName := WarehouseLabels.GetMDEWarehouseJournal();
        EnsureWarehouseJournalBatch(WarehouseJournalBatch, TemplateName, BatchName, Location.Code);

        Clear(WarehouseJournalLine);
        WarehouseJournalLine.Init();
        WarehouseJournalLine."Journal Template Name" := TemplateName;
        WarehouseJournalLine."Journal Batch Name" := BatchName;
        WarehouseJournalLine."Location Code" := Location.Code;
        WarehouseJournalLine."Line No." := GetNextWhseJournalLineNo(TemplateName, BatchName, Location.Code);
        WarehouseJournalLine.Validate("Registering Date", WorkDate());
        WarehouseJournalLine.Validate("Entry Type", WarehouseJournalLine."Entry Type"::"Positive Adjmt.");
        WarehouseJournalLine.Validate("Item No.", ItemNo);
        WarehouseJournalLine.Validate("Variant Code", VariantCode);
        WarehouseJournalLine.Validate("To Zone Code", ToBin."Zone Code");
        WarehouseJournalLine.Validate("To Bin Code", ToBin.Code);
        WarehouseJournalLine.Validate(Quantity, Quantity);
        WarehouseJournalLine.Validate("Reference No.", LabelMgmt.GetFNDemoDataDocNoTok());
        WarehouseJournalLine.Insert(true);
    end;

    local procedure AlignItemLedgerWithWhseAdjustment(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10])
    var
        Item: Record Item;
        ItemJnlLine: Record "Item Journal Line";
        CalcWhseAdjmt: Report "Calculate Whse. Adjustment";
    begin
        // Calculate Whse. Adjustment creates Item Journal Lines with empty Bin Code and
        // Warehouse Adjustment = true, bypassing the directed put-away+pick bin validation.
        // Item Jnl.-Post Line then carries Item."Unit Cost" into the resulting Value Entry.
        ItemJnlLine.Init();
        ItemJnlLine."Journal Template Name" := LabelMgmt.GetItemJournalTemplateTok();
        ItemJnlLine."Journal Batch Name" := LabelMgmt.GetDefaultBatchTok();

        CalcWhseAdjmt.SetItemJnlLine(ItemJnlLine);
        CalcWhseAdjmt.InitializeRequest(WorkDate(), LabelMgmt.GetFNDemoDataDocNoTok());
        CalcWhseAdjmt.SetHideValidationDialog(true);

        Item.Reset();
        Item.SetRange("No.", ItemNo);
        if VariantCode <> '' then
            Item.SetFilter("Variant Filter", VariantCode);
        Item.SetFilter("Location Filter", LocationCode);
        CalcWhseAdjmt.SetTableView(Item);
        CalcWhseAdjmt.UseRequestPage(false);
        CalcWhseAdjmt.RunModal();

        PrepareWhseAdjustmentLinesForPosting(LabelMgmt.GetItemJournalTemplateTok(), LabelMgmt.GetDefaultBatchTok(), ItemNo, VariantCode, LocationCode);

        ItemJnlLine.Reset();
        ItemJnlLine.SetRange("Journal Template Name", LabelMgmt.GetItemJournalTemplateTok());
        ItemJnlLine.SetRange("Journal Batch Name", LabelMgmt.GetDefaultBatchTok());
        ItemJnlLine.SetRange("Warehouse Adjustment", true);
        ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::"Positive Adjmt.");
        ItemJnlLine.SetRange("Item No.", ItemNo);
        ItemJnlLine.SetRange("Variant Code", VariantCode);
        ItemJnlLine.SetRange("Location Code", LocationCode);
        PostAndDeleteItemJournalLines(ItemJnlLine);
    end;

    local procedure PostAndDeleteItemJournalLines(var ItemJnlLine: Record "Item Journal Line")
    var
        JournalTemplateName: Code[10];
        JournalBatchName: Code[10];
        LineNo: Integer;
    begin
        while ItemJnlLine.FindFirst() do begin
            JournalTemplateName := ItemJnlLine."Journal Template Name";
            JournalBatchName := ItemJnlLine."Journal Batch Name";
            LineNo := ItemJnlLine."Line No.";

            ItemJnlPostLine.Run(ItemJnlLine);

            if ItemJnlLine.Get(JournalTemplateName, JournalBatchName, LineNo) then
                ItemJnlLine.Delete(true);
        end;
    end;

    local procedure PrepareWhseAdjustmentLinesForPosting(TemplateName: Code[10]; BatchName: Code[10]; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10])
    var
        ItemJnlLine: Record "Item Journal Line";
        Item: Record Item;
    begin
        Item.SetLoadFields("Unit Cost");
        // Calculate Whse. Adjustment creates Item Journal Lines with Value Entry Type = " "
        // (default), which makes RetrieveCosts exit early and leaves Unit Amount = 0.
        // Bridge the cost from the Item master to the journal line so the resulting
        // Value Entry carries a Cost Amount and passes BET FN cost checks.
        SetWhseAdjustmentLineFilters(ItemJnlLine, TemplateName, BatchName, ItemNo, VariantCode, LocationCode);
        UpdateWhseAdjustmentLinesForPosting(ItemJnlLine, Item);
    end;

    local procedure SetWhseAdjustmentLineFilters(var ItemJnlLine: Record "Item Journal Line"; TemplateName: Code[10]; BatchName: Code[10]; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10])
    begin
        ItemJnlLine.SetRange("Journal Template Name", TemplateName);
        ItemJnlLine.SetRange("Journal Batch Name", BatchName);
        ItemJnlLine.SetRange("Warehouse Adjustment", true);
        ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::"Positive Adjmt.");
        ItemJnlLine.SetRange("Item No.", ItemNo);
        ItemJnlLine.SetRange("Variant Code", VariantCode);
        ItemJnlLine.SetRange("Location Code", LocationCode);
    end;

    local procedure UpdateWhseAdjustmentLinesForPosting(var ItemJnlLine: Record "Item Journal Line"; var Item: Record Item)
    begin
        if not ItemJnlLine.FindSet() then
            exit;

        repeat
            PrepareWhseAdjustmentLineForPosting(ItemJnlLine, Item);
        until ItemJnlLine.Next() = 0;
    end;

    local procedure PrepareWhseAdjustmentLineForPosting(var ItemJnlLine: Record "Item Journal Line"; var Item: Record Item)
    begin
        EnsureDemoDocumentNo(ItemJnlLine);
        ApplyItemUnitCost(ItemJnlLine, Item);
        ItemJnlLine.Modify(true);
    end;

    local procedure EnsureDemoDocumentNo(var ItemJnlLine: Record "Item Journal Line")
    begin
        if ItemJnlLine."Document No." <> LabelMgmt.GetFNDemoDataDocNoTok() then
            ItemJnlLine.Validate("Document No.", LabelMgmt.GetFNDemoDataDocNoTok());
    end;

    local procedure ApplyItemUnitCost(var ItemJnlLine: Record "Item Journal Line"; var Item: Record Item)
    begin
        if ItemJnlLine."Unit Amount" <> 0 then
            exit;

        if not Item.Get(ItemJnlLine."Item No.") then
            exit;

        if Item."Unit Cost" = 0 then
            exit;

        ItemJnlLine."Unit Amount" := Item."Unit Cost";
        ItemJnlLine."Unit Cost" := Item."Unit Cost";
        ItemJnlLine.Amount := ItemJnlLine.Quantity * Item."Unit Cost";
    end;

    local procedure GetNextWhseJournalLineNo(TemplateName: Code[10]; BatchName: Code[10]; LocationCode: Code[10]): Integer
    var
        WarehouseJournalLine: Record "Warehouse Journal Line";
    begin
        WarehouseJournalLine.SetRange("Journal Template Name", TemplateName);
        WarehouseJournalLine.SetRange("Journal Batch Name", BatchName);
        WarehouseJournalLine.SetRange("Location Code", LocationCode);
        WarehouseJournalLine.SetLoadFields("Line No.");
        if WarehouseJournalLine.FindLast() then
            exit(WarehouseJournalLine."Line No." + 10000);
        exit(10000);
    end;

    local procedure EnsureWarehouseJournalBatch(var WarehouseJournalBatch: Record "Warehouse Journal Batch"; TemplateName: Code[10]; BatchName: Code[10]; LocationCode: Code[10])
    begin
        // The MDE template/batch are created by Create Warehouse No Series (location-less batch).
        // Whse. Journal Lines require a per-location batch on directed put-away+pick locations.
        if WarehouseJournalBatch.Get(TemplateName, BatchName, LocationCode) then
            exit;

        WarehouseJournalBatch.Init();
        WarehouseJournalBatch."Journal Template Name" := TemplateName;
        WarehouseJournalBatch.Name := BatchName;
        WarehouseJournalBatch."Location Code" := LocationCode;
        WarehouseJournalBatch.Description := BatchName;
        WarehouseJournalBatch.Insert(true);
    end;

    local procedure ExistsPostedDemoInventory(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]): Boolean
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.SetRange("Document No.", LabelMgmt.GetFNDemoDataDocNoTok());
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::"Positive Adjmt.");
        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetRange("Variant Code", VariantCode);
        ItemLedgerEntry.SetRange("Location Code", LocationCode);
        exit(not ItemLedgerEntry.IsEmpty());
    end;

    local procedure CreateAdjustmentBin(var Location: Record Location)
    var
        Bin: Record Bin;
    begin
        // Create simple adjustment bin for locations without bins
        if not Bin.Get(Location.Code, 'ADJUSTMENT') then begin
            Bin.Init();
            Bin.Validate("Location Code", Location.Code);
            Bin.Validate(Code, 'ADJUSTMENT');
            Bin.Validate(Description, 'Adjustment Bin');
            Bin.Insert(true);
        end;

        Location.Validate("Adjustment Bin Code", 'ADJUSTMENT');
        Location.Modify(true);
    end;

    local procedure GetQuantityFromItemVariant(): Decimal
    var
        CurrTime: Time;
        RandomQty: Decimal;
    begin
        CurrTime := Time();
        Evaluate(RandomQty, Format(CurrTime, 0, '<Minute><Second>'));

        // Ensure quantity is never 0
        if RandomQty = 0 then
            RandomQty := 1;

        exit(RandomQty);
    end;

}