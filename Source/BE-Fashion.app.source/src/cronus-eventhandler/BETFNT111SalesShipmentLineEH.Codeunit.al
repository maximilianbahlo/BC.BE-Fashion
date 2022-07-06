/// <summary>
/// Codeunit contains event subscribers for table 111 "Sales Shipment Line".
/// Modules: [cronus-object-functions] [commission] 
/// </summary>
codeunit 5407831 "BET FN T111SalesShipmentLineEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnBeforeInsertInvLineFromShptLine', '', false, false)]
    local procedure OnBeforeInsertInvLineFromShptLine_FN(var SalesShptLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; SalesOrderLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesShipmentLineFunctions_LC: Codeunit "BET FN Sales Shipment Ln Funcs";
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        // [cronus-object-functions] Fill FN fields.
        if not SalesShptLine.IsTemporary() then
            SalesShipmentLineFunctions_LC.FillFNFieldsInSalesLineFromSalesShipmentLine(SalesShptLine, SalesLine, SalesOrderLine);

        // [invoiced-qty] Only add sales line if rem. quantity to invoice is enough.
        BETFNInvoicedQtyMgt.CheckIfInsertSalesLine(SalesShptLine, SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnAfterInitFromSalesLine', '', false, false)]
    local procedure OnAfterInitFromSalesLine(SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; var SalesShptLine: Record "Sales Shipment Line")
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        // [invoiced-qty] Set "Quantity in Invoice".
        BETFNInvoicedQtyMgt.SetQtyInInvoiceFields(SalesShptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnAfterInsertInvLineFromShptLine', '', false, false)]
    local procedure OnAfterInsertInvLineFromShptLine(var SalesLine: Record "Sales Line"; SalesOrderLine: Record "Sales Line"; NextLineNo: Integer; SalesShipmentLine: Record "Sales Shipment Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        SalesCommentLineFunctions_LC: Codeunit "BET FN Sales Comment Ln Funcs";
    begin
        // [commission] Copy commission.
        CommissionMgt_LC.CopySalesDocCommToDocComm(SalesOrderLine, SalesLine);

        // [cronus-object-functions] Copy sales comment lines.
        SalesCommentLineFunctions_LC.CopyExtCommentLines_FN(SalesCommentLine_LT."Document Type"::Order, SalesLine."Document Type", SalesShipmentLine."Order No.",
                                        SalesLine."Document No.", SalesShipmentLine."Order Line No.", SalesLine."Line No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnInsertInvLineFromShptLineOnBeforeInsertDescriptionLine', '', false, false)]
    local procedure OnBeforeInitSalesLine_FN(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: integer)
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineFunctions_LC: Codeunit "BET FN Sales Comment Ln Funcs";
        SalesShipmentLineFunctions_LC: Codeunit "BET FN Sales Shipment Ln Funcs";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeOnBeforeInitSalesLine_FN(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo, IsHandled);
        if IsHandled then
            exit;

        // [cronus-object-functions] Copy Sales Comment Lines.
        SalesCommentLineFunctions_LC.CopyDiffDocsCommentLines_FN(SalesCommentLine_LT."Document Type"::Order, SalesLine."Document Type",
             SalesShipmentLine."Order No.", SalesLine."Document No.");

        // [cronus-object-functions] Insert Description Line With Shipment No./ Whse. Shipment No. to invoice.        
        SalesShipmentLineFunctions_LC.InsertDescriptionLineWithShipmentNo(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);

        // [cronus-object-functions] Insert Description line With External Document No. from Sales Order.
        SalesShipmentLineFunctions_LC.InsertDescriptionLineWithExternalDocNo(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);

        // [cronus-object-functions] Insert Description line with Ship-to infos.
        SalesShipmentLineFunctions_LC.InsertDescriptionLineWithShipToAddr(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnInsertInvLineFromShptLineOnBeforeValidateQuantity', '', false, false)]
    local procedure OnInsertInvLineFromShptLineOnBeforeValidateQuantity_FN(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        BETFNInvoicedQtyMgt: Codeunit "BET FN Invoiced Qty Mgt";
    begin
        // [invoiced-qty] Only add sales line if rem. quantity to invoice is enough.
        BETFNInvoicedQtyMgt.SetQuantityOnSalesLine(SalesShipmentLine, SalesLine, IsHandled);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnBeforeInitSalesLine_FN(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: integer; var IsHandled: Boolean)
    begin
    end;
}

