namespace BeTerna.Fashion.Demo.Pricing;

codeunit 5240934 "Update FN Setup 4 Pricing"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;

    var
        BETFNFashionSetupGlobal: Record "BET FN Fashion Setup";
        PriceLabels: Codeunit "Pricing Labels";

    trigger OnRun()
    begin
        UpdateFNSetup();
    end;

    procedure UpdateFNSetup()
    begin
        BETFNFashionSetupGlobal.Get();
        BETFNFashionSetupGlobal."Retail Price Group" := PriceLabels.GetRetailLbl(); //no validate, Customer Pricegroup not created yet
        BETFNFashionSetupGlobal.Validate("Whole Sale Price List", PriceLabels.GetPriceListLbl());
        BETFNFashionSetupGlobal.Modify();
    end;
}