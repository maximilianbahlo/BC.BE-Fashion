#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594487 "BET FD Create Sales Ord & Ship"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateSalesOrdersWithShipments();
    end;

    var
        BETFDLibUtility: Codeunit "BET FD Lib. Utility";


    /// <summary>
    /// Creates sales orders and posts the warehouse shipments
    /// </summary>
    local procedure CreateSalesOrdersWithShipments()
    begin
        CreateSalesOrderWithShipmentForItemAndCustomer('101-0053', '10400', '113');
        CreateSalesOrderWithShipmentForItemAndCustomer('0015018', '10200', '112');
    end;

    /// <summary>
    /// Creates Sales Order with Shipment for Item and Customer
    /// </summary>
    /// <param name="ItemNo"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="VariantCode"></param>
    local procedure CreateSalesOrderWithShipmentForItemAndCustomer(ItemNo: Code[20]; CustomerCode: Code[20]; VariantCode: Code[10])
    var
        SalesHeader: Record "Sales Header";
        Location: Record Location;
    begin
        Location.Reset();
        Location.SetRange(Code, '01');
        if Location.FindFirst() then begin
            Clear(SalesHeader);
            CreatesSalesOrderWithShipmentForFullWMSLocation(SalesHeader, ItemNo, Location.Code, CustomerCode, VariantCode);
        end;
    end;

    /// <summary>
    /// Creates Sales Order with Shipment for full WMS location
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="ItemNo"></param>
    /// <param name="LocationCode"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="VariantCode"></param>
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
        WarehouseShipmentHeader.Get(FindWhseShipmentNo(WarehouseShipmentLine."Source Document"::"Sales Order", SalesHeader."No."));

        //Create and register pick
        CreatePick(WarehouseShipmentHeader);
        RegisterWarehouseActivity(SalesHeader."No.", WarehouseActivityLine."Activity Type"::Pick);

        //Post whse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", false);
    end;

    /// <summary>
    /// Creates fashion Sales Order
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VariantCode"></param>
    local procedure CreateSalesOrder(var SalesHeader: Record "Sales Header"; CustomerCode: Code[20]; ItemNo: Code[20]; LocationCode: Code[10]; VariantCode: Code[10])
    var
        SalesLine: Record "Sales Line";
        BETFNOrderType: Record "BET FN Order Type";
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
        SalesHeader."BET FN Order Season" := '24/1';
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Modify(true);

        //Line
        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        RecordRef.GetTable(SalesLine);
        SalesLine."Line No." := BETFDLibUtility.GetNewLineNo(RecordRef, SalesLine.FieldNo("Line No."));
        SalesLine.Validate(Type, SalesLine.Type::Item);
        SalesLine.Validate("No.", ItemNo);
        SalesLine.Validate("Variant Code", VariantCode);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Insert(true);
    end;

    /// <summary>
    /// Finds Warehouse Shipment No
    /// </summary>
    /// <param name="WarehouseActivitySourceDocument"></param>
    /// <param name="SourceNo"></param>
    /// <returns></returns>
    local procedure FindWhseShipmentNo(WarehouseActivitySourceDocument: Enum "Warehouse Activity Source Document"; SourceNo: Code[20]): Code[20]
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.SetRange("Source Document", WarehouseActivitySourceDocument);
        WarehouseShipmentLine.SetRange("Source No.", SourceNo);
        WarehouseShipmentLine.FindFirst();
        exit(WarehouseShipmentLine."No.");
    end;

    /// <summary>
    /// Creates Pick
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    local procedure CreatePick(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindFirst();
        if WarehouseShipmentHeader.Status = WarehouseShipmentHeader.Status::Open then
            WhseShipmentRelease.Release(WarehouseShipmentHeader);
        WarehouseShipmentLine.SetHideValidationDialog(true);
        WarehouseShipmentLine.CreatePickDoc(WarehouseShipmentLine, WarehouseShipmentHeader);
    end;


    /// <summary>
    /// Registers Warehouse Activity
    /// </summary>
    /// <param name="SourceNo"></param>
    /// <param name="WarehouseActivityType"></param>
    local procedure RegisterWarehouseActivity(SourceNo: Code[20]; WarehouseActivityType: Enum "Warehouse Activity Type")
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WhseActivityRegister: Codeunit "Whse.-Activity-Register";
        WMSManagement: Codeunit "WMS Management";
    begin
        Clear(WarehouseActivityLine);
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Source No.", SourceNo);
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityType);
        WarehouseActivityLine.FindFirst();

        Clear(WarehouseActivityHeader);
        WarehouseActivityHeader.Reset();
        WarehouseActivityHeader.SetRange(Type, WarehouseActivityType);
        WarehouseActivityHeader.SetRange("No.", WarehouseActivityLine."No.");
        WarehouseActivityHeader.FindFirst();
        WarehouseActivityHeader."Registering No. Series" := 'LOG-AUSG';
        WarehouseActivityHeader.Modify();

        Clear(WarehouseActivityLine);
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.FindFirst();
        WMSManagement.CheckBalanceQtyToHandle(WarehouseActivityLine);
        WhseActivityRegister.Run(WarehouseActivityLine);
    end;

    /// <summary>
    /// Fills Quantity to ship in Warehouse document
    /// </summary>
    /// <param name="DocumentNo"></param>
    /// <param name="LineNo_P"></param>
    local procedure FillQtyToShipInWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", 2);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;
    end;

    /// <summary>
    /// Posts Warehouse Shipment
    /// </summary>
    /// <param name="DocumentNo"></param>
    /// <param name="CreateInvoice_P"></param>
    local procedure ShipWarehouseDocument(DocumentNo: Code[20]; CreateInvoice_P: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        WarehouseShipmentLine.FindFirst();

        CreateShippingAgent(ShippingAgent);
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);
    end;

    /// <summary>
    /// Creates Shipping Agent 
    /// </summary>
    /// <param name="ShippingAgent"></param>
    local procedure CreateShippingAgent(var ShippingAgent: Record "Shipping Agent")
    begin
        ShippingAgent.Init();
        // ShippingAgent.Validate(Code, BETFDLibUtility.GenerateRandomCode(ShippingAgent.FieldNo(Code), DATABASE::"Shipping Agent"));
        ShippingAgent."BET FN Resource No" := 'FREIGHT';
        ShippingAgent.Insert(true);
    end;
}