namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Warehouse.Setup;

codeunit 5240887 "Create Storemanager Setup"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Location Assigned" = R,
        tabledata "BET FN Mob Storemanager Setup" = RIM,
        tabledata "Warehouse Employee" = RI;

    trigger OnRun()
    begin
        CreateStoremanagerSetup();
        AddCurrUserAsWarehouseEmployeeForNOS();
    end;

    local procedure CreateStoremanagerSetup()
    var
        StoremanagerSetup: Record "BET FN Mob Storemanager Setup";
    begin
        if not StoremanagerSetup.Get() then begin
            StoremanagerSetup.Init();
            StoremanagerSetup.Insert(true);
        end;

        StoremanagerSetup.Validate("Type of Sorting", StoremanagerSetup."Type of Sorting"::Default);
        StoremanagerSetup.Validate("Contact Statistic Source Type", StoremanagerSetup."Contact Statistic Source Type"::Contact);
        StoremanagerSetup.Validate("Show Setup", true);
        StoremanagerSetup.Validate("Allow Pr. Ship. Lbl Pb./Rest.", false);
        StoremanagerSetup.Validate("Show Warehouse Receipt tiles", true);
        StoremanagerSetup.Validate("Show Transfer Order tiles", false);
        StoremanagerSetup.Validate("Show Scan Check WR tiles", true);
        StoremanagerSetup.Validate("Show Scan Check TO tiles", false);
        StoremanagerSetup.Validate("Show Item Request tiles", true);
        StoremanagerSetup.Validate("Show Restacking tiles", true);
        StoremanagerSetup.Validate("Show Pull Back tiles", true);
        StoremanagerSetup.Validate("Show Price Mgt tiles", true);
        StoremanagerSetup.Validate("Show Print Jobs tiles", true);
        StoremanagerSetup.Validate("Show Multi-Channel tiles", true);
        StoremanagerSetup.Validate("Show Contact Actions", true);
        StoremanagerSetup.Validate("Show Document Actions", true);
        StoremanagerSetup.Validate("Show Item Actions", true);
        StoremanagerSetup.Validate("Show Multi-Channel Actions", true);
        StoremanagerSetup.Validate("Delete Old and Empty Docs", false);
        StoremanagerSetup.Validate("Price Notif. auto complete", false);
        StoremanagerSetup.Validate("Auto Warehouse Receipt", false);
        StoremanagerSetup.Modify(true);
    end;

    local procedure AddCurrUserAsWarehouseEmployeeForNOS()
    var
        LocationAssigned: Record "BET FN Location Assigned";
        WarehouseEmployee: Record "Warehouse Employee";
        CreateFashionLocation: Codeunit "Create Fashion Location";
    begin
        LocationAssigned.SetRange("Location Group Code", CreateFashionLocation.CreateLocationGroupNOSBranches());
        LocationAssigned.SetLoadFields("Location Code");
        if LocationAssigned.FindSet() then
            repeat
                if not WarehouseEmployee.Get(CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID")), LocationAssigned."Location Code") then begin
                    WarehouseEmployee.Init();
                    WarehouseEmployee.Validate("User ID", CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID")));
                    WarehouseEmployee.Validate("Location Code", LocationAssigned."Location Code");

                    if LocationAssigned."Location Code" = CreateFashionLocation.CreateLocationLeipzig() then
                        WarehouseEmployee.Validate(Default, true);
                    WarehouseEmployee.Insert(true);
                end;
            until LocationAssigned.Next() = 0;
    end;
}
