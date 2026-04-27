namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Sales.Setup;
using Microsoft.Foundation.NoSeries;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240946 "Sales No. Series Setup"
{
    Access = Internal;
    Permissions =
        tabledata "No. Series" = rimd,
        tabledata "BET FN Commission Setup" = rimd;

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
            BETFNCommissionSetup.Insert();
        end;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'PROV', 'Commission', true, false, '000001', '');
        BETFNCommissionSetup.Validate("Commission Nos.", 'PROV');

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, 'PROVABR', 'Account Documents', true, false, '000001', '');
        BETFNCommissionSetup.Validate("Account Document Nos.", 'PROVABR');

        BETFNCommissionSetup.Modify();
    end;
}