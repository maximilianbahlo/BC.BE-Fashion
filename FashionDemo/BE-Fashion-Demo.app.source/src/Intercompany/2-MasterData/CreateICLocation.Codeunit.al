namespace BeTerna.Fashion.Demo.Intercompany;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Inventory.Location;

codeunit 5594404 "Create IC Location"
{
    Access = Internal;
    Permissions =
        tabledata Location = rm;

    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
        FashionLocation: Codeunit "Create Fashion Location";
        InventoryPostingSetup: Codeunit "Create Inventory Posting Setup";

    trigger OnRun()
    begin
        case DemoToolHelper.GetDemoICRole() of
            Enum::"Demo IC Role"::"IC Warehouse":
                CreateLocationDirectWarehouse();
            Enum::"Demo IC Role"::"IC Sales":
                CreateLocationDirectSales();
        end;
    end;

    procedure CreateLocationDirectWarehouse(): Code[10]
    begin
        InventoryPostingSetup.CreateInvtPostingSetupForLocation(FashionLocation.CreateLocationDirectWarehouse());
        FashionLocation.AssignAvailabilityLocationGroups(FashionLocation.CreateLocationDirectWarehouse());
        SetAttachedToCompany(FashionLocation.CreateLocationDirectWarehouse(), CopyStr(CompanyName(), 1, 30));
        exit(FashionLocation.CreateLocationDirectWarehouse());
    end;

    procedure CreateLocationDirectSales(): Code[10]
    begin
        InventoryPostingSetup.CreateInvtPostingSetupForLocation(FashionLocation.CreateLocationDirectWarehouse());
        SetAttachedToPartnerCompany(FashionLocation.CreateLocationDirectWarehouse(), DemoToolHelper.GetICPartnerCompanyName());
        exit(FashionLocation.CreateLocationDirectWarehouse());
    end;

    local procedure SetAttachedToCompany(LocationCode: Code[10]; LogisticsCompanyName: Text[30])
    var
        Location: Record Location;
    begin
        if not Location.Get(LocationCode) then
            exit;

        Location.Validate("BET FN Attached To Company", LogisticsCompanyName);
        Location.Modify(false);
    end;

    local procedure SetAttachedToPartnerCompany(LocationCode: Code[10]; LogisticsCompanyName: Text[30])
    var
        Location: Record Location;
    begin
        if not Location.Get(LocationCode) then
            exit;

        // Assigned without validation, because the logistics company may not exist yet.
        Location."BET FN Attached To Company" := LogisticsCompanyName;
        Location.Modify(false);
    end;
}
