/// <summary>
/// Codeunit contains event subscribers for codeunit 5991 "BET FN Sales Warehouse Mgt.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079377 "BET FN C5991SalesWhseMgtEH"
{
    Access = Public;
    Permissions = tabledata "Warehouse Shipment Header" = m;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Warehouse Mgt.", OnAfterInitNewWhseShptLine, '', false, false)]
    local procedure OnAfterInitNewWhseShptLine_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line"; AssembleToOrder: Boolean; var WhseShptLineQty: Decimal; var WhseShptLineQtyBase: Decimal; var IsHandled: Boolean; var Return: Boolean)
    var
        BETFNWarehouseShptLnFuncs: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseShptLnFuncs.FillFNFieldsFromSalesLine(WarehouseShipmentLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Warehouse Mgt.", OnBeforeCreateShptLineFromSalesLine, '', false, false)]
    local procedure OnBeforeCreateShptLineFromSalesLine_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        BETFNWarehouseShptLnFuncs: Codeunit "BET FN Warehouse Shpt Ln Funcs";
        DifferentBillToCustomerErr: Label 'Cannot combine Warehouse Shipment Lines with different Bill-to Customers.';
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseShptLnFuncs.FillFNFieldsFromSalesLine2(WarehouseShipmentLine, SalesLine);

        if WarehouseShipmentHeader."BET FN Bill-to Customer No." <> '' then
            if WarehouseShipmentHeader."BET FN Bill-to Customer No." <> SalesHeader."Bill-to Customer No." then
                Error(DifferentBillToCustomerErr)
            else begin
                WarehouseShipmentHeader."BET FN Bill-to Customer No." := SalesHeader."Bill-to Customer No.";
                WarehouseShipmentHeader.Modify();
            end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Warehouse Mgt.", OnSalesLine2ReceiptLineOnAfterInitNewLine, '', false, false)]
    local procedure OnSalesLine2ReceiptLineOnAfterInitNewLine_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; SalesLine: Record "Sales Line")
    var
        BETFNWarehouseRcptLnFuncs: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseRcptLnFuncs.FillFNFieldsInSalesLine2ReceiptLine(WarehouseReceiptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Warehouse Mgt.", OnAfterCreateShptLineFromSalesLine, '', false, false)]
    local procedure OnAfterCreateShptLineFromSalesLine_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        BETFNValueAddedServMgt: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [value-added-services]
        BETFNValueAddedServMgt.VASSalesLine2WhseShptLine(SalesLine, WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Warehouse Mgt.", OnBeforeSalesLineVerifyChange, '', false, false)]
    local procedure OnBeforeSalesLineVerifyChange(var NewSalesLine: Record "Sales Line"; var OldSalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
    begin
        BETFNSalesLineFunctions.QtyChangeCheckWhse_FN(OldSalesLine, NewSalesLine);
        IsHandled := true;
    end;


}