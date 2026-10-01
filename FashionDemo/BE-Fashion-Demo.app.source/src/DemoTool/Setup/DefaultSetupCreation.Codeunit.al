namespace BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Inventory.Location;

codeunit 5241212 "Default Setup Creation"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions =
        tabledata "Fashion Demo Data Setup" = rim,
        tabledata Location = rm;

    procedure CreateDefaultDemoDataSetup()
    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
    begin
        if not FashionDemoDataSetup.Get() then begin
            FashionDemoDataSetup.Init();
            FashionDemoDataSetup.Insert(true);
        end;

        FashionDemoDataSetup.Validate("Enforce German Language", true);
        FashionDemoDataSetup.Modify(true);
    end;

    procedure CreateFashionContosoCompatibility()
    begin
        UnitCostNotNesessaryForCronousLocations();
    end;

    local procedure UnitCostNotNesessaryForCronousLocations()
    var
        Location: Record Location;
        DemoToolHelper: Codeunit "Demo Tool Helper";
        MicrosoftLocations: List of [Code[10]];
        LocationCode: Code[10];
    begin
        MicrosoftLocations := DemoToolHelper.GetCronousLocationCodes();

        foreach LocationCode in MicrosoftLocations do begin
            if not Location.Get(LocationCode) then
                continue;

            Location.Validate("BET FN No Check Unit Cost Nec", true);
            Location.Modify(true);
        end;
    end;
}