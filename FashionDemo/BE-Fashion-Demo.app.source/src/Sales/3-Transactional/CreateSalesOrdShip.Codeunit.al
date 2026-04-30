namespace BeTerna.Fashion.Demo.Sales;

using Microsoft.Sales.Document;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Request;
using Microsoft.Warehouse.Journal;
using Microsoft.Foundation.Shipping;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240952 "Create Sales Ord & Ship"
{
    Access = Internal;
    Permissions =
                    tabledata "Warehouse Shipment Header" = rimd,
                    tabledata "Warehouse Shipment Line" = rimd,
                    tabledata "Warehouse Activity Header" = rimd,
                    tabledata "Warehouse Activity Line" = rimd,
                    tabledata Location = r,
                    tabledata "Shipping Agent" = rimd,
                    tabledata "BET FN Order Type" = r,
                    tabledata "Sales Header" = rimd,
                    tabledata "Sales Line" = rimd;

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
    end;

    //Create Salesorder Shipment with Item for Customer
    procedure CreateSalesOrderShipment_SkirtSapporo113for10400()
    begin
        CreateSalesOrderWithShipmentForItemAndCustomer(FashionItem.CreateItemSkirtSapporoCrest(), CustomerModule.CreateCustomerSportSphereGmbH(), CopyStr(VariantModule.CreateItemSkirtSapporoCrestVariant113().Code, 1, 10));
    end;

    procedure CreateSalesOrderShipment_PantsSlimRift112for10200()
    begin
        CreateSalesOrderWithShipmentForItemAndCustomer(FashionItem.CreateItemPantsSlimRift(), CustomerModule.CreateCustomerTrendyWaysGmbH(), CopyStr(VariantModule.CreateItemPantsSlimRiftVariant112().Code, 1, 10));
    end;

    local procedure CreateSalesOrderWithShipmentForItemAndCustomer(ItemNo: Code[20]; CustomerCode: Code[20]; VariantCode: Code[10])
    var
        SalesHeader: Record "Sales Header";
        Location: Record Location;
    begin
        if ExistsSalesOrderForScenario(CustomerCode, ItemNo, VariantCode) then
            exit;

        Location.Reset();
        Location.SetRange(Code, LocationModule.CreateLocationCentralWarehouseWholesale());
        if Location.FindFirst() then begin
            Clear(SalesHeader);
            CreatesSalesOrderWithShipmentForFullWMSLocation(SalesHeader, ItemNo, Location.Code, CustomerCode, VariantCode);
        end;
    end;

    local procedure ExistsSalesOrderForScenario(CustomerCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]): Boolean
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("Sell-to Customer No.", CustomerCode);
        if not SalesHeader.FindSet() then
            exit(false);

        repeat
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.SetRange(Type, SalesLine.Type::Item);
            SalesLine.SetRange("No.", ItemNo);
            SalesLine.SetRange("Variant Code", VariantCode);
            if SalesLine.FindFirst() then
                exit(true);
            SalesLine.Reset();
        until SalesHeader.Next() = 0;

        exit(false);
    end;

    local procedure CreatesSalesOrderWithShipmentForFullWMSLocation(var SalesHeader: Record "Sales Header"; ItemNo: Code[20]; LocationCode: Code[10]; CustomerCode: Code[20]; VariantCode: Code[10])
    var
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
    begin
        //Create warehouse shipment 
        CreateSalesOrder(SalesHeader, CustomerCode, ItemNo, LocationCode, VariantCode);
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);
        GetSourceDocOutbound.CreateFromSalesOrderHideDialog(SalesHeader);

        //Create and register pick
        CreatePick(SalesHeader."No.");
        RegisterWarehouseActivity(SalesHeader."No.", Enum::"Warehouse Activity Type"::Pick);

        //Post whse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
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
        BETFNOrderType.FindLast();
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
        if not WarehouseShipmentLine.FindFirst() then
            exit;
        exit(WarehouseShipmentLine."No.");
    end;

    local procedure CreatePick(SourceNo: Code[20])
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        ShipmentNo: Code[20];
    begin
        ShipmentNo := FindWhseShipmentNo(Enum::"Warehouse Activity Source Document"::"Sales Order", SourceNo);
        if ShipmentNo = '' then
            exit;

        if not WarehouseShipmentHeader.Get(ShipmentNo) then
            exit;

        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        if not WarehouseShipmentLine.FindFirst() then
            exit;

        if WarehouseShipmentHeader.Status = WarehouseShipmentHeader.Status::Open then
            WhseShipmentRelease.Release(WarehouseShipmentHeader);

        WarehouseShipmentLine.SetHideValidationDialog(true);
        WarehouseShipmentLine.CreatePickDoc(WarehouseShipmentLine, WarehouseShipmentHeader);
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
        WarehouseActivityHeader.Modify();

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
            WarehouseShipmentLine.Modify();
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
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);
    end;

    local procedure CreateShippingAgent(var ShippingAgent: Record "Shipping Agent")
    var
        DemoShippingAgentCodeLbl: Label 'FDEMO', Locked = true;
    begin
        if ShippingAgent.Get(DemoShippingAgentCodeLbl) then
            exit;

        ShippingAgent.Init();
        ShippingAgent.Validate(Code, DemoShippingAgentCodeLbl);
        ShippingAgent."BET FN Resource No" := LabelMgmt.GetFreightLbl();
        ShippingAgent.Insert(true);
    end;
}