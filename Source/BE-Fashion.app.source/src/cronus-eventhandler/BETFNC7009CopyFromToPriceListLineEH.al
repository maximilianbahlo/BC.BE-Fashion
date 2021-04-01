/// <summary>
/// Codeunit contains event subscribers for Codeunit 7009 CopyFromToPriceListLine.
/// Codeunit migrates sales and purchase prices to v16 price calculation when feature is activated.
/// Modules: [price-calculation]
/// </summary>
codeunit 5079249 "BET FN C7009CopyFromToPriceEH"
{

    [EventSubscriber(ObjectType::Codeunit, Codeunit::CopyFromToPriceListLine, 'OnCopyFromSalesPrice', '', false, false)]
    procedure CopyFromSalesPriceHandler(var SalesPrice: Record "Sales Price"; var PriceListLine: Record "Price List Line");
    begin
        // [price-calculation] V16 Price Calculation Migration
        PriceListLine."BET FN Origin Price Incl VAT" := SalesPrice."BET FN Origin Price Incl VAT";
        PriceListLine."BET FN Price List Code" := SalesPrice."BET FN Price List Code";
        PriceListLine."BET FN Suggested Retail Price" := SalesPrice."BET FN Suggested Retail Price";
    end;
}
