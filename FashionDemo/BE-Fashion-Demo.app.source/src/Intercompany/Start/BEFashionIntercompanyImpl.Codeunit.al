namespace BeTerna.Fashion.Demo.Intercompany;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5594401 "BE-Fashion Intercompany Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    begin
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Core");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Finance");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Warehouse");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Purchase");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Sales");
    end;

    procedure CreateSetupData()
    var
        DemoIntercompanySetup: Codeunit "Demo Intercompany Setup";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        DemoIntercompanySetup.Run();
    end;

    procedure CreateMasterData()
    var
        CreateICPartner: Codeunit "Create IC Partner";
        CreateICLocation: Codeunit "Create IC Location";
        CreateICCustomer: Codeunit "Create IC Customer";
        CreateICVendor: Codeunit "Create IC Vendor";
        LinkICPartnerCompany: Codeunit "Link IC Partner Company";
    begin
        CreateICPartner.Run();
        CreateICLocation.Run();
        CreateICCustomer.Run();
        CreateICVendor.Run();
        LinkICPartnerCompany.Run();
    end;

    procedure CreateTransactionalData()
    begin
    end;

    procedure CreateHistoricalData()
    begin
    end;
}
