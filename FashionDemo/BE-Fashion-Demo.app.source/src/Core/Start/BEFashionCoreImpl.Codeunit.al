namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5241211 "BE-Fashion Core Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;
    Permissions = tabledata "Fashion Demo Data Setup" = rm;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    var
    begin
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"Common Module");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"Warehouse Module");
    end;

    procedure CreateSetupData()
    var
        CoreNoSeries: Codeunit "Create Core No Series";
        CorePostingSetup: Codeunit "Create Posting Setup";
        CompanySetup: Codeunit "Company Setup";
        DemoToolHelper: Codeunit "Demo Tool Helper";
        EnsureItemJournalBatch: Codeunit "Ensure Item Journal Batch";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        EnsureItemJournalBatch.EnsureDefaultItemJournalBatch();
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
        CreateShippingAgent: Codeunit "Create Shipping Agent";
        CreateShippingUnit: Codeunit "Create Shipping Unit";
        CreateShippingCost: Codeunit "Create Shipping Cost";
    begin
        CountryRegion.Run();
        FashionDimension.Run();
        CreateOrderType.Run();
        CreateReturnReason.Run();
        CreateShipmentMethod.Run();
        CreateSalesPnPurch.Run();
        CreateShippingAgent.Run();
        CreateShippingUnit.Run();
        CreateShippingCost.Run();
    end;

    procedure CreateTransactionalData()
    begin
    end;

    procedure CreateHistoricalData()
    begin
        ApplyDemoFashionSetupDefaultsAfterContosoModules();
    end;

    local procedure ApplyDemoFashionSetupDefaultsAfterContosoModules()
    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
        CompanySetup: Codeunit "Company Setup";
    begin
        FashionDemoDataSetup.SetLoadFields("Change Default Values", "Default Values Applied");

        if not FashionDemoDataSetup.Get() then
            exit;

        if not FashionDemoDataSetup."Change Default Values" then
            exit;

        if FashionDemoDataSetup."Default Values Applied" then
            exit;

        CompanySetup.ApplyDemoFashionSetupValues();
        FashionDemoDataSetup.Validate("Default Values Applied", true);
        FashionDemoDataSetup.Modify(true);
    end;
}