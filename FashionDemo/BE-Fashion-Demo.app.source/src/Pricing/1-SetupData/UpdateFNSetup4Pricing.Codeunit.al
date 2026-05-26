namespace BeTerna.Fashion.Demo.Pricing;

codeunit 5240934 "Update FN Setup 4 Pricing"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = rm;

    var
        BETFNFashionSetupGlobal: Record "BET FN Fashion Setup";
        PriceLabels: Codeunit "Pricing Labels";
        CreateCustomerPriceGroup: Codeunit "Create Customer Price Group";

    trigger OnRun()
    begin
        UpdateFNSetup();
    end;

    procedure UpdateFNSetup()
    begin
        if not BETFNFashionSetupGlobal.Get() then
            exit;
        BETFNFashionSetupGlobal.Validate("Retail Price Group", CreateCustomerPriceGroup.CreateRetailDE());
        BETFNFashionSetupGlobal.Validate("Whole Sale Price List", PriceLabels.GetPriceListLbl());
        BETFNFashionSetupGlobal.Modify(false);
    end;
}
