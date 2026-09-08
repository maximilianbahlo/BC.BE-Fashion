/// <summary>
/// Codeunit contains event subscribers for table 5050 "Contact".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407801 "BET FN T5050ContactEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::Contact, OnAfterCreateCustomer, '', true, true)]
    local procedure Contact_OnAfterCreateCustomer(var Contact: Record Contact; var Customer: Record Customer)
    var
        ContactFunctions_LC: Codeunit "BET FN Contact Functions";
    begin
        // [cronus-object-functions] Set customer no. on contact.
        ContactFunctions_LC.SetCustNoOnContact(Customer, Contact)
    end;
}

