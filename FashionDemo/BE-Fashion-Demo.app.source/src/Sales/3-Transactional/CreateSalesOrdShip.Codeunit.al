namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.Shipping;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Journal;
using Microsoft.Warehouse.Request;

codeunit 5240952 "Create Sales Ord & Ship"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Order Type" = r,
        tabledata Location = r,
        tabledata "Sales Header" = rim,
        tabledata "Sales Line" = ri,
        tabledata "Shipping Agent" = ri,
        tabledata "Warehouse Activity Header" = rm,
        tabledata "Warehouse Activity Line" = r,
        tabledata "Warehouse Shipment Header" = rm,
        tabledata "Warehouse Shipment Line" = rm;

    var
        // Codeunit variables
        LibraryUtility: Codeunit "Library - Utility";
        WhseActivityRegister: Codeunit "Whse.-Activity-Register";
        WMSManagement: Codeunit "WMS Management";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        CustomerModule: Codeunit "Create Fashion Customer";
        VariantModule: Codeunit "Create Item Variant";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        SalesModule: Codeunit "Sales Labels";
        FashionItem: Codeunit "Create Fashion Item";
        SeasonModule: Codeunit "Create Season";
        LocationModule: Codeunit "Create Fashion Location";

    trigger OnRun() //TODO To Adress einbauen
    begin
        CreateSalesOrderShipment_SkirtSapporo113for10400();
        CreateSalesOrderShipment_PantsSlimRift112for10200();
        CreateSalesOrderShipment_SkirtSapporo113for10400_Loc03();
        CreateSalesOrderShipment_PantsSlimRift112for10200_Loc03();
    end;

    //Create Salesorder Shipment with Item for Customer
    procedure CreateSalesOrderShipment_SkirtSapporo113for10400()
    begin
        CreateSalesOrderWithShipmentForItemAndCustomer(FashionItem.CreateItemSkirtSapporoCrest(), CustomerModule.CreateCustomerSportSphereGmbH(), CopyStr(VariantModule.CreateItemSkirtSapporoCrestVariant100().Code, 1, 10));
    end;

    procedure CreateSalesOrderShipment_PantsSlimRift112for10200()
    begin
        CreateSalesOrderWithShipmentForItemAndCustomer(FashionItem.CreateItemPantsSlimRift(), CustomerModule.CreateCustomerTrendyWaysGmbH(), CopyStr(VariantModule.CreateItemPantsSlimRiftVariant100().Code, 1, 10));
    end;

    procedure CreateSalesOrderShipment_SkirtSapporo113for10400_Loc03()
    begin
        CreateSalesOrderWithShipmentForItemAndCustomerAndLocation(FashionItem.CreateItemSkirtSapporoCrest(), CustomerModule.CreateCustomerSportSphereGmbH(), CopyStr(VariantModule.CreateItemSkirtSapporoCrestVariant100().Code, 1, 10), LocationModule.CreateLocationCentralWarehouseBinManaged());
    end;

    procedure CreateSalesOrderShipment_PantsSlimRift112for10200_Loc03()
    begin
        CreateSalesOrderWithShipmentForItemAndCustomerAndLocation(FashionItem.CreateItemPantsSlimRift(), CustomerModule.CreateCustomerTrendyWaysGmbH(), CopyStr(VariantModule.CreateItemPantsSlimRiftVariant100().Code, 1, 10), LocationModule.CreateLocationCentralWarehouseBinManaged());
    end;

    local procedure CreateSalesOrderWithShipmentForItemAndCustomer(ItemNo: Code[20]; CustomerCode: Code[20]; VariantCode: Code[10])
    begin
        CreateSalesOrderWithShipmentForItemAndCustomerAndLocation(ItemNo, CustomerCode, VariantCode, LocationModule.CreateLocationCentralWarehouseWholesale());
    end;

    local procedure CreateSalesOrderWithShipmentForItemAndCustomerAndLocation(ItemNo: Code[20]; CustomerCode: Code[20]; VariantCode: Code[10]; LocationCode: Code[10])
    var
        SalesHeader: Record "Sales Header";
        Location: Record Location;
    begin
        if ExistsSalesOrderForScenario(CustomerCode, ItemNo, VariantCode, LocationCode) then
            exit;

        Location.Reset();
        Location.SetRange(Code, LocationCode);
        Location.SetLoadFields("Code");
        if Location.FindFirst() then begin
            if not HasAvailableInventory(Location.Code, ItemNo, VariantCode) then
                exit;

            Clear(SalesHeader);
            CreatesSalesOrderWithShipmentForFullWMSLocation(SalesHeader, ItemNo, Location.Code, CustomerCode, VariantCode);
        end;
    end;

    local procedure HasAvailableInventory(LocationCode: Code[10]; ItemNo: Code[20]; VariantCode: Code[10]): Boolean
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.SetRange("Location Code", LocationCode);
        ItemLedgerEntry.SetRange("Item No.", ItemNo);
        ItemLedgerEntry.SetRange("Variant Code", VariantCode);
        ItemLedgerEntry.CalcSums(Quantity);

        exit(ItemLedgerEntry.Quantity > 0);
    end;

    local procedure ExistsSalesOrderForScenario(CustomerCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]): Boolean
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("Sell-to Customer No.", CustomerCode);
        SalesHeader.SetRange("Location Code", LocationCode);
        SalesHeader.SetLoadFields("No.");
        if not SalesHeader.FindSet() then
            exit(false);

        repeat
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.SetRange(Type, SalesLine.Type::Item);
            SalesLine.SetRange("No.", ItemNo);
            SalesLine.SetRange("Variant Code", VariantCode);
            if not SalesLine.IsEmpty() then
                exit(true);
            SalesLine.Reset();
        until SalesHeader.Next() = 0;

        exit(false);
    end;

    local procedure CreatesSalesOrderWithShipmentForFullWMSLocation(var SalesHeader: Record "Sales Header"; ItemNo: Code[20]; LocationCode: Code[10]; CustomerCode: Code[20]; VariantCode: Code[10])
    var
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
        PickCreated: Boolean;
    begin
        //Create warehouse shipment 
        CreateSalesOrder(SalesHeader, CustomerCode, ItemNo, LocationCode, VariantCode);
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);
        GetSourceDocOutbound.CreateFromSalesOrderHideDialog(SalesHeader);

        //Ensure there is quantity to pick before creating the pick document.
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);

        //Create and register pick
        PickCreated := CreatePick(SalesHeader."No.");
        if not PickCreated then
            exit;

        RegisterWarehouseActivity(SalesHeader."No.", Enum::"Warehouse Activity Type"::Pick);

        //Post whse shipment
        ShipWarehouseDocument(SalesHeader."No.", false);
    end;

    local procedure CreateSalesOrder(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10])
    var
        BETFNOrderType: Record "BET FN Order Type";
        SalesLine: Record "Sales Line";
        RecordRef: RecordRef;
    begin
        //Header
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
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
        SalesHeader."BET FN Order Season" := SeasonModule.CreateSeasonSpringSummerInYear2024();
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Modify(true);

        //Line
        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        RecordRef.GetTable(SalesLine);
        SalesLine."Line No." := LibraryUtility.GetNewLineNo(RecordRef, SalesLine.FieldNo("Line No."));
        SalesLine.Validate(Type, SalesLine.Type::Item);
        SalesLine.Validate("No.", ItemNo);
        SalesLine.Validate("Variant Code", VariantCode);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Insert(true);
    end;

    local procedure FindWhseShipmentNo(WarehouseActivitySourceDocument: Enum "Warehouse Activity Source Document"; SourceNo: Code[20]): Code[20]
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.SetRange("Source Document", WarehouseActivitySourceDocument);
        WarehouseShipmentLine.SetRange("Source No.", SourceNo);
        WarehouseShipmentLine.SetLoadFields("No.");
        if not WarehouseShipmentLine.FindFirst() then
            exit;
        exit(WarehouseShipmentLine."No.");
    end;

    local procedure CreatePick(SourceNo: Code[20]): Boolean
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        ShipmentNo: Code[20];
    begin
        ShipmentNo := FindWhseShipmentNo(Enum::"Warehouse Activity Source Document"::"Sales Order", SourceNo);
        if ShipmentNo = '' then
            exit(false);

        if not WarehouseShipmentHeader.Get(ShipmentNo) then
            exit(false);

        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.SetFilter("Qty. to Ship", '>0');
        if not WarehouseShipmentLine.FindFirst() then
            exit(false);

        if WarehouseShipmentHeader.Status = WarehouseShipmentHeader.Status::Open then
            WhseShipmentRelease.Release(WarehouseShipmentHeader);

        WarehouseShipmentLine.SetHideValidationDialog(true);
        WarehouseShipmentLine.CreatePickDoc(WarehouseShipmentLine, WarehouseShipmentHeader);

        exit(true);
    end;

    local procedure RegisterWarehouseActivity(SourceNo: Code[20]; WarehouseActivityType: Enum "Warehouse Activity Type")
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine.SetRange("Source No.", SourceNo);
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityType);
        if not WarehouseActivityLine.FindFirst() then
            exit;

        WarehouseActivityHeader.SetRange(Type, WarehouseActivityType);
        WarehouseActivityHeader.SetRange("No.", WarehouseActivityLine."No.");
        if not WarehouseActivityHeader.FindFirst() then
            exit;

        WarehouseActivityHeader."Registering No. Series" := SalesModule.GetLogTok();
        WarehouseActivityHeader.Modify(false);

        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        if not WarehouseActivityLine.FindFirst() then
            exit;

        WMSManagement.CheckBalanceQtyToHandle(WarehouseActivityLine);
        WhseActivityRegister.Run(WarehouseActivityLine);
    end;

    local procedure FillQtyToShipInWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);

        if not WarehouseShipmentLine.FindSet() then
            exit;

        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", 2);
            WarehouseShipmentLine.Modify(false);
        until WarehouseShipmentLine.Next() = 0;
    end;

    local procedure ShipWarehouseDocument(DocumentNo: Code[20]; CreateInvoice_P: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if not WarehouseShipmentLine.FindFirst() then
            exit;

        CreateShippingAgent(ShippingAgent);
        if not WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.") then
            exit;
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify(false);

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);
    end;

    local procedure CreateShippingAgent(var ShippingAgent: Record "Shipping Agent")
    var
        DemoShippingAgentCodeTok: Label 'FDEMO', Locked = true;
    begin
        if ShippingAgent.Get(DemoShippingAgentCodeTok) then
            exit;

        ShippingAgent.Init();
        ShippingAgent.Validate(Code, DemoShippingAgentCodeTok);
        ShippingAgent."BET FN Resource No" := LabelMgmt.GetFreightLbl();
        ShippingAgent.Insert(true);
    end;
}
