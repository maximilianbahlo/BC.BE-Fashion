namespace BeTerna.Fashion.Demo.Core;

using Microsoft.CRM.Team;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240903 "Create Sales Pn/Purch"
{
    Access = Internal;
    Permissions = tabledata "Salesperson/Purchaser" = ri;

    var
        SalespersonPurchaserGlobal: Record "Salesperson/Purchaser";
        CoreLbls: Codeunit "Core Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        CreateSalespersonPurchaserKatarinaCvetkovic();
        CreateSalespersonPurchaserJoachimRichter();
        CreateSalespersonPurchaserLindaMartin();
        CreateSalespersonPurchaserLisaGonzalez();
        CreateSalespersonPurchaserSamuelSmith();

        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;
    end;

    procedure CreateSalespersonPurchaserKatarinaCvetkovic(): Code[20]
    begin
        Clear(SalespersonPurchaserGlobal);
        CreateSalespersonPurchaser(SalespersonPurchaserGlobal, CoreLbls.GetKCTok(), CoreLbls.GetKatarinaCvetkovicLbl(), 0);
        exit(SalespersonPurchaserGlobal.Code);
    end;

    procedure CreateSalespersonPurchaserJoachimRichter(): Code[20]
    begin
        Clear(SalespersonPurchaserGlobal);
        CreateSalespersonPurchaser(SalespersonPurchaserGlobal, CoreLbls.GetJRTok(), CoreLbls.GetJoachimRichterLbl(), 0);
        exit(SalespersonPurchaserGlobal.Code);
    end;

    procedure CreateSalespersonPurchaserLindaMartin(): Code[20]
    begin
        Clear(SalespersonPurchaserGlobal);
        CreateSalespersonPurchaser(SalespersonPurchaserGlobal, CoreLbls.GetLMTok(), CoreLbls.GetLindaMartinLbl(), 0);
        exit(SalespersonPurchaserGlobal.Code);
    end;

    procedure CreateSalespersonPurchaserLisaGonzalez(): Code[20]
    begin
        Clear(SalespersonPurchaserGlobal);
        CreateSalespersonPurchaser(SalespersonPurchaserGlobal, CoreLbls.GetLGTok(), CoreLbls.GetLisaGonzalezLbl(), 0);
        exit(SalespersonPurchaserGlobal.Code);
    end;

    procedure CreateSalespersonPurchaserSamuelSmith(): Code[20]
    begin
        Clear(SalespersonPurchaserGlobal);
        CreateSalespersonPurchaser(SalespersonPurchaserGlobal, CoreLbls.GetSSTok(), CoreLbls.GetSamuelSmithLbl(), 0);
        exit(SalespersonPurchaserGlobal.Code);
    end;

    local procedure CreateSalespersonPurchaser(var SalespersonPurchaser: Record "Salesperson/Purchaser"; Code: Code[20]; Name: Text[50]; Commission: Decimal)
    begin
        if not SalespersonPurchaser.Get(Code) then begin
            SalespersonPurchaser.Init();
            SalespersonPurchaser.Validate(Code, Code);
            SalespersonPurchaser.Validate(Name, Name);
            SalespersonPurchaser.Validate("Commission %", Commission);
            SalespersonPurchaser.Insert(true);
        end;
    end;
}