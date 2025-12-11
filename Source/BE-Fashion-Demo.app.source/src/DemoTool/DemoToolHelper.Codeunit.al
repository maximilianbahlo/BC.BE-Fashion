namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.DemoTool;
codeunit 5240915 "Demo Tool Helper"
{
    Access = Internal;
    Permissions =
        tabledata "Fashion Demo Data Setup" = R;


    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
        GotFashionDemoDataSetup: Boolean;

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
    begin
        exit(GetDataCreationType() = Enum::"Data Creation Type"::Minimal);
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
    end;
}