codeunit 50530 "BET FN Create Sales Bonus"
{
    trigger OnRun()
    begin
        CreateSalesBonus();
    end;

    /// <summary>
    /// creates BE-Fashion Demo sales bonus
    /// </summary>
    local procedure CreateSalesBonusFNDemo(var BETFNSalesBonus: Record "BET FN Sales Bonus"; SalesBonusCode: Code[10]; SalesBonusDesc: Text[30]; SalesBonusAmount: Decimal; SalesBonusType: Integer)
    begin
        BETFNSalesBonus.Init();
        BETFNSalesBonus.Code := SalesBonusCode;
        BETFNSalesBonus.Description := SalesBonusDesc;
        BETFNSalesBonus.Amount := SalesBonusAmount;
        BETFNSalesBonus."Sales Bonus Type" := Enum::"BET FN Sales Bonus Type".FromInteger(SalesBonusType);
        BETFNSalesBonus.Insert(true);
    end;

    /// <summary>
    /// Create sales bonus
    /// </summary>
    local procedure CreateSalesBonus()
    var
        BETFNSalesBonus: Record "BET FN Sales Bonus";
    begin
        Clear(BETFNSalesBonus);
        CreateSalesBonusFNDemo(BETFNSalesBonus, 'AMT1', 'Betrag = 1,00', 1.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonusFNDemo(BETFNSalesBonus, 'AMT2', 'Betrag = 2,00', 2.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonusFNDemo(BETFNSalesBonus, 'AMT3', 'Betrag = 3,00', 3.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonusFNDemo(BETFNSalesBonus, 'PCTG1', 'Prozent = 1,00', 1.00, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonusFNDemo(BETFNSalesBonus, 'PCTG2', 'Prozent = 1,50', 1.50, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonusFNDemo(BETFNSalesBonus, 'PCTG3', 'Prozent = 2,00', 2.00, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonusFNDemo(BETFNSalesBonus, 'PCTG4', 'Prozent = 2,75', 2.75, 1);
    end;
}