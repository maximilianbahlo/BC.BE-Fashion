codeunit 5407814 T_112_SalesInvoiceHeader_EH
{
    // beterna USC 26.04.2017 Objekt angelegt
    // beterna USC 26.04.2017 Datensätze in Sales Invoice Header Extended-Tabelle mit anlegen und löschen (#901)


    trigger OnRun()
    begin
    end;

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

