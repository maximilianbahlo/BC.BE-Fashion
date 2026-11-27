namespace BeTerna.Fashion.Commission.Demo;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Demo.Core;
using Microsoft.Foundation.NoSeries;

codeunit 5595265 CommissionDemoNoSeries
{
    Access = Internal;
    Permissions =
        tabledata CommissionSetup = rim;

    trigger OnRun()
    var
        CommissionSetup: Record CommissionSetup;
        NoSeries: Record "No. Series";
        CreateCoreNoSeries: Codeunit "Create Core No Series";
    begin
        if not CommissionSetup.Get() then begin
            CommissionSetup.Init();
            CommissionSetup.Insert(false);
        end;

        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'PROV', 'Commission', true, false, '000001', '');
        CommissionSetup.Validate("Commission Nos.", 'PROV');

        Clear(NoSeries);
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, 'PROVABR', 'Account Documents', true, false, '000001', '');
        CommissionSetup.Validate("Account Document Nos.", 'PROVABR');

        CommissionSetup.Modify(false);
    end;
}
