namespace BeTerna.Fashion.Demo.Purchase;

using Microsoft.Foundation.PaymentTerms;

codeunit 5240943 "Vendor Common Labels"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions =
        tabledata "Payment Terms" = r;

    var
        // ========================================
        // EDI PARTNER CODES
        // ========================================
        EDIPartnerCode001Tok: Label '001', Locked = true, MaxLength = 10;
        EDIPartnerCodeBEDAVTok: Label 'BEDAV', Locked = true, MaxLength = 10;
        EDIPartnerCodeDEUTok: Label 'DEU', Locked = true, MaxLength = 10;
        EDIPartnerCodeMYTIKASTok: Label 'MYTIKAS', Locked = true, MaxLength = 10;

        // ========================================
        // PAYMENT TERMS
        // ========================================
        VendorPaymentTerms1Month8DaysTok: Label '1M(8T)', Locked = true, MaxLength = 10;
        VendorPaymentTerms14DaysTok: Label '14 TAGE', Locked = true, MaxLength = 10;
        VendorPaymentTerms21DaysTok: Label '21 TAGE', Locked = true, MaxLength = 10;
        VendorPaymentTerms7DaysTok: Label '7 TAGE', Locked = true, MaxLength = 10;

        VendorPaymentTermsENG1Month8DaysTok: Label '1M(8D)', Locked = true, MaxLength = 10;
        VendorPaymentTermsENG14DaysTok: Label '14 DAYS', Locked = true, MaxLength = 10;
        VendorPaymentTermsENG21DaysTok: Label '21 DAYS', Locked = true, MaxLength = 10;
        VendorPaymentTermsENG7DaysTok: Label '7 DAYS', Locked = true, MaxLength = 10;

        // ========================================
        // VAT REGISTRATION NUMBERS
        // ========================================
        VATRegNoDE302889580Tok: Label 'DE302889580', Locked = true, MaxLength = 20;
        VATRegNoDE355234345Tok: Label 'DE355234345', Locked = true, MaxLength = 20;
        VATRegNoDE999999999Tok: Label 'DE999999999', Locked = true, MaxLength = 20;

    // ========================================
    // GETTERS: EDI PARTNER CODES
    // ========================================

    procedure GetEDIPartnerCode001Tok(): Code[10]
    begin
        exit(EDIPartnerCode001Tok);
    end;

    procedure GetEDIPartnerCodeBEDAVTok(): Code[10]
    begin
        exit(EDIPartnerCodeBEDAVTok);
    end;

    procedure GetEDIPartnerCodeDEUTok(): Code[10]
    begin
        exit(EDIPartnerCodeDEUTok);
    end;

    procedure GetEDIPartnerCodeMYTIKASTok(): Code[10]
    begin
        exit(EDIPartnerCodeMYTIKASTok);
    end;

    // ========================================
    // GETTERS: PAYMENT TERMS
    // ========================================

    procedure GetVendorPaymentTerms1Month8DaysTok(): Code[10]
    begin
        if PaymentTermExists(VendorPaymentTerms1Month8DaysTok) then
            exit(VendorPaymentTerms1Month8DaysTok)
        else
            exit(VendorPaymentTermsENG1Month8DaysTok);
    end;

    procedure GetVendorPaymentTerms14DaysTok(): Code[10]
    begin
        if PaymentTermExists(VendorPaymentTerms14DaysTok) then
            exit(VendorPaymentTerms14DaysTok)
        else
            exit(VendorPaymentTermsENG14DaysTok);
    end;

    procedure GetVendorPaymentTerms21DaysTok(): Code[10]
    begin
        if PaymentTermExists(VendorPaymentTerms21DaysTok) then
            exit(VendorPaymentTerms21DaysTok)
        else
            exit(VendorPaymentTermsENG21DaysTok);
    end;

    procedure GetVendorPaymentTerms7DaysTok(): Code[10]
    begin
        if PaymentTermExists(VendorPaymentTerms7DaysTok) then
            exit(VendorPaymentTerms7DaysTok)
        else
            exit(VendorPaymentTermsENG7DaysTok);
    end;

    local procedure PaymentTermExists(Code: Code[10]): Boolean
    var
        PaymentTerms: Record "Payment Terms";
    begin
        PaymentTerms.SetRange(Code, Code);
        exit(not PaymentTerms.IsEmpty());
    end;

    // ========================================
    // GETTERS: VAT REGISTRATION NUMBERS
    // ========================================

    procedure GetVATRegNoDE302889580Tok(): Text[20]
    begin
        exit(VATRegNoDE302889580Tok);
    end;

    procedure GetVATRegNoDE355234345Tok(): Text[20]
    begin
        exit(VATRegNoDE355234345Tok);
    end;

    procedure GetVATRegNoDE999999999Tok(): Text[20]
    begin
        exit(VATRegNoDE999999999Tok);
    end;
}
