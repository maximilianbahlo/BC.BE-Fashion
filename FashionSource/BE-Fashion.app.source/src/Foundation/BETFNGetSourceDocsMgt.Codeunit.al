/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
codeunit 5232563 "BET FN Get Source Docs Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Transfer Header" = r,
                      tabledata "Warehouse Receipt Line" = r,
                      tabledata "Warehouse Shipment Header" = rm,
                      tabledata "Warehouse Receipt Header" = rm;

    /// <summary>
    /// Fill FN fields from warehouse request.
    /// </summary>
    /// <param name="WarehouseRequest">source warehouse request</param>
    /// <param name="WarehouseShipmentHeader">target warehouse shipment header</param>
    procedure FillFNFieldsFromWhseRequest(WarehouseRequest: Record "Warehouse Request"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
        if (WarehouseShipmentHeader."No." <> '') and (WarehouseRequest."Destination No." <> '') then begin
            WarehouseShipmentHeader."BET FN Destination Type" := WarehouseRequest."Destination Type";
            WarehouseShipmentHeader."BET FN Destination No" := WarehouseRequest."Destination No.";
            WarehouseShipmentHeader."BET FN Bill-to Customer No." := WarehouseRequest."BET FN Bill-to Customer No.";
            WarehouseShipmentHeader.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields from warehouse request.
    /// </summary>
    /// <param name="WarehouseRequest">source warehouse request</param>
    /// <param name="WarehouseShipmentHeader">target warehouse shipment header</param>
    procedure FillFNFieldsForSalesLineOnShptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WhseHeaderCreated: Boolean; OneHeaderCreated: Boolean)
    var
    begin
        if WhseHeaderCreated or OneHeaderCreated then
            if WarehouseShipmentHeader."BET FN Source Type" <> 0 then
                WarehouseShipmentHeader.TestField("BET FN Source Type", WarehouseRequest."Source Type")
            else begin
                WarehouseShipmentHeader."BET FN Source Type" := WarehouseRequest."Source Type";
                WarehouseShipmentHeader."BET FN Source Subtype" := WarehouseRequest."Source Subtype";
                WarehouseShipmentHeader."BET FN Source No" := WarehouseRequest."Source No.";
                WarehouseShipmentHeader.Modify();
            end;
    end;

    /// <summary>
    /// Sort warehouse shipment.
    /// </summary>
    /// <param name="WarehouseShipmentHeader">target warehouse shipment header that will be sorted</param>
    /// <param name="WarehouseRequest">Record "Warehouse Request".</param>
    procedure SortWhseDoc(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WarehouseRequest: Record "Warehouse Request")
    begin
        case WarehouseRequest.Type of
            WarehouseRequest.Type::Outbound:
                WarehouseShipmentHeader.SortWhseDoc();
            WarehouseRequest.Type::Inbound:
                WarehouseShipmentHeader.SortWhseDoc();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from purchase line.
    /// </summary>
    /// <param name="WarehouseRequest">source</param>
    /// <param name="WarehouseReceiptHeader">target</param>
    [Obsolete('#18567 Pending Removal - Use FillFNFieldsForPurchaseLineOnRcptHeader_FN2 instead.', '25.0')]
    procedure FillFNFieldsForPurchaseLineOnRcptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader) then
            WarehouseReceiptHeader.TestField("BET FN Source Type", Database::"Purchase Line")
        else begin
            WarehouseReceiptHeader."BET FN Source Type" := Database::"Purchase Line";
            WarehouseReceiptHeader."BET FN Source No" := WarehouseRequest."Source No.";
            AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
            WarehouseReceiptHeader.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from purchase line, if Whse Receipt Header was created
    /// </summary>
    /// <param name="WarehouseRequest"></param>
    /// <param name="WarehouseReceiptHeader"></param>
    /// <param name="WhseHeaderCreated"></param>
    /// <param name="OneHeaderCreated"></param>
    procedure FillFNFieldsForPurchaseLineOnRcptHeader_FN2(PurchaseLine: Record "Purchase Line"; WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; OneHeaderCreated: Boolean)
    begin
        if WhseHeaderCreated or OneHeaderCreated then
            if WarehouseReceiptHeader."BET FN Source Type" <> 0 then
                WarehouseReceiptHeader.TestField("BET FN Source Type", Database::"Purchase Line")
            else begin
                WarehouseReceiptHeader."BET FN Source Type" := Database::"Purchase Line";
                WarehouseReceiptHeader."BET FN Source Subtype" := PurchaseLine."Document Type".AsInteger();
                WarehouseReceiptHeader."BET FN Source No" := PurchaseLine."Document No.";
                AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
                WarehouseReceiptHeader.Modify();
            end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from purchase line, if Whse Receipt HEader was manually created 
    /// </summary>
    /// <param name="WarehouseRequest"></param>
    /// <param name="WarehouseReceiptHeader"></param>
    /// <param name="OnHeaderCreated"></param>
    /// <param name="LineCreated"></param>
    /// <param name="PurchaseLine"></param>
    [Obsolete('#18567 Pending Removal - Use FillFNFieldsForPurchaseLineOnRcptHeader_FN2 instead.', '25.0')]
    procedure FillFNFieldsForPurchaseLineOnRcptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; OnHeaderCreated: Boolean; LineCreated: Boolean; PurchaseLine: Record "Purchase Line")
    begin
        if OnHeaderCreated and LineCreated and (WarehouseReceiptHeader."BET FN Source Type" = 0) then begin
            WarehouseReceiptHeader."BET FN Source Type" := Database::"Purchase Line";
            WarehouseReceiptHeader."BET FN Source Subtype" := PurchaseLine."Document Type".AsInteger();
            WarehouseReceiptHeader."BET FN Source No" := PurchaseLine."Document No.";
            AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest, WarehouseReceiptHeader);

            WarehouseReceiptHeader.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from transfer line.
    /// </summary>
    /// <param name="WarehouseRequest">source</param>
    /// <param name="WarehouseReceiptHeader">target</param>
    [Obsolete('#18567 Pending Removal - Use FillFNFieldsForTransferLineOnRcptHeader_FN2 instead.', '25.0')]
    procedure FillFNFieldsForTransferLineOnRcptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader) then
            WarehouseReceiptHeader.TestField("BET FN Source Type", Database::"Transfer Line")
        else begin
            WarehouseReceiptHeader."BET FN Source Type" := Database::"Transfer Line";
            WarehouseReceiptHeader."BET FN Source No" := WarehouseRequest."Source No.";
            AddWhsReceiptHeaderFieldsFromTransferHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
            WarehouseReceiptHeader.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from transfer line.
    /// </summary>
    /// <param name="WarehouseRequest"></param>
    /// <param name="WarehouseReceiptHeader"></param>
    /// <param name="WhseHeaderCreated"></param>
    /// <param name="OneHeaderCreated"></param>
    procedure FillFNFieldsForTransferLineOnRcptHeader_FN2(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; OneHeaderCreated: Boolean)
    begin
        if WhseHeaderCreated or OneHeaderCreated then
            if WarehouseReceiptHeader."BET FN Source Type" <> 0 then
                WarehouseReceiptHeader.TestField("BET FN Source Type", Database::"Transfer Line")
            else begin
                WarehouseReceiptHeader."BET FN Source Type" := Database::"Transfer Line";
                WarehouseReceiptHeader."BET FN Source No" := WarehouseRequest."Source No.";
                AddWhsReceiptHeaderFieldsFromTransferHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
                WarehouseReceiptHeader.Modify();
            end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from sales line.
    /// </summary>
    /// <param name="WarehouseRequest">source</param>
    /// <param name="WarehouseReceiptHeader">target</param>
    [Obsolete('#18567 Pending Removal - Use FillFNFieldsForSalesLineOnRcptHeader_FN2 instead.', '25.0')]
    procedure FillFNFieldsForSalesLineOnRcptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
        if CheckIfWhseRcptLinesExist_FN(WarehouseReceiptHeader) then
            WarehouseReceiptHeader.TestField("BET FN Source Type", Database::"Sales Line")
        else begin
            WarehouseReceiptHeader."BET FN Source Type" := Database::"Sales Line";
            WarehouseReceiptHeader."BET FN Source No" := WarehouseRequest."Source No.";
            WarehouseReceiptHeader."BET FN Source Subtype" := WarehouseRequest."Source Subtype";
            AddWhsReceiptHeaderFieldsFromSalesHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
            WarehouseReceiptHeader.Modify();
        end;
    end;

    /// <summary>
    /// Fill FN fields on warehouse receipt header with values from sales line.
    /// </summary>
    /// <param name="WarehouseRequest">source</param>
    /// <param name="WarehouseReceiptHeader">target</param>
    procedure FillFNFieldsForSalesLineOnRcptHeader_FN2(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; OneHeaderCreated: Boolean)
    begin
        if WhseHeaderCreated or OneHeaderCreated then
            if WarehouseReceiptHeader."BET FN Source Type" <> 0 then
                WarehouseReceiptHeader.TestField("BET FN Source Type", Database::"Sales Line")
            else begin
                WarehouseReceiptHeader."BET FN Source Type" := Database::"Sales Line";
                WarehouseReceiptHeader."BET FN Source Subtype" := WarehouseRequest."Source Subtype";
                WarehouseReceiptHeader."BET FN Source No" := WarehouseRequest."Source No.";
                AddWhsReceiptHeaderFieldsFromSalesHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
                WarehouseReceiptHeader.Modify();
            end;
    end;

    /// <summary>
    /// Check if a warehouse receipt line exists for a header.
    /// </summary>
    /// <param name="WhseReceiptHeader"></param>
    /// <returns></returns>
    procedure CheckIfWhseRcptLinesExist_FN(WhseReceiptHeader: Record "Warehouse Receipt Header"): Boolean
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WhseReceiptHeader."No.");
        exit(not WarehouseReceiptLine.IsEmpty());
    end;

    /// <summary>
    /// Copy FN fields from purchase header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest"></param>
    /// <param name="WarehouseReceiptHeader"></param>
    local procedure AddWhsReceiptHeaderFieldsFromPurchaseHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if WarehouseRequest."Source Subtype" = WarehouseRequest."Source Subtype"::"1" then begin
            PurchaseHeader.Get(WarehouseRequest."Source Subtype",
                                WarehouseRequest."Source No.");
            WarehouseReceiptHeader."BET FN Destination Type" := WarehouseReceiptHeader."BET FN Destination Type"::Vendor;
            WarehouseReceiptHeader.Validate("BET FN Destination No", PurchaseHeader."Buy-from Vendor No.");
            WarehouseReceiptHeader."BET FN Currency Code" := PurchaseHeader."Currency Code";
            WarehouseReceiptHeader."BET FN Transport Method" := PurchaseHeader."Transport Method";
        end;
    end;

    /// <summary>
    /// Copy FN fields from advice header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest">source</param>
    /// <param name="WarehouseReceiptHeader">target</param>
    procedure AddWhsReceiptHeaderFieldsFromAdviceHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
    begin
        BETFNAdviceHeader.Get(WarehouseRequest."Source No.");
        WarehouseReceiptHeader.Validate("BET FN Vendor No", BETFNAdviceHeader."Buy-from Vendor No.");
        WarehouseReceiptHeader."BET FN Destination Type" := WarehouseReceiptHeader."BET FN Destination Type"::Vendor;
        WarehouseReceiptHeader.Validate("BET FN Destination No", BETFNAdviceHeader."Buy-from Vendor No.");
        WarehouseReceiptHeader."BET FN Currency Code" := BETFNAdviceHeader."Currency Code";
        WarehouseReceiptHeader."BET FN Vendor Invoice No" := BETFNAdviceHeader."Vendor Invoice No.";
        WarehouseReceiptHeader."Vendor Shipment No." := BETFNAdviceHeader."Vendor Shipment No.";

        WarehouseReceiptHeader."BET FN Transport Method" := BETFNAdviceHeader."Transport Method";
        WarehouseReceiptHeader."BET FN Transport Reference" := BETFNAdviceHeader."Transport Reference";
        WarehouseReceiptHeader."BET FN Estimated Time Of Dep" := BETFNAdviceHeader."Est. Time of Departure ETD";
        WarehouseReceiptHeader."BET FN Port Of Departure" := BETFNAdviceHeader."Port of Departure";
        WarehouseReceiptHeader."BET FN Port Of Arrival" := BETFNAdviceHeader."Port of Arrival";
        WarehouseReceiptHeader."BET FN Estimated Time Of Arriv" := BETFNAdviceHeader."Estimated Time of Arrival ETA";
        WarehouseReceiptHeader."BET FN Bill Of Freight No" := BETFNAdviceHeader."Bill of Lading No.";
        WarehouseReceiptHeader."BET FN Container Type 2" := BETFNAdviceHeader."Container Type 2";
        WarehouseReceiptHeader."BET FN Container No" := BETFNAdviceHeader."Container No.";
        WarehouseReceiptHeader."BET FN No Of Boxes" := BETFNAdviceHeader."No. of Boxes";
        WarehouseReceiptHeader."BET FN Type Of Shipment" := BETFNAdviceHeader."Type of shipment";
        WarehouseReceiptHeader."BET FN Unit Volume" := BETFNAdviceHeader."Unit Volume";
        WarehouseReceiptHeader."BET FN Weight" := BETFNAdviceHeader.Weight;
        WarehouseReceiptHeader."BET FN Customers Regn No" := BETFNAdviceHeader."Customs Registration No.";
        WarehouseReceiptHeader."BET FN Transport Method" := BETFNAdviceHeader."Transport Method";

        OnAfterAddWhseRcptHeaderFieldsFromAdvHeader(BETFNAdviceHeader, WarehouseReceiptHeader);
    end;

    /// <summary>
    /// Copy FN fields from sales header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest">source</param>
    /// <param name="WarehouseReceiptHeader">target</param>
    local procedure AddWhsReceiptHeaderFieldsFromSalesHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Get(WarehouseRequest."Source Subtype", WarehouseRequest."Source No.");
        WarehouseReceiptHeader."BET FN Destination Type" := WarehouseReceiptHeader."BET FN Destination Type"::Customer;
        WarehouseReceiptHeader.Validate("BET FN Destination No", SalesHeader."Sell-to Customer No.");
        WarehouseReceiptHeader."BET FN Currency Code" := SalesHeader."Currency Code";
        WarehouseReceiptHeader."Vendor Shipment No." := SalesHeader."External Document No.";
        WarehouseReceiptHeader."BET FN Vendor Invoice No" := SalesHeader."External Document No.";
    end;

    /// <summary>
    /// Copy FN fields from transfer header to warehouse receipt header.
    /// </summary>
    /// <param name="WarehouseRequest">source</param>
    /// <param name="WarehouseReceiptHeader">target</param>
    local procedure AddWhsReceiptHeaderFieldsFromTransferHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        TransferHeader: Record "Transfer Header";
    begin
        TransferHeader.Get(WarehouseRequest."Source No.");
        WarehouseReceiptHeader."BET FN Destination Type" := WarehouseReceiptHeader."BET FN Destination Type"::Location;
        WarehouseReceiptHeader."BET FN Destination No" := TransferHeader."Transfer-to Code";
        WarehouseReceiptHeader."BET FN Shipping Agent Code" := TransferHeader."Shipping Agent Code";
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := TransferHeader."Receipt Date";
    end;

    /// <summary>
    /// Fill FN Fields on Warehouse Shipment Header from Purch. Return Header
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    /// <param name="PurchaseHeader"></param>
    [Obsolete('#18567 Pending Removal - Use FillFNFieldsForPurchLineOnShipmentHeader instead.', '25.0')]
    procedure FillFNFieldsPurchHeaderOnShipmentHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; PurchaseHeader: Record "Purchase Header")
    begin
        if WarehouseShipmentHeader."BET FN Source Type" <> 0 then
            exit;

        if PurchaseHeader."Document Type" <> "Purchase Document Type"::"Return Order" then
            exit;

        WarehouseShipmentHeader."BET FN Source Type" := Database::"Purchase Line";
        WarehouseShipmentHeader."BET FN Source Subtype" := PurchaseHeader."Document Type".AsInteger();
        WarehouseShipmentHeader."BET FN Source No" := PurchaseHeader."No.";
        WarehouseShipmentHeader.Modify();
    end;

    /// <summary>
    /// Fill FN Fields on Warehouse Shipment Header from Purch. Line
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    /// <param name="PurchaseLine"></param>
    /// <param name="WhseHeaderCreated"></param>
    /// <param name="OneHeaderCreated"></param>
    procedure FillFNFieldsForPurchLineOnShipmentHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; PurchaseLine: Record "Purchase Line"; WhseHeaderCreated: Boolean; OneHeaderCreated: Boolean)
    begin
        if WhseHeaderCreated or OneHeaderCreated then
            if WarehouseShipmentHeader."BET FN Source Type" <> 0 then
                WarehouseShipmentHeader.TestField("BET FN Source Type", Database::"Purchase Line")
            else begin
                WarehouseShipmentHeader."BET FN Source Type" := Database::"Purchase Line";
                WarehouseShipmentHeader."BET FN Source Subtype" := PurchaseLine."Document Type".AsInteger();
                WarehouseShipmentHeader."BET FN Source No" := PurchaseLine."Document No.";
                WarehouseShipmentHeader.Modify();
            end;
    end;

    /// <summary>
    /// Fill FN Fields on Warehouse Shipment Header from Transfer Line
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    /// <param name="TransferLine"></param>
    /// <param name="WhseHeaderCreated"></param>
    /// <param name="OneHeaderCreated"></param>
    procedure FillFNFieldsForTransferLineOnShipmentHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; TransferLine: Record "Transfer Line"; WhseHeaderCreated: Boolean; OneHeaderCreated: Boolean)
    begin
        if WhseHeaderCreated or OneHeaderCreated then
            if WarehouseShipmentHeader."BET FN Source Type" <> 0 then
                WarehouseShipmentHeader.TestField("BET FN Source Type", Database::"Transfer Line")
            else begin
                WarehouseShipmentHeader."BET FN Source Type" := Database::"Transfer Line";
                WarehouseShipmentHeader."BET FN Source No" := TransferLine."Document No.";
                WarehouseShipmentHeader.Modify();
            end;
    end;

    /// <summary>
    /// OnAfterAddWhseRcptHeaderFieldsFromAdvHeader.
    /// </summary>
    /// <param name="BETFNAdviceHeader">Record "BET FN Advice Header".</param>
    /// <param name="WarehouseReceiptHeader">VAR Record "Warehouse Receipt Header".</param>
    [IntegrationEvent(false, false)]
    procedure OnAfterAddWhseRcptHeaderFieldsFromAdvHeader(BETFNAdviceHeader: Record "BET FN Advice Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;
}
