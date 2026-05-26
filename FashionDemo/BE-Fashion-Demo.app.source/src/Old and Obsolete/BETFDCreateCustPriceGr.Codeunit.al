#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594449 "BET FD Create Cust. Price Gr."
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateCustomerPriceGroups();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo customer price groups
    /// </summary>
    /// <param name="CustomerPriceGroup"></param>
    /// <param name="Code"></param>
    /// <param name="Description_P"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="VATProdPostGrPrice_P"></param>
    /// <param name="AllowInvoiceDisc_P"></param>
    /// <param name="AllowLineDisc_P"></param>
    /// <param name="PriceInclVAT_P"></param>
    local procedure CreateCustomerPriceGroup(var CustomerPriceGroup: Record "Customer Price Group"; Code: Code[10]; Description_P: Text[100]; CurrencyCode: Code[10]; VATProdPostGrPrice_P: Code[10]; AllowInvoiceDisc_P: Boolean; AllowLineDisc_P: Boolean; PriceInclVAT_P: Boolean)
    begin
        CustomerPriceGroup.Init();
        CustomerPriceGroup.Code := Code;
        CustomerPriceGroup.Description := Description_P;
        CustomerPriceGroup.Validate("Price Includes VAT", PriceInclVAT_P);
        CustomerPriceGroup."Allow Invoice Disc." := AllowInvoiceDisc_P;
        CustomerPriceGroup."Allow Line Disc." := AllowLineDisc_P;
        if VATProdPostGrPrice_P <> '' then
            CustomerPriceGroup."VAT Bus. Posting Gr. (Price)" := VATProdPostGrPrice_P;
        CustomerPriceGroup.Insert(true);

        if CurrencyCode <> '' then
            CustomerPriceGroup."BET FN Currency Code" := CurrencyCode;
        CustomerPriceGroup.Modify(true);
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo customer discount groups
    /// </summary>
    /// <param name="Code"></param>
    /// <param name="Description"></param>
    local procedure CreateCustomerDiscGroup(var CustomerDiscountGroup: Record "Customer Discount Group"; Code: Code[20]; Description: Text[100])
    begin
        CustomerDiscountGroup.Init();
        CustomerDiscountGroup.Code := Code;
        CustomerDiscountGroup.Description := Description;
        CustomerDiscountGroup.Insert(true);
    end;

    /// <summary>
    /// Creates fashion customer price and discount groups
    /// </summary>
    local procedure CreateCustomerPriceGroups()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        CustomerDiscountGroup: Record "Customer Discount Group";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_AT', 'Online Shop Austria', '', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_CH', 'Online Shop Switzerland', 'CHF', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'OS_DE', 'Online Shop Germany ', '', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_AT', 'Outlet AT', '', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_CH', 'Outlet CH', 'CHF', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'OUTLET_DE', ' Outlet DE', '', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL', 'Retail Trade Germany', '', 'INLAND', false, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_AT', 'Retail AT', '', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_CH', 'Retail CH', 'CHF', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'RETAIL_DE', 'Retail DE', '', '', true, true, true);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'WS', 'Wholesale Germany', '', '', true, true, false);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-AT', 'Wholesale Austria', '', '', true, true, false);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-CH', 'Wholesale Switzerland', 'CHF', '', true, true, false);
        Clear(CustomerPriceGroup);
        CreateCustomerPriceGroup(CustomerPriceGroup, 'WS-GB', 'Wholesale Great Britain', '', '', true, true, false);

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Retail Price Group" := 'RETAIL';
        BETFNFashionSetup."Whole Sale Price List" := 'PRICELIST';
        BETFNFashionSetup.Modify();

        // Customer Discount Group
        Clear(CustomerDiscountGroup);
        CreateCustomerDiscGroup(CustomerDiscountGroup, 'RETAIL', 'Retail');
    end;
}