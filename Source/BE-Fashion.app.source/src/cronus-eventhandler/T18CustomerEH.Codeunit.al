/// <summary>
/// Codeunit contains event subscribers for table 18 "Customer".
/// Modules: [customer-block] [cronus-object-functions] 
/// </summary>
codeunit 5407802 T_18_Customer_EH
{
    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertCustomer_FN(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
    begin
        if RunTrigger then begin
            // [customer-block] Set default customer block reason.
            CustomerBlockReasonMgt_LC.SetDefaultCustomerBlockReasonOnCustomer(Rec, RunTrigger);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterValidateEvent', 'Customer Block Reason Code', false, false)]
    local procedure OnAfterValidateCustomerBlockReason_FN(var Rec: Record Customer; var xRec: Record Customer; CurrFieldNo: Integer)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
    begin
        // [customer-block] Set block type and create changelog entry.
        CustomerBlockReasonMgt_LC.OnAfterValidateCustomerBlockReasonOnCustomer(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete_FN(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerFunctions_LC: Codeunit "Customer Functions";
    begin
        // [cronus-object-functions] Check if deletion is allowed (Customer hierarchy).
        if RunTrigger then
            CustomerFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete_FN(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerFunctions_LC: Codeunit "Customer Functions";
    begin
        // beterna KWE 16.08.2019
        if RunTrigger then begin
            // [cronus-object-functions] Reset "Customer No." on linked contacts.
            CustomerFunctions_LC.DeleteCustomerNoOnContacts(Rec);

            // [cronus-object-functions] Delete supplier conditions for customer.
            CustomerFunctions_LC.DeleteSupplierConditions(Rec);
        end;
    end;
}

