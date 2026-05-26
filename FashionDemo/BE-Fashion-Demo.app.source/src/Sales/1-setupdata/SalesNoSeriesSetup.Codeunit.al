namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.NoSeries;
using Microsoft.Sales.Setup;

codeunit 5240946 "Sales No. Series Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Commission Setup" = rim;

    var
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        NoSeries: Record "No. Series";
        CoreNo: Codeunit "Create Core No Series";

    trigger OnRun()
    begin
        CreateCommissionNoSeries();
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
