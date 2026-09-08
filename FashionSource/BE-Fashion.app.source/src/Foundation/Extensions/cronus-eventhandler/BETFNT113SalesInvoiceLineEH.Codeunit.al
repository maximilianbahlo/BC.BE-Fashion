/// <summary>
/// Codeunit contains event subscribers for table 113 "Sales Invoice Line".
/// Modules: [cronus-object-functions] [commission] 
/// </summary>
codeunit 5407629 "BET FN T113SalesInvoiceLineEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Line", OnAfterInitFromSalesLine, '', false, false)]
    local procedure SalesInvoiceLine_OnAfterInitFromSalesLine(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        SalesInvoiceLineFunctions_LC: Codeunit "BET FN Sales Invoice Ln Funcs";
    begin
        // [cronus-object-functions] [intercompany]
        SalesInvoiceLineFunctions_LC.FillShipmentNo(SalesInvLine, SalesInvHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Line", OnBeforeDeleteEvent, '', false, false)]
    local procedure SalesInvoiceLine_OnBeforeDeleteEvent(var Rec: Record "Sales Invoice Line"; RunTrigger: Boolean)
    var
        SalesInvoiceLineFunctions_LC: Codeunit "BET FN Sales Invoice Ln Funcs";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [commission] Delete Posted Document Commission Line.
            SalesInvoiceLineFunctions_LC.DeletePstdDocCommissionLines_FN(Rec);
    end;
}

