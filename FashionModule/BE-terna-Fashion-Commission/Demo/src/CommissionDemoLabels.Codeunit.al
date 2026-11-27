namespace BeTerna.Fashion.Commission.Demo;

codeunit 5595264 CommissionDemoLabels
{
    Access = Internal;

    var
        CommissionE1Tok: Label 'E1', Locked = true, MaxLength = 10;
        CommissionF1Tok: Label 'F1', Locked = true, MaxLength = 10;
        CommissionN1Tok: Label 'N1', Locked = true, MaxLength = 10;
        CommissionN3Tok: Label 'N3', Locked = true, MaxLength = 10;
        CommissionN4Tok: Label 'N4', Locked = true, MaxLength = 10;
        CommissionN5Tok: Label 'N5', Locked = true, MaxLength = 10;
        AmountLbl: Label 'Amount', MaxLength = 50;
        FormulaLbl: Label 'Formula', MaxLength = 50;
        GrossLbl: Label 'Gross', MaxLength = 50;
        NetTurnover1PctLbl: Label 'Net turnover 1%', MaxLength = 50;
        NetTurnover3PctLbl: Label 'Net turnover 3%', MaxLength = 50;
        NetTurnover4PctLbl: Label 'Net turnover 4%', MaxLength = 50;

    procedure GetCommissionE1Tok(): Code[10]
    begin
        exit(CommissionE1Tok);
    end;

    procedure GetCommissionF1Tok(): Code[10]
    begin
        exit(CommissionF1Tok);
    end;

    procedure GetCommissionN1Tok(): Code[10]
    begin
        exit(CommissionN1Tok);
    end;

    procedure GetCommissionN3Tok(): Code[10]
    begin
        exit(CommissionN3Tok);
    end;

    procedure GetCommissionN4Tok(): Code[10]
    begin
        exit(CommissionN4Tok);
    end;

    procedure GetCommissionN5Tok(): Code[10]
    begin
        exit(CommissionN5Tok);
    end;

    procedure GetAmountLbl(): Text[50]
    begin
        exit(AmountLbl);
    end;

    procedure GetFormulaLbl(): Text[50]
    begin
        exit(FormulaLbl);
    end;

    procedure GetGrossLbl(): Text[50]
    begin
        exit(GrossLbl);
    end;

    procedure GetNetTurnover1PctLbl(): Text[50]
    begin
        exit(NetTurnover1PctLbl);
    end;

    procedure GetNetTurnover3PctLbl(): Text[50]
    begin
        exit(NetTurnover3PctLbl);
    end;

    procedure GetNetTurnover4PctLbl(): Text[50]
    begin
        exit(NetTurnover4PctLbl);
    end;
}
