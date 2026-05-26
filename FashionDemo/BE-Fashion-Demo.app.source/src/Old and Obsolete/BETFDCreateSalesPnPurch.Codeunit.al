#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594473 "BET FD Create SalesPn/Purch"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateSalespeoplePurchasers();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo salespeople/purchasers
    /// </summary>
    /// <param name="SalespersonPurchaser"></param>
    /// <param name="Code"></param>
    /// <param name="Name"></param>
    /// <param name="Commission"></param>
    local procedure CreateSalespersonPurchaser(var SalespersonPurchaser: Record "Salesperson/Purchaser"; Code: Code[20]; Name: Text[50]; Commission: Decimal)
    begin
        SalespersonPurchaser.Init();
        SalespersonPurchaser.Code := Code;
        SalespersonPurchaser.Name := Name;
        SalespersonPurchaser."Commission %" := Commission;
        SalespersonPurchaser.Insert(true);
    end;

    /// <summary>
    /// Creates fashion salespeople/purchasers
    /// </summary>
    local procedure CreateSalespeoplePurchasers()
    var
        SalespersonPurchaser: Record "Salesperson/Purchaser";
    begin
        Clear(SalespersonPurchaser);
        CreateSalespersonPurchaser(SalespersonPurchaser, 'KC', 'Katarina Cvetkovic', 0);
        Clear(SalespersonPurchaser);
        CreateSalespersonPurchaser(SalespersonPurchaser, 'JR', 'Joachim Richter', 0);
        Clear(SalespersonPurchaser);
        CreateSalespersonPurchaser(SalespersonPurchaser, 'LM', 'Linda Martin', 0);
    end;
}