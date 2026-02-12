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
    /// <param name="ReturnShptLine_PT">VAR Record "Return Shipment Line".</param>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure SetFNFilters(var ReturnShptLine_PT: Record "Return Shipment Line"; PurchaseHeader_PT: Record "Purchase Header")
    begin
        // FN-Währungsfeld filtern
        // Ursprünglich aus COD6648 "Purch.-Get Return Shipments"
        ReturnShptLine_PT.SetRange("Currency Code"); // Cronus Filter zurücksetzen
        ReturnShptLine_PT.SetRange("BET FN Currency Code Normal", PurchaseHeader_PT."Currency Code");
    end;
}

