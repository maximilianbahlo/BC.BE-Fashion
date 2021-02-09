/// <summary>
/// Codeunit contains event subscribers for table 5050 "Contact".
/// Modules: [cronus-object-functions] [be-commerce]
/// </summary>
codeunit 5407801 "BET FN T5050ContactEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Contact", 'OnCreateCustomerOnBeforeUpdateQuotes', '', true, true)]
    local procedure OnCreateCustomerOnBeforeUpdateQuotes_FN(var Customer: Record Customer; Contact: Record Contact)
    var
        ContactFunctions_LC: Codeunit "BET FN Contact Functions";
    begin
        // [cronus-object-functions] Set customer no. on contact.
        ContactFunctions_LC.SetCustNoOnContact(Customer, Contact)

    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyEvent_FN(var Rec: Record Contact; var xRec: Record Contact; RunTrigger: Boolean)
    var
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
    begin
        // [be-commerce] Ping modified contact to webshop.
        if RunTrigger and (not Rec.IsTemporary()) then
            WebshopMgt_LC.CallUpdateContactFromContact(Rec, xRec, '');
    end;
}

