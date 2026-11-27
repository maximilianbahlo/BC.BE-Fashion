namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Sales.Posting;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;

codeunit 5595104 CommSalesPostSubscriber
{
    Access = Public;
    Permissions =
        tabledata "Sales Cr.Memo Line" = rm,
        tabledata "Sales Line" = r;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesInvHeaderInsert, '', false, false)]
    local procedure "Sales-Post_OnAfterSalesInvHeaderInsert"(var SalesInvHeader: Record "Sales Invoice Header"; SalesHeader: Record "Sales Header")
    var
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        SalesInvHeaderRef: RecordRef;
        SalesHeaderRef: RecordRef;
    begin
        SalesInvHeaderRef.GetTable(SalesInvHeader);
        SalesHeaderRef.GetTable(SalesHeader);
        CommEntryPosterResolver.GetSalesEntryPoster().MarkHeaderPosted(SalesInvHeaderRef, SalesHeaderRef);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesInvLineInsert, '', false, false)]
    local procedure "Sales-Post_OnAfterSalesInvLineInsert"(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        SalesInvLineRef: RecordRef;
        SalesInvHeaderRef: RecordRef;
        SalesLineRef: RecordRef;
    begin
        // [commission] Create commission entries for sales invoice.
        SalesInvLineRef.GetTable(SalesInvLine);
        SalesInvHeaderRef.GetTable(SalesInvHeader);
        SalesLineRef.GetTable(SalesLine);
        CommEntryPosterResolver.GetSalesEntryPoster().PostInvoice(SalesInvLineRef, SalesInvHeaderRef, SalesLineRef);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesCrMemoHeaderInsert, '', false, false)]
    local procedure "Sales-Post_OnAfterSalesCrMemoHeaderInsert"(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesHeader: Record "Sales Header")
    var
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        SalesCrMemoHeaderRef: RecordRef;
        SalesHeaderRef: RecordRef;
    begin
        // [commission] When posting a commission credit memo, mark the commission entry item as posted.
        SalesCrMemoHeaderRef.GetTable(SalesCrMemoHeader);
        SalesHeaderRef.GetTable(SalesHeader);
        CommEntryPosterResolver.GetSalesEntryPoster().MarkHeaderPosted(SalesCrMemoHeaderRef, SalesHeaderRef);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesCrMemoLineInsert, '', false, false)]
    local procedure "Sales-Post_OnAfterSalesCrMemoLineInsert"(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line")
    var
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        SalesCrMemoLineRef: RecordRef;
        SalesCrMemoHeaderRef: RecordRef;
        SalesLineRef: RecordRef;
    begin
        // [commission] Transfer commission code from sales line to posted line (successor field, different ID).
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        SalesCrMemoLine."BETFN Commission Code" := SalesLine."BETFN Commission Code";
#pragma warning restore PC0037
        SalesCrMemoLine.Modify(false);

        // [commission] Create commission entries for sales credit memo.
        SalesCrMemoLineRef.GetTable(SalesCrMemoLine);
        SalesCrMemoHeaderRef.GetTable(SalesCrMemoHeader);
        SalesLineRef.GetTable(SalesLine);
        CommEntryPosterResolver.GetSalesEntryPoster().PostCreditMemo(SalesCrMemoLineRef, SalesCrMemoHeaderRef, SalesLineRef);
    end;
}