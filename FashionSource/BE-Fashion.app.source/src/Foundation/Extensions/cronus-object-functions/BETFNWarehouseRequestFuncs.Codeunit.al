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
        WarehouseRequest.SetRange("Source Type", Database::"Purchase Line");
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
        WarehouseRequest.SetRange("Source Type", Database::"Sales Line");
        WarehouseRequest.SetRange("Source Subtype", SalesHeader."Document Type");
        WarehouseRequest.SetRange("Source No.", SalesHeader."No.");
        WarehouseRequest.SetRange("Document Status", SalesHeader.Status::Open);

        OnAfterFilterDeleteExistingWhseRqstBySales(WarehouseRequest, SalesHeader);

        if not WarehouseRequest.IsEmpty() then
            WarehouseRequest.DeleteAll(true);

    end;

    procedure RunSourceDocumentPage(var WarehouseRequest: Record "Warehouse Request")
    var
        AdviceHeader: Record "BET FN Advice Header";
        ProdOrder: Record "Production Order";
        PurchHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        ServiceHeader: Record "Service Header";
        TransHeader: Record "Transfer Header";
        PageManagement: Codeunit "Page Management";
    begin
        case WarehouseRequest."Source Document" of
            WarehouseRequest."Source Document"::"Purchase Order":
                begin
                    PurchHeader.Get(WarehouseRequest."Source Subtype", WarehouseRequest."Source No.");
                    PageManagement.PageRun(PurchHeader);
                end;
            WarehouseRequest."Source Document"::"Purchase Return Order":
                begin
                    PurchHeader.Get(WarehouseRequest."Source Subtype", WarehouseRequest."Source No.");
                    PageManagement.PageRun(PurchHeader);
                end;
            WarehouseRequest."Source Document"::"Sales Order":
                begin
                    SalesHeader.Get(WarehouseRequest."Source Subtype", WarehouseRequest."Source No.");
                    PageManagement.PageRun(SalesHeader);
                end;
            WarehouseRequest."Source Document"::"Sales Return Order":
                begin
                    SalesHeader.Get(WarehouseRequest."Source Subtype", WarehouseRequest."Source No.");
                    PageManagement.PageRun(SalesHeader);
                end;
            WarehouseRequest."Source Document"::"Inbound Transfer", WarehouseRequest."Source Document"::"Outbound Transfer":
                begin
                    TransHeader.Get(WarehouseRequest."Source No.");
                    PageManagement.PageRun(TransHeader);
                end;
            WarehouseRequest."Source Document"::"Prod. Consumption", WarehouseRequest."Source Document"::"Prod. Output":
                begin
                    ProdOrder.Get(WarehouseRequest."Source Subtype", WarehouseRequest."Source No.");
                    PageManagement.PageRun(ProdOrder);
                end;
            WarehouseRequest."Source Document"::"Service Order":
                begin
                    ServiceHeader.Get(WarehouseRequest."Source Subtype", WarehouseRequest."Source No.");
                    PageManagement.PageRun(ServiceHeader);
                end;
            WarehouseRequest."Source Document"::"BET FN Advice":
                begin
                    AdviceHeader.Get(WarehouseRequest."Source No.");
                    PageManagement.PageRun(AdviceHeader);
                    exit;
                end;
        end;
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

