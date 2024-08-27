/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232577 "BET FN SK Unit Functions"
{

    /// <summary>
    /// SetVendorItemNoToUppercase.
    /// </summary>
    /// <param name="StockkeepingUnit_PT">VAR Record "Stockkeeping Unit".</param>
    /// <param name="xStockkeepingUnit_PT">VAR Record "Stockkeeping Unit".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    [Obsolete('#30470', '23.4')]
    procedure SetVendorItemNoToUppercase(var StockkeepingUnit_PT: Record "Stockkeeping Unit"; var xStockkeepingUnit_PT: Record "Stockkeeping Unit"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 19.08.2019
        // Übernommen aus TAB5700 Vendor Item No. - OnValidate().
        StockkeepingUnit_PT."Vendor Item No." := UpperCase(StockkeepingUnit_PT."Vendor Item No.");
    end;
}

