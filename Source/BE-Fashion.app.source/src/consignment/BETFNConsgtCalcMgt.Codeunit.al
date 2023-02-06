codeunit 5079325 "BET FN Consgt Calc Mgt" implements "BET FN Consignment Calculation"
{

    procedure CalcVendorConsignmentCondition("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date; var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition");
    var
        Vendor: Record Vendor;
        NoVendorErr: Label 'The Vendor does not exist.';
        NotConsignmentVendorErr: Label 'Vendor must be a consignment Vendor.';
        EmptyDateErr: Label 'The date can''t be empty.';
        NoConsgtCondForDateErr: Label 'Vendor has no consignment condition for the given date.';
    begin
        if not Vendor.Get("Vendor No.") then
            Error(NoVendorErr)
        else
            if (Vendor."BET FN Retail Consignment Type" = Vendor."BET FN Retail Consignment Type"::" ") then
                Error(NotConsignmentVendorErr);

        if (Date = 0D) then
            Error(EmptyDateErr);

        BETFNVendorConsgtCondition.Reset();
        BETFNVendorConsgtCondition.SetCurrentKey("Starting Date");
        BETFNVendorConsgtCondition.SetRange("Vendor No.", "Vendor No.");
        BETFNVendorConsgtCondition.SetFilter(BETFNVendorConsgtCondition."Starting Date", '<=%1|%2', Date, 0D);
        BETFNVendorConsgtCondition.SetFilter(BETFNVendorConsgtCondition."Ending Date", '>=%1|%2', Date, 0D);

        if not BETFNVendorConsgtCondition.FindLast() then
            Error(NoConsgtCondForDateErr);
    end;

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

    procedure CalcPurchasePriceFromSalesPriceInclVAT("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date; "VAT Bus. Posting Gr. (Price)": Code[20]; "VAT Prod. Posting Group": Code[20]; "Sales Price incl. VAT (LCY)": Decimal; "Realized Sales Price incl. VAT (LCY)": Decimal) "Purchase Price": Decimal;
    var
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        PriceListLine: Record "Price List Line";
        PriceCalculationBufferMgt: Codeunit "Price Calculation Buffer Mgt.";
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

    procedure ConvertAmountByTax("VAT Bus. Posting Gr. (Price)": Code[20]; "VAT Prod. Posting Group": Code[20]; var Amount: Decimal)
    var
        VATPostingSetup: Record "VAT Posting Setup";
        GeneralLedgerSetup: Record "General Ledger Setup";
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