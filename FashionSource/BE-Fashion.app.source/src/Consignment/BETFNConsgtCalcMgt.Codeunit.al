/// <summary>
/// Codeunit BET FN Consgt Calc Mgt (ID 5079325) implements Interface BET FN Consignment Calculation.
/// </summary>
codeunit 5079325 "BET FN Consgt Calc Mgt" implements "BET FN Consignment Calculation"
{
    Access = Public;
    Permissions = tabledata "BET FN Vendor Consgt Condition" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "VAT Posting Setup" = r,
                      tabledata "Vendor" = r;

    /// <summary>
    /// CalcVendorConsignmentCondition.
    /// </summary>
    /// <param name="Vendor No.">Code[20].</param>
    /// <param name="Item No.">Code[20].</param>
    /// <param name="Date">Date.</param>
    /// <param name="BETFNVendorConsgtCondition">VAR Record "BET FN Vendor Consgt Condition".</param>
    procedure CalcVendorConsignmentCondition("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date; var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition");
    var
        Vendor: Record Vendor;
        EmptyDateErr: Label 'The date can''t be empty.';
        NoConsgtCondForDateErr: Label 'Vendor has no consignment condition for the given date.';
        NotConsignmentVendorErr: Label 'Vendor must be a consignment Vendor.';
        NoVendorErr: Label 'The Vendor does not exist.';
    begin
        if not Vendor.Get("Vendor No.") then
            Error(NoVendorErr)
        else
            if (Vendor."BET FN Retail Consignment Type" = Vendor."BET FN Retail Consignment Type"::" ") then
                Error(NotConsignmentVendorErr);

        if (Date = 0D) then
            Error(EmptyDateErr);

        BETFNVendorConsgtCondition.Reset();
        BETFNVendorConsgtCondition.SetCurrentKey("Vendor No.", "Starting Date", "Ending Date", "Margin  %");
        BETFNVendorConsgtCondition.SetRange("Vendor No.", "Vendor No.");
        BETFNVendorConsgtCondition.SetFilter(BETFNVendorConsgtCondition."Starting Date", '<=%1|%2', Date, 0D);
        BETFNVendorConsgtCondition.SetFilter(BETFNVendorConsgtCondition."Ending Date", '>=%1|%2', Date, 0D);

        if not BETFNVendorConsgtCondition.FindLast() then
            Error(NoConsgtCondForDateErr);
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
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        NoProcessEndCustomerReturnsErr: Label 'Process End Customer Returns as can''t be empty.';
    begin
        CalcVendorConsignmentCondition("Vendor No.", "Item No.", Date, BETFNVendorConsgtCondition);

        if (BETFNVendorConsgtCondition."Process End Cust. Returns as" = BETFNVendorConsgtCondition."Process End Cust. Returns as"::" ") then
            Error(NoProcessEndCustomerReturnsErr)
        else
            exit(BETFNVendorConsgtCondition."Process End Cust. Returns as");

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
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        SalesPrice: Decimal;
    begin
        CalcVendorConsignmentCondition("Vendor No.", "Item No.", Date, BETFNVendorConsgtCondition);

        if (BETFNVendorConsgtCondition."Margin  %" = 0) then
            exit(0);

        if BETFNVendorConsgtCondition."Exclude Discounts" then
            SalesPrice := "Sales Price incl. VAT (LCY)"
        else
            SalesPrice := "Realized Sales Price incl. VAT (LCY)";

        if not BETFNVendorConsgtCondition."Margin incl. VAT" then
            ConvertAmountByTax("VAT Bus. Posting Gr. (Price)", "VAT Prod. Posting Group", SalesPrice);

        exit(SalesPrice / 100 * (100 - BETFNVendorConsgtCondition."Margin  %"));
    end;

    /// <summary>
    /// ConvertAmountByTax.
    /// </summary>
    /// <param name="VAT Bus. Posting Gr. (Price)">Code[20].</param>
    /// <param name="VAT Prod. Posting Group">Code[20].</param>
    /// <param name="Amount">VAR Decimal.</param>
    procedure ConvertAmountByTax("VAT Bus. Posting Gr. (Price)": Code[20]; "VAT Prod. Posting Group": Code[20]; var Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        VATPostingSetup: Record "VAT Posting Setup";
        PricesInclVATErr: Label 'Prices including VAT cannot be calculated because the VAT Calculation Type field contains %1.',
            Comment = '%1 - VAT Calculation Type field value';
    begin
        VATPostingSetup.Get("VAT Bus. Posting Gr. (Price)", "VAT Prod. Posting Group");

        case VATPostingSetup."VAT Calculation Type" of
            VATPostingSetup."VAT Calculation Type"::"Sales Tax":
                Error(PricesInclVATErr, VATPostingSetup."VAT Calculation Type");
            VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT",
            VATPostingSetup."VAT Calculation Type"::"Normal VAT",
            VATPostingSetup."VAT Calculation Type"::"Full VAT":
                begin
                    GeneralLedgerSetup.Get();
                    Amount := Round(Amount / (1 + VATPostingSetup."VAT %" / 100), GeneralLedgerSetup."Unit-Amount Rounding Precision");
                end;
        end;
    end;
}