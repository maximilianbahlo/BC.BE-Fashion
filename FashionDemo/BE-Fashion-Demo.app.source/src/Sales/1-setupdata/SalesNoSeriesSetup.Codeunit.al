namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.NoSeries;
using Microsoft.Sales.Setup;

codeunit 5241246 "Sales No. Series Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Commission Setup" = rim,
        tabledata "Sales & Receivables Setup" = rim;

    var
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        NoSeries: Record "No. Series";
        CoreNo: Codeunit "Create Core No Series";

    trigger OnRun()
    begin
        CreateCommissionNoSeries();
        CreateCustomerNoSeries();
    end;

    local procedure CreateCustomerNoSeries()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        if not SalesReceivablesSetup.Get() then begin
            SalesReceivablesSetup.Init();
            SalesReceivablesSetup.Insert(false);
        end;
        if SalesReceivablesSetup."Customer Nos." <> '' then
            exit;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'DEB', 'Customers', true, false, '10000', '99999');
        SalesReceivablesSetup.Validate("Customer Nos.", NoSeries.Code);
        SalesReceivablesSetup.Modify(false);
    end;

    local procedure CreateCommissionNoSeries()
    begin
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Insert(false);
        end;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'PROV', 'Commission', true, false, '000001', '');
        BETFNCommissionSetup.Validate("Commission Nos.", 'PROV');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'PROVABR', 'Account Documents', true, false, '000001', '');
        BETFNCommissionSetup.Validate("Account Document Nos.", 'PROVABR');

        BETFNCommissionSetup.Modify(false);
    end;
}
