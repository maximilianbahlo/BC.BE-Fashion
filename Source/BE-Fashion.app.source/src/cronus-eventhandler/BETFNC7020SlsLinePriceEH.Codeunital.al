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
        // [price-calculation] Add additional values from sales line to price calc buffer
        BETFNSalesPriceCalcFuncs.CopyValuesFromSalesLineToBuffer(PriceCalculationBuffer, SalesHeader, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Line - Price", 'OnAfterSetPrice', '', false, false)]
    local procedure OnAfterFillBestLine_FN(var SalesLine: Record "Sales Line"; PriceListLine: Record "Price List Line"; AmountType: Enum "Price Amount Type")
    var
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [price-calculation] "Suggested Retail Price" auf Sales Line füllen.
        BETFNSalesPriceCalcFuncs.SetSuggestedRetailPriceV16(SalesLine, PriceListLine, AmountType);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Line - Price", 'OnAfterGetDocumentDate', '', false, false)]
    local procedure OnAfterGetDocumentDate_FN(var DocumentDate: Date; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line")
    var
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [price-calculation] Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums.
        BETFNSalesPriceCalcFuncs.FindSalesPriceWithShipmentDateV16(DocumentDate, SalesLine);
    end;

}
