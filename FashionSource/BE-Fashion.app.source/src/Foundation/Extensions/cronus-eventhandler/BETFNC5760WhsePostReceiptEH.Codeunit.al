/// <summary>
/// Codeunit contains event subscribers for codeunit 5760 "BET FN Whse.-Post Receipt".
/// Modules: [fn-core] [general-whs] [edi]
/// </summary>
codeunit 5407869 "BET FN C5760WhsePostReceiptEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeInsertTempWhseJnlLine, '', false, false)]
    local procedure WhsePostReceipt_OnBeforeInsertTempWhseJnlLine(var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        // [fn-core] Fill fashion attributes on Warehouse Journal Line.
        BETFNWhsePostRcptFuncs.BETFNFillFNFieldsOnWarehouseJournalLine(TempWarehouseJournalLine, PostedWhseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostUpdateWhseRcptLine, '', false, false)]
    local procedure WhsePostReceipt_OnBeforePostUpdateWhseRcptLine(var DeleteWhseRcptLine: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        // [fn-core] Set DeleteWhseRcptLine (optional keine WE-Teillieferungen).
        BETFNWhsePostRcptFuncs.BETFNSetDeleteWhseRcptLine(DeleteWhseRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnPostUpdateWhseDocumentsOnBeforeDeleteAll, '', false, false)]
    local procedure WhsePostReceipt_OnPostUpdateWhseDocumentsOnBeforeDeleteAll(var WhseReceiptHeader: Record "Warehouse Receipt Header")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        // [fn-core] Delete warehouse receipt lines (optional keine WE-Teillieferungen).
        BETFNWhsePostRcptFuncs.BETFNDeleteWhseRcptLines(WhseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnPostUpdateWhseDocumentsOnBeforeWhseRcptLineModify, '', false, false)]
    local procedure WhsePostReceipt_OnPostUpdateWhseDocumentsOnBeforeWhseRcptLineModify(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Calculate "Amount (LCY)".
        WhseRcptLineFunctions_LC.UpdateAmount_FN(WarehouseReceiptLine);

        // [cronus-object-functions] Set "Qty. to Receive Part QM" = 0.
        WhseRcptLineFunctions_LC.ClearQtyToRecPartQM(WarehouseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostedWhseRcptLineInsert, '', false, false)]
    local procedure WhsePostReceipt_OnBeforePostedWhseRcptLineInsert(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        // [fn-core] Fill fn fields in codeunit 5760 CreatePostedRcptLine().
        BETFNWhsePostRcptFuncs.BETFNFillFNFieldsInPostedWhseRcptLine(PostedWhseReceiptLine, WarehouseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeRun, '', false, false)]
    local procedure OnBeforeRun_FN()
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.CheckManualFNWhseRcptSubscriberPresent();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterGetSourceDocument, '', false, false)]
    local procedure WhsePostReceipt_OnAfterGetSourceDocument(SourceHeader: Variant)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.LockSourceDocument(SourceHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeInitSourceDocumentLines, '', false, false)]
    local procedure WhsePostReceipt_OnBeforeInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.GetAdditionalSourceDocuments(WhseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterFindWhseRcptLineForPurchLine, '', false, false)]
    local procedure WhsePostReceipt_OnAfterFindWhseRcptLineForPurchLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var PurchaseLine: Record "Purchase Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.LockPurchaseLine(WhseRcptLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterFindWhseRcptLineForSalesLine, '', false, false)]
    local procedure WhsePostReceipt_OnAfterFindWhseRcptLineForSalesLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var SalesLine: Record "Sales Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.LockSalesLine(WhseRcptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterFindWhseRcptLineForTransLine, '', false, false)]
    local procedure WhsePostReceipt_OnAfterFindWhseRcptLineForTransLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var TransferLine: Record "Transfer Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.LockTransferLine(WhseRcptLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnInitSourceDocumentLines, '', false, false)]
    local procedure WhsePostReceipt_OnInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.HandleAdditionalSourceTypesOnInitDocumentLines(WhseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostSourceDocument, '', false, false)]
    local procedure WhsePostReceipt_OnBeforePostSourceDocument(var WhseRcptLine: Record "Warehouse Receipt Line"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; TransferHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; HideValidationDialog: Boolean; var IsHandled: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.PostAdditionalSourceDocument(WhseRcptLine, PurchaseHeader, SalesHeader, TransferHeader, CounterSourceDocOK, HideValidationDialog, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostPurchErrorsNotProcessed, '', false, false)]
    local procedure WhsePostReceipt_OnBeforePostPurchErrorsNotProcessed()
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.BETFNShowErrorForWhseSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostSalesErrorsNotProcessed, '', false, false)]
    local procedure WhsePostReceipt_OnBeforePostSalesErrorsNotProcessed()
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.BETFNShowErrorForWhseSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostTransferErrorsNotProcessed, '', false, false)]
    local procedure WhsePostReceipt_OnBeforePostTransferErrorsNotProcessed()
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.BETFNShowErrorForWhseSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeRun, '', false, false)]
    local procedure OnBeforeRun(var SuppressCommit: Boolean)
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        BETFNSalesPostingFunctions.SuppressCommit(SuppressCommit);
    end;
}

