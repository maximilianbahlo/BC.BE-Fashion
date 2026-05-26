namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;

codeunit 5240948 "Create Commission"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Commission" = ri,
        tabledata "BET FN Commission Line 2" = ri;

    var
        BETFNCommissionLineGlobal: Record "BET FN Commission Line 2";
        BETFNCommissionGlobal: Record "BET FN Commission";
        SalesLbl: Codeunit "Sales Labels";



    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin

        // 1. Commissions
        CreateCommissionAmount();
        CreateCommissionFormula();
        CreateCommissionNetTurnover1Pct();
        CreateCommissionNetTurnover3Pct();

        // 2. Commission Lines
        CreateCommissionLineE1();
        CreateCommissionLineF1();
        CreateCommissionLineN1();
        CreateCommissionLineN3();



        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        // 1. Commissions - continued
        CreateCommissionNetTurnover4Pct();
        CreateCommissionGross();

        // 2. Commission Lines - continued
        CreateCommissionLineN4();
        CreateCommissionLineN5();
    end;

    // 1. Commissions:
    procedure CreateCommissionAmount(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, SalesLbl.GetCommissionE1Tok(), SalesLbl.GetAmountLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionFormula(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, SalesLbl.GetCommissionF1Tok(), SalesLbl.GetFormulaLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionNetTurnover1Pct(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, SalesLbl.GetCommissionN1Tok(), SalesLbl.GetNetTurnover1PctLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionNetTurnover3Pct(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, SalesLbl.GetCommissionN3Tok(), SalesLbl.GetNetTurnover3PctLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionNetTurnover4Pct(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, SalesLbl.GetCommissionN4Tok(), SalesLbl.GetNetTurnover4PctLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionGross(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, SalesLbl.GetCommissionN5Tok(), SalesLbl.GetGrossLbl(), BETFNCommissionGlobal.Type::"Gross Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    // 2. Commission Lines
    procedure CreateCommissionLineE1(): Record "BET FN Commission Line 2"
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionAmount(), 15, 10, 6);

        exit(BETFNCommissionLineGlobal);
    end;

    procedure CreateCommissionLineF1(): Record "BET FN Commission Line 2"
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionFormula(), 0, 0, 5);

        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionFormula(), 0, 5, 3);

        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionFormula(), 1000, 3, 7);

        exit(BETFNCommissionLineGlobal);
    end;

    procedure CreateCommissionLineN1(): Record "BET FN Commission Line 2"
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover1Pct(), 0, 0, 1);
    end;

    procedure CreateCommissionLineN3(): Record "BET FN Commission Line 2"
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover3Pct(), 0, 0, 3);
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover3Pct(), 1000, 0, 3.5);
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover3Pct(), 2000, 0, 4);
    end;

    procedure CreateCommissionLineN4(): Record "BET FN Commission Line 2"
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover4Pct(), 0, 0, 4);
    end;

    procedure CreateCommissionLineN5(): Record "BET FN Commission Line 2"
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionGross(), 0, 0, 2);
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionGross(), 2000, 0, 3);
    end;

    // TODO: Replace Option with Enum once "BET FN Commission".Type is migrated to Enum in the main app (LC0088)
#pragma warning disable LC0088
    local procedure CreateCommission(var BETFNCommission: Record "BET FN Commission"; CommissionCode: Code[20]; Description: Text[50]; CommissionType: Option)
#pragma warning restore LC0088
    begin
        if not BETFNCommission.Get(CommissionCode) then begin
            BETFNCommission.Init();
            BETFNCommission.Validate(Code, CommissionCode);
            BETFNCommission.Validate(Description, Description);
            BETFNCommission.Validate(Type, CommissionType);
            BETFNCommission.Insert(true);
        end;
    end;

#pragma warning disable AL0432
    local procedure CreateCommissionLine(var BETFNCommissionLine: Record "BET FN Commission Line 2"; CommissionCode: Code[20]; MinAmount: Decimal; MaxAmount: Decimal; CommissionPctg: Decimal)
#pragma warning restore AL0432
    begin
        if not BETFNCommissionLine.Get(CommissionCode, MinAmount, MaxAmount) then begin
            BETFNCommissionLine.Init();
            BETFNCommissionLine.Validate("Commission Code", CommissionCode);
            BETFNCommissionLine.Validate("Minimum Amount (Document)", MinAmount);
            BETFNCommissionLine.Validate("Maximum Line Discount %", MaxAmount);
            BETFNCommissionLine.Validate("Commission %", CommissionPctg);
            BETFNCommissionLine.Insert(false);
        end
    end;

}