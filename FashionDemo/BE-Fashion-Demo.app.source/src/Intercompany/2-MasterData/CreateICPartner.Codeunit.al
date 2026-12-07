namespace BeTerna.Fashion.Demo.Intercompany;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Intercompany.Partner;

codeunit 5594403 "Create IC Partner"
{
    Access = Internal;
    Permissions =
        tabledata "IC Partner" = ri;

    var
        IntercompanyLabels: Codeunit "Intercompany Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        case DemoToolHelper.GetDemoICRole() of
            Enum::"Demo IC Role"::"IC Warehouse":
                CreateICPartnerSales();
            Enum::"Demo IC Role"::"IC Sales":
                CreateICPartnerWarehouse();
        end;
    end;

    procedure CreateICPartnerSales(): Code[20]
    begin
        exit(CreateICPartner(IntercompanyLabels.GetICPartnerSalesTok(), IntercompanyLabels.GetICPartnerSalesLbl()));
    end;

    procedure CreateICPartnerWarehouse(): Code[20]
    begin
        exit(CreateICPartner(IntercompanyLabels.GetICPartnerWarehouseTok(), IntercompanyLabels.GetICPartnerWarehouseLbl()));
    end;

    local procedure CreateICPartner(ICPartnerCode: Code[20]; Name: Text[100]): Code[20]
    var
        ICPartner: Record "IC Partner";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if ICPartner.Get(ICPartnerCode) then
            exit(ICPartner.Code);

        ICPartner.Init();
        ICPartner.Validate(Code, ICPartnerCode);
        ICPartner.Validate(Name, Name);
        // Assigned without validation, because the partner company may not exist yet.
        ICPartner."Inbox Type" := ICPartner."Inbox Type"::Database;
        ICPartner."Inbox Details" := DemoToolHelper.GetICPartnerCompanyName();
        ICPartner.Validate("Auto. Accept Transactions", true);
        ICPartner.Insert(true);
        exit(ICPartner.Code);
    end;
}
