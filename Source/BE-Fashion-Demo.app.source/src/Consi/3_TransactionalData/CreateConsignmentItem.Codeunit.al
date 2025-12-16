namespace BeTerna.Fashion.Demo.Consi;

using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Document;
using Microsoft.Sales.Posting;
using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Purchase;



codeunit 5240896 "Create Consignment Item"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Order Type" = rimd,
        tabledata "BET FN Vendor Consgt Condition" = RI,
        tabledata Item = R,
        tabledata "Item Category" = RM,
        tabledata "Sales Header" = RIMD,
        tabledata "Sales Line" = RIMD,
        tabledata Vendor = RM;

    var
        ItemGlobal: Record Item;
        BETFNOrderTypeGlobal: Record "BET FN Order Type";
        SalesHeaderGlobal: Record "Sales Header";
        SalesLineGlobal: Record "Sales Line";

        ReleaseSalesDocumentGlobal: Codeunit "Release Sales Document";
        SalesPostGlobal: Codeunit "Sales-Post";
        BETFNLibUtility: Codeunit "BET FN Lib. Utility";
        InventoryItems: Codeunit "Create Fashion Item";
        InventoryLocation: Codeunit "Create Fashion Location";
        InventorySeason: Codeunit "Create Season";
        CustomerModule: Codeunit "Create Fashion Customer";
        VendorModule: Codeunit "Create Vendor";
        VariantModule: Codeunit "Create Item Variant";
        ModItemCatPostModule: Codeunit "Mod Item Category Postinggrp";
        RecordRef: RecordRef;



    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        PostSalesOrderForItemPantsSlimRift()
    end;

    procedure PostSalesOrderForItemPantsSlimRift()
    begin
        ModItemCatPostModule.ModifyItemCategoryPostinggroup(VendorModule.CreateVendorEleganceGMBHPakistan());
        CreateSalesLine(CustomerModule.CreateCustomerFashionExpress(), InventoryItems.CreateItemPantsSlimRift());
    end;


    local procedure CreateSalesLine(CustomerNo: Code[20]; ItemNo: Code[20])
    begin
        CreateSalesOrder(SalesHeaderGlobal, CustomerNo, ItemNo, InventoryLocation.CreateLocationLeipzig(), CopyStr(VariantModule.CreateItemPantsSlimRiftVariant1().Code, 1, 10));
        ReleaseSalesDocumentGlobal.PerformManualRelease(SalesHeaderGlobal);

        SalesHeaderGlobal.Validate(Ship, true);
        SalesHeaderGlobal.Validate(Receive, true);
        SalesHeaderGlobal.Validate(Invoice, true);
        SalesHeaderGlobal.Modify(true);

        SalesPostGlobal.SetSuppressCommit(true);
        SalesPostGlobal.Run(SalesHeaderGlobal);
    end;

    local procedure CreateSalesOrder(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10])
    begin
        //Header
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader.Validate("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerCode);
        SalesHeader.Modify(true);
        BETFNOrderTypeGlobal.Reset();
        BETFNOrderTypeGlobal.SetRange(Type, BETFNOrderTypeGlobal.Type::Sale);
        BETFNOrderTypeGlobal.SetRange("Check Availability", false);
        BETFNOrderTypeGlobal.FindLast();
        SalesHeader."BET FN Order Type Variable" := BETFNOrderTypeGlobal.Code;
        SalesHeader.Validate("BET FN Order Season", InventorySeason.CreateSeasonSpringSummerInYear2024());
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Modify(true);

        //Line
        ItemGlobal.Get(ItemNo);
        SalesLineGlobal.Init();
        SalesLineGlobal.Validate("Document Type", SalesHeader."Document Type");
        SalesLineGlobal.Validate("Document No.", SalesHeader."No.");
        RecordRef.GetTable(SalesLineGlobal);
        SalesLineGlobal.Validate("Line No.", BETFNLibUtility.GetNewLineNo(RecordRef, SalesLineGlobal.FieldNo("Line No.")));
        SalesLineGlobal.Validate(Type, SalesLineGlobal.Type::Item);
        SalesLineGlobal.Validate("No.", ItemNo);
        SalesLineGlobal.Validate("Unit of Measure Code", ItemGlobal."Base Unit of Measure");
        SalesLineGlobal.Validate("Variant Code", VariantCode);
        SalesLineGlobal.Validate(Quantity, 10);
        SalesLineGlobal.Validate("Qty. to Ship", 10);
        SalesLineGlobal.Validate("Qty. to Invoice", 10);
        SalesLineGlobal.Insert(true);
    end;
}