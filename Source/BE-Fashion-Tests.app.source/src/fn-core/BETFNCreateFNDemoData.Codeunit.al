codeunit 92019 "BET FN Create FN Demo Data"
{
    // TODO will be obsoleted!
    var
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryERM: Codeunit "Library - ERM";

    trigger OnRun()
    var
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
    begin
        BETFNLazySetup.Run();
        // price groups
        CreateCustomerPriceGroups();
    end;

    local procedure CreateCustomerPriceGroups()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // Create FN Customer Price Groups
        // Code: Description_P: CurrencyCode: VATProdPostGrPrice_P:  AllowInvoiceDisc_P:AllowLineDisc_P: PriceInclVAT_P:
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_AT', 'Online Shop Österreich', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_CH', 'Online Shop Schweiz', 'CHF', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_DE', 'Online Shop Deutschland ', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_AT', 'Outlet AT', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_CH', 'Outlet CH', 'CHF', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_DE', ' Outlet DE', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL', 'Einzelhandel Deutschland', '', 'INLAND', false, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_AT', 'Retail AT', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_CH', 'Retail CH', 'CHF', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_DE', 'Retail DE', '', '', true, true, true);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS', 'Großhandel Deutschland', '', '', true, true, false);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-AT', 'Großhandel Österreich', '', '', true, true, false);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-CH', 'Großhandel Schweiz', 'CHF', '', true, true, false);
        BETFNLibraryInventory.CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-GB', 'Großhandel Großbritannien', '', '', true, true, false);

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Retail Price Group" := 'RETAIL';
        BETFNFashionSetup."Whole Sale Price List" := 'PRICELIST';
        BETFNFashionSetup.Modify();
    end;
}
