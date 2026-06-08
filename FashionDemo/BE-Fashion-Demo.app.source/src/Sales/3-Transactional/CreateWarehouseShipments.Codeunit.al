namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Foundation.Shipping;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Request;

codeunit 5399199 "Create Warehouse Shipments"
{
    Access = Internal;

    Permissions =
        tabledata Location = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Line" = r,
        tabledata "Shipping Agent" = ri,
        tabledata "Warehouse Shipment Header" = rm,
        tabledata "Warehouse Shipment Line" = rm;

    var
        CustomerModule: Codeunit "Create Fashion Customer";
        FashionItem: Codeunit "Create Fashion Item";
        VariantModule: Codeunit "Create Item Variant";
        LabelMgmt: Codeunit "Inventory General Label Mgmt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";

    trigger OnRun()
    begin
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerFashionExpress(), FashionItem.CreateItemPantsSlimRift(), CopyStr(VariantModule.CreateItemPantsSlimRiftVariant100().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerActiveChicKG(), FashionItem.CreateItemSkirtAlinaMirage(), CopyStr(VariantModule.CreateItemSkirtAlinaMirageVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerTrendyWaysGmbH(), FashionItem.CreateItemBlousePeruVerve(), CopyStr(VariantModule.CreateItemBlousePeruVerveVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerFashionExpress(), FashionItem.CreateItemJeggingsSlimFitEnigma(), CopyStr(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerSportSphereGmbH(), FashionItem.CreateItemSkirtSapporoCrest(), CopyStr(VariantModule.CreateItemSkirtSapporoCrestVariant100().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerChicTrendsLtd(), FashionItem.CreateItemTshirtShirtRift(), CopyStr(VariantModule.CreateItemTshirtShirtRiftVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerActiveChicKG(), FashionItem.CreateItemHikingBootCrimson(), CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerTrendyWaysGmbH(), FashionItem.CreateItemBodyZest(), CopyStr(VariantModule.CreateItemBodyZestVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerSportSphereGmbH(), FashionItem.CreateItemCupBraPetal(), CopyStr(VariantModule.CreateItemCupBraPetalVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerChicTrendsLtd(), FashionItem.CreateItemSatinLook20Vervo(), CopyStr(VariantModule.CreateItemSatinLook20VervoVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerFashionExpress(), FashionItem.CreateItemBodyZest(), CopyStr(VariantModule.CreateItemBodyZestVariant12().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerFashionHub(), FashionItem.CreateItemVestRadiant(), CopyStr(VariantModule.CreateItemVestRadiantVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerUrbanLifestyle(), FashionItem.CreateItemJacketNoir(), CopyStr(VariantModule.CreateItemJacketNoirVariant1().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerFashionHub(), FashionItem.CreateItemCupBraPetal(), CopyStr(VariantModule.CreateItemCupBraPetalVariant104().Code, 1, 10));
        CreateWarehouseShipmentForScenario(CustomerModule.CreateCustomerUrbanLifestyle(), FashionItem.CreateItemPantQuasar(), CopyStr(VariantModule.CreateItemPantQuasarVariant11().Code, 1, 10));
    end;

    local procedure CreateWarehouseShipmentForScenario(CustomerCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10])
    var
        SalesHeader: Record "Sales Header";
    begin
        if not FindSalesOrderForScenario(SalesHeader, CustomerCode, ItemNo, VariantCode) then
            exit;

        if HasWarehouseShipmentLines(SalesHeader."No.") then
            exit;

        SalesHeader.SetHideValidationDialog(true);
        GetSourceDocOutbound.CreateFromSalesOrderHideDialog(SalesHeader);
        PrepareWarehouseShipment(SalesHeader."No.");
    end;

    local procedure FindSalesOrderForScenario(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; VariantCode: Code[10]): Boolean
    var
        SalesLine: Record "Sales Line";
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange(Status, SalesHeader.Status::Released);
        SalesHeader.SetRange("Sell-to Customer No.", CustomerCode);
        SalesHeader.SetLoadFields("No.");
        if not SalesHeader.FindSet() then
            exit(false);

        repeat
            SalesLine.Reset();
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.SetRange(Type, SalesLine.Type::Item);
            SalesLine.SetRange("No.", ItemNo);
            SalesLine.SetRange("Variant Code", VariantCode);
            if not SalesLine.IsEmpty() then
                exit(true);
        until SalesHeader.Next() = 0;

        exit(false);
    end;

    local procedure HasWarehouseShipmentLines(SourceNo: Code[20]): Boolean
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", SourceNo);
        exit(not WarehouseShipmentLine.IsEmpty());
    end;

    local procedure PrepareWarehouseShipment(SourceNo: Code[20])
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        ShipmentNo: Code[20];
    begin
        ShipmentNo := FindWhseShipmentNo(SourceNo);
        if ShipmentNo = '' then
            exit;

        if not WarehouseShipmentHeader.Get(ShipmentNo) then
            exit;

        CreateShippingAgent(ShippingAgent);
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify(false);

        FillQtyToShipInWarehouseDocument(SourceNo);

        if WarehouseShipmentHeader.Status = WarehouseShipmentHeader.Status::Open then
            WhseShipmentRelease.Release(WarehouseShipmentHeader);
    end;

    local procedure FillQtyToShipInWarehouseDocument(SourceNo: Code[20])
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        QtyToShip: Decimal;
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", SourceNo);
        if not WarehouseShipmentLine.FindSet() then
            exit;

        repeat
            QtyToShip := CalculateQtyToShip(WarehouseShipmentLine);

            if WarehouseShipmentLine."Qty. to Ship" <> QtyToShip then begin
                WarehouseShipmentLine.Validate("Qty. to Ship", QtyToShip);
                WarehouseShipmentLine.Modify(false);
            end;
        until WarehouseShipmentLine.Next() = 0;
    end;

    local procedure CalculateQtyToShip(WarehouseShipmentLine: Record "Warehouse Shipment Line"): Decimal
    var
        QtyToShip: Decimal;
    begin
        QtyToShip := WarehouseShipmentLine."Qty. Outstanding";

        if IsPickRequired(WarehouseShipmentLine."Location Code") then
            QtyToShip := WarehouseShipmentLine."Qty. Picked";

        if QtyToShip > WarehouseShipmentLine."Qty. Outstanding" then
            QtyToShip := WarehouseShipmentLine."Qty. Outstanding";
        if QtyToShip < 0 then
            QtyToShip := 0;

        exit(QtyToShip);
    end;

    local procedure IsPickRequired(LocationCode: Code[10]): Boolean
    var
        Location: Record Location;
    begin
        Location.SetLoadFields("Require Pick");
        if not Location.Get(LocationCode) then
            exit(false);

        exit(Location."Require Pick");
    end;

    local procedure FindWhseShipmentNo(SourceNo: Code[20]): Code[20]
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", SourceNo);
        WarehouseShipmentLine.SetLoadFields("No.");
        if not WarehouseShipmentLine.FindFirst() then
            exit;

        exit(WarehouseShipmentLine."No.");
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