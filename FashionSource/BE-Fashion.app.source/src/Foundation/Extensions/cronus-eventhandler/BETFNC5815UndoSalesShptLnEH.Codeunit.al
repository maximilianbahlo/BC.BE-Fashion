/// <summary>
/// Codeunit contains event subscribers for codeunit 5815 "Undo Sales Shipment Line".
/// Modules: [cronus-object-functions] [consignment] [shadow-stock]
/// </summary>
codeunit 5407739 "BET FN C5815UndoSalesShptLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Sales Shipment Line", OnAfterCode, '', false, false)]
    local procedure UndoSalesShipmentLine_OnAfterCode(var SalesShipmentLine: Record "Sales Shipment Line")
    var
        UndoSalesShipLineFunction_LC: Codeunit "BET FN Undo Sales Shpt Ln Func";
    begin
        // [cronus-object-functions] "Shipped Not Invoiced" bei Storno der Verkaufslieferzeile setzen.
        UndoSalesShipLineFunction_LC.UpdateShippedNotInvoicedOnSalesShptHeader(SalesShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Sales Shipment Line", OnBeforeCheckSalesShptLine, '', false, false)]
    local procedure UndoSalesShipmentLine_OnBeforeCheckSalesShptLine(var SalesShipmentLine: Record "Sales Shipment Line")
    var
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
        UndoSalesShipLineFunction_LC: Codeunit "BET FN Undo Sales Shpt Ln Func";
    begin
        // [cronus-object-functions] Fashion Checks.
        UndoSalesShipLineFunction_LC.CheckSalesShptLine_FN(SalesShipmentLine);

        // [consignment] Prevent false item postings
        BETFNConsignmentMgt.CheckPostUndoSalesShptLn(SalesShipmentLine);

        // [shadow-stock] Prevent undo for shadow location customers
        BETFNShadowStockMgt.CheckPostUndoSalesShptLn(SalesShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Sales Shipment Line", OnAfterCopyItemJnlLineFromSalesShpt, '', false, false)]
    local procedure UndoSalesShipmentLine_OnAfterCopyItemJnlLineFromSalesShpt(var ItemJournalLine: Record "Item Journal Line"; SalesShipmentHeader: Record "Sales Shipment Header"; SalesShipmentLine: Record "Sales Shipment Line")
    var
        UndoSalesShipLineFunction_LC: Codeunit "BET FN Undo Sales Shpt Ln Func";
    begin
        // [cronus-object-functions] Fashion Felder auf Item Journal Line füllen.
        UndoSalesShipLineFunction_LC.FillFashionFieldsOnItemJnlLine(ItemJournalLine, SalesShipmentHeader, SalesShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Sales Shipment Line", OnBeforeNewSalesShptLineInsert, '', false, false)]
    local procedure UndoSalesShipmentLine_OnBeforeNewSalesShptLineInsert(var NewSalesShipmentLine: Record "Sales Shipment Line"; OldSalesShipmentLine: Record "Sales Shipment Line")
    var
        UndoSalesShipLineFunction_LC: Codeunit "BET FN Undo Sales Shpt Ln Func";
    begin
        // [cronus-object-functions] Fashion Felder auf neuer (Storno-) Verkaufslieferzeile füllen.
        UndoSalesShipLineFunction_LC.FillFashionFieldsOnNewSalesShptLine(NewSalesShipmentLine, OldSalesShipmentLine);
    end;
}

