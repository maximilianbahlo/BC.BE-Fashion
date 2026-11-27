namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission;

codeunit 5595112 CommSalesHeaderSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterInsertTempSalesLine, '', false, false)]
    local procedure "Sales Header_OnAfterInsertTempSalesLine"(SalesLine: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        // [commission] Fill document commission line buffer.
        RecRef.GetTable(SalesLine);
        CommissionLineMgrResolver.GetSalesLineMgr().SaveBufferForHeaderModify(RecRef);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterRecreateSalesLine, '', false, false)]
    local procedure "Sales Header_OnAfterRecreateSalesLine"(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRefOld: RecordRef;
        RecRefNew: RecordRef;
    begin
        // [commission] Rewrite document commission line for new renumbered sales line from document commission line buffer.
        RecRefOld.GetTable(TempSalesLine);
        RecRefNew.GetTable(SalesLine);
        CommissionLineMgrResolver.GetSalesLineMgr().RewriteBufferForHeaderModify(RecRefOld, RecRefNew);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeRecreateSalesLinesHandler, '', false, false)]
    local procedure "Sales Header_OnBeforeRecreateSalesLinesHandler"()
    var
        DocCommissionLineBuffer_LC: Codeunit DocCommissionLineBuffer;
    begin
        // [commission] Clear single instance buffer before RecreateSalesLines().
        DocCommissionLineBuffer_LC.ClearBuffer();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Sales Header Functions", OnBeforeUpdateAgentOnSalesLines, '', false, false)]
    local procedure "BET FN Sales Header Functions_OnBeforeUpdateAgentOnSalesLines"(var SalesHeader: Record "Sales Header"; var UpdateSalesLines: Boolean)
    var
        SalesHeaderFunctions: Codeunit CommSalesHeaderFunctions;
    begin
        SalesHeaderFunctions.ConfirmAgentUpdate(SalesHeader, UpdateSalesLines);
    end;

}