/// <summary>
/// Codeunit contains event subscribers for table 112 "Sales Invoice Header".
/// </summary>
codeunit 5407814 T_112_SalesInvoiceHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent_FN(var Rec: Record "Sales Invoice Header"; RunTrigger: Boolean)
    var
        SalesInvoiceHeaderExtended_LT: Record "Sales Invoice Header Extended";
    begin
        // beterna USC 26.04.2017 #901 Insert Extended Sales Header
        if not Rec.IsTemporary() then
            SalesInvoiceHeaderExtended_LT.InsertSalesInvHeaderExtFromSalesInvHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Header", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteEvent_FN(var Rec: Record "Sales Invoice Header"; RunTrigger: Boolean)
    var
        SalesInvoiceHeaderExtended_LT: Record "Sales Invoice Header Extended";
    begin
        // beterna USC 26.04.2017 #901 Delete Extended Sales Header
        if not Rec.IsTemporary() then
            SalesInvoiceHeaderExtended_LT.DeleteSalesInvHeaderExtFromSalesInvHeader(Rec);
    end;
}

