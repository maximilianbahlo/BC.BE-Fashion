/// <summary>
/// Codeunit contains event subscribers for table 7000 "Price List Header".
/// Modules: [fn core] [price-calculation]
/// </summary>
codeunit 5079248 "BET FN T7000PriceListHeaderEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Price List Header", OnAfterCopyFromPriceSource, '', false, false)]
    local procedure PriceListHeader_OnAfterCopyFromPriceSource(var sender: Record "Price List Header"; PriceSource: Record "Price Source")
    var
        BETFNPriceListMgt: Codeunit "BET FN Price Calculation Mgt";
    begin
        // [fn core] [price-calculation] Copy currency code from customer price group to price list header.
        BETFNPriceListMgt.GetCurrencyCodeFromCustomerPriceGroup(sender, PriceSource)
    end;

    [EventSubscriber(ObjectType::Table, Database::"Price List Header", OnBeforeValidateEvent, "Currency Code", false, false)]
    local procedure PriceListHeader_OnBeforeValidateEvent_CurrencyCode(var Rec: Record "Price List Header"; var xRec: Record "Price List Header")
    var
        BETFNPriceListMgt: Codeunit "BET FN Price Calculation Mgt";
    begin
        // [fn core] [price-calculation] Check if the currency code of the price list header corresponds to the currency code of the customer price group.
        BETFNPriceListMgt.CheckIfCurrencyBelongsToCustPrGroup(Rec, xRec);
    end;
}
