namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Sales.Setup;
using Microsoft.Foundation.NoSeries;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240946 "Sales No. Series Setup"
{
    Access = Internal;
    Permissions =
        tabledata "Sales & Receivables Setup" = rimd,
        tabledata "No. Series" = rimd,
        tabledata "BET FN Commission Setup" = rimd;

    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        NoSeries: Record "No. Series";
        CoreNo: Codeunit "Create Core No Series";

    trigger OnRun()
    begin
        CreateSalesNoSeries();
        SalesAndReceivablesNoSeries();
        CreateCommissionNoSeries();
    end;

    procedure CreateSalesNoSeries()
    var
        CreateCoreNoSeries: Codeunit "Create Core No Series";
    begin
        Clear(NoSeries);
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'V-AUFTR', 'Verkaufauftrag', true, false, 'VAUFTR000001', '');
        Clear(NoSeries);
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'V-LIEF', 'Verkaufslieferung', true, false, 'VLIEF000001', '');
        Clear(NoSeries);
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'V-RG', 'Verkaufsrechnung', true, false, 'VRG000001', '');
        Clear(NoSeries);
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'V-RG+', 'Gebuchte Verkaufsrechnung', true, false, 'VRG+00001', '');
        Clear(NoSeries);
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'V-ANGEB', 'Verkaufsangebot', true, false, 'VANGEB000001', '');
    end;

    local procedure SalesAndReceivablesNoSeries()
    var
        LibraryUtility: Codeunit "Library - Utility";
    begin
        SalesReceivablesSetup.Validate("Order Nos.", 'V-AUFTR');
        SalesReceivablesSetup.Validate("Posted Shipment Nos.", 'S-SHPT');
        SalesReceivablesSetup.Validate("Invoice Nos.", 'V-RG');
        SalesReceivablesSetup.Validate("Posted Invoice Nos.", 'V-RG+');
        SalesReceivablesSetup.Validate("Quote Nos.", 'S-QUO');
        SalesReceivablesSetup.Validate("Price List Nos.", 'S-PL');

        if LibraryUtility.NoSeriesExists('CUST') then
            SalesReceivablesSetup.Validate("Customer Nos.", 'CUST')
        else
            SalesReceivablesSetup.Validate("Customer Nos.", 'DEB');

        SalesReceivablesSetup.Validate("Return Order Nos.", 'VATNOTIF');
        SalesReceivablesSetup.Validate("Blanket Order Nos.", 'S-BLK');
        SalesReceivablesSetup.Modify();
    end;

    local procedure CreateCommissionNoSeries()
    begin
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Insert();
        end;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'PROV', 'Commission', true, false, 'P000001', '');
        BETFNCommissionSetup.Validate("Commission Nos.", 'PROV');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'PROVABR', 'Account Documents', true, false, 'PA000001', '');
        BETFNCommissionSetup.Validate("Account Document Nos.", 'PROVABR');

        BETFNCommissionSetup.Modify();
    end;
}