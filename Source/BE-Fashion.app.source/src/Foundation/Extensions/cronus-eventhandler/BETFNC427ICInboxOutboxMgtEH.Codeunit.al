/// <summary>
/// Codeunit contains event subscribers for codeunit 427 "ICInboxOutboxMgt".
/// Modules: [intercompany]
/// </summary>
codeunit 5407793 "BET FN C427ICInboxOutboxMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ICInboxOutboxMgt, OnBeforeCreateOutboxSalesInvTrans, '', false, false)]
    local procedure OnBeforeCreateOutboxSalesInvTrans_FN(SalesInvoiceHeader: Record "Sales Invoice Header"; var IsHandled: Boolean)
    var
        ICInboxOutboxMgtFunctions_LC: Codeunit "BET FN IC Inbx Outbx Mgt Funcs";
    begin
        // [intercompany] CRONUS-IC deaktivieren.
        ICInboxOutboxMgtFunctions_LC.DisableCreateOutboxSalesInvTrans(SalesInvoiceHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ICInboxOutboxMgt, OnBeforeCreateOutboxSalesCrMemoTrans, '', false, false)]
    local procedure OnBeforeCreateOutboxSalesCrMemoTrans_FN(SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var IsHandled: Boolean)
    var
        ICInboxOutboxMgtFunctions_LC: Codeunit "BET FN IC Inbx Outbx Mgt Funcs";
    begin
        // [intercompany] CRONUS-IC deaktivieren.
        ICInboxOutboxMgtFunctions_LC.DisableCreateOutboxSalesCrMemoTrans(SalesCrMemoHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ICInboxOutboxMgt, OnBeforeICInboxTransInsert, '', false, false)]
    local procedure OnBeforeICInboxTransInsert_FN(var ICInboxTransaction: Record "IC Inbox Transaction"; ICOutboxTransaction: Record "IC Outbox Transaction")
    var
        ICInboxOutboxMgtFunctions_LC: Codeunit "BET FN IC Inbx Outbx Mgt Funcs";
    begin
        // [intercompany] FN-Felder in OutboxTransToInbox() füllen.
        ICInboxOutboxMgtFunctions_LC.FillFNFieldsInOutboxTransToInbox(ICOutboxTransaction, ICInboxTransaction);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::ICInboxOutboxMgt, OnAfterICInboxTransInsert, '', false, false)]
    local procedure OnAfterICInboxTransInsert_FN(var ICInboxTransaction: Record "IC Inbox Transaction"; ICOutboxTransaction: Record "IC Outbox Transaction")
    var
        ICInboxOutboxMgtFunctions_LC: Codeunit "BET FN IC Inbx Outbx Mgt Funcs";
    begin
        // [intercompany] IC-Eingang Artikel Zu-/Abschl.-Zuweisung aus IC Ausgang kopieren.
        ICInboxOutboxMgtFunctions_LC.MoveItemChargeOutboxToInbox(ICOutboxTransaction);
    end;
}

