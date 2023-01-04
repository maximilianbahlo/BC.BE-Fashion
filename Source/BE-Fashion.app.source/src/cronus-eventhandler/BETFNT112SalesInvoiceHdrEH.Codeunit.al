/// <summary>
/// Provides event subscribers for table 112 "Sales Invoice Header".
/// 
/// Modules: [email] 
/// </summary>
codeunit 5079277 "BET FN T112SalesInvoiceHdrEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure SetToPrintOnSalesInvoiceHeader(var Rec: Record "Sales Invoice Header"; RunTrigger: Boolean)
    var
        BETFNDocumentDeliveryMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        if not Rec.IsTemporary() then begin
            if RunTrigger then begin
                // [email]
                BETFNDocumentDeliveryMgt.SetToPrintOnSalesInvoiceHeader(Rec);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Header", 'OnAfterInsertEvent', '', false, false)]
    local procedure InsertEMailDocumentFromSalesInvHeader(var Rec: Record "Sales Invoice Header"; RunTrigger: Boolean)
    var
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
    begin
        if not Rec.IsTemporary() then begin
            if RunTrigger then begin
                // [email]
                BETFNEmailDocumentMgt.CreateEmailDocumentEntry(Database::"Sales Invoice Header", Rec.SystemId, false, "BET FN Email Doc. Entry Type"::Default);
            end;
        end;
    end;
}