namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5240911 "BE-Fashion Core Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies(): List of [Enum "Contoso Demo Data Module"]
    var
        DemoDataHelper: Codeunit "Demo Tool Helper";
    begin
        exit(DemoDataHelper.GetAllMSDemoDataModules());
    end;

    procedure CreateSetupData()
    var
        CoreNoSeries: Codeunit "Create Core No Series";
        CorePostingSetup: Codeunit "Create Posting Setup";
        CompanySetup: Codeunit "Company Setup";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        CoreNoSeries.Run();
        CorePostingSetup.Run();
        CompanySetup.Run();
    end;

    procedure CreateMasterData()
    var
        CountryRegion: Codeunit "Country/Region";
        FashionDimension: Codeunit "Fashion Dimension";
        CreateOrderType: Codeunit "Create Order Type";
        CreateReturnReason: Codeunit "Create Return Reason";
        CreateShipmentMethod: Codeunit "Create Shipment Method";
        CreateSalesPnPurch: Codeunit "Create Sales Pn/Purch";
        CreateShippingUnit: Codeunit "Create Shipping Unit";
        CreateShippingCost: Codeunit "Create Shipping Cost";
    begin
        CountryRegion.Run();
        FashionDimension.Run();
        CreateOrderType.Run();
        CreateReturnReason.Run();
        CreateShipmentMethod.Run();
        CreateSalesPnPurch.Run();
        CreateShippingUnit.Run();
        CreateShippingCost.Run();
    end;

    procedure CreateTransactionalData()
    begin
    end;

    procedure CreateHistoricalData()
    begin
    end;
}