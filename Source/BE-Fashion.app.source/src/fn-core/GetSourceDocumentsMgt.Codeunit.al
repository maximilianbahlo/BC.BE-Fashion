/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5232563 "Get Source Documents Mgt."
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
    [Scope('OnPrem')]
    procedure FillFNFieldsFromWhseRequest(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
        if (WarehouseShipmentHeader_PT."No." <> '') and (WarehouseRequest_PT."Destination No." <> '') then begin
            WarehouseShipmentHeader_PT."Destination Type" := WarehouseRequest_PT."Destination Type";
            WarehouseShipmentHeader_PT."Destination No." := WarehouseRequest_PT."Destination No.";
            WarehouseShipmentHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Sort warehouse shipment.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source warehouse request</param>
    /// <param name="WarehouseShipmentHeader_PT">target warehouse shipment header that will be sorted</param>
    [Scope('OnPrem')]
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
    [Scope('OnPrem')]
    procedure FillFNFieldsForPurchaseLineOnRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("Source Type", Database::"Purchase Line")
        else begin
            WarehouseReceiptHeader_PT."Source Type" := Database::"Purchase Line";
            AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from transfer line.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    [Scope('OnPrem')]
    procedure FillFNFieldsForTransferLineOnRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("Source Type", Database::"Transfer Line")
        else begin
            WarehouseReceiptHeader_PT."Source Type" := Database::"Transfer Line";
            AddWhsReceiptHeaderFieldsFromTransferHeader_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from sales line.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    [Scope('OnPrem')]
    procedure FillFNFieldsForSalesLineOnRcptHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader_PT) then
            WarehouseReceiptHeader_PT.TestField("Source Type", Database::"Sales Line")
        else begin
            WarehouseReceiptHeader_PT."Source Type" := Database::"Sales Line";
            AddWhsReceiptHeaderFieldsFromSalesHeader_FN(WarehouseRequest_PT, WarehouseReceiptHeader_PT);  // BEDAV LT 16.03.16
            WarehouseReceiptHeader_PT.Modify();
        end;
    end;

    /// <summary>
    /// Check if a warehouse receipt line exists for a header.
    /// </summary>
    /// <param name="WhseReceiptHeader_PT"></param>
    /// <returns></returns>
    [Scope('OnPrem')]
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
    [Scope('OnPrem')]
    local procedure AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        PurchHeader_LT: Record "Purchase Header";
        AdviceHeader_LT: Record "Advice Header";
        SalesHeader_LT: Record "Sales Header";
        TransferHeader_LT: Record "Transfer Header";
    begin
        if WarehouseRequest_PT."Source Subtype" = WarehouseRequest_PT."Source Subtype"::"1" then begin  // BEDAV FD 21.03.16 "Source SubType" statt "Source Type"
            PurchHeader_LT.Get(WarehouseRequest_PT."Source Subtype",
                                WarehouseRequest_PT."Source No.");
            WarehouseReceiptHeader_PT."Destination Type" := WarehouseReceiptHeader_PT."Destination Type"::Vendor;
            WarehouseReceiptHeader_PT.Validate("Destination No.", PurchHeader_LT."Buy-from Vendor No.");
            WarehouseReceiptHeader_PT."Currency Code" := PurchHeader_LT."Currency Code";
            WarehouseReceiptHeader_PT."Transport Method" := PurchHeader_LT."Transport Method";
        end;
    end;

    /// <summary>
    /// Copy FN fields from advice header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    [Scope('OnPrem')]
    procedure AddWhsReceiptHeaderFieldsFromAdviceHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        AdviceHeader_LT: Record "Advice Header";
    begin
        AdviceHeader_LT.Get(WarehouseRequest_PT."Source No.");
        WarehouseReceiptHeader_PT.Validate("Vendor No.", AdviceHeader_LT."Buy-from Vendor No.");
        WarehouseReceiptHeader_PT."Destination Type" := WarehouseReceiptHeader_PT."Destination Type"::Vendor;
        WarehouseReceiptHeader_PT.Validate("Destination No.", AdviceHeader_LT."Buy-from Vendor No.");
        WarehouseReceiptHeader_PT."Currency Code" := AdviceHeader_LT."Currency Code";
        WarehouseReceiptHeader_PT."Vendor Invoice No." := AdviceHeader_LT."Vendor Invoice No.";
        WarehouseReceiptHeader_PT."Vendor Shipment No." := AdviceHeader_LT."Vendor Shipment No.";

        WarehouseReceiptHeader_PT."Transport Method" := AdviceHeader_LT."Transport Method";
        WarehouseReceiptHeader_PT."Transport Reference" := AdviceHeader_LT."Transport Reference";
        WarehouseReceiptHeader_PT."Est. Time of Departure ETD" := AdviceHeader_LT."Est. Time of Departure ETD";
        WarehouseReceiptHeader_PT."Port of Departure" := AdviceHeader_LT."Port of Departure";
        WarehouseReceiptHeader_PT."Port of Arrival" := AdviceHeader_LT."Port of Arrival";
        WarehouseReceiptHeader_PT."Estimated Time of Arrival ETA" := AdviceHeader_LT."Estimated Time of Arrival ETA";
        WarehouseReceiptHeader_PT."Bill of Lading No." := AdviceHeader_LT."Bill of Lading No.";
        WarehouseReceiptHeader_PT."Container Type" := AdviceHeader_LT."Container Type";
        WarehouseReceiptHeader_PT."Container No." := AdviceHeader_LT."Container No.";
        WarehouseReceiptHeader_PT."No. of Boxes" := AdviceHeader_LT."No. of Boxes";
        WarehouseReceiptHeader_PT."Type of shipment" := AdviceHeader_LT."Type of shipment";
        WarehouseReceiptHeader_PT."Unit Volume" := AdviceHeader_LT."Unit Volume";
        WarehouseReceiptHeader_PT.Weight := AdviceHeader_LT.Weight;
        WarehouseReceiptHeader_PT."Customs Registration No." := AdviceHeader_LT."Customs Registration No.";
        WarehouseReceiptHeader_PT."Transport Method" := AdviceHeader_LT."Transport Method";
    end;

    /// <summary>
    /// Copy FN fields from sales header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    [Scope('OnPrem')]
    local procedure AddWhsReceiptHeaderFieldsFromSalesHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        SalesHeader_LT.Get(WarehouseRequest_PT."Source Subtype", WarehouseRequest_PT."Source No.");
        WarehouseReceiptHeader_PT."Destination Type" := WarehouseReceiptHeader_PT."Destination Type"::Customer;
        WarehouseReceiptHeader_PT.Validate("Destination No.", SalesHeader_LT."Sell-to Customer No.");
        WarehouseReceiptHeader_PT."Currency Code" := SalesHeader_LT."Currency Code";
        WarehouseReceiptHeader_PT."Vendor Shipment No." := SalesHeader_LT."External Document No.";
        WarehouseReceiptHeader_PT."Vendor Invoice No." := SalesHeader_LT."External Document No.";
    end;

    /// <summary>
    /// Copy FN fields from transfer header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest_PT">source</param>
    /// <param name="WarehouseReceiptHeader_PT">target</param>
    [Scope('OnPrem')]
    local procedure AddWhsReceiptHeaderFieldsFromTransferHeader_FN(WarehouseRequest_PT: Record "Warehouse Request"; var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        TransferHeader_LT.Get(WarehouseRequest_PT."Source No.");
        WarehouseReceiptHeader_PT."Destination Type" := WarehouseReceiptHeader_PT."Destination Type"::Location;
        WarehouseReceiptHeader_PT."Destination No." := TransferHeader_LT."Transfer-to Code";
        WarehouseReceiptHeader_PT."Shipping Agent Code" := TransferHeader_LT."Shipping Agent Code";
        WarehouseReceiptHeader_PT."Expected Receipt Date" := TransferHeader_LT."Receipt Date";
    end;
}
