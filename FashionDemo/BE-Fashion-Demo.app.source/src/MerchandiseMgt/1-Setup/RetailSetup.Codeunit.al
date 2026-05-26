namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.Fashion.Demo.Inventory;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Setup;

codeunit 5240889 "Retail Setup"
{
    Access = Internal;
    Permissions =
        tabledata Location = r,
        tabledata "Warehouse Employee" = rim;

    trigger OnRun()
    begin
        AddCurrUserAsWarehouseEmployee();
        SetCurrUserAsDefaultWarehouseEmployeeLeipzig();
    end;


    procedure AddCurrUserAsWarehouseEmployee()
    var
        Location: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        Location.Reset();
        Location.SetLoadFields(Code);
        if Location.FindSet() then
            repeat
                if WarehouseEmployee.Get(CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID")), Location."Code") then
                    continue;

                WarehouseEmployee.Init();
                WarehouseEmployee.Validate("Location Code", Location."Code");
                WarehouseEmployee.Validate("User ID", CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID")));
                WarehouseEmployee.Insert(false);
            until Location.Next() = 0;
    end;

    procedure SetCurrUserAsDefaultWarehouseEmployeeLeipzig()
    var
        WarehouseEmployee: Record "Warehouse Employee";
        CreateFashionLocation: Codeunit "Create Fashion Location";
    begin
        if not WarehouseEmployee.Get(CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID")), CreateFashionLocation.CreateLocationLeipzig()) then
            exit;

        WarehouseEmployee.Validate(Default, true);
        WarehouseEmployee.Modify(false);
    end;
}