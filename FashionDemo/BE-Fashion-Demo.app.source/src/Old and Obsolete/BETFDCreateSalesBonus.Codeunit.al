#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594472 "BET FD Create Sales Bonus"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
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
        CreateSalesBonus(BETFNSalesBonus, 'AMT1', 'Amount = 1,00', 1.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'AMT2', 'Amount = 2,00', 2.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'AMT3', 'Amount = 3,00', 3.00, 0);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'PCTG1', 'Percent = 1,00', 1.00, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'PCTG2', 'Percent = 1,50', 1.50, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'PCTG3', 'Percent = 2,00', 2.00, 1);
        Clear(BETFNSalesBonus);
        CreateSalesBonus(BETFNSalesBonus, 'PCTG4', 'Percent = 2,75', 2.75, 1);
    end;
}