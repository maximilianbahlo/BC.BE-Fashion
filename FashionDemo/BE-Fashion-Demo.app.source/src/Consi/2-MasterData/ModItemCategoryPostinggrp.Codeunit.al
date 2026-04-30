namespace BeTerna.Fashion.Demo.Consi;


using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Purchases.Vendor;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Demo.Purchase;

codeunit 5240883 "Mod Item Category Postinggrp"
{
    Access = Internal;
    Permissions =
        tabledata Vendor = RIM,
        tabledata Item = RM,
        tabledata "Item Category" = RM,
        tabledata "BET FN Vendor Consgt Condition" = RIMD;

    var
        VendorGlobal: Record Vendor;
        ItemCategoryGlobal: Record "Item Category";
        ItemGlobal: Record Item;
        BETFNVendorConsgtConditionGlobal: Record "BET FN Vendor Consgt Condition";
        BETFNConsignmentMgtGlobal: Codeunit "BET FN Consignment Mgt";
        InventoryLabelMgmt: Codeunit "Inventory General Label Mgmt";
        LibraryUtility: Codeunit "Library - Utility";
        VendorModule: Codeunit "Create Vendor";
        RecordRef: RecordRef;

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        ModifyItemCategoryPostinggroup(VendorModule.CreateVendorEleganceGMBHPakistan());

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    procedure ModifyItemCategoryPostinggroup(VendorNo: Code[20])
    begin // Suche Item mit VendorNo --> für all Items suche Category von Item (steht drauf!) --> ändere Category Postinggroup 
        if not VendorGlobal.Get(VendorNo) then
            exit;

        ItemGlobal.SetRange("Vendor No.", VendorNo);
        if ItemGlobal.FindSet() then
            repeat
                ItemCategoryGlobal.Get(ItemGlobal."Item Category Code");
                ItemCategoryGlobal.Validate("BET FN Rtl Con Def Gen Prod PG", InventoryLabelMgmt.GetHandelLbl());
                ItemCategoryGlobal.Validate("BET FN Rtl Con Def Inv Prod PG", InventoryLabelMgmt.GetInventoryPostingGrp1Tok());
                ItemCategoryGlobal.Modify(true);
            until ItemGlobal.Next() = 0;

        VendorGlobal."BET FN Retail Consignment Type" := VendorGlobal."BET FN Retail Consignment Type"::"Consignment (Inventory)"; //don't validate, cause of Fashion request, which asks for confirmation from microsoft confirm --> if not confirm than error quit; For customer setup you need it to run through
        VendorGlobal.Modify();

        CreateVendorConsgtCondition(BETFNVendorConsgtConditionGlobal, VendorNo, WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
        BETFNConsignmentMgtGlobal.UpateItemsAssignedConsignment(VendorGlobal, false);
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