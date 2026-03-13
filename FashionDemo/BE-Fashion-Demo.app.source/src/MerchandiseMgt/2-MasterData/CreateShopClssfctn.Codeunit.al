namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.Fashion.Demo.Tool;

codeunit 5240931 "Create Shop Clssfctn"
{
    Access = Internal;
    Permissions =
                    tabledata "BET FN Shop Classification" = rimd;

    var
        BETFNShopClassificationGlobal: Record "BET FN Shop Classification";
        MerchandiseLabels: Codeunit "Merchandise Labels";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateShopClassA();
        CreateShopClassB();
        CreateShopClassC();
        CreateShopClassD();
    end;

    procedure CreateShopClassA(): Code[10]
    begin
        Clear(BETFNShopClassificationGlobal);
        CreateShopClass(BETFNShopClassificationGlobal, MerchandiseLabels.GetShopClassATok(), '', 1, 70, 50, 100);
        exit(BETFNShopClassificationGlobal.Code);
    end;

    procedure CreateShopClassB(): Code[10]
    begin
        Clear(BETFNShopClassificationGlobal);
        CreateShopClass(BETFNShopClassificationGlobal, MerchandiseLabels.GetShopClassBTok(), '', 2, 60, 20, 100);
        exit(BETFNShopClassificationGlobal.Code);
    end;

    procedure CreateShopClassC(): Code[10]
    begin
        Clear(BETFNShopClassificationGlobal);
        CreateShopClass(BETFNShopClassificationGlobal, MerchandiseLabels.GetShopClassCTok(), '', 3, 50, 15, 100);
        exit(BETFNShopClassificationGlobal.Code);
    end;

    procedure CreateShopClassD(): Code[10]
    begin
        Clear(BETFNShopClassificationGlobal);
        CreateShopClass(BETFNShopClassificationGlobal, MerchandiseLabels.GetShopClassDTok(), '', 4, 30, 15, 100);
        exit(BETFNShopClassificationGlobal.Code);
    end;

    local procedure CreateShopClass(var BETFNShopClassification: Record "BET FN Shop Classification"; ShopClassesCode: Code[10]; ShopClassesDescription: Text[30]; ShopClassesSequence: Integer; ShopClassesDefaultTurnover: Decimal; ShopClassesShareofBranches: Decimal; ShopClassesShareTotal: Decimal)
    begin
        if not BETFNShopClassification.Get(ShopClassesCode) then begin
            BETFNShopClassification.Init();
            BETFNShopClassification.Validate(Code, ShopClassesCode);
            BETFNShopClassification.Validate(Description, ShopClassesDescription);
            BETFNShopClassification.Validate(Sequence, ShopClassesSequence);
            BETFNShopClassification.Validate("Default Turnover Distrib. %", ShopClassesDefaultTurnover);
            BETFNShopClassification.Validate("Share of Branches %", ShopClassesShareofBranches);
            BETFNShopClassification.Validate("Share Total %", ShopClassesShareTotal);
            BETFNShopClassification.Insert(true);
        end;
    end;
}
