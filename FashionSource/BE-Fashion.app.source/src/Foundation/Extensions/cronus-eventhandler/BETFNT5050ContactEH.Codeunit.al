/// <summary>
/// Codeunit contains event subscribers for table 5050 "Contact".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407801 "BET FN T5050ContactEH"
{
    Access = Public;

    [Obsolete('Replaced by OnAfterCreateCustomer. Event is obsolete in Cronus.', '20.4')]
    [EventSubscriber(ObjectType::Table, Database::Contact, OnCreateCustomerOnBeforeUpdateQuotes, '', true, true)]
    local procedure OnCreateCustomerOnBeforeUpdateQuotes_FN(var Customer: Record Customer; Contact: Record Contact)
    var
        ContactFunctions_LC: Codeunit "BET FN Contact Functions";
    begin
        // [cronus-object-functions] Set customer no. on contact.
        // Depreciated
        ContactFunctions_LC.SetCustNoOnContact(Customer, Contact)
    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, OnAfterCreateCustomer, '', true, true)]
    local procedure OnAfterCreateCustomer(var Contact: Record Contact; var Customer: Record Customer)
    var
        ContactFunctions_LC: Codeunit "BET FN Contact Functions";
    begin
        // [cronus-object-functions] Set customer no. on contact.
        ContactFunctions_LC.SetCustNoOnContact(Customer, Contact)
    end;
}

