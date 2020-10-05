/// <summary>
/// Codeunit contains event subscribers for table 5050 "Contact".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407801 T_5050_Contact_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Contact", 'OnCreateCustomerOnBeforeUpdateQuotes', '', true, true)]
    local procedure OnCreateCustomerOnBeforeUpdateQuotes_FN(var Customer: Record Customer; Contact: Record Contact)
    var
        ContactFunctions_LC: Codeunit "Contact Functions";
    begin
        // [cronus-object-functions] Set customer no. on contact.
        ContactFunctions_LC.SetCustNoOnContact(Customer, Contact)
    end;
}

