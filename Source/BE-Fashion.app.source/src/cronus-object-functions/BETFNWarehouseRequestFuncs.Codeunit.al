/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079414 "BET FN Warehouse Request Funcs"
{


    /// <summary>
    /// InsertCurrencyCodeFromPurchHeader.
    /// </summary>
    /// <param name="WhseRqst_PT">VAR Record "Warehouse Request".</param>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure InsertCurrencyCodeFromPurchHeader(var WhseRqst_PT: Record "Warehouse Request"; PurchHeader_PT: Record "Purchase Header")
    begin
        // beterna CLI 25.02.19
        WhseRqst_PT."BET FN Currency Code" := PurchHeader_PT."Currency Code";
    end;
}

