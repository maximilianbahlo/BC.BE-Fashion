namespace BeTerna.Fashion.Test.Sales;

using Microsoft.CRM.Contact;
using Microsoft.Sales.Customer;
using BeTerna.Fashion.Test.LazySetup;

codeunit 92110 "Sales Core Data UTest"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;
    Access = Internal;

    var
        Assert: Codeunit Assert;
        IsInitialized: Boolean;

    [Test]
    [HandlerFunctions('CustomerCreatedMsgHandler')]
    procedure CreateContactAndCustomer()
    var
        Contact: Record Contact;
        Customer: Record Customer;
        CustomerTempl: Record "Customer Templ.";
        LibraryMarketing: Codeunit "Library - Marketing";
        LibraryTemplates: Codeunit "Library - Templates";
    begin
        // [FEATURE] [Contact] [Customer]
        // [SCENARIO] Create contact and customer and check FN fields

        // [GIVEN] Setup demonstration data.
        Initialize();

        // [GIVEN] Create person contact
        LibraryMarketing.CreatePersonContact(Contact);

        // [GIVEN] Create customer template
        LibraryTemplates.CreateCustomerTemplate(CustomerTempl);

        // [WHEN] Create new customer based on contact and customer template
        Customer.Get(Contact.CreateCustomerFromTemplate(CustomerTempl.Code));

        // [THEN] Contact for Customer No. exists
        Contact.Reset();
        Contact.SetRange("BET FN Customer Number", Customer."No.");
        Assert.RecordIsNotEmpty(Contact);
    end;


    #region Handlers
    [MessageHandler]
    procedure CustomerCreatedMsgHandler(Msg: Text[1024])
    begin
    end;
    #endregion

    #region local
    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
    begin
        if IsInitialized then
            exit;

        BETFNLazySetup.Run();

        IsInitialized := true;
        Commit();
    end;
    #endregion
}
