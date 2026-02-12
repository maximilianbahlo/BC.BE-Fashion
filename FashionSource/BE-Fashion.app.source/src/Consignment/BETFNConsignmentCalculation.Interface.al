/// <summary>
/// Interface_"BET FN Consignment Calculation."
/// </summary>
interface "BET FN Consignment Calculation"
{
    Access = Public;

    /// <summary>
    /// Calculates Vendor Consignment Condition.
    /// </summary>
    /// <param name="Vendor No."></param>
    /// <param name="Item No."></param>
    /// <param name="Date"></param>
    /// <param name="BETFNVendorConsgtCondition">VAR Record "BET FN Vendor Consgt Condition".</param>
    procedure CalcVendorConsignmentCondition("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date; var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition");

    /// <summary>
    /// Calculates Process End Customer Returns as.
    /// </summary>
    /// <param name="Vendor No."></param>
    /// <param name="Item No."></param>
    /// <param name="Date"></param>
    /// <returns>Returns Process End Customer Returns as Enum.</returns>
    procedure CalcProcessEndCustomerReturns("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date): Enum "BET FN Procs End Cust Rets as";

    /// <summary>
    /// Calculates Purchase Price From Sales Price Including VAT.
    /// </summary>
    /// <param name="Vendor No."></param>
    /// <param name="Item No."></param>
    /// <param name="Date"></param>
    /// <param name="VAT Bus. Posting Gr. (Price)"></param>
    /// <param name="VAT Prod. Posting Group"></param>
    /// <param name="Sales Price incl. VAT (LCY)"></param>
    /// <param name="Realized Sales Price incl. VAT (LCY)"></param>
    /// <returns>Purchase Price.</returns>
    procedure CalcPurchasePriceFromSalesPriceInclVAT("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date; "VAT Bus. Posting Gr. (Price)": Code[20]; "VAT Prod. Posting Group": Code[20]; "Sales Price incl. VAT (LCY)": Decimal; "Realized Sales Price incl. VAT (LCY)": Decimal) "Purchase Price": Decimal;
}