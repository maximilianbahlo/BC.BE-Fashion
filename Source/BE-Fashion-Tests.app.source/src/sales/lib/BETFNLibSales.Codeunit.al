codeunit 92071 "BET FN Lib Sales"
{
    Access = Internal;

    var
        BETFNLibCore: Codeunit "BET FN Lib Core";

    /// <summary>
    /// Create a new BET FN Order Type (Sale) record with a random code and description.
    /// </summary>
    /// <param name="BETFNOrderType"></param>
    /// <param name="CheckAvailability"></param>
    /// <param name="CheckSeasonColours"></param>
    procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; CheckAvailability: Boolean; CheckSeasonColours: Boolean)
    begin
        BETFNLibCore.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, CheckAvailability, CheckSeasonColours);
    end;

    /// <summary>
    /// Set "Sales Preorder Order Type" and "Sales Reorder Order Type" on the BET FN Fashion Setup record.
    /// </summary>
    /// <param name="SalesPreorderType"></param>
    /// <param name="SalesReorderType"></param>
    procedure SetOrderTypesOnFashionSetup(SalesPreorderType: Code[10]; SalesReorderType: Code[10])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Sales Preorder Order Type" := SalesPreorderType;
        BETFNFashionSetup."Sales Reorder Order Type" := SalesReorderType;
        BETFNFashionSetup.Modify();
    end;

    procedure CreateCustomerPriceGroup(var CustomerPriceGroup: Record "Customer Price Group"; VATProdPostGrPrice: Code[10]; AllowInvoiceDisc: Boolean; AllowLineDisc: Boolean; PriceInclVAT: Boolean)
    var
        LibraryInventory: Codeunit "Library - Inventory";
        LibrarySales: Codeunit "Library - Sales";
    begin
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);

        if VATProdPostGrPrice <> '' then
            CustomerPriceGroup.Validate("VAT Bus. Posting Gr. (Price)", VATProdPostGrPrice);

        CustomerPriceGroup.Validate("Price Includes VAT", PriceInclVAT);
        CustomerPriceGroup.Validate("Allow Invoice Disc.", AllowInvoiceDisc);
        CustomerPriceGroup.Validate("Allow Line Disc.", AllowLineDisc);

        CustomerPriceGroup.Modify(true)
    end;
}