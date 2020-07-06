codeunit 5232639 T_7002_SalesPrice_EH
{
    // beterna KWE 30.08.2019 - angelegt
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Price", 'OnBeforeValidateEvent', 'Currency Code', false, false)]
    local procedure OnBeforeValidateCurrencyCode(var Rec: Record "Sales Price"; var xRec: Record "Sales Price"; CurrFieldNo: Integer)
    var
        SalesPriceFunctions_LC: Codeunit "Sales Price Functions";
    begin
        // beterna KWE 30.08.2019
        SalesPriceFunctions_LC.OnBeforeValidateCurrencyCode_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Price", 'OnValidateSalesCodeOnAfterGetCustomerPriceGroup', '', false, false)]
    local procedure OnValidateSalesCodeOnAfterGetCustomerPriceGroup(var Salesprice: Record "Sales Price"; CustPriceGroup: Record "Customer Price Group")
    var
        SalesPriceFunctions_LC: Codeunit "Sales Price Functions";
    begin
        // beterna KWE 30.08.2019
        SalesPriceFunctions_LC.OnValidateSalesCodeOnAfterGetCustomerPriceGroup_FN(Salesprice, CustPriceGroup);
    end;
}

