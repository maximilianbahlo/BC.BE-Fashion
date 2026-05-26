#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594477 "BET FD Create Shipping Cost"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateShippingCosts();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo shipping costs
    /// </summary>
    /// <param name="BETFNShippingCost"></param>
    /// <param name="TypeOfCalculation"></param>
    /// <param name="ShippingAgentCode"></param>
    /// <param name="ShippingAgentServiceCode"></param>
    /// <param name="ShippingUnit"></param>
    /// <param name="CountryCode"></param>
    /// <param name="Weightto/Volumeto/No.ofShUnit"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="Costs"></param>
    /// <param name="Description"></param>
    /// <param name="Inland/Abroad"></param>
    local procedure CreateShippingCost(var BETFNShippingCost: Record "BET FN Shipping Cost"; TypeOfCalculation: Option; ShippingAgentCode: Code[20];
    ShippingAgentServiceCode: Code[10]; ShippingUnit: Code[10]; CountryCode: Code[10]; "Weightto/Volumeto/No.ofShUnit": Decimal; CurrencyCode: Code[10];
    Costs: Decimal; Description: Text[30]; "Inland/Abroad": Option)
    begin
        BETFNShippingCost.Init();
#pragma warning disable AL0603
        BETFNShippingCost."Type of Calculation" := TypeOfCalculation;
#pragma warning restore AL0603
        BETFNShippingCost."Shipping Agent Code" := ShippingAgentCode;
        if ShippingAgentServiceCode <> '' then
            BETFNShippingCost."Shipping Agent Service Code" := ShippingAgentServiceCode;
        if ShippingUnit <> '' then
            BETFNShippingCost.Validate("Shipping Unit", ShippingUnit);
        BETFNShippingCost."Country Code" := CountryCode;
        BETFNShippingCost."Weightto/Volumeto/No.ofShUnit" := "Weightto/Volumeto/No.ofShUnit";
        if CurrencyCode <> '' then
            BETFNShippingCost."Currency Code" := CurrencyCode;
        BETFNShippingCost.Costs := Costs;
        BETFNShippingCost.Description := Description;
        BETFNShippingCost."Inland/Abroad" := "Inland/Abroad";
        BETFNShippingCost.Insert(true);
    end;

    /// <summary>
    /// Creates fashion shipping costs
    /// </summary>
    local procedure CreateShippingCosts()
    var
        BETFNShippingCost: Record "BET FN Shipping Cost";
    begin
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 0, 'UPS', '', '', 'DE', 5.0, '', 3.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 0, 'UPS', '', '', 'DE', 7.0, '', 5.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 0, 'UPS', '', '', 'DE', 9.0, '', 8.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 0, 'UPS', '', '', 'DE', 20.0, '', 10.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 0, 'UPS', '', '', 'DE', 30.0, '', 20.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 1, 'UPS', '', '', 'DE', 0.2, '', 1.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 1, 'UPS', '', '', 'DE', 0.4, '', 2.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 1, 'UPS', '', '', 'DE', 0.6, '', 3.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 1, 'UPS', '', '', 'DE', 1.0, '', 5.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 1, 'UPS', '', '', 'DE', 1.5, '', 6.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 1, 'UPS', '', '', 'DE', 2.0, '', 7.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '080', 'DE', 3.0, '', 5.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '080', 'DE', 5.0, '', 7.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '080', 'DE', 8.0, '', 9.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '080', 'DE', 10.0, '', 15.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '080', 'DE', 15.0, '', 16.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '080', 'DE', 20.0, '', 25.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '081', 'DE', 3.0, '', 5.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '081', 'DE', 5.0, '', 7.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '081', 'DE', 8.0, '', 9.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '081', 'DE', 10.0, '', 15.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '081', 'DE', 15.0, '', 16.00, '', 0);
        Clear(BETFNShippingCost);
        CreateShippingCost(BETFNShippingCost, 2, 'UPS', '', '081', 'DE', 20.0, '', 25.00, '', 0);
    end;
}