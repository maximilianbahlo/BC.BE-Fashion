/// <summary>
/// Codeunit contains event subscribers for codeunit 7022 "Item Journal Line - Price".
/// Modules: [fn-core] [price-calculation]
/// </summary>
codeunit 5079268 "BET FN C7022ItemJnlLnPrEH"
{

    // #todo https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/13192
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Journal Line - Price", 'OnAfterAddSources', '', false, false)]
    // local procedure GetLineWithPriceBETFN(var ItemJournalLine: Record "Item Journal Line"; PriceType: Enum "Price Type"; var PriceSourceList: Codeunit "Price Source List")
    // var
    //     BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    // begin
    //     // [price-calculation] Use retail customer price group
    //     BETFNSalesPriceCalcFuncs.SetRetailCustomerPriceGroup(PriceType, PriceSourceList);
    // end;

}
