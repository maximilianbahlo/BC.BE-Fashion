codeunit 92008 "BET FN Library - IC FN"
{

    var
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibraryPurchase: Codeunit "Library - Purchase";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryERM: Codeunit "Library - ERM";

    trigger OnRun()
    begin
    end;

    procedure CreateCustomer(Blocked: Option; ICPartnerCode: Code[20]; LocationCode: Code[20]): Code[20]
    var
        Customer: Record Customer;
    begin
        // LibrarySales.CreateCustomer(Customer);
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer.Validate("IC Partner Code", ICPartnerCode);
        Customer.Validate(Blocked, Blocked);
        Customer.Validate("Location Code", LocationCode);
        Customer.MODIFY(TRUE);
        EXIT(Customer."No.");
    end;


    procedure CreateVendor(Blocked: Option; ICPartnerCode: Code[20]; LocationCode: Code[20]): Code[20]
    var
        Vendor: Record Vendor;
    begin
        // LibraryPurchase.CreateVendor(Vendor);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        Vendor.Validate(Blocked, Blocked);
        Vendor.Validate("IC Partner Code", ICPartnerCode);
        Vendor.Validate("Location Code", LocationCode);
        Vendor.MODIFY(TRUE);
        EXIT(Vendor."No.");
    end;


    procedure UpdateICPartnerInCompanyInformation(ICPartnerCode: Code[20]) OldICPartnerCode: Code[20]
    var
        CompanyInformation: Record "Company Information";
    begin
        CompanyInformation.Get();
        OldICPartnerCode := CompanyInformation."IC Partner Code";
        CompanyInformation.Validate("IC Partner Code", ICPartnerCode);
        CompanyInformation.MODIFY(TRUE);
    end;


    procedure CreateICPartner(): Code[20]
    var
        GLAccount: Record "G/L Account";
        ICPartner: Record "IC Partner";
    begin
        LibraryERM.CreateGLAccount(GLAccount);
        LibraryERM.CreateICPartner(ICPartner);
        ICPartner.Validate("Receivables Account", GLAccount."No.");
        LibraryERM.CreateGLAccount(GLAccount);
        ICPartner.Validate("Payables Account", GLAccount."No.");
        ICPartner.MODIFY(TRUE);
        EXIT(ICPartner.Code);
    end;
}

