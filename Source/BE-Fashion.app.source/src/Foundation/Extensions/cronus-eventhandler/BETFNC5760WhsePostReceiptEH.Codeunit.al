/// <summary>
/// Codeunit contains event subscribers for codeunit 5760 "BET FN Whse.-Post Receipt".
/// Modules: [fn-core] [general-whs] [edi]
/// </summary>
codeunit 5407869 "BET FN C5760WhsePostReceiptEH"
{
    Access = Public;
    /*
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", "OnBeforePostWhseJnlLine", '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var WhseReceiptLine: Record "Warehouse Receipt Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        WarehouseJournalLineBuffer_LC: Codeunit "BET FN Warehouse Jnl Ln Buf";
    begin
        // [general-whs] Nachgelagerte Lagerplatzpostenbuchung.
        WarehouseJournalLineBuffer_LC.FashionWhsePostingForWhseReceive_FN(PostedWhseReceiptHeader, PostedWhseReceiptLine, WhseReceiptLine, TempTrackingSpecification, IsHandled);
    end;
    */

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeInsertTempWhseJnlLine, '', false, false)]
    local procedure OnBeforeRegisterWhseJnlLines_FN(var TempWarehouseJournalLine: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        // [fn-core] Fill fashion attributes on Warehouse Journal Line.
        BETFNWhsePostRcptFuncs.BETFNFillFNFieldsOnWarehouseJournalLine(TempWarehouseJournalLine, PostedWhseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostUpdateWhseRcptLine, '', false, false)]
    local procedure OnBeforePostUpdateWhseRcptLine_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var WarehouseReceiptLineBuf: Record "Warehouse Receipt Line"; var DeleteWhseRcptLine: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        // [fn-core] Set DeleteWhseRcptLine (optional keine WE-Teillieferungen).
        BETFNWhsePostRcptFuncs.BETFNSetDeleteWhseRcptLine(DeleteWhseRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnPostUpdateWhseDocumentsOnBeforeDeleteAll, '', false, false)]
    local procedure OnPostUpdateWhseDocumentsOnBeforeDeleteAll_FN(var WhseReceiptHeader: Record "Warehouse Receipt Header"; var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        // [fn-core] Delete warehouse receipt lines (optional keine WE-Teillieferungen).
        BETFNWhsePostRcptFuncs.BETFNDeleteWhseRcptLines(WhseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnPostUpdateWhseDocumentsOnBeforeWhseRcptLineModify, '', false, false)]
    local procedure OnPostUpdateWhseDocumentsOnBeforeWhseRcptLineModify_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Calculate "Amount (LCY)".
        WhseRcptLineFunctions_LC.UpdateAmount_FN(WarehouseReceiptLine);

        // [cronus-object-functions] Set "Qty. to Receive Part QM" = 0.
        WhseRcptLineFunctions_LC.ClearQtyToRecPartQM(WarehouseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterPostUpdateWhseDocuments, '', false, false)]
    local procedure OnAfterPostUpdateWhseDocuments_FN(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WhsePutAwayRequest: Record "Whse. Put-away Request")
    var
        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
    begin
        // [edi] Update assigned DESADV.
        INDESADVMgt_LC.UpdateDESADV_FN(WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostedWhseRcptLineInsert, '', false, false)]
    local procedure OnBeforePostedWhseRcptLineInsert_FN(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        // [fn-core] Fill fn fields in codeunit 5760 CreatePostedRcptLine().
        BETFNWhsePostRcptFuncs.BETFNFillFNFieldsInPostedWhseRcptLine(PostedWhseReceiptLine, WarehouseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeRun, '', false, false)]
    local procedure OnBeforeRun_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var SuppressCommit: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.CheckManualFNWhseRcptSubscriberPresent();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterGetSourceDocument, '', false, false)]
    local procedure OnAfterGetSourceDocument(SourceHeader: Variant)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.LockSourceDocument(SourceHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeInitSourceDocumentLines, '', false, false)]
    local procedure OnBeforeInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.GetAdditionalSourceDocuments(WhseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterFindWhseRcptLineForPurchLine, '', false, false)]
    local procedure OnAfterFindWhseRcptLineForPurchLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var PurchaseLine: Record "Purchase Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.LockPurchaseLine(WhseRcptLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterFindWhseRcptLineForSalesLine, '', false, false)]
    local procedure OnAfterFindWhseRcptLineForSalesLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var SalesLine: Record "Sales Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.LockSalesLine(WhseRcptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnAfterFindWhseRcptLineForTransLine, '', false, false)]
    local procedure OnAfterFindWhseRcptLineForTransLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var TransferLine: Record "Transfer Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.LockTransferLine(WhseRcptLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnInitSourceDocumentLines, '', false, false)]
    local procedure OnInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.HandleAdditionalSourceTypesOnInitDocumentLines(WhseReceiptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostSourceDocument, '', false, false)]
    local procedure OnBeforePostSourceDocument(var WhseRcptLine: Record "Warehouse Receipt Line"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; TransferHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; HideValidationDialog: Boolean; var IsHandled: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.PostAdditionalSourceDocument(WhseRcptLine, PurchaseHeader, SalesHeader, TransferHeader, CounterSourceDocOK, HideValidationDialog, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostPurchErrorsNotProcessed, '', false, false)]
    local procedure OnBeforePostPurchErrorsNotProcessed(var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.BETFNShowErrorForWhseSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostSalesErrorsNotProcessed, '', false, false)]
    local procedure OnBeforePostSalesErrorsNotProcessed(var SalesPost: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.BETFNShowErrorForWhseSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforePostTransferErrorsNotProcessed, '', false, false)]
    local procedure OnBeforePostTransferErrorsNotProcessed(var TransferPostReceipt: Codeunit "TransferOrder-Post Receipt"; var TransHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.BETFNShowErrorForWhseSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeRun, '', false, false)]
    local procedure OnBeforeRun(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var SuppressCommit: Boolean; PreviewMode: Boolean)
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        BETFNSalesPostingFunctions.SuppressCommit(SuppressCommit);
    end;
}

