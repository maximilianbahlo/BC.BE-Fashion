/// <summary>
/// Codeunit contains event subscribers for codeunit-74 "Purch.-Get Receipt".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407883 "BET FN C74PurchGetReceiptEH"
{
    Access = Public;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", OnAfterPurchRcptLineSetFilters, '', false, false)]
    local procedure OnAfterPurchRcptLineSetFilters_FN(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchaseHeader: Record "Purchase Header")
    var
        PurchGetReceiptFunctions_LC: Codeunit "BET FN Purchase Get Rcpt Funcs";
    begin
        // [cronus-object-functions] Set filters on "Purch. Rcpt. Line"
        PurchGetReceiptFunctions_LC.SetPurchRcptLineFilters(PurchRcptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", OnBeforeInsertInvoiceLineFromReceiptLine, '', false, false)]
    local procedure OnBeforeInsertInvoiceLineFromReceiptLine(PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchHeader: Record "Purchase Header"; TransferLine: Boolean)
    var
        BETFNPurchaseGetRcptFuncs: Codeunit "BET FN Purchase Get Rcpt Funcs";
    begin
        // [cronus-object-functions]
        #region currency-planning
        BETFNPurchaseGetRcptFuncs.CheckFixedExchangeRate(PurchRcptHeader, PurchHeader, TransferLine);
        #endregion currency-planning
    end;
}

