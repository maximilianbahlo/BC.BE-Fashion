namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Sales.Setup;
using Microsoft.Foundation.NoSeries;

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
        SalesAndReceivablesNoSeries();
        CreateCommissionNoSeries();
    end;

    local procedure SalesAndReceivablesNoSeries()
    begin
        SalesReceivablesSetup.Validate("Order Nos.", 'V-AUFTR');
        SalesReceivablesSetup.Validate("Posted Shipment Nos.", 'S-SHPT');
        SalesReceivablesSetup.Validate("Invoice Nos.", 'V-RG');
        SalesReceivablesSetup.Validate("Posted Invoice Nos.", 'V-RG+');
        SalesReceivablesSetup.Validate("Quote Nos.", 'S-QUO');
        SalesReceivablesSetup.Validate("Price List Nos.", 'S-PL');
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