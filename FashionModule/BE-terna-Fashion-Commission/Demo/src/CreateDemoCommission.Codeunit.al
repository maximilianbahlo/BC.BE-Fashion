namespace BeTerna.Fashion.Commission.Demo;

using BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Commission.Setup;

codeunit 5595266 CreateDemoCommission
{
    Access = Internal;
    Permissions =
        tabledata "Commission" = ri,
        tabledata CommissionLine = ri;

    var
        BETFNCommissionLineGlobal: Record CommissionLine;
        BETFNCommissionGlobal: Record "Commission";
        CommissionDemoLbl: Codeunit CommissionDemoLabels;
        AmbiguousRateErr: Label 'More than one unrestricted general commission rate matches commission %1, minimum amount %2, and maximum discount %3.', Comment = '%1 = Commission code, %2 = Minimum amount, %3 = Maximum line discount rate';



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
        CreateCommission(BETFNCommissionGlobal, CommissionDemoLbl.GetCommissionE1Tok(), CommissionDemoLbl.GetAmountLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionFormula(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, CommissionDemoLbl.GetCommissionF1Tok(), CommissionDemoLbl.GetFormulaLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionNetTurnover1Pct(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, CommissionDemoLbl.GetCommissionN1Tok(), CommissionDemoLbl.GetNetTurnover1PctLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionNetTurnover3Pct(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, CommissionDemoLbl.GetCommissionN3Tok(), CommissionDemoLbl.GetNetTurnover3PctLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionNetTurnover4Pct(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, CommissionDemoLbl.GetCommissionN4Tok(), CommissionDemoLbl.GetNetTurnover4PctLbl(), BETFNCommissionGlobal.Type::"Net Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    procedure CreateCommissionGross(): Code[20]
    begin
        Clear(BETFNCommissionGlobal);
        CreateCommission(BETFNCommissionGlobal, CommissionDemoLbl.GetCommissionN5Tok(), CommissionDemoLbl.GetGrossLbl(), BETFNCommissionGlobal.Type::"Gross Turnover");
        exit(BETFNCommissionGlobal.Code);
    end;

    // 2. Commission Lines
    procedure CreateCommissionLineE1(): Record CommissionLine
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionAmount(), 15, 10, 6);

        exit(BETFNCommissionLineGlobal);
    end;

    procedure CreateCommissionLineF1(): Record CommissionLine
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionFormula(), 0, 0, 5);

        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionFormula(), 0, 5, 3);

        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionFormula(), 1000, 3, 7);

        exit(BETFNCommissionLineGlobal);
    end;

    procedure CreateCommissionLineN1(): Record CommissionLine
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover1Pct(), 0, 0, 1);

        exit(BETFNCommissionLineGlobal);
    end;

    procedure CreateCommissionLineN3(): Record CommissionLine
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover3Pct(), 0, 0, 3);
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover3Pct(), 1000, 0, 3.5);
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover3Pct(), 2000, 0, 4);

        exit(BETFNCommissionLineGlobal);
    end;

    procedure CreateCommissionLineN4(): Record CommissionLine
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionNetTurnover4Pct(), 0, 0, 4);

        exit(BETFNCommissionLineGlobal);
    end;

    procedure CreateCommissionLineN5(): Record CommissionLine
    begin
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionGross(), 0, 0, 2);
        Clear(BETFNCommissionLineGlobal);
        CreateCommissionLine(BETFNCommissionLineGlobal, CreateCommissionGross(), 2000, 0, 3);

        exit(BETFNCommissionLineGlobal);
    end;

#pragma warning disable LC0088
    local procedure CreateCommission(var BETFNCommission: Record "Commission"; CommissionCode: Code[20]; Description: Text[50]; CommissionType: Enum CommissionType)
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
    local procedure CreateCommissionLine(var BETFNCommissionLine: Record CommissionLine; CommissionCode: Code[20]; MinAmount: Decimal; MaxAmount: Decimal; CommissionPctg: Decimal)
#pragma warning restore AL0432
    begin
        BETFNCommissionLine.Reset();
        BETFNCommissionLine.SetCurrentKey("Commission Code", "Minimum Amount (Document)", "Maximum Line Discount Rate");
        BETFNCommissionLine.SetRange("Commission Code", CommissionCode);
        BETFNCommissionLine.SetRange("Minimum Amount (Document)", MinAmount);
        BETFNCommissionLine.SetRange("Maximum Line Discount Rate", MaxAmount);
        BETFNCommissionLine.SetRange("Customer No.", '');
        BETFNCommissionLine.SetRange("Start Date", 0D);
        BETFNCommissionLine.SetRange("End Date", 0D);
        if BETFNCommissionLine.Count() > 1 then
            Error(AmbiguousRateErr, CommissionCode, MinAmount, MaxAmount);
        if BETFNCommissionLine.FindFirst() then
            exit;

        BETFNCommissionLine.Init();
        BETFNCommissionLine.Validate("Commission Code", CommissionCode);
        BETFNCommissionLine.Validate("Line No.", 0);
        BETFNCommissionLine.Validate("Minimum Amount (Document)", MinAmount);
        BETFNCommissionLine.Validate("Maximum Line Discount Rate", MaxAmount);
        BETFNCommissionLine.Validate("Commission Rate", CommissionPctg);
        BETFNCommissionLine.Insert(true);
    end;

}