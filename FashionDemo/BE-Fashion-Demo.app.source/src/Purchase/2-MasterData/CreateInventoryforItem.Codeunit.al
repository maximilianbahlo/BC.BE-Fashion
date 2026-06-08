namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Posting;
using Microsoft.Purchases.Vendor;
using Microsoft.Warehouse.Structure;

codeunit 5594426 "Create Inventory for Item"
{
    Access = Internal;
    Permissions = tabledata Bin = ri,
        tabledata Item = r,
        tabledata "Item Journal Line" = i,
        tabledata "Item Ledger Entry" = r,
        tabledata "Item Variant" = r,
        tabledata Location = rm,
        tabledata Vendor = r;

    var
        // Record variables
        ItemGlobal: Record Item;
        ItemJournalLineGlobal: Record "Item Journal Line";
        LocationGlobal: Record Location;

        // Codeunit variables
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        ItemModule: Codeunit "Create Fashion Item";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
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
                if not ExistsPostedDemoInventory(ItemNo, ItemVariant.Code, LocationCode) then
                    PostItemJournalLine(ItemJournalLine, ItemNo, ItemVariant.Code, Location);
            until ItemVariant.Next() = 0;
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
        ItemJournalLine.Insert(true);
        ItemJnlPostLine.Run(ItemJournalLine);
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

        // Keep previous behavior only as last fallback.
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