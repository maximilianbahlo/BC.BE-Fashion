/// <summary>
/// Codeunit contains event subscribers for table 18 "Customer".
/// Modules: [customer-block] [cronus-object-functions] 
/// </summary>
codeunit 5407802 "BET FN T18CustomerEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterInsertEvent, '', false, false)]
    local procedure Customer_OnAfterInsertEvent(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
    begin
        if RunTrigger then
            // [customer-block] Set default customer block reason.
            CustomerBlockReasonMgt_LC.SetDefaultCustomerBlockReasonOnCustomer(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterValidateEvent, "BET FN Customer Block Rsn Code", false, false)]
    local procedure Customer_OnAfterValidateEvent_BETFNCustomerBlockRsnCode(var Rec: Record Customer; var xRec: Record Customer; CurrFieldNo: Integer)
    var
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
    begin
        // [customer-block] Set block type and create changelog entry.
        CustomerBlockReasonMgt_LC.OnAfterValidateCustomerBlockReasonOnCustomer(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterValidateEvent, "BET FN Value Added ServGr. Cod", false, false)]
    local procedure Customer_OnAfterValidateEvent_BETFNValueAddedServGrCod(var Rec: Record Customer; var xRec: Record Customer; CurrFieldNo: Integer)
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        BETFNValueAddedServMgt_LC.CustomerOnAfterValidateValueAddedServiceGroup(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeDeleteEvent, '', false, false)]
    local procedure Customer_OnBeforeDeleteEvent(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerFunctions_LC: Codeunit "BET FN Customer Functions";
    begin
        // [cronus-object-functions] Check if deletion is allowed (Customer hierarchy).
        if RunTrigger then
            CustomerFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterDeleteEvent, '', false, false)]
    local procedure Customer_OnAfterDeleteEvent(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerFunctions_LC: Codeunit "BET FN Customer Functions";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [cronus-object-functions] Reset "Customer No." on linked contacts.
            CustomerFunctions_LC.DeleteCustomerNoOnContacts(Rec);

            // [cronus-object-functions] Delete supplier conditions for customer.
            CustomerFunctions_LC.DeleteSupplierConditions(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeValidateEvent, "BET FN Transfer Customer", false, false)]
    local procedure Customer_OnBeforeValidateEvent_BETFNTransferCustomer(var Rec: Record Customer; var xRec: Record Customer)
    var
        CustomerFunctions: Codeunit "BET FN Customer Functions";
    begin
        // [shadow-stock]
        CustomerFunctions.CheckTransferAndShadowCustomer(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeValidateEvent, "BET FN Shadow Loc Customer", false, false)]
    local procedure Customer_OnBeforeValidateEvent_BETFNShadowLocCustomer(var Rec: Record Customer; var xRec: Record Customer)
    var
        CustomerFunctions: Codeunit "BET FN Customer Functions";
    begin
        // [shadow-stock]
        CustomerFunctions.CheckTransferAndShadowCustomer(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeValidateEvent, Blocked, false, false)]
    local procedure Customer_OnBeforeValidateEvent_Blocked(var Rec: Record Customer; var xRec: Record Customer)
    var
        CustomerBlockRsnMgt: Codeunit "BET FN Customer Block Rsn Mgt";
    begin
        CustomerBlockRsnMgt.ConfirmUpdateBlockedField(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterValidateEvent, Blocked, false, false)]
    local procedure Customer_OnAfterValidateEvent_Blocked(var Rec: Record Customer; var xRec: Record Customer)
    var
        CustomerBlockRsnMgt: Codeunit "BET FN Customer Block Rsn Mgt";
    begin
        CustomerBlockRsnMgt.UpdateBlockReasonOnCustomer(Rec, xRec);
    end;
}

