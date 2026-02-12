/// <summary>
/// Codeunit BET FN Consgt Calc Mgt Def (ID 5079328).
/// </summary>
codeunit 5079328 "BET FN Consgt Calc Mgt Def"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    /// <summary>
    /// CalcVendorConsignmentCondition.
    /// </summary>
    /// <param name="Vendor No.">Code[20].</param>
    /// <param name="Item No.">Code[20].</param>
    /// <param name="Date">Date.</param>
    /// <param name="BETFNVendorConsgtCondition">VAR Record "BET FN Vendor Consgt Condition".</param>
    procedure CalcVendorConsignmentCondition("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date; var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition")
    var
        BETFNConsignmentCalculation: Interface "BET FN Consignment Calculation";
    begin
        GetInterface(BETFNConsignmentCalculation);
        BETFNConsignmentCalculation.CalcVendorConsignmentCondition("Vendor No.", "Item No.", Date, BETFNVendorConsgtCondition);
    end;

    /// <summary>
    /// CalcProcessEndCustomerReturns.
    /// </summary>
    /// <param name="Vendor No.">Code[20].</param>
    /// <param name="Item No.">Code[20].</param>
    /// <param name="Date">Date.</param>
    /// <returns>Return value of type Enum "BET FN Procs End Cust Rets as".</returns>
    procedure CalcProcessEndCustomerReturns("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date): Enum "BET FN Procs End Cust Rets as";
    var
        BETFNConsignmentCalculation: Interface "BET FN Consignment Calculation";
    begin
        GetInterface(BETFNConsignmentCalculation);
        exit(BETFNConsignmentCalculation.CalcProcessEndCustomerReturns("Vendor No.", "Item No.", Date));
    end;

    /// <summary>
    /// CalcPurchasePriceFromSalesPriceInclVAT.
    /// </summary>
    /// <param name="Vendor No.">Code[20].</param>
    /// <param name="Item No.">Code[20].</param>
    /// <param name="Date">Date.</param>
    /// <param name="VAT Bus. Posting Gr. (Price)">Code[20].</param>
    /// <param name="VAT Prod. Posting Group">Code[20].</param>
    /// <param name="Sales Price incl. VAT (LCY)">Decimal.</param>
    /// <param name="Realized Sales Price incl. VAT (LCY)">Decimal.</param>
    /// <returns>Return variable Purchase Price of type Decimal.</returns>
    procedure CalcPurchasePriceFromSalesPriceInclVAT("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date; "VAT Bus. Posting Gr. (Price)": Code[20]; "VAT Prod. Posting Group": Code[20]; "Sales Price incl. VAT (LCY)": Decimal; "Realized Sales Price incl. VAT (LCY)": Decimal) "Purchase Price": Decimal;
    var
        BETFNConsignmentCalculation: Interface "BET FN Consignment Calculation";
    begin
        GetInterface(BETFNConsignmentCalculation);
        exit(BETFNConsignmentCalculation.CalcPurchasePriceFromSalesPriceInclVAT("Vendor No.", "Item No.", Date, "VAT Bus. Posting Gr. (Price)", "VAT Prod. Posting Group", "Sales Price incl. VAT (LCY)", "Realized Sales Price incl. VAT (LCY)"));
    end;

    local procedure GetInterface(var BETFNConsignmentCalculation: Interface "BET FN Consignment Calculation")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        BETFNConsignmentCalculation := BETFNFashionSetup."Consignment Calculation";
    end;
}