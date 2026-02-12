/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079414 "BET FN Warehouse Request Funcs"
{
    Access = Public;
    Permissions = tabledata "Warehouse Request" = rd;

    /// <summary>
    /// InsertCurrencyCodeFromPurchHeader.
    /// </summary>
    /// <param name="WhseRqst_PT">VAR Record "Warehouse Request".</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure InsertCurrencyCodeFromPurchHeader(var WhseRqst_PT: Record "Warehouse Request"; PurchHeader_PT: Record "Purchase Header")
    begin
        WhseRqst_PT."BET FN Currency Code" := PurchHeader_PT."Currency Code";
    end;

    /// <summary>
    /// Check And Delete Existing Whse Rqst. by Purchase.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    internal procedure DeleteExistingWhseRqstByPurchase(PurchaseHeader: Record "Purchase Header")
    var
        WarehouseRequest: Record "Warehouse Request";
    begin
        WarehouseRequest.Reset();
        WarehouseRequest.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        WarehouseRequest.SetRange("Source Type", DATABASE::"Purchase Line");
        WarehouseRequest.SetRange("Source Subtype", PurchaseHeader."Document Type");
        WarehouseRequest.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseRequest.SetRange("Document Status", PurchaseHeader.Status::Open);

        OnAfterFilterDeleteExistingWhseRqst(WarehouseRequest, PurchaseHeader);

        if not WarehouseRequest.IsEmpty() then
            WarehouseRequest.DeleteAll(true);

    end;

    /// <summary>
    /// Check And Delete Existing Whse Rqst. by Sales.
    /// </summary>
    /// <param name="SalesHeader"></param>
    internal procedure DeleteExistingWhseRqstBySales(SalesHeader: Record "Sales Header")
    var
        WarehouseRequest: Record "Warehouse Request";
    begin

        WarehouseRequest.Reset();
        WarehouseRequest.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        WarehouseRequest.SetRange("Source Type", DATABASE::"Sales Line");
        WarehouseRequest.SetRange("Source Subtype", SalesHeader."Document Type");
        WarehouseRequest.SetRange("Source No.", SalesHeader."No.");
        WarehouseRequest.SetRange("Document Status", SalesHeader.Status::Open);

        OnAfterFilterDeleteExistingWhseRqstBySales(WarehouseRequest, SalesHeader);

        if not WarehouseRequest.IsEmpty() then
            WarehouseRequest.DeleteAll(true);

    end;

    /// <summary>
    /// InsertBillToInfoFromSalesHeader.
    /// </summary>
    /// <param name="WhseRqst">VAR Record "Warehouse Request".</param>
    /// <param name="SalesHeader"></param>
    procedure InsertBillToInfoFromSalesHeader(var WhseRqst: Record "Warehouse Request"; SalesHeader: Record "Sales Header")
    begin
        WhseRqst."BET FN Bill-to Customer No." := SalesHeader."Bill-to Customer No.";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterDeleteExistingWhseRqst(WarehouseRequest: Record "Warehouse Request"; PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterDeleteExistingWhseRqstBySales(WarehouseRequest: Record "Warehouse Request"; SalesHeader: Record "Sales Header")
    begin
    end;
}

