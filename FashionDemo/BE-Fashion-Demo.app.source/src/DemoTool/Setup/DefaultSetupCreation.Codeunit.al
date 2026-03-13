namespace BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Location;

codeunit 5240912 "Default Setup Creation"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    procedure CreateDefaultDemoDataSetup()
    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
    begin
        if not FashionDemoDataSetup.Get() then begin
            FashionDemoDataSetup.Init();
            FashionDemoDataSetup.Insert(true);
        end;

        FashionDemoDataSetup.Validate("Data Creation Type", FashionDemoDataSetup."Data Creation Type"::Minimal);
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