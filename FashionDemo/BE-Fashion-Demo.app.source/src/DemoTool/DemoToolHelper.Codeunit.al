namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.DemoTool;
using System.Globalization;
codeunit 5240915 "Demo Tool Helper"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions =
        tabledata "Fashion Demo Data Setup" = r;


    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
        GotFashionDemoDataSetup: Boolean;
        GermanLanguageId: Integer;

    local procedure InitializeConstants()
    begin
        if GermanLanguageId = 0 then
            GermanLanguageId := 1031; // German (Germany) Language ID
    end;

    procedure GetFashionDemoDataSetup(): Record "Fashion Demo Data Setup"
    begin
        if GotFashionDemoDataSetup then
            exit(FashionDemoDataSetup);

        if FashionDemoDataSetup.Get() then begin
            GotFashionDemoDataSetup := true;
            exit(FashionDemoDataSetup);
        end
    end;

    procedure GetDataCreationType(): Enum "Data Creation Type"
    begin
        GetFashionDemoDataSetup();
        exit(FashionDemoDataSetup."Data Creation Type")
    end;

    procedure IsDataCreationTypeMinimal(): Boolean
    var
        DataCreationType: Enum "Data Creation Type";
    begin
        DataCreationType := GetDataCreationType();

        // Legacy setup records can contain blank; interpret this as Minimal.
        exit
            (DataCreationType = Enum::"Data Creation Type"::Minimal)
    end;

    procedure GetAllMSDemoDataModules() ModulesList: List of [Enum "Contoso Demo Data Module"]
    var
        ContosoModule: Enum "Contoso Demo Data Module";
    begin
        ModulesList.Add(ContosoModule::"Common Module");
        ModulesList.Add(ContosoModule::"Warehouse Module");
        ModulesList.Add(ContosoModule::"Fixed Asset Module");
        ModulesList.Add(ContosoModule::"Human Resources Module");
        ModulesList.Add(ContosoModule::"Job Module");
        ModulesList.Add(ContosoModule::Foundation);
        ModulesList.Add(ContosoModule::Finance);
        ModulesList.Add(ContosoModule::CRM);
        ModulesList.Add(ContosoModule::Bank);
        ModulesList.Add(ContosoModule::Inventory);
        ModulesList.Add(ContosoModule::Purchase);
        ModulesList.Add(ContosoModule::Sales);
        ModulesList.Add(ContosoModule::EService);
    end;

    procedure GetCronousLocationCodes() LocationCodes: List of [Code[10]]
    begin
        LocationCodes.Add('BLAU');
        LocationCodes.Add('GELB');
        LocationCodes.Add('GRÜN');
        LocationCodes.Add('ROT');
        LocationCodes.Add('WEISS');
        LocationCodes.Add('OST');
        LocationCodes.Add('WEST');
        LocationCodes.Add('HAUPT');
        LocationCodes.Add('FREMD LOG');
        LocationCodes.Add('EIGEN LOG');
        LocationCodes.Add('SILBER');

        LocationCodes.Add('MAIN');
    end;

    procedure ValidateGlobalLanguage()
    var
        WindowsLanguage: Record "Windows Language";
        DemoDataSetup: Record "Fashion Demo Data Setup";
        LanguageNotSupportedErr: Label 'The demo data can only be created with German (Germany) as the global language. Current language: %1. Please change the global language to German (Germany) and try again.', Comment = '%1 = Current Language Name';
        CurrentLanguageId: Integer;
    begin
        DemoDataSetup.SetLoadFields("Enforce German Language");
        if DemoDataSetup.Get() then
            if not DemoDataSetup."Enforce German Language" then
                exit;

        InitializeConstants();
        CurrentLanguageId := GlobalLanguage();

        if CurrentLanguageId <> GermanLanguageId then begin
            WindowsLanguage.SetLoadFields("Name");
            if WindowsLanguage.Get(CurrentLanguageId) then
                Error(LanguageNotSupportedErr, WindowsLanguage.Name)
            else
                Error(LanguageNotSupportedErr, Format(CurrentLanguageId));
        end;
    end;
}