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
    local procedure CopyDocumentMgt_OnBeforeModifyPurchHeader(var ToPurchHeader: Record "Purchase Header")
    begin
        ToPurchHeader.Validate("BET FN Matrix Input Completed", false);
        ToPurchHeader.Validate("BET FN SkipMatrixCheckonRel", false);
    end;
#pragma warning restore LC0095
}