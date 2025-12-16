namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;

codeunit 5240950 "Create Sales Bonus"
{
    Access = Internal;
    Permissions =
                    tabledata "BET FN Sales Bonus" = rimd;

    var
        BETFNSalesBonusGlobal: Record "BET FN Sales Bonus";
        SalesLbl: Codeunit "Sales Labels";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateSalesBonusAmountEquals1();
        CreateSalesBonusAmountEquals2();
        CreateSalesBonusAmountEquals3();
        CreateSalesBonusPercentEquals1();
        CreateSalesBonusPercentEquals1Point5();
        CreateSalesBonusPercentEquals2();
        CreateSalesBonusPercentEquals2Point75();
    end;

    procedure CreateSalesBonusAmountEquals1(): Code[10]
    begin
        Clear(BETFNSalesBonusGlobal);
        CreateSalesBonus(BETFNSalesBonusGlobal, SalesLbl.GetSalesBonusAMT1Tok(), SalesLbl.GetAmountEquals1Lbl(), 1.00, Enum::"BET FN Sales Bonus Type"::Amount);
        exit(BETFNSalesBonusGlobal.Code);
    end;

    procedure CreateSalesBonusAmountEquals2(): Code[10]
    begin
        Clear(BETFNSalesBonusGlobal);
        CreateSalesBonus(BETFNSalesBonusGlobal, SalesLbl.GetSalesBonusAMT2Tok(), SalesLbl.GetAmountEquals2Lbl(), 2.00, Enum::"BET FN Sales Bonus Type"::Amount);
        exit(BETFNSalesBonusGlobal.Code);
    end;

    procedure CreateSalesBonusAmountEquals3(): Code[10]
    begin
        Clear(BETFNSalesBonusGlobal);
        CreateSalesBonus(BETFNSalesBonusGlobal, SalesLbl.GetSalesBonusAMT3Tok(), SalesLbl.GetAmountEquals3Lbl(), 3.00, Enum::"BET FN Sales Bonus Type"::Amount);
        exit(BETFNSalesBonusGlobal.Code);
    end;

    procedure CreateSalesBonusPercentEquals1(): Code[10]
    begin
        Clear(BETFNSalesBonusGlobal);
        CreateSalesBonus(BETFNSalesBonusGlobal, SalesLbl.GetSalesBonusPCTG1Tok(), SalesLbl.GetPercentEquals1Lbl(), 1.00, Enum::"BET FN Sales Bonus Type"::Percent);
        exit(BETFNSalesBonusGlobal.Code);
    end;

    procedure CreateSalesBonusPercentEquals1Point5(): Code[10]
    begin
        Clear(BETFNSalesBonusGlobal);
        CreateSalesBonus(BETFNSalesBonusGlobal, SalesLbl.GetSalesBonusPCTG2Tok(), SalesLbl.GetPercentEquals1Point5Lbl(), 1.50, Enum::"BET FN Sales Bonus Type"::Percent);
        exit(BETFNSalesBonusGlobal.Code);
    end;

    procedure CreateSalesBonusPercentEquals2(): Code[10]
    begin
        Clear(BETFNSalesBonusGlobal);
        CreateSalesBonus(BETFNSalesBonusGlobal, SalesLbl.GetSalesBonusPCTG3Tok(), SalesLbl.GetPercentEquals2Lbl(), 2.00, Enum::"BET FN Sales Bonus Type"::Percent);
        exit(BETFNSalesBonusGlobal.Code);
    end;

    procedure CreateSalesBonusPercentEquals2Point75(): Code[10]
    begin
        Clear(BETFNSalesBonusGlobal);
        CreateSalesBonus(BETFNSalesBonusGlobal, SalesLbl.GetSalesBonusPCTG4Tok(), SalesLbl.GetPercentEquals2Point75Lbl(), 2.75, Enum::"BET FN Sales Bonus Type"::Percent);
        exit(BETFNSalesBonusGlobal.Code);
    end;

    local procedure CreateSalesBonus(var BETFNSalesBonus: Record "BET FN Sales Bonus"; SalesBonusCode: Code[10]; SalesBonusDesc: Text[30]; SalesBonusAmount: Decimal; SalesBonusType: Enum "BET FN Sales Bonus Type")
    begin
        if BETFNSalesBonus.Get(SalesBonusCode) then
            exit;
        BETFNSalesBonus.Init();
        BETFNSalesBonus.Validate("Code", SalesBonusCode);
        BETFNSalesBonus.Validate("Description", SalesBonusDesc);
        BETFNSalesBonus.Validate("Amount", SalesBonusAmount);
        BETFNSalesBonus.Validate("Sales Bonus Type", SalesBonusType);
        BETFNSalesBonus.Insert(true);
    end;

}