#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594408 "BET FD Create Shop Clssfctn"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateShopClasses();
    end;

    /// <summary>
    ///  Create Shop Classes
    /// </summary>
    /// <param name="BETFNShopClassification"></param>
    /// <param name="ShopClassesCode"></param>
    /// <param name="ShopClassesDescription"></param>
    /// <param name="ShopClassesSequence"></param>
    /// <param name="ShopClassesDefaultTurnover"></param>
    /// <param name="ShopClassesShareofBranches"></param>
    /// <param name="ShopClassesShareTotal"></param>
    local procedure CreateShopClass(var BETFNShopClassification: Record "BET FN Shop Classification"; ShopClassesCode: Code[10]; ShopClassesDescription: Text[30]; ShopClassesSequence: Integer; ShopClassesDefaultTurnover: Decimal; ShopClassesShareofBranches: Decimal; ShopClassesShareTotal: Decimal)
    begin
        BETFNShopClassification.Init();
        BETFNShopClassification.Code := ShopClassesCode;
        BETFNShopClassification.Description := ShopClassesDescription;
        BETFNShopClassification.Sequence := ShopClassesSequence;
        BETFNShopClassification."Default Turnover Distrib. %" := ShopClassesDefaultTurnover;
        BETFNShopClassification."Share of Branches %" := ShopClassesShareofBranches;
        BETFNShopClassification."Share Total %" := ShopClassesShareTotal;
        BETFNShopClassification.Insert(true);
    end;

    /// <summary>
    /// Creates fashion divisions
    /// </summary>
    local procedure CreateShopClasses()
    var
        BETFNShopClassification: Record "BET FN Shop Classification";
    begin
        CreateShopClass(BETFNShopClassification, 'A', '', 1, 70, 50, 100);
        Clear(BETFNShopClassification);
        CreateShopClass(BETFNShopClassification, 'B', '', 2, 60, 20, 100);
        Clear(BETFNShopClassification);
        CreateShopClass(BETFNShopClassification, 'C', '', 3, 50, 15, 100);
        Clear(BETFNShopClassification);
        CreateShopClass(BETFNShopClassification, 'D', '', 4, 30, 15, 100);
        Clear(BETFNShopClassification);
    end;
}