namespace BeTerna.Fashion.Purchase.OrderMatrix.Subscriber;

using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Utilities;

codeunit 5618881 "C6620 CopyDocumentMgt EH"
{
    Access = Internal;

    trigger OnRun()
    begin
    end;

#pragma warning disable LC0095
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnBeforeModifyPurchHeader, '', false, false)]
    local procedure "Copy Document Mgt._OnBeforeModifyPurchHeader"(var ToPurchHeader: Record "Purchase Header"; FromDocType: Option; FromDocNo: Code[20]; IncludeHeader: Boolean; FromDocOccurenceNo: Integer; FromDocVersionNo: Integer; RecalculateLines: Boolean; FromPurchaseHeader: Record "Purchase Header"; FromPurchInvHeader: Record "Purch. Inv. Header"; FromPurchCrMemoHeader: Record "Purch. Cr. Memo Hdr."; OldPurchaseHeader: Record "Purchase Header")
    begin
        ToPurchHeader.Validate("BET FN Matrix Input Completed", false);
        ToPurchHeader.Validate("BET FN SkipMatrixCheckonRel", false);
    end;
#pragma warning restore LC0095
}