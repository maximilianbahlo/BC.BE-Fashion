codeunit 92008 "Library - IC FN"
{
    // beterna SKe 17.06.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    var
        LibrarySales_GC: Codeunit "Library - Sales";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryERM_GC: Codeunit "Library - ERM";


    procedure CreateCustomer(Blocked: Option; ICPartnerCode: Code[20]; LocationCode_P: Code[20]): Code[20]
    var
        Customer: Record Customer;
    begin
        // beterna SKe 17.06.2019
        LibrarySales_GC.CreateCustomer(Customer);
        Customer.Validate("IC Partner Code", ICPartnerCode);
        Customer.Validate(Blocked, Blocked);
        Customer.Validate("Location Code", LocationCode_P);
        Customer.MODIFY(TRUE);
        EXIT(Customer."No.");
    end;


    procedure CreateVendor(Blocked: Option; ICPartnerCode: Code[20]; LocationCode_P: Code[20]): Code[20]
    var
        Vendor: Record Vendor;
    begin
        // beterna SKe 17.06.2019
        LibraryPurchase_GC.CreateVendor(Vendor);
        Vendor.Validate(Blocked, Blocked);
        Vendor.Validate("IC Partner Code", ICPartnerCode);
        Vendor.Validate("Location Code", LocationCode_P);
        Vendor.MODIFY(TRUE);
        EXIT(Vendor."No.");
    end;


    procedure UpdateICPartnerInCompanyInformation(ICPartnerCode: Code[20]) OldICPartnerCode: Code[20]
    var
        CompanyInformation: Record "Company Information";
    begin
        // beterna SKe 17.06.2019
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
        // beterna SKe 17.06.2019
        LibraryERM_GC.CreateGLAccount(GLAccount);
        LibraryERM_GC.CreateICPartner(ICPartner);
        ICPartner.Validate("Receivables Account", GLAccount."No.");
        LibraryERM_GC.CreateGLAccount(GLAccount);
        ICPartner.Validate("Payables Account", GLAccount."No.");
        ICPartner.MODIFY(TRUE);
        EXIT(ICPartner.Code);
    end;
}

