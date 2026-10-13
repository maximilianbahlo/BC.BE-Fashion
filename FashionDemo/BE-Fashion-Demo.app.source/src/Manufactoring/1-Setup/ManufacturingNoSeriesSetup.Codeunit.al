namespace BeTerna.Fashion.Demo.Manufacturing;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Foundation.NoSeries;
using Microsoft.Manufacturing.Setup;

codeunit 5399180 "Manufacturing No. Series Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Providing Setup" = rim,
        tabledata "Manufacturing Setup" = rim;

    var
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        ManufacturingSetup: Record "Manufacturing Setup";
        NoSeries: Record "No. Series";
        CoreNo: Codeunit "Create Core No Series";
        ManufactoringNoLabel: Codeunit "Manufacturing Labels";

    trigger OnRun()
    begin
        CreateProvidingNoSeries();
        CreateManufacturingNoSeries();
    end;

    local procedure CreateProvidingNoSeries()
    begin
        if not BETFNProvidingSetup.Get() then begin
            BETFNProvidingSetup.Init();
            BETFNProvidingSetup.Insert(false);
        end;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, ManufactoringNoLabel.GetKSBTok(), ManufactoringNoLabel.GetProvidingLbl(), true, false, '0000001', '');
        BETFNProvidingSetup.Validate("Component Providing Nos.", ManufactoringNoLabel.GetKSBTok());

        BETFNProvidingSetup.Modify(false);
    end;

    local procedure CreateManufacturingNoSeries()
    begin
        if not ManufacturingSetup.Get() then begin
            ManufacturingSetup.Init();
            ManufacturingSetup.Insert(false);
        end;

        Clear(NoSeries);
        CoreNo.CreateNoSeriesCode(NoSeries, ManufactoringNoLabel.GetFERTTok(), ManufactoringNoLabel.GetManufacturingLbl(), true, false, '0000001', '');
        ManufacturingSetup.Validate("Production BOM Nos.", ManufactoringNoLabel.GetFERTTok());

        ManufacturingSetup.Modify(false);
    end;
}