/// <summary>
/// Codeunit BET FN Consgt. Inv. Mgt. Def (ID 5079336).
/// </summary>
codeunit 5079336 "BET FN Consgt. Inv. Mgt. Def"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    /// <summary>
    /// FindPurchRcptLinesFromEDIExportEntry.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    /// <param name="EDIExportEntry">Record "BET FN EDI Export Entry".</param>
    /// <param name="TempPurchRcptLine">Temporary VAR Record "Purch. Rcpt. Line".</param>
    /// <param name="TempReturnShptLine">Temporary VAR Record "Return Shipment Line".</param>
    procedure FindPurchRcptLinesFromEDIExportEntry(PurchaseHeader: Record "Purchase Header"; EDIExportEntry: Record "BET FN EDI Export Entry"; var TempPurchRcptLine: Record "Purch. Rcpt. Line" temporary; var TempReturnShptLine: Record "Return Shipment Line" temporary)
    var
        BETFNConsignmentInvoicing: Interface "BET FN Consignment Invoicing";
    begin
        GetInterface(BETFNConsignmentInvoicing);
        BETFNConsignmentInvoicing.FindPurchRcptLinesFromEDIExportEntry(PurchaseHeader, EDIExportEntry, TempPurchRcptLine, TempReturnShptLine);
    end;

    local procedure GetInterface(var BETFNConsignmentInvoicing: Interface "BET FN Consignment Invoicing")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        BETFNConsignmentInvoicing := BETFNFashionSetup."Consignment Invoicing";
    end;
}