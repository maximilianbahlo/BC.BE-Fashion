namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Utilities;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;

codeunit 5595109 CommCopyDocumentSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterUpdateSalesLine, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterUpdateSalesLine"(var ToSalesLine: Record "Sales Line"; var FromSalesLine: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRefFrom: RecordRef;
        RecRefTo: RecordRef;
    begin
        // [commission] Copy commission.
        RecRefFrom.GetTable(FromSalesLine);
        RecRefTo.GetTable(ToSalesLine);
        CommissionLineMgrResolver.GetSalesLineMgr().CopyFromOpenDoc(RecRefFrom, RecRefTo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterUpdatePurchLine, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterUpdatePurchLine"(var ToPurchLine: Record "Purchase Line"; var FromPurchLine: Record "Purchase Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRefFrom: RecordRef;
        RecRefTo: RecordRef;
    begin
        // [commission] Copy commission.
        RecRefFrom.GetTable(FromPurchLine);
        RecRefTo.GetTable(ToPurchLine);
        CommissionLineMgrResolver.GetPurchaseLineMgr().CopyFromOpenDoc(RecRefFrom, RecRefTo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterRecalculateSalesLine, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterRecalculateSalesLine"(var ToSalesLine: Record "Sales Line")
    begin
        ToSalesLine.Validate("BET FN Agent No");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterRecalculatePurchLine, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterRecalculatePurchLine"(var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.Validate("BET FN Agent No");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterInsertToSalesLine, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterInsertToSalesLine"(var ToSalesLine: Record "Sales Line"; RecalculateLines: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        // Create Sales Commission Lines after Copy Doc with recalculate Lines.
        if RecalculateLines then begin
            RecRef.GetTable(ToSalesLine);
            CommissionLineMgrResolver.GetSalesLineMgr().CreateLines(RecRef);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesShptLineBuffer, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopySalesLineFromSalesShptLineBuffer"(var ToSalesLine: Record "Sales Line"; FromSalesShipmentLine: Record "Sales Shipment Line"; RecalculateLines: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ToDocumentLine: RecordRef;
    begin
        if not RecalculateLines then begin
            ToDocumentLine.GetTable(ToSalesLine);
            CommissionLineMgrResolver.GetSalesLineMgr().CopyFromPostedDoc(FromSalesShipmentLine."Document No.", FromSalesShipmentLine."Line No.", ToDocumentLine);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesLineBuffer, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopySalesLineFromSalesLineBuffer"(var ToSalesLine: Record "Sales Line"; FromSalesInvLine: Record "Sales Invoice Line"; RecalculateLines: Boolean; ToSalesHeader: Record "Sales Header"; var FromSalesLineBuf: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ToDocumentLine: RecordRef;
    begin
        if (FromSalesLineBuf.Type = FromSalesLineBuf.Type::Item) and (FromSalesLineBuf.Quantity <> 0) and
           (ToSalesHeader."Document Type" <> ToSalesHeader."Document Type"::Quote) and
           (ToSalesHeader."Document Type" <> ToSalesHeader."Document Type"::"Blanket Order") then
            if not RecalculateLines then begin
                ToDocumentLine.GetTable(ToSalesLine);
                CommissionLineMgrResolver.GetSalesLineMgr().CopyFromPostedDoc(FromSalesInvLine."Document No.", FromSalesInvLine."Line No.", ToDocumentLine);
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromSalesCrMemoLineBuffer, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopySalesLineFromSalesCrMemoLineBuffer"(var ToSalesLine: Record "Sales Line"; FromSalesCrMemoLine: Record "Sales Cr.Memo Line"; RecalculateLines: Boolean; FromSalesLineBuf: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ToDocumentLine: RecordRef;
    begin
        if (FromSalesLineBuf.Type = FromSalesLineBuf.Type::Item) and (FromSalesLineBuf.Quantity <> 0) then
            if not RecalculateLines then begin
                ToDocumentLine.GetTable(ToSalesLine);
                CommissionLineMgrResolver.GetSalesLineMgr().CopyFromPostedDoc(FromSalesCrMemoLine."Document No.", FromSalesCrMemoLine."Line No.", ToDocumentLine);
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopySalesLineFromReturnRcptLineBuffer, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopySalesLineFromReturnRcptLineBuffer"(var ToSalesLine: Record "Sales Line"; FromReturnReceiptLine: Record "Return Receipt Line"; RecalculateLines: Boolean; CopyItemTrkg: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ToDocumentLine: RecordRef;
    begin
        if CopyItemTrkg then
            if not RecalculateLines then begin
                ToDocumentLine.GetTable(ToSalesLine);
                CommissionLineMgrResolver.GetSalesLineMgr().CopyFromPostedDoc(FromReturnReceiptLine."Document No.", FromReturnReceiptLine."Line No.", ToDocumentLine);
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyPurchLineFromPurchRcptLineBuffer, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopyPurchLineFromPurchRcptLineBuffer"(var ToPurchaseLine: Record "Purchase Line"; FromPurchRcptLine: Record "Purch. Rcpt. Line"; RecalculateLines: Boolean; CopyItemTrkg: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ToDocumentLine: RecordRef;
    begin
        if CopyItemTrkg then
            if not RecalculateLines then begin
                ToDocumentLine.GetTable(ToPurchaseLine);
                CommissionLineMgrResolver.GetPurchaseLineMgr().CopyFromPostedDoc(FromPurchRcptLine."Document No.", FromPurchRcptLine."Line No.", ToDocumentLine);
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyPurchLineFromPurchLineBuffer, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopyPurchLineFromPurchLineBuffer"(var ToPurchLine: Record "Purchase Line"; FromPurchInvLine: Record "Purch. Inv. Line"; RecalculateLines: Boolean; ToPurchHeader: Record "Purchase Header"; FromPurchLineBuf: Record "Purchase Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ToDocumentLine: RecordRef;
    begin
        if (FromPurchLineBuf.Type = FromPurchLineBuf.Type::Item) and (FromPurchLineBuf.Quantity <> 0) and (FromPurchLineBuf."Prod. Order No." = '') and
           (ToPurchHeader."Document Type" <> ToPurchHeader."Document Type"::Quote) and
           (ToPurchHeader."Document Type" <> ToPurchHeader."Document Type"::"Blanket Order") then
            if not RecalculateLines then begin
                ToDocumentLine.GetTable(ToPurchLine);
                CommissionLineMgrResolver.GetPurchaseLineMgr().CopyFromPostedDoc(FromPurchInvLine."Document No.", FromPurchInvLine."Line No.", ToDocumentLine);
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyPurchLineFromPurchCrMemoLineBuffer, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopyPurchLineFromPurchCrMemoLineBuffer"(var ToPurchaseLine: Record "Purchase Line"; FromPurchCrMemoLine: Record "Purch. Cr. Memo Line"; RecalculateLines: Boolean; FromPurchLineBuf: Record "Purchase Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ToDocumentLine: RecordRef;
    begin
        if (FromPurchLineBuf.Type = FromPurchLineBuf.Type::Item) and (FromPurchLineBuf.Quantity <> 0) and (FromPurchLineBuf."Prod. Order No." = '') then
            if not RecalculateLines then begin
                ToDocumentLine.GetTable(ToPurchaseLine);
                CommissionLineMgrResolver.GetPurchaseLineMgr().CopyFromPostedDoc(FromPurchCrMemoLine."Document No.", FromPurchCrMemoLine."Line No.", ToDocumentLine);
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterCopyPurchLineFromReturnShptLineBuffer, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterCopyPurchLineFromReturnShptLineBuffer"(var ToPurchaseLine: Record "Purchase Line"; FromReturnShipmentLine: Record "Return Shipment Line"; RecalculateLines: Boolean; CopyItemTrkg: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        ToDocumentLine: RecordRef;
    begin
        if CopyItemTrkg then
            if not RecalculateLines then begin
                ToDocumentLine.GetTable(ToPurchaseLine);
                CommissionLineMgrResolver.GetPurchaseLineMgr().CopyFromPostedDoc(FromReturnShipmentLine."Document No.", FromReturnShipmentLine."Line No.", ToDocumentLine);
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnAfterSetDefaultValuesToPurchLine, '', false, false)]
    local procedure "Copy Document Mgt._OnAfterSetDefaultValuesToPurchLine"(var ToPurchaseLine: Record "Purchase Line")
    begin
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        ToPurchaseLine."BETFN Commission Code" := '';
#pragma warning restore PC0037
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry, '', false, false)]
    local procedure "Copy Document Mgt._OnCopySalesDocUpdateHeaderOnBeforeUpdateCustLedgerEntry"(var ToSalesHeader: Record "Sales Header")
    begin
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        ToSalesHeader."BET FN Created From Commission" := false;
#pragma warning restore PC0037
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry, '', false, false)]
    local procedure "Copy Document Mgt._OnCopyPurchDocUpdateHeaderOnBeforeUpdateVendLedgerEntry"(var ToPurchaseHeader: Record "Purchase Header")
    begin
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        ToPurchaseHeader."BET FN Created From Commission" := false;
#pragma warning restore PC0037
    end;
}