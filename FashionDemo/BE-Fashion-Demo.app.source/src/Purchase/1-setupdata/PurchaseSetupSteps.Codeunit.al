namespace BeTerna.Fashion.Demo.Purchase;

using System.Environment.Configuration;

codeunit 5594436 "Purchase Setup Steps"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = rm,
        tabledata System.Environment.Configuration."Feature Key" = r;

    trigger OnRun()
    begin
        EnableSkipManualWhseEventTest();
        EnableOverReceiptWithoutWhseRec();

        CheckNewSalesPriceFeatureEnabled();
    end;

    local procedure EnableSkipManualWhseEventTest()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("Skip manual whse event test", true);
        BETFNFashionSetup.Modify(false);
    end;

    local procedure EnableOverReceiptWithoutWhseRec()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            exit;
        BETFNFashionSetup.Validate("Allow O.-Rec. without Wh. Rec.", true);
        BETFNFashionSetup.Modify(false);
    end;

    local procedure CheckNewSalesPriceFeatureEnabled()
    var
        FeatureKey: Record System.Environment.Configuration."Feature Key";
        FeatureManagement: Page "Feature Management";
        FeatureSalesPriceNotEnabledErr: Label 'The function "%1" is not activated. In order to be able to create fashion demo data, you must activate the function on the page "%2".', Comment = '%1 = FeatureKey.ID, %2 = FeatureManagement.Caption()';
    begin
        FeatureKey.SetLoadFields(Enabled, Description);
        if FeatureKey.Get('SalesPrices') then
            if FeatureKey.Enabled <> FeatureKey.Enabled::"All Users" then
                Error(FeatureSalesPriceNotEnabledErr, FeatureKey.Description, FeatureManagement.Caption());
    end;
}
