/// <summary>
/// Codeunit contains event subscribers for codeunit 7020 "Sales Line - Price".
/// Modules: [fn-core] [price-calculation]
/// </summary>
codeunit 5079263 "BET FN C7020 Sls Line Price EH"
{

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Line - Price", 'OnAfterFillBuffer', '', false, false)]
    local procedure OnAfterFillBufferBETFN(var PriceCalculationBuffer: Record "Price Calculation Buffer"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [fn-core] [price-calculation] Add additional values from sales line to price calc buffer
        BETFNSalesPriceCalcFuncs.CopyValuesFromSalesLineToBuffer(PriceCalculationBuffer, SalesLine);
    end;

}
