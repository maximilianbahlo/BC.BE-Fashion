namespace BeTerna.Fashion.Demo.Consi;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Purchase;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;

codeunit 5240883 "Mod Item Category Postinggrp"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Vendor Consgt Condition" = ri,
        tabledata Item = RM,
        tabledata "Item Category" = RM,
        tabledata Vendor = rm;

    var
        VendorGlobal: Record Vendor;
        ItemCategoryGlobal: Record "Item Category";
        ItemGlobal: Record Item;
        BETFNVendorConsgtConditionGlobal: Record "BET FN Vendor Consgt Condition";
        BETFNConsignmentMgtGlobal: Codeunit "BET FN Consignment Mgt";
        InventoryLabelMgmt: Codeunit "Inventory General Label Mgmt";
        LibraryUtility: Codeunit "Library - Utility";
        VendorModule: Codeunit "Create Vendor";
        FashionItem: Codeunit "Create Fashion Item";
        RecordRef: RecordRef;

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        ModifyItemCategoryPostinggroup(VendorModule.CreateVendorEleganceGMBHPakistan());

        // Additional vendors that buy consignment items from Elegance GMBH Pakistan
        SetupConsignmentVendor(VendorModule.CreateVendorFashionEuropeInternational());
        SetupConsignmentVendor(VendorModule.CreateVendorEleganzBoutiqueGmbH());
        SetupConsignmentVendor(VendorModule.CreateVendorClassyTrendsGMBH());
        SetupConsignmentVendor(VendorModule.CreateVendorFashionistaStyleKG());
        SetupConsignmentVendor(VendorModule.CreateVendorEleganceAGSpA());

        // Set Purchase Type on items used on Consigned Goods POs (needed in all modes)
        SetItemPurchaseType(FashionItem.CreateItemPulloverEthereal());
        SetItemPurchaseType(FashionItem.CreateItemPulloverDrapes());
        SetItemPurchaseType(FashionItem.CreateItemJacketNoir());
        SetItemPurchaseType(FashionItem.CreateItemVestRadiant());
        SetItemPurchaseType(FashionItem.CreateItemBlousePeggyNebula());
        SetItemPurchaseType(FashionItem.CreateItemSatinLook20Vervo());

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // Full mode: set up item vendors as consignment vendors + mark items with Retail Consignment Type
        SetupConsignmentVendor(VendorModule.CreateVendorHauteHassan());
        SetupConsignmentVendor(VendorModule.CreateVendorFashionEmpireGmbH());
        SetupConsignmentVendor(VendorModule.CreateVendorFashionistaZoneKG());
        SetupConsignmentVendor(VendorModule.CreateVendorFashionQueenGmbH());
        SetupConsignmentVendor(VendorModule.CreateVendorGlobalInternationalLtd());

        SetItemRetailConsignmentType(FashionItem.CreateItemPulloverEthereal());
        SetItemRetailConsignmentType(FashionItem.CreateItemPulloverDrapes());
        SetItemRetailConsignmentType(FashionItem.CreateItemJacketNoir());
        SetItemRetailConsignmentType(FashionItem.CreateItemVestRadiant());
        SetItemRetailConsignmentType(FashionItem.CreateItemBlousePeggyNebula());
        SetItemRetailConsignmentType(FashionItem.CreateItemSatinLook20Vervo());
    end;

    procedure ModifyItemCategoryPostinggroup(VendorNo: Code[20])
    begin // Suche Item mit VendorNo --> für all Items suche Category von Item (steht drauf!) --> ändere Category Postinggroup 
        if not VendorGlobal.Get(VendorNo) then
            exit;

        ItemGlobal.SetRange("Vendor No.", VendorNo);
        if ItemGlobal.FindSet() then
            repeat
                if ItemCategoryGlobal.Get(ItemGlobal."Item Category Code") then begin
                    ItemCategoryGlobal.Validate("BET FN Rtl Con Def Gen Prod PG", InventoryLabelMgmt.GetHandelLbl());
                    ItemCategoryGlobal.Validate("BET FN Rtl Con Def Inv Prod PG", InventoryLabelMgmt.GetInventoryPostingGrp1Tok());
                    ItemCategoryGlobal.Modify(true);
                end;
            until ItemGlobal.Next() = 0;

        VendorGlobal."BET FN Retail Consignment Type" := VendorGlobal."BET FN Retail Consignment Type"::"Consignment (Inventory)"; //don't validate, cause of Fashion request, which asks for confirmation from microsoft confirm --> if not confirm than error quit; For customer setup you need it to run through
        VendorGlobal.Modify(false);

        CreateVendorConsgtCondition(BETFNVendorConsgtConditionGlobal, VendorNo, WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
        BETFNConsignmentMgtGlobal.UpateItemsAssignedConsignment(VendorGlobal, false);
    end;

    local procedure SetupConsignmentVendor(VendorNo: Code[20])
    var
        Vendor: Record Vendor;
    begin
        if not Vendor.Get(VendorNo) then
            exit;

        if Vendor."BET FN Retail Consignment Type" <> Vendor."BET FN Retail Consignment Type"::" " then
            exit;

        Vendor."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)";
        Vendor.Modify(false);

        CreateVendorConsgtCondition(BETFNVendorConsgtConditionGlobal, VendorNo, WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
    end;

    local procedure SetItemPurchaseType(ItemNo: Code[20])
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit;

        if Item."BET FN Purchase Type" = Item."BET FN Purchase Type"::"Consigned Goods" then
            exit;

        Item.Validate("BET FN Purchase Type", Item."BET FN Purchase Type"::"Consigned Goods");
        Item.Modify(false);
    end;

    local procedure SetItemRetailConsignmentType(ItemNo: Code[20])
    var
        Item: Record Item;
    begin
        if not Item.Get(ItemNo) then
            exit;

        if Item."BET FN Retail Consignment Type" <> Item."BET FN Retail Consignment Type"::" " then
            exit;

        Item.Validate("BET FN Retail Consignment Type", Item."BET FN Retail Consignment Type"::"Consignment (Inventory)");
        Item.Modify(false);
    end;

    local procedure CreateVendorConsgtCondition(var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition"; VendorNo: Code[20]; StartingDate: Date; EndingDate: Date; Margin: Decimal)
    var
        ExistingCondition: Record "BET FN Vendor Consgt Condition";
    begin
        // Check if condition already exists for this vendor with same dates
        ExistingCondition.SetRange("Vendor No.", VendorNo);
        ExistingCondition.SetRange("Starting Date", StartingDate);
        ExistingCondition.SetRange("Ending Date", EndingDate);
        if not ExistingCondition.IsEmpty() then
            exit;

        BETFNVendorConsgtCondition.Init();
        BETFNVendorConsgtCondition.Validate("Vendor No.", VendorNo);
        RecordRef.GetTable(BETFNVendorConsgtCondition);
        BETFNVendorConsgtCondition.Validate("Line No.", LibraryUtility.GetNewLineNo(RecordRef, BETFNVendorConsgtCondition.FieldNo("Line No.")));
        BETFNVendorConsgtCondition.Validate("Starting Date", StartingDate);
        BETFNVendorConsgtCondition.Validate("Ending Date", EndingDate);
        BETFNVendorConsgtCondition.Validate("Margin  %", Margin);
        BETFNVendorConsgtCondition.Insert(true);
    end;
}
