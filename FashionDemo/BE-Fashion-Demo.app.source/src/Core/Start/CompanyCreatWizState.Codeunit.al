namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;

// Holds the BE Fashion choices of the Company Creation Wizard in the session, so the wizard
// does not overwrite the Fashion Demo Data Setup of the company it is opened from.
codeunit 5241228 "Company CreatWiz State"
{
    Access = Internal;
    SingleInstance = true;
    InherentPermissions = X;
    InherentEntitlements = X;

    var
        TempFashionDemoDataSetup: Record "Fashion Demo Data Setup" temporary;

    procedure Set(FashionDemoDataSetup: Record "Fashion Demo Data Setup")
    begin
        TempFashionDemoDataSetup.Reset();
        TempFashionDemoDataSetup.DeleteAll(false);
        TempFashionDemoDataSetup := FashionDemoDataSetup;
        TempFashionDemoDataSetup.Insert(false);
    end;

    procedure Get(var FashionDemoDataSetup: Record "Fashion Demo Data Setup"): Boolean
    begin
        if not TempFashionDemoDataSetup.FindFirst() then
            exit(false);
        FashionDemoDataSetup := TempFashionDemoDataSetup;
        exit(true);
    end;

    procedure Clear()
    begin
        TempFashionDemoDataSetup.Reset();
        TempFashionDemoDataSetup.DeleteAll(false);
    end;
}
