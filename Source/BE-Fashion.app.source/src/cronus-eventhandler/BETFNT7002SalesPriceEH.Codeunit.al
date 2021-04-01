/// <summary>
/// Codeunit contains event subscribers for table 7002 "Sales Price".
/// </summary>
codeunit 5232639 "BET FN T7002SalesPriceEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Price", 'OnBeforeValidateEvent', 'Currency Code', false, false)]
    local procedure OnBeforeValidateCurrencyCode(var Rec: Record "Sales Price"; var xRec: Record "Sales Price"; CurrFieldNo: Integer)
    var
        SalesPriceFunctions_LC: Codeunit "BET FN Sales Price Functions";
    begin
        // replaced by codeunit 5079248 BETFNOnBeforeValidateCurrencyCode()
        SalesPriceFunctions_LC.OnBeforeValidateCurrencyCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Price", 'OnValidateSalesCodeOnAfterGetCustomerPriceGroup', '', false, false)]
    local procedure OnValidateSalesCodeOnAfterGetCustomerPriceGroup(var Salesprice: Record "Sales Price"; CustPriceGroup: Record "Customer Price Group")
    var
        SalesPriceFunctions_LC: Codeunit "BET FN Sales Price Functions";
    begin
        // replaced by codeunit 5079248 BETFNOnAfterCopyToPriceSource()
        SalesPriceFunctions_LC.OnValidateSalesCodeOnAfterGetCustomerPriceGroup_FN(Salesprice, CustPriceGroup);
    end;
}

