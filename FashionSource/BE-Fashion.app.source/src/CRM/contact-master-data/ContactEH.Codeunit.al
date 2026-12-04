namespace BeTerna.Fashion.CRM;

using Microsoft.CRM.Contact;
using Microsoft.CRM.Setup;

codeunit 5581067 "Contact EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::Contact, OnAfterGetSalutation, '', false, false)]
    local procedure Contact_OnAfterGetSalutation(var NamePart: array[5] of Text[100]; var Contact: Record Contact; var SalutationFormula: Record "Salutation Formula")
    var
        ContactMasterDataMgt: Codeunit "Contact Master Data Mgt";
    begin
        ContactMasterDataMgt.TransferSalutationFormula(NamePart, Contact, SalutationFormula);
    end;
}