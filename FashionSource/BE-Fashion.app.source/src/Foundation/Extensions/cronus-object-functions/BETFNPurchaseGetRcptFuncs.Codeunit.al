/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138674 "BET FN Purchase Get Rcpt Funcs"
{
    Access = Public;
    Permissions = tabledata "Purchase Header" = m,
        tabledata "Purchase Line" = r;

    /// <summary>
    /// Set filter on "Purch. Rcpt. Line" for field "Complete in Invoice".
    /// </summary>
    /// <param name="PurchRcptLine">The purchase receipt line record to apply the filter to.</param>
    /// <param name="FilterValue">The value to set in the "BET FN Complete In Invoice" filter.</param>
    [Obsolete('#49520 Pending removal - Filter is set in procedure SetPurchRcptLineFilters (will be removed in 30.0)', '28.2')]
    procedure SetCompleteInInvoice2(var PurchRcptLine: Record "Purch. Rcpt. Line"; FilterValue: Boolean)
    begin
        PurchRcptLine.SetRange("BET FN Complete In Invoice", FilterValue);
    end;

    /// <summary>
    /// Set filters on "Purch. Rcpt. Line".
    /// </summary>
    /// <param name="PurchRcptLine">The purchase receipt line record to apply the receipt-line filters to.</param>
    procedure SetPurchRcptLineFilters(var PurchRcptLine: Record "Purch. Rcpt. Line")
    begin
        PurchRcptLine.SetRange("Buy-from Vendor No."); // Intentionally clear the Buy-from filter to override base filtering when fetching receipt lines.
        PurchRcptLine.SetRange("BET FN Complete In Invoice", false);
    end;

    /// <summary>
    /// Checks, if there is a fixed exchange rate on the purchase header and the purchase receipt header.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header" which is being checked and possibly updated</param>
    /// <param name="TransferLine">Boolean that indicates wether a line should be transferred, 'false' if exchange rate differs</param>
    /// <param name="PurchRcptHeader">associated purchase receipt document (Record "Purch. Rcpt. Header")</param>
    /// <remarks>
    /// - If the purchase document is empty, the exchange rate from the purchase receipt document is applied.  
    /// - If a fixed exchange rate is already set and differs, an error message is displayed, and the transfer is prevented.
    /// </remarks>
    procedure CheckFixedExchangeRate(PurchRcptHeader: Record "Purch. Rcpt. Header"; PurchaseHeader: Record "Purchase Header"; TransferLine: Boolean)
    var
        DifferentCurrencyFactorMsg: Label 'The %1 on the %2 %3 and the %4 %5 there are different.', Comment = 'DEU=Der %1 auf dem %2 %3 und auf dem %4 %5 sind unterschiedlich.;ENU=The %1 on the %2 %3 and the %4 %5 there are different.';
    begin
        // [currency-planning]
        if IsEmptyInvoice(PurchaseHeader) then begin
            PurchaseHeader."BET FN Fixed Exchange Rate" := PurchRcptHeader."BET FN Fixed Exchange Rate";
            if PurchaseHeader."BET FN Fixed Exchange Rate" then
                PurchaseHeader.Validate("Currency Factor", PurchRcptHeader."Currency Factor");
            PurchaseHeader.Modify();
        end else
            if (PurchaseHeader."BET FN Fixed Exchange Rate") then
                if PurchRcptHeader."Currency Factor" <> PurchaseHeader."Currency Factor" then begin
                    Message(DifferentCurrencyFactorMsg, PurchaseHeader.FieldCaption("Currency Factor"), PurchaseHeader.TableCaption(), PurchaseHeader."No.", PurchRcptHeader.TableCaption(), PurchRcptHeader."No.");
                    TransferLine := false;
                end;
    end;

    /// <summary>
    /// Checks whether purchase invoice contains any purchase lines.
    /// </summary>
    /// <param name="PurchaseHeader">purchase document (Record "Purchase Header") to be checked checked</param>
    /// <returns>Return Boolean 'true' if the purchase document has no associated purchase lines, otherwise 'false'</returns>
    procedure IsEmptyInvoice(PurchaseHeader: Record "Purchase Header"): Boolean
    var
        PurchaseLine: Record "Purchase Line";
    begin
        // [currency-planning]
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        exit(PurchaseLine.IsEmpty());
    end;
}

