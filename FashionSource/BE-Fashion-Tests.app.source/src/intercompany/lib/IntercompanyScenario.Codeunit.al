namespace BeTerna.Fashion.Test.Intercompany;

using BeTerna.Fashion.Test.Sales;
using Microsoft.Sales.Customer;
using BeTerna.Fashion.Test.Purchase;
using Microsoft.Purchases.Vendor;
using Microsoft.Intercompany.Setup;
using Microsoft.Finance.GeneralLedger.Account;
using Microsoft.Intercompany.Partner;
/// <summary>
/// This codeunit provides a library for intercompany related functionality.
/// 
/// [FEATURE] [intercompany]
/// </summary>
codeunit 92008 IntercompanyScenario
{
    Access = Public;

    var
        SalesScenarioLib: Codeunit SalesScenario;
        PurchaseScenarioLib: Codeunit PurchaseScenario;
        LibraryERM: Codeunit "Library - ERM";

    procedure CreateCustomer(Blocked: Option; ICPartnerCode: Code[20]; LocationCode: Code[20]): Code[20]
    var
        Customer: Record Customer;
    begin
        Customer.Get(SalesScenarioLib.CreateCustomerNo());
        Customer.Validate("IC Partner Code", ICPartnerCode);
        Customer.Validate(Blocked, Blocked);
        Customer.Validate("Location Code", LocationCode);
        Customer.Modify(true);
        exit(Customer."No.");
    end;


    procedure CreateVendor(Blocked: Option; ICPartnerCode: Code[20]; LocationCode: Code[20]): Code[20]
    var
        Vendor: Record Vendor;
    begin
        Vendor.Get(PurchaseScenarioLib.CreateVendorNo());
        Vendor.Validate(Blocked, Blocked);
        Vendor.Validate("IC Partner Code", ICPartnerCode);
        Vendor.Validate("Location Code", LocationCode);
        Vendor.Modify(true);
        exit(Vendor."No.");
    end;

    procedure UpdateICPartnerInICSetup(ICPartnerCode: Code[20]) OldICPartnerCode: Code[20]
    var
        ICSetup: Record "IC Setup";
    begin
        ICSetup.Get();
        OldICPartnerCode := ICSetup."IC Partner Code";
        ICSetup.Validate("IC Partner Code", ICPartnerCode);
        ICSetup.Modify(true);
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
        ICPartner.Modify(true);
        exit(ICPartner.Code);
    end;
}