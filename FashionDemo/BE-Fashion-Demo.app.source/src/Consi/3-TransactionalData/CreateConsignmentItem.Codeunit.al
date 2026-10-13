namespace BeTerna.Fashion.Demo.Consi;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Purchase;
using BeTerna.Fashion.Demo.Sales;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Sales.Posting;



codeunit 5241196 "Create Consignment Item"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Order Type" = r,
        tabledata Item = r,
        tabledata "Sales Header" = im,
        tabledata "Sales Invoice Header" = r,
        tabledata "Sales Invoice Line" = r,
        tabledata "Sales Line" = i;

    var
        ReleaseSalesDocumentGlobal: Codeunit "Release Sales Document";
        SalesPostGlobal: Codeunit "Sales-Post";
        LibraryUtility: Codeunit "Library - Utility";
        InventoryItems: Codeunit "Create Fashion Item";
        InventoryLocation: Codeunit "Create Fashion Location";
        InventorySeason: Codeunit "Create Season";
        CustomerModule: Codeunit "Create Fashion Customer";
        VendorModule: Codeunit "Create Vendor";
        VariantModule: Codeunit "Create Item Variant";
        ModItemCatPostModule: Codeunit "Mod Item Category Postinggrp";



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
    var
        SalesHeader: Record "Sales Header";
        VariantCode: Code[10];
    begin
        VariantCode := CopyStr(VariantModule.CreateItemPantsSlimRiftVariant1().Code, 1, 10);
        if ExistsPostedConsignmentScenario(CustomerNo, ItemNo, VariantCode) then
            exit;

        CreateSalesOrder(SalesHeader, CustomerNo, ItemNo, InventoryLocation.CreateLocationLeipzig(), VariantCode);
        ReleaseSalesDocumentGlobal.PerformManualRelease(SalesHeader);

        SalesHeader.Validate(Ship, true);
        SalesHeader.Validate(Receive, true);
        SalesHeader.Validate(Invoice, true);
        SalesHeader.Modify(true);

        SalesPostGlobal.SetSuppressCommit(true);
        SalesPostGlobal.Run(SalesHeader);
    end;

    local procedure ExistsPostedConsignmentScenario(CustomerNo: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]): Boolean
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        SalesInvoiceHeader.SetRange("Sell-to Customer No.", CustomerNo);
        SalesInvoiceHeader.SetLoadFields("No.");
        if not SalesInvoiceHeader.FindSet() then
            exit(false);

        repeat
            SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
            SalesInvoiceLine.SetRange(Type, SalesInvoiceLine.Type::Item);
            SalesInvoiceLine.SetRange("No.", ItemNo);
            SalesInvoiceLine.SetRange("Variant Code", VariantCode);
            if not SalesInvoiceLine.IsEmpty() then
                exit(true);
            SalesInvoiceLine.Reset();
        until SalesInvoiceHeader.Next() = 0;

        exit(false);
    end;

    local procedure CreateSalesOrder(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10])
    var
        BETFNOrderType: Record "BET FN Order Type";
        Item: Record Item;
        SalesLine: Record "Sales Line";
        RecordRef: RecordRef;
    begin
        //Header
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader.Validate("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerCode);
        SalesHeader.Modify(true);
        BETFNOrderType.Reset();
        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Sale);
        BETFNOrderType.SetRange("Check Availability", false);
        BETFNOrderType.SetLoadFields("Code");
        if not BETFNOrderType.FindLast() then
            exit;
        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader.Validate("BET FN Order Season", InventorySeason.CreateSeasonSpringSummerInYear2024());
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Modify(true);

        //Line
        Item.SetLoadFields("Base Unit of Measure");
        if not Item.Get(ItemNo) then
            exit;
        SalesLine.Init();
        SalesLine.Validate("Document Type", SalesHeader."Document Type");
        SalesLine.Validate("Document No.", SalesHeader."No.");
        RecordRef.GetTable(SalesLine);
        SalesLine.Validate("Line No.", LibraryUtility.GetNewLineNo(RecordRef, SalesLine.FieldNo("Line No.")));
        SalesLine.Validate(Type, SalesLine.Type::Item);
        SalesLine.Validate("No.", ItemNo);
        SalesLine.Validate("Unit of Measure Code", Item."Base Unit of Measure");
        SalesLine.Validate("Variant Code", VariantCode);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Validate("Qty. to Ship", 10);
        SalesLine.Validate("Qty. to Invoice", 10);
        SalesLine.Insert(true);
    end;
}
