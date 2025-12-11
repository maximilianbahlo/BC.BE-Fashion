namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5240943 "Vendor Common Labels"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    var
        // ========================================
        // EDI PARTNER CODES
        // ========================================
        EDIPartnerCode001Lbl: Label '001', Locked = true;
        EDIPartnerCodeBEDAVLbl: Label 'BEDAV', Locked = true;
        EDIPartnerCodeDEULbl: Label 'DEU', Locked = true;
        EDIPartnerCodeMYTIKASLbl: Label 'MYTIKAS', Locked = true;

        // ========================================
        // PAYMENT TERMS
        // ========================================
        VendorPaymentTerms1Month8DaysLbl: Label '1M(8T)', Locked = true;
        VendorPaymentTerms14DaysLbl: Label '14 TAGE', Locked = true;
        VendorPaymentTerms21DaysLbl: Label '21 TAGE', Locked = true;
        VendorPaymentTerms7DaysLbl: Label '7 TAGE', Locked = true;

        // ========================================
        // VAT REGISTRATION NUMBERS
        // ========================================
        VATRegNoDE302889580Lbl: Label 'DE302889580', Locked = true;
        VATRegNoDE355234345Lbl: Label 'DE355234345', Locked = true;
        VATRegNoDE999999999Lbl: Label 'DE999999999', Locked = true;

    // ========================================
    // GETTERS: EDI PARTNER CODES
    // ========================================

    procedure GetEDIPartnerCode001Tok(): Code[10]
    begin
        exit(EDIPartnerCode001Lbl);
    end;

    procedure GetEDIPartnerCodeBEDAVTok(): Code[10]
    begin
        exit(EDIPartnerCodeBEDAVLbl);
    end;

    procedure GetEDIPartnerCodeDEUTok(): Code[10]
    begin
        exit(EDIPartnerCodeDEULbl);
    end;

    procedure GetEDIPartnerCodeMYTIKASTok(): Code[10]
    begin
        exit(EDIPartnerCodeMYTIKASLbl);
    end;

    // ========================================
    // GETTERS: PAYMENT TERMS
    // ========================================

    procedure GetVendorPaymentTerms1Month8DaysTok(): Code[10]
    begin
        exit(VendorPaymentTerms1Month8DaysLbl);
    end;

    procedure GetVendorPaymentTerms14DaysTok(): Code[10]
    begin
        exit(VendorPaymentTerms14DaysLbl);
    end;

    procedure GetVendorPaymentTerms21DaysTok(): Code[10]
    begin
        exit(VendorPaymentTerms21DaysLbl);
    end;

    procedure GetVendorPaymentTerms7DaysTok(): Code[10]
    begin
        exit(VendorPaymentTerms7DaysLbl);
    end;

    // ========================================
    // GETTERS: VAT REGISTRATION NUMBERS
    // ========================================

    procedure GetVATRegNoDE302889580Tok(): Text[20]
    begin
        exit(VATRegNoDE302889580Lbl);
    end;

    procedure GetVATRegNoDE355234345Tok(): Text[20]
    begin
        exit(VATRegNoDE355234345Lbl);
    end;

    procedure GetVATRegNoDE999999999Tok(): Text[20]
    begin
        exit(VATRegNoDE999999999Lbl);
    end;
}
