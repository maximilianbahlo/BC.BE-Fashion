/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232571 "BET FN Sales Price Functions"
{
    // beterna KWE 30.08.2019 - angelegt

    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
    ObsoleteTag = '19.08.2021 BE-Fashion 18.3';

    trigger OnRun()
    begin
    end;

    procedure OnBeforeValidateCurrencyCode_FN(var SalesPrice_PT: Record "Sales Price"; var xSalesPrice_PT: Record "Sales Price"; CurrFieldNo_P: Integer)
    var
        CustomerPriceGroup_LT: Record "Customer Price Group";
    begin
        // beterna KWE 30.08.2019
        // Übernommen aus TAB7002 "Sales Price" Currency Code - OnValidate().

        if SalesPrice_PT."Sales Type" = SalesPrice_PT."Sales Type"::"Customer Price Group" then
            if CustomerPriceGroup_LT.Get(SalesPrice_PT."Sales Code") then
                SalesPrice_PT.TestField(SalesPrice_PT."Currency Code", CustomerPriceGroup_LT."BET FN Currency Code");
    end;

    procedure OnValidateSalesCodeOnAfterGetCustomerPriceGroup_FN(var SalesPrice_PT: Record "Sales Price"; CustomerPriceGroup_PT: Record "Customer Price Group")
    begin
        // beterna KWE 30.08.2019
        // Übernommen aus TAB7002 "Sales Price" Sales Code - OnValidate().

        SalesPrice_PT.Validate(SalesPrice_PT."Currency Code", CustomerPriceGroup_PT."BET FN Currency Code");
    end;
}

