namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.NoSeries;
using Microsoft.Sales.Setup;

codeunit 5241246 "Sales No. Series Setup"
{
    Access = Internal;
    Permissions =
        tabledata "Sales & Receivables Setup" = rim;

    var
        NoSeries: Record "No. Series";
        CoreNo: Codeunit "Create Core No Series";

    trigger OnRun()
    begin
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
}
