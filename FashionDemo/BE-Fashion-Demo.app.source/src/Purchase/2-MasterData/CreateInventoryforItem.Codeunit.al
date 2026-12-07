namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Demo.Warehouse;
using Microsoft.DemoData.Inventory;
using Microsoft.DemoTool.Helpers;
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
    Permissions =
        tabledata Bin = ri,
        tabledata "Bin Type" = r,
        tabledata Item = r,
        tabledata "Item Ledger Entry" = r,
        tabledata "Item Variant" = r,
        tabledata Location = rm,
        tabledata Vendor = r;

    var
        ItemGlobal: Record Item;
        LocationGlobal: Record Location;
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        ItemModule: Codeunit "Create Fashion Item";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        IsFirstInventoryPosting: Boolean;

    trigger OnRun()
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
        CreateInventoryForItemPantCarolinePulse();
        CreateInventoryForItemJeansPantheon();
        CreateInventoryForItemPantBrendaPulse();
        CreateInventoryForItemSweatshirtVortex();
        CreateInventoryForItemTshirtShirtRift();
        CreateInventoryForItemLongtopRhapsody();
        CreateInventoryForItemVestRadiant();
        CreateInventoryForItemVestKopenhagenCrest();
        CreateInventoryForItemJacketNoir();
        CreateInventoryForItemBlazerVortex();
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

    procedure CreateInventoryForItemPantCarolinePulse()
    begin
        CreateInventoryForItem(ItemModule.CreateItemPantCarolinePulse());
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
                if (DemoToolHelper.GetFashionDemoLocationCodes().Contains(LocationGlobal.Code)) then begin
                    // On first inventory posting, ensure Fashion Setup is committed
                    if IsFirstInventoryPosting then
                        IsFirstInventoryPosting := false;

                    CreateSimpleInventory(ItemNo, LocationGlobal.Code);
                end;
            until LocationGlobal.Next() = 0;
    end;

    local procedure CreateSimpleInventory(ItemNo: Code[20]; LocationCode: Code[10])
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
                PostInventoryForVariant(ItemNo, ItemVariant.Code, Location);
            until ItemVariant.Next() = 0;
    end;

    local procedure PostInventoryForVariant(ItemNo: Code[20]; VariantCode: Code[10]; Location: Record Location)
    begin
        if ExistsPostedDemoInventory(ItemNo, VariantCode, Location.Code) then
            exit;

        PostItemJournalLine(ItemNo, VariantCode, Location);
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

    local procedure PostItemJournalLine(ItemNo: Code[20]; VariantCode: Code[10]; Location: Record Location)
    var
        ItemJournalLine: Record "Item Journal Line";
        Bin: Record Bin;
        WarehouseJournalLine: Record "Warehouse Journal Line";
        WMSManagement: Codeunit "WMS Management";
        BETFNWhseGoodDataMgt: Codeunit "BET FN Whse Good Data Mgt";
        ContosoUtilities: Codeunit "Contoso Utilities";
        CreateItemJournalTemplate: Codeunit "Create Item Journal Template";
        EnsureItemJournalBatch: Codeunit "Ensure Item Journal Batch";
        ItemJournalTemplateType: Enum "Item Journal Template Type";
        PostingBinCode: Code[20];
        IsHandled: Boolean;
    begin
        EnsureItemJournalBatch.EnsureDefaultItemJournalBatch();
        ItemJournalLine.Init();
        ItemJournalLine.Validate("Journal Template Name", CreateItemJournalTemplate.ItemJournalTemplate());
        ItemJournalLine.Validate("Journal Batch Name", ContosoUtilities.GetDefaultBatchNameLbl());
        ItemJournalLine.Validate("Posting Date", WorkDate());
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::Purchase);
        ItemJournalLine.Validate("Document No.", LabelMgmt.GetFNDemoDataDocNoTok());
        ItemJournalLine.Validate("Item No.", ItemNo);
        // Item journal lines don't inherit a Gen. Bus. Posting Group; Fashion checks require it
        ItemJournalLine.Validate("Gen. Bus. Posting Group", GetGenBusPostingGroup(ItemNo));
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Location Code", Location.Code);
        if Location."Bin Mandatory" and Location."Directed Put-away and Pick" then begin
            FindPickableBin(Bin, Location);
            PostingBinCode := Bin.Code;
            ItemJournalLine.Validate("Bin Code", PostingBinCode);
        end;
        ItemJournalLine.Validate(Quantity, GetQuantityFromItemVariant());
        // Validating "Unit Cost" from code does not update "Unit Amount" for purchase entries
        ItemJournalLine.Validate("Unit Amount", ItemGlobal."Unit Cost");
        Clear(ItemJnlPostLine);
        ItemJnlPostLine.Run(ItemJournalLine);

        if Location."Directed Put-away and Pick" then begin
            ItemJournalTemplateType := ItemJournalTemplateType::Item;
            Clear(WarehouseJournalLine);
            if WMSManagement.CreateWhseJnlLine(ItemJournalLine, ItemJournalTemplateType.AsInteger(), WarehouseJournalLine, false) then
                BETFNWhseGoodDataMgt.RegWhseJnlLineAfterPostItemJnlLine(ItemJournalLine, WarehouseJournalLine, IsHandled);
        end;
    end;

    local procedure GetGenBusPostingGroup(ItemNo: Code[20]): Code[20]
    var
        Item: Record Item;
        Vendor: Record Vendor;
        SharedLabelProvider: Codeunit "Shared Label Provider";
    begin
        Item.SetLoadFields("Vendor No.");
        if Item.Get(ItemNo) and (Item."Vendor No." <> '') then begin
            Vendor.SetLoadFields("Gen. Bus. Posting Group");
            if Vendor.Get(Item."Vendor No.") and (Vendor."Gen. Bus. Posting Group" <> '') then
                exit(Vendor."Gen. Bus. Posting Group");
        end;
        exit(SharedLabelProvider.GetInlandLbl());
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

    local procedure ExistsPostedDemoInventory(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]): Boolean
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.SetRange("Document No.", LabelMgmt.GetFNDemoDataDocNoTok());
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Purchase);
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