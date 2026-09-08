/// <summary>
/// Provides event subscribers for table 112 "Sales Invoice Header".
/// 
/// Modules: [email] 
/// </summary>
codeunit 5079277 "BET FN T112SalesInvoiceHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Header", OnBeforeInsertEvent, '', false, false)]
    local procedure SalesInvoiceHeader_OnBeforeInsertEvent(var Rec: Record "Sales Invoice Header"; RunTrigger: Boolean)
    var
        BETFNDocumentDeliveryMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then
                // [email]
                BETFNDocumentDeliveryMgt.SetToPrintOnSalesInvoiceHeader(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Header", OnAfterInsertEvent, '', false, false)]
    local procedure SalesInvoiceHeader_OnAfterInsertEvent(var Rec: Record "Sales Invoice Header"; RunTrigger: Boolean)
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then
                // [email]
                BETFNEmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(Rec."No.", Database::"Sales Invoice Header", Rec.SystemId, false, "BET FN Email Doc. Entry Type"::Default);
    end;
}