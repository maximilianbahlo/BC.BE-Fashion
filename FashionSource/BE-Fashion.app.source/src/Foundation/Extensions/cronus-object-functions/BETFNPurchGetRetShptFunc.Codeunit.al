/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138684 "BET FN Purch Get Ret Shpt Func"
{
    Access = Public;

    /// <summary>
    /// SetFNFilters.
    /// </summary>
    /// <param name="ReturnShipmentLine">VAR Record "Return Shipment Line".</param>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    procedure SetFNFilters(var ReturnShipmentLine: Record "Return Shipment Line"; PurchaseHeader: Record "Purchase Header")
    begin
        if PurchaseHeader."Buy-from Vendor No." = PurchaseHeader."Pay-to Vendor No." then begin
            ReturnShipmentLine.SetCurrentKey("Buy-from Vendor No.");
            ReturnShipmentLine.SetRange("Buy-from Vendor No.", PurchaseHeader."Buy-from Vendor No.");
        end else begin
            ReturnShipmentLine.SetCurrentKey("Pay-to Vendor No.");
            ReturnShipmentLine.SetRange("Pay-to Vendor No.", PurchaseHeader."Pay-to Vendor No.");
        end;
        // FN-Währungsfeld filtern
        ReturnShipmentLine.SetRange("Currency Code"); // Cronus Filter zurücksetzen
        ReturnShipmentLine.SetRange("BET FN Currency Code Normal", PurchaseHeader."Currency Code");
        ReturnShipmentLine.SetRange("BET FN Complete In Cr Memo", false);

    end;
}

