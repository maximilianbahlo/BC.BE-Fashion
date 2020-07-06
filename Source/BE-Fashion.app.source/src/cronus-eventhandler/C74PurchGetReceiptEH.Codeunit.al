codeunit 5407883 C_74_PurchGetReceipt_EH
{
    // beterna SKe 17.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", 'OnCreateInvLinesOnBeforeFind', '', false, false)]
    local procedure OnCreateInvLinesOnBeforeFind_FN(var PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        PurchGetReceiptFunctions_LC: Codeunit "Purch.-Get Receipt Functions";
    begin
        // beterna SKe 17.07.2019
        PurchGetReceiptFunctions_LC.SetCompleteinInvoice(PurchRcptLine, false); // beterna CLI 19.10.2018 - #1227
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", 'OnAfterPurchRcptLineSetFilters', '', false, false)]
    local procedure OnAfterPurchRcptLineSetFilters_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchGetReceiptFunctions_LC: Codeunit "Purch.-Get Receipt Functions";
    begin
        // beterna SKe 17.07.2019
        PurchGetReceiptFunctions_LC.SetCompleteinInvoice(PurchRcptLine, false); // beterna CLI 19.10.2018 - #1227
    end;
}

