/// <summary>
/// Interface_"BET FN Consignment Invoicing."
/// </summary>
interface "BET FN Consignment Invoicing"
{
    Access = Public;

    /// <summary>
    /// Finds Purchase Receipt Lines from EDI Export Entry
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="EDIExportEntry"></param>
    /// <param name="TempPurchRcptLine"></param>
    /// <param name="TempReturnShptLine">Temporary VAR Record "Return Shipment Line".</param>
    procedure FindPurchRcptLinesFromEDIExportEntry(PurchaseHeader: Record "Purchase Header"; EDIExportEntry: Record "BET FN EDI Export Entry"; var TempPurchRcptLine: Record "Purch. Rcpt. Line" temporary; var TempReturnShptLine: Record "Return Shipment Line" temporary);
}