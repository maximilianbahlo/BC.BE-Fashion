codeunit 50530 "BET FN Create Sales Bonus"
{
    trigger OnRun()
    begin
        CreateSalesBonus();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo sales bonus
    /// </summary>
    /// <param name="BETFNSalesBonus"></param>
    /// <param name="SalesBonusCode"></param>
    /// <param name="SalesBonusDesc"></param>
    /// <param name="SalesBonusAmount"></param>
    /// <param name="SalesBonusType"></param>
    local procedure CreateSalesBonus(var BETFNSalesBonus: Record "BET FN Sales Bonus"; SalesBonusCode: Code[10]; SalesBonusDesc: Text[30]; SalesBonusAmount: Decimal; SalesBonusType: Integer)
    begin
        BETFNSalesBonus.Init();
        BETFNSalesBonus.Code := SalesBonusCode;
        BETFNSalesBonus.Description := SalesBonusDesc;
        BETFNSalesBonus.Amount := SalesBonusAmount;
        BETFNSalesBonus."Sales Bonus Type" := Enum::"BET FN Sales Bonus Type".FromInteger(SalesBonusType);
        BETFNSalesBonus.Insert(true);
    end;

    /// <summary>
    /// Creates fashion sales bonus
    /// </summary>
    local procedure CreateSalesBonus()
    var
        BETFNSalesBonus: Record "BET FN Sales Bonus";
    begin
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'AMT1', 'Betrag = 1,00', 1.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'AMT2', 'Betrag = 2,00', 2.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'AMT3', 'Betrag = 3,00', 3.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'PCTG1', 'Prozent = 1,00', 1.00, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'PCTG2', 'Prozent = 1,50', 1.50, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'PCTG3', 'Prozent = 2,00', 2.00, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'PCTG4', 'Prozent = 2,75', 2.75, 1);
    end;
}