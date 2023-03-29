codeunit 5079328 "BET FN Consgt Calc Mgt Def"
{

    procedure CalcVendorConsignmentCondition("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date; var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition")
    var
        BETFNConsignmentCalculation: Interface "BET FN Consignment Calculation";
    begin
        GetInterface(BETFNConsignmentCalculation);
        BETFNConsignmentCalculation.CalcVendorConsignmentCondition("Vendor No.", "Item No.", Date, BETFNVendorConsgtCondition);
    end;

    procedure CalcProcessEndCustomerReturns("Vendor No.": Code[20]; "Item No.": Code[20]; Date: Date): Enum "BET FN Procs End Cust Rets as";
    var
        BETFNConsignmentCalculation: Interface "BET FN Consignment Calculation";
    begin
        GetInterface(BETFNConsignmentCalculation);
        exit(BETFNConsignmentCalculation.CalcProcessEndCustomerReturns("Vendor No.", "Item No.", Date));
    end;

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