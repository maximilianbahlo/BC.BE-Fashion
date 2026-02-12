namespace BeTerna.Fashion.Demo.MerchandiseMgt;
using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240886 "Item Request Demo" implements "Fashion Demo Data Module"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Item Request Setup" = RIMD;

    procedure CreateSetupData()
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        CreateMerchandiseNoSeries: Codeunit "Create Merchandise No Series";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        if not BETFNItemRequestSetup.Get() then begin
            BETFNItemRequestSetup.Init();
            BETFNItemRequestSetup.Insert();
        end;

        BETFNItemRequestSetup.Validate("Item Request Nos.", CreateMerchandiseNoSeries.CreateItemRequestNoSeries());
        BETFNItemRequestSetup.Modify();
    end;

    procedure CreateMasterData()
    var
        CreateFashionLocation: Codeunit "Create Fashion Location";
    begin
        // 1. Create 3 Locations (Stores)
        CreateFashionLocation.CreateLocationLeipzig();
        CreateFashionLocation.CreateLocationVienna();
        CreateFashionLocation.CreateLocationMunich();

        // 2. Assign Locations to Location Group
        CreateFashionLocation.AssignLocationLeipzigtoLocationGroupNOS();
        CreateFashionLocation.AssignLocationViennatoLocationGroupNOS();
        CreateFashionLocation.AssignLocationMunichtoLocationGroupNOS();
    end;

    procedure CreateTransactionalData()
    begin

    end;

    procedure CreateHistoricalData()
    begin

    end;
}