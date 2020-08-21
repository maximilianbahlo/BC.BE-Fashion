/// <summary>
/// Codeunit contains event subscribers for codeunit 74 "Purch.-Get Receipt".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407883 C_74_PurchGetReceipt_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", 'OnCreateInvLinesOnBeforeFind', '', false, false)]
    local procedure OnCreateInvLinesOnBeforeFind_FN(var PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        PurchGetReceiptFunctions_LC: Codeunit "Purch.-Get Receipt Functions";
    begin
        // [cronus-object-functions] Set filter on "Purch. Rcpt. Line" for field "Complete in Invoice".
        PurchGetReceiptFunctions_LC.SetCompleteinInvoice(PurchRcptLine, false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", 'OnAfterPurchRcptLineSetFilters', '', false, false)]
    local procedure OnAfterPurchRcptLineSetFilters_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchGetReceiptFunctions_LC: Codeunit "Purch.-Get Receipt Functions";
    begin
        // [cronus-object-functions] Set filter on "Purch. Rcpt. Line" for field "Complete in Invoice".
        PurchGetReceiptFunctions_LC.SetCompleteinInvoice(PurchRcptLine, false);
    end;
}

