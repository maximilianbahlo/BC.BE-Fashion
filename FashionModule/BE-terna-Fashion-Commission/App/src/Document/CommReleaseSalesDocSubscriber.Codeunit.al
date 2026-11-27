namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission;

codeunit 5595106 CommReleaseSalesDocSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnAfterReleaseSalesDoc, '', false, false)]
    local procedure "Release Sales Document_OnAfterReleaseSalesDoc"(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        if not PreviewMode then begin
            // [commission] Provisionszeilen erstellen.
            RecRef.GetTable(SalesHeader);
            CommissionLineMgrResolver.GetSalesLineMgr().RecalculateForHeader(RecRef);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnAfterReopenSalesDoc, '', false, false)]
    local procedure "Release Sales Document_OnAfterReopenSalesDoc"(var SalesHeader: Record "Sales Header")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        // [commission] Provisionszeilen zurücksetzen.
        RecRef.GetTable(SalesHeader);
        CommissionLineMgrResolver.GetSalesLineMgr().ResetForHeader(RecRef);
    end;
}