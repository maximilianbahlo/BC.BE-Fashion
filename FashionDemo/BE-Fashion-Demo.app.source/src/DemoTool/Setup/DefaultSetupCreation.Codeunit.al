namespace BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Demo.Core;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Foundation.Company;
using Microsoft.Inventory.Location;

codeunit 5241212 "Default Setup Creation"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions =
        tabledata "Company Information" = r,
        tabledata "Fashion Demo Data Setup" = rim,
        tabledata "General Ledger Setup" = r,
        tabledata Location = rm;

    procedure CreateDefaultDemoDataSetup()
    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
        CompanyInformation: Record "Company Information";
    begin
        if not FashionDemoDataSetup.Get() then begin
            FashionDemoDataSetup.Init();
            FashionDemoDataSetup.Insert(true);
        end;

        FashionDemoDataSetup.Validate("Enforce German Language", true);
        if GeneralLedgerSetup.Get() then
            FashionDemoDataSetup."Currency Code" := GeneralLedgerSetup."LCY Code";
        if CompanyInformation.Get() then
            FashionDemoDataSetup."Country/Region Code" := CompanyInformation."Country/Region Code";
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
        FashionLocations: List of [Code[10]];
    begin
        FashionLocations := DemoToolHelper.GetFashionDemoLocationCodes();

        if Location.FindSet(true) then
            repeat
                if not FashionLocations.Contains(Location.Code) then begin
                    Location.Validate("BET FN No Check Unit Cost Nec", true);
                    Location.Modify(true);
                end;
            until Location.Next() = 0;
    end;
}