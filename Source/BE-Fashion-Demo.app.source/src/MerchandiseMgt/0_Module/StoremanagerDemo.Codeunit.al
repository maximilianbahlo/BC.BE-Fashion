namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.Fashion.Demo.Inventory;

codeunit 5240887 "Storemanager Demo"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Mob Storemanager Setup" = RIMD;

    procedure CreateSetupData()
    begin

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

    // #region Helper 
    // local procedure DefaultSetup()
    // var
    //     BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
    // begin
    //     BETFNMobStoremanagerSetup.Get();

    // end;
    // #endregion 
}