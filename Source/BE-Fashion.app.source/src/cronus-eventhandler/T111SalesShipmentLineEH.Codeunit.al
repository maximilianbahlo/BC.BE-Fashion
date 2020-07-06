codeunit 5407831 T_111_SalesShipmentLine_EH
{
    // beterna USC 01.02.18 Objekt angelegt
    // beterna USC 01.02.18 Auslagerung aus T111
    // beterna KWE 05.08.2019 - "OnAfterInitFromSalesLine" aus TAB111 ausgelagert
    // beterna KWE 20.08.2019 - "OnAfterInitFromSalesLine" Codeunit-Referenz angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnBeforeInsertInvLineFromShptLine', '', false, false)]
    local procedure OnBeforeInsertInvLineFromShptLine_FN(var SalesShptLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; SalesOrderLine: Record "Sales Line" ;var IsHandled: Boolean)
    var
        SalesShipmentLineFunctions_LC: Codeunit "Sales Shipment Line Functions";
    begin
        // beterna USC 01.02.2018
        if not SalesShptLine.IsTemporary() then
            SalesShipmentLineFunctions_LC.BeforeInsertInvLineFromShptLine_FN(SalesShptLine, SalesLine, SalesOrderLine);

        // Only add sales line if rem. quantity to invoice is enough  
        SalesShipmentLineFunctions_LC.CheckIfInsertSalesLine(SalesShptLine, SalesLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnAfterInitFromSalesLine', '', false, false)]
    local procedure OnAfterInitFromSalesLine(SalesShptHeader: Record "Sales Shipment Header"; SalesLine: Record "Sales Line"; var SalesShptLine: Record "Sales Shipment Line")
    var
        SalesShipmentLineFunctions_LC: Codeunit "Sales Shipment Line Functions";
    begin
        // beterna KWE 05.08.2019
        SalesShipmentLineFunctions_LC.OnAfterInitFromSalesLine(SalesShptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnAfterInsertInvLineFromShptLine', '', false, false)]
    local procedure OnAfterInsertInvLineFromShptLine(var SalesLine: Record "Sales Line"; SalesOrderLine: Record "Sales Line"; NextLineNo: Integer; SalesShipmentLine: Record "Sales Shipment Line")
    var
        SalesShipmentLineFunctions_LC: Codeunit "Sales Shipment Line Functions";
    begin
        // beterna KWE 20.08.2019
        SalesShipmentLineFunctions_LC.OnAfterInsertInvLineFromShptLine_FN(SalesLine, SalesOrderLine, NextLineNo, SalesShipmentLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnBeforeInitSalesLine_FN', '', false, false)]
    local procedure OnBeforeInitSalesLine_FN(var SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; TempSalesLine: Record "Sales Line"; var SalesInvHeader: Record "Sales Header"; var NextLineNo: integer)
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLineFunctions_LC: Codeunit "Sales Comment Line Functions";
        SalesShipmentLineFunctions_LC: Codeunit "Sales Shipment Line Functions";
    begin
        // beterna SKe 03.01.2020
        // Copy Sales Comment Lines        
        SalesCommentLineFunctions_LC.CopyDiffDocsCommentLines_FN(SalesCommentLine_LT."Document Type"::Order, SalesLine."Document Type",
             SalesShipmentLine."Order No.", SalesLine."Document No.");

        // Insert Description Line With Shipment No./ Whse. Shipment No. to invoice.        
        SalesShipmentLineFunctions_LC.InsertDescriptionLineWithShipmentNo(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);

        // Insert Description line With External Document No. from Sales Order
        SalesShipmentLineFunctions_LC.InsertDescriptionLineWithExternalDocNo(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);

        // Insert Description line with Ship-to infos
        SalesShipmentLineFunctions_LC.InsertDescriptionLineWithShipToAddr(SalesShipmentLine, SalesLine, TempSalesLine, SalesInvHeader, NextLineNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Shipment Line", 'OnInsertInvLineFromShptLineOnBeforeValidateQuantity', '', false, false)]
    local procedure OnInsertInvLineFromShptLineOnBeforeValidateQuantity_FN(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesShipmentLineFunctions_LC: Codeunit "Sales Shipment Line Functions";
    begin
        // beterna SKe 03.01.2020
        // Only add sales line if rem. quantity to invoice is enough 
        SalesShipmentLineFunctions_LC.SetQuantityOnSalesLine(SalesShipmentLine, SalesLine, IsHandled);
    end;
}

