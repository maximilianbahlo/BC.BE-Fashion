namespace BeTerna.Fashion.Demo.Purchase;

using Microsoft.Inventory.Journal;
using Microsoft.Purchases.Vendor;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Item;
USING BeTerna.Fashion.Demo.Inventory;
using Microsoft.Inventory.Posting;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Warehouse.Structure;

codeunit 5594426 "Create Inventory for Item"
{
    Access = Internal;
    Permissions = tabledata "Item Journal Line" = rimd,
        tabledata Item = rimd,
        tabledata Location = rimd,
        tabledata Bin = rimd,
        tabledata "Item Variant" = rimd,
        tabledata "BET FN Fashion Setup" = rim,
        tabledata Vendor = r;


    var
        // Record variables
        ItemGlobal: Record Item;
        ItemJournalLineGlobal: Record "Item Journal Line";
        ItemVariantGlobal: Record "Item Variant";
        LocationGlobal: Record Location;

        // Codeunit variables
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        ItemModule: Codeunit "Create Fashion Item";
        LabelMgmt: Codeunit "Inventory Label Mgmt";
        LibUtility: Codeunit "BET FN Lib. Utility";

        // RecordRef variables
        RecordRef: RecordRef;

        IsFirstInventoryPosting: Boolean;


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        IsFirstInventoryPosting := true;

        CreateInventoryForItemPantsSlimRift();
        CreateInventoryForItemPantPerfectSlimQuasar();
        CreateInventoryForItemJeggingsSlimFitEnigma();
        CreateInventoryForItemSkirtSapporoCrest();
        CreateInventoryForItemSkirtAlinaMirage();
        CreateInventoryForItemSkirtPeggNebula();
        CreateInventoryForItemSkirtPetraZenith();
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
    end;

    //CreateInventory
    procedure CreateInventoryForItemPantsSlimRift(): Code[20]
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

    procedure CreateInventoryForItemSkirtPetraZenith()
    begin
        CreateInventoryForItem(ItemModule.CreateItemSkirtPetraZenith());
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
                    if IsFirstInventoryPosting then begin
                        EnsureFashionSetupCommitted();
                        IsFirstInventoryPosting := false;
                    end;

                    Clear(ItemJournalLineGlobal);
                    CreateSimpleInventory(ItemJournalLineGlobal, ItemNo, LocationGlobal.Code);
                end;
            until LocationGlobal.Next() = 0;
    end;

    local procedure EnsureFashionSetupCommitted()
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        // Ensure Fashion Setup has the correct value and is committed before first posting
        if FashionSetup.Get() then begin
            if not FashionSetup."Non Gross Sales Price necess." then
                FashionSetup."Non Gross Sales Price necess." := true;

            if not FashionSetup.PostWithEmptVATBusPosGrAllowed then
                FashionSetup.PostWithEmptVATBusPosGrAllowed := true;

            FashionSetup.Modify(true);
        end;
        Commit(); // Force commit to ensure value is persisted
    end;

    local procedure CreateSimpleInventory(var ItemJournalLine: Record "Item Journal Line"; ItemNo: Code[20]; LocationCode: Code[10])
    var
        Vendor: Record Vendor;
        Location: Record Location;
    begin
        Location.Get(LocationCode);

        // Skip In-Transit locations and Fremd Log - they can only be used for transfer orders --> maybe entfernen
        if Location."Use As In-Transit" or (Location.Code = 'FREMD LOG') then
            exit;

        // Check if item is consignment item via vendor - skip item journal posting for consignment items
        ItemGlobal.Get(ItemNo);
        if ItemGlobal."Vendor No." <> '' then
            if Vendor.Get(ItemGlobal."Vendor No.") then
                if Vendor."BET FN Retail Consignment Type" <> Vendor."BET FN Retail Consignment Type"::" " then
                    exit;

        // Create Adjustment Bin if Bin Mandatory but no bin exists
        if Location."Bin Mandatory" then begin
            if Location."Adjustment Bin Code" = '' then
                CreateAdjustmentBin(Location);
            Location.Get(LocationCode); // Reload after creation

        end;

        ItemVariantGlobal.SetRange("Item No.", ItemNo);
        if ItemVariantGlobal.FindSet() then
            repeat
                ItemJournalLine.Init();
                ItemJournalLine."Journal Template Name" := LabelMgmt.GetItemJournalTemplateTok();
                ItemJournalLine."Journal Batch Name" := LabelMgmt.GetDefaultBatchTok();
                RecordRef.GetTable(ItemJournalLine);
                ItemJournalLine."Line No." := LibUtility.GetNewLineNo(RecordRef, ItemJournalLine.FieldNo("Line No."));
                ItemJournalLine.Validate("Posting Date", WorkDate());
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
                ItemJournalLine."Document No." := LabelMgmt.GetFNDemoDataDocNoTok();
                ItemJournalLine.Validate("Item No.", ItemNo);
                ItemJournalLine.Validate("Variant Code", ItemVariantGlobal.Code);
                ItemJournalLine.Validate("Gen. Bus. Posting Group", LabelMgmt.GetFNDemoGenPostingGroupTok());
                ItemJournalLine.Validate("Location Code", LocationCode);
                if Location."Bin Mandatory" then
                    ItemJournalLine.Validate("Bin Code", Location."Adjustment Bin Code");
                ItemJournalLine.Validate(Quantity, GetQuantityFromItemVariant());
                ItemJournalLine.Validate("Unit Cost", ItemGlobal."Unit Cost");
                ItemJournalLine.Insert(true);
                ItemJnlPostLine.Run(ItemJournalLine);
            until ItemVariantGlobal.Next() = 0;
    end;

    local procedure CreateAdjustmentBin(var Location: Record Location)
    var
        Bin: Record Bin;
    begin
        // Create simple adjustment bin for locations without bins
        if not Bin.Get(Location.Code, 'ADJUSTMENT') then begin
            Bin.Init();
            Bin."Location Code" := Location.Code;
            Bin.Code := 'ADJUSTMENT';
            Bin.Description := 'Adjustment Bin';
            Bin.Insert(true);
        end;

        Location."Adjustment Bin Code" := 'ADJUSTMENT';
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
