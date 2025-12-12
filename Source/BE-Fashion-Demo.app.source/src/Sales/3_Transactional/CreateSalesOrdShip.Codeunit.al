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
        // Record variables
        SalesHeaderGlobal: Record "Sales Header";
        LocationGlobal: Record Location;
        WarehouseShipmentHeaderGlobal: Record "Warehouse Shipment Header";
        WarehouseShipmentLineGlobal: Record "Warehouse Shipment Line";
        WarehouseActivityLineGlobal: Record "Warehouse Activity Line";
        SalesLineGlobal: Record "Sales Line";
        BETFNOrderTypeGlobal: Record "BET FN Order Type";
        ShippingAgentGlobal: Record "Shipping Agent";
        WarehouseActivityHeaderGlobal: Record "Warehouse Activity Header";

        // Codeunit variables
        BETFNLibUtility: Codeunit "BET FN Lib. Utility";
        WhseActivityRegister: Codeunit "Whse.-Activity-Register";
        WMSManagement: Codeunit "WMS Management";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        CustomerModule: Codeunit "Create Fashion Customer";
        VariantModule: Codeunit "Create Item Variant";
        LabelMgmt: Codeunit "Inventory Label Mgmt";
        SalesModule: Codeunit "Sales Labels";
        FashionItem: Codeunit "Create Fashion Item";
        SeasonModule: Codeunit "Create Season";
        LocationModule: Codeunit "Create Fashion Location";

        // Function variables
        RecordRef: RecordRef;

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
    begin
        LocationGlobal.Reset();
        LocationGlobal.SetRange(Code, LocationModule.CreateLocationCentralWarehouseWholesale());
        if LocationGlobal.FindFirst() then begin
            Clear(SalesHeaderGlobal);
            CreatesSalesOrderWithShipmentForFullWMSLocation(SalesHeaderGlobal, ItemNo, LocationGlobal.Code, CustomerCode, VariantCode);
        end;
    end;

    local procedure CreatesSalesOrderWithShipmentForFullWMSLocation(var SalesHeader: Record "Sales Header"; ItemNo: Code[20]; LocationCode: Code[10]; CustomerCode: Code[20]; VariantCode: Code[10])
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
    begin
        //Create warehouse shipment 
        CreateSalesOrder(SalesHeader, CustomerCode, ItemNo, LocationCode, VariantCode);
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);
        GetSourceDocOutbound.CreateFromSalesOrderHideDialog(SalesHeader);

        if not WarehouseShipmentLine.Get(FindWhseShipmentNo(WarehouseShipmentLine."Source Document"::"Sales Order", SalesHeader."No.")) then
            exit;

        //Create and register pick
        CreatePick(WarehouseShipmentHeader);
        RegisterWarehouseActivity(SalesHeader."No.", WarehouseActivityLine."Activity Type"::Pick);

        //Post whse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", false);
    end;

    local procedure CreateSalesOrder(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10])
    var
    begin
        //Header
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerCode);
        SalesHeader.Modify(true);
        BETFNOrderTypeGlobal.Reset();
        BETFNOrderTypeGlobal.SetRange(Type, BETFNOrderTypeGlobal.Type::Sale);
        BETFNOrderTypeGlobal.SetRange("Check Availability", false);
        BETFNOrderTypeGlobal.FindLast();
        SalesHeader."BET FN Order Type Variable" := BETFNOrderTypeGlobal.Code;
        SalesHeader."BET FN Order Season" := SeasonModule.CreateSeasonSpringSummerInYear2024();
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Modify(true);

        //Line
        SalesLineGlobal.Init();
        SalesLineGlobal."Document Type" := SalesHeader."Document Type";
        SalesLineGlobal."Document No." := SalesHeader."No.";
        RecordRef.GetTable(SalesLineGlobal);
        SalesLineGlobal."Line No." := BETFNLibUtility.GetNewLineNo(RecordRef, SalesLineGlobal.FieldNo("Line No."));
        SalesLineGlobal.Validate(Type, SalesLineGlobal.Type::Item);
        SalesLineGlobal.Validate("No.", ItemNo);
        SalesLineGlobal.Validate("Variant Code", VariantCode);
        SalesLineGlobal.Validate(Quantity, 10);
        SalesLineGlobal.Insert(true);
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

    local procedure CreatePick(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
        WarehouseShipmentLineGlobal.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLineGlobal.FindFirst();
        if WarehouseShipmentHeader.Status = WarehouseShipmentHeader.Status::Open then
            WhseShipmentRelease.Release(WarehouseShipmentHeader);
        WarehouseShipmentLineGlobal.SetHideValidationDialog(true);
        WarehouseShipmentLineGlobal.CreatePickDoc(WarehouseShipmentLineGlobal, WarehouseShipmentHeader);
    end;

    local procedure RegisterWarehouseActivity(SourceNo: Code[20]; WarehouseActivityType: Enum "Warehouse Activity Type")
    begin
        Clear(WarehouseActivityLineGlobal);
        WarehouseActivityLineGlobal.Reset();
        WarehouseActivityLineGlobal.SetRange("Source No.", SourceNo);
        WarehouseActivityLineGlobal.SetRange("Activity Type", WarehouseActivityType);
        WarehouseActivityLineGlobal.FindFirst();

        Clear(WarehouseActivityHeaderGlobal);
        WarehouseActivityHeaderGlobal.Reset();
        WarehouseActivityHeaderGlobal.SetRange(Type, WarehouseActivityType);
        WarehouseActivityHeaderGlobal.SetRange("No.", WarehouseActivityLineGlobal."No.");
        WarehouseActivityHeaderGlobal.FindFirst();
        WarehouseActivityHeaderGlobal."Registering No. Series" := SalesModule.GetLogTok();
        WarehouseActivityHeaderGlobal.Modify();

        Clear(WarehouseActivityLineGlobal);
        WarehouseActivityLineGlobal.Reset();
        WarehouseActivityLineGlobal.SetRange("Activity Type", WarehouseActivityHeaderGlobal.Type);
        WarehouseActivityLineGlobal.SetRange("No.", WarehouseActivityHeaderGlobal."No.");
        WarehouseActivityLineGlobal.FindFirst();
        WMSManagement.CheckBalanceQtyToHandle(WarehouseActivityLineGlobal);
        WhseActivityRegister.Run(WarehouseActivityLineGlobal);
    end;

    local procedure FillQtyToShipInWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer)
    begin
        WarehouseShipmentLineGlobal.Reset();
        WarehouseShipmentLineGlobal.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLineGlobal.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLineGlobal.FindSet();
        repeat
            WarehouseShipmentLineGlobal.Validate("Qty. to Ship", 2);
            WarehouseShipmentLineGlobal.Modify();
        until WarehouseShipmentLineGlobal.Next() = 0;
    end;

    local procedure ShipWarehouseDocument(DocumentNo: Code[20]; CreateInvoice_P: Boolean)
    begin
        WarehouseShipmentLineGlobal.SetRange("Source No.", DocumentNo);
        WarehouseShipmentLineGlobal.FindFirst();

        CreateShippingAgent(ShippingAgentGlobal);
        WarehouseShipmentHeaderGlobal.Get(WarehouseShipmentLineGlobal."No.");
        WarehouseShipmentHeaderGlobal.Validate("Shipping Agent Code", ShippingAgentGlobal.Code);
        WarehouseShipmentHeaderGlobal.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeaderGlobal);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLineGlobal);
    end;

    local procedure CreateShippingAgent(var ShippingAgent: Record "Shipping Agent")
    begin
        ShippingAgent.Init();
        ShippingAgent.Validate(Code, BETFNLibUtility.GenerateRandomCode(ShippingAgent.FieldNo(Code), Database::"Shipping Agent"));
        ShippingAgent."BET FN Resource No" := LabelMgmt.GetFreightLbl();
        ShippingAgent.Insert(true);
    end;
}