namespace BeTerna.Fashion.Demo.Pricing;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Foundation.NoSeries;
codeunit 5240975 "Create Pricing No Series"
{
    Access = Internal;

    var
        NoSeries: Record "No. Series";
        CoreNo: Codeunit "Create Core No Series";
        PriceLabels: Codeunit "Pricing Labels";

    trigger OnRun()
    begin
        CreateRetailPriceNoSeries();
        CreatePriceslistNoSeries();
    end;

    procedure CreateRetailPriceNoSeries()
    begin
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, PriceLabels.GetRetailLbl(), PriceLabels.GetRetailLbl(), true, true, '5000000', '');
    end;

    procedure CreatePriceslistNoSeries()
    begin
        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, PriceLabels.GetPriceListLbl(), PriceLabels.GetPriceListLbl(), true, true, '6000000', '');
    end;
}