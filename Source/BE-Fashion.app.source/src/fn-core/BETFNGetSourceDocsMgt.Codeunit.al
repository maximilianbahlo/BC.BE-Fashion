/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5232563 "BET FN Get Source Docs Mgt"
{
    // beterna CLI 05.08.19 - Objekt angelegt.

    // Codeunit enthält FN-Funktionen aus REP5753 "Get Source Documents": Funktionen, die beim Erstellen eines WE oder WA aufgerufen werden.

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Fill FN fields from warehouse request.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source warehouse request</param>
    /// <param name="WarehouseShipmentHeader_PT">target warehouse shipment header</param>
    procedure FillFNFieldsFromWhseRequest(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        if (WarehouseShipmentHeader_PT."No." <> '') and (WarehouseRequest_PT."Destination No." <> '') then begin
            WarehouseShipmentHeader_PT."BET FN Destination Type" := WarehouseRequest_PT."Destination Type";
            WarehouseShipmentHeader_PT."BET FN Destination No" := WarehouseRequest_PT."Destination No.";
            WarehouseShipmentHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Sort warehouse shipment.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source warehouse request</param>
    /// <param name="WarehouseShipmentHeader_PT">target warehouse shipment header that will be sorted</param>
    procedure SortWhseDoc(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; WarehouseRequest: Record "Warehouse Request")
    begin
        case WarehouseRequest.Type of
            WarehouseRequest.Type::Outbound:
                WarehouseShipmentHeader_PT.SortWhseDoc();
            WarehouseRequest.Type::Inbound:
                WarehouseShipmentHeader_PT.SortWhseDoc();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from purchase line.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    procedure FillFNFieldsForPurchaseLineOnRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("BET FN Source Type", Database::"Purchase Line")
        else begin
            WarehouseReceiptHeader_PT."BET FN Source Type" := Database::"Purchase Line";
            WarehouseReceiptHeader_PT."BET FN Source No" := WarehouseRequest_PT."Source No.";
            AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from purchase line, if Whse Receipt HEader was manually created 
    /// </summary>
    /// <param name="WarehouseRequest_PT"></param>
    /// <param name="WarehouseReceiptHeader_PT"></param>
    /// <param name="OnHeaderCreated"></param>
    /// <param name="LineCreated"></param>
    /// <param name="PurchaseLine"></param>
    procedure FillFNFieldsForPurchaseLineOnRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; OnHeaderCreated: Boolean; LineCreated: Boolean; PurchaseLine: Record "Purchase Line")
    begin
        If OnHeaderCreated and LineCreated and (WarehouseReceiptHeader_PT."BET FN Source Type" = 0) then begin
            WarehouseReceiptHeader_PT."BET FN Source Type" := Database::"Purchase Line";
            WarehouseReceiptHeader_PT."BET FN Source Subtype" := PurchaseLine."Document Type".AsInteger();
            WarehouseReceiptHeader_PT."BET FN Source No" := PurchaseLine."Document No.";
            AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16

            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from transfer line.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    procedure FillFNFieldsForTransferLineOnRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("BET FN Source Type", Database::"Transfer Line")
        else begin
            WarehouseReceiptHeader_PT."BET FN Source Type" := Database::"Transfer Line";
            WarehouseReceiptHeader_PT."BET FN Source No" := WarehouseRequest_PT."Source No.";
            AddWhsReceiptHeaderFieldsFromTransferHeader_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from sales line.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    procedure FillFNFieldsForSalesLineOnRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("BET FN Source Type", Database::"Sales Line")
        else begin
            WarehouseReceiptHeader_PT."BET FN Source Type" := Database::"Sales Line";
            WarehouseReceiptHeader_PT."BET FN Source No" := WarehouseRequest_PT."Source No.";
            WarehouseReceiptHeader_PT."BET FN Source Subtype" := WarehouseRequest_PT."Source Subtype";
            AddWhsReceiptHeaderFieldsFromSalesHeader_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Check if a warehouse receipt line exists for a header.
    /// </summary>
    /// <param name="WhseReceiptHeader_PT"></param>
    /// <returns></returns>
    procedure CheckIfWhseRcptLinesExist_FN(WhseReceiptHeader_PT: Record "Warehouse Receipt Header"): Boolean
    var
        WhseReceiptLine_LT: Record "Warehouse Receipt Line";
    begin
        WhseReceiptLine_LT.Reset();
        WhseReceiptLine_LT.SetRange("No.", WhseReceiptHeader_PT."No.");
        exit(not WhseReceiptLine_LT.IsEmpty());
    end;

    /// <summary>
    /// Copy FN fields from purchase header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest_PT"></param>
    /// <param name="WarehouseReceiptHeader_PT"></param>
    local procedure AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        PurchHeader_LT: Record "Purchase Header";
        AdviceHeader_LT: Record "BET FN Advice Header";
        SalesHeader_LT: Record "Sales Header";
        TransferHeader_LT: Record "Transfer Header";
    begin
        if WarehouseRequest_PT."Source Subtype" = WarehouseRequest_PT."Source Subtype"::"1" then begin  // BEDAV FD 21.03.16 "Source SubType" statt "Source Type"
            PurchHeader_LT.Get(WarehouseRequest_PT."Source Subtype",
                                WarehouseRequest_PT."Source No.");
            WarehouseReceiptHeader_PT."BET FN Destination Type" := WarehouseReceiptHeader_PT."BET FN Destination Type"::Vendor;
            WarehouseReceiptHeader_PT.Validate("BET FN Destination No", PurchHeader_LT."Buy-from Vendor No.");
            WarehouseReceiptHeader_PT."BET FN Currency Code" := PurchHeader_LT."Currency Code";
            WarehouseReceiptHeader_PT."BET FN Transport Method" := PurchHeader_LT."Transport Method";
        end;
    end;

    /// <summary>
    /// Copy FN fields from advice header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    procedure AddWhsReceiptHeaderFieldsFromAdviceHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        AdviceHeader_LT: Record "BET FN Advice Header";
    begin
        AdviceHeader_LT.Get(WarehouseRequest_PT."Source No.");
        WarehouseReceiptHeader_PT.Validate("BET FN Vendor No", AdviceHeader_LT."Buy-from Vendor No.");
        WarehouseReceiptHeader_PT."BET FN Destination Type" := WarehouseReceiptHeader_PT."BET FN Destination Type"::Vendor;
        WarehouseReceiptHeader_PT.Validate("BET FN Destination No", AdviceHeader_LT."Buy-from Vendor No.");
        WarehouseReceiptHeader_PT."BET FN Currency Code" := AdviceHeader_LT."Currency Code";
        WarehouseReceiptHeader_PT."BET FN Vendor Invoice No" := AdviceHeader_LT."Vendor Invoice No.";
        WarehouseReceiptHeader_PT."Vendor Shipment No." := AdviceHeader_LT."Vendor Shipment No.";

        WarehouseReceiptHeader_PT."BET FN Transport Method" := AdviceHeader_LT."Transport Method";
        WarehouseReceiptHeader_PT."BET FN Transport Reference" := AdviceHeader_LT."Transport Reference";
        WarehouseReceiptHeader_PT."BET FN Estimated Time Of Dep" := AdviceHeader_LT."Est. Time of Departure ETD";
        WarehouseReceiptHeader_PT."BET FN Port Of Departure" := AdviceHeader_LT."Port of Departure";
        WarehouseReceiptHeader_PT."BET FN Port Of Arrival" := AdviceHeader_LT."Port of Arrival";
        WarehouseReceiptHeader_PT."BET FN Estimated Time Of Arriv" := AdviceHeader_LT."Estimated Time of Arrival ETA";
        WarehouseReceiptHeader_PT."BET FN Bill Of Freight No" := AdviceHeader_LT."Bill of Lading No.";
        WarehouseReceiptHeader_PT."BET FN Container Type" := AdviceHeader_LT."Container Type";
        WarehouseReceiptHeader_PT."BET FN Container No" := AdviceHeader_LT."Container No.";
        WarehouseReceiptHeader_PT."BET FN No Of Boxes" := AdviceHeader_LT."No. of Boxes";
        WarehouseReceiptHeader_PT."BET FN Type Of Shipment" := AdviceHeader_LT."Type of shipment";
        WarehouseReceiptHeader_PT."BET FN Unit Volume" := AdviceHeader_LT."Unit Volume";
        WarehouseReceiptHeader_PT."BET FN Weight" := AdviceHeader_LT.Weight;
        WarehouseReceiptHeader_PT."BET FN Customers Regn No" := AdviceHeader_LT."Customs Registration No.";
        WarehouseReceiptHeader_PT."BET FN Transport Method" := AdviceHeader_LT."Transport Method";

        OnAfterAddWhseRcptHeaderFieldsFromAdvHeader(AdviceHeader_LT, WarehouseReceiptHeader_PT);
    end;

    /// <summary>
    /// Copy FN fields from sales header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    local procedure AddWhsReceiptHeaderFieldsFromSalesHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        SalesHeader_LT.Get(WarehouseRequest_PT."Source Subtype", WarehouseRequest_PT."Source No.");
        WarehouseReceiptHeader_PT."BET FN Destination Type" := WarehouseReceiptHeader_PT."BET FN Destination Type"::Customer;
        WarehouseReceiptHeader_PT.Validate("BET FN Destination No", SalesHeader_LT."Sell-to Customer No.");
        WarehouseReceiptHeader_PT."BET FN Currency Code" := SalesHeader_LT."Currency Code";
        WarehouseReceiptHeader_PT."Vendor Shipment No." := SalesHeader_LT."External Document No.";
        WarehouseReceiptHeader_PT."BET FN Vendor Invoice No" := SalesHeader_LT."External Document No.";
    end;

    /// <summary>
    /// Copy FN fields from transfer header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    local procedure AddWhsReceiptHeaderFieldsFromTransferHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        TransferHeader_LT.Get(WarehouseRequest_PT."Source No.");
        WarehouseReceiptHeader_PT."BET FN Destination Type" := WarehouseReceiptHeader_PT."BET FN Destination Type"::Location;
        WarehouseReceiptHeader_PT."BET FN Destination No" := TransferHeader_LT."Transfer-to Code";
        WarehouseReceiptHeader_PT."BET FN Shipping Agent Code" := TransferHeader_LT."Shipping Agent Code";
        WarehouseReceiptHeader_PT."BET FN Expected Receipt Date" := TransferHeader_LT."Receipt Date";
    end;

    /// <summary>
    /// Fill FN Fields on Warehouse Shipment Header from Purch. Return Header
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    /// <param name="PurchaseHeader"></param>
    procedure FillFNFieldsPurchHeaderOnShipmentHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; PurchaseHeader: Record "Purchase Header")
    begin
        If WarehouseShipmentHeader."BET FN Source Type" <> 0 then
            exit;

        If PurchaseHeader."Document Type" <> "Purchase Document Type"::"Return Order" then
            exit;

        WarehouseShipmentHeader."BET FN Source Type" := Database::"Purchase Line";
        WarehouseShipmentHeader."BET FN Source Subtype" := PurchaseHeader."Document Type".AsInteger();
        WarehouseShipmentHeader."BET FN Source No" := PurchaseHeader."No.";
        WarehouseShipmentHeader.Modify();
    end;

    [IntegrationEvent(false, false)]
    procedure OnAfterAddWhseRcptHeaderFieldsFromAdvHeader(BETFNAdviceHeader: Record "BET FN Advice Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;
}
