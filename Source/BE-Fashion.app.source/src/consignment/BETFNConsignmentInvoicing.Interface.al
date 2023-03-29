interface "BET FN Consignment Invoicing"
{
    /// <summary>
    /// Finds Purchase Receipt Lines from EDI Export Entry
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="EDIExportEntry"></param>
    /// <param name="TempPurchRcptLine"></param>
    /// <param name="ReturnShptLine"></param>
    procedure FindPurchRcptLinesFromEDIExportEntry(PurchaseHeader: Record "Purchase Header"; EDIExportEntry: Record "BET FN EDI Export Entry"; var TempPurchRcptLine: Record "Purch. Rcpt. Line" temporary; var TempReturnShptLine: Record "Return Shipment Line" temporary);
}