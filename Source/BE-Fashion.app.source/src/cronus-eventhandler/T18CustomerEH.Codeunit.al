codeunit 5407802 T_18_Customer_EH
{
    // beterna SFI 13.08.18 Modify nach AfterInsertEvent
    // beterna KWE 16.08.2019 - Fkt. "OnAfterDelete" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertCustomer_FN(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
    begin
        if RunTrigger then begin
            // Set Default Customer Block Reason
            CustomerBlockReasonMgt_LC.OnAfterInsertCustomerSetDefaultBlockReason_FN(Rec, RunTrigger);
            Rec.Modify(); // beterna SFI 13.08.18
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterValidateEvent', 'Customer Block Reason Code', false, false)]
    local procedure OnAfterValidateCustomerBlockReason_FN(var Rec: Record Customer; var xRec: Record Customer; CurrFieldNo: Integer)
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
    begin
        CustomerBlockReasonMgt_LC.OnAfterValidateCustomerBlockReason_FN(Rec, xRec, CurrFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete_FN(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerFunctions_LC: Codeunit "Customer Functions";
    begin
        // beterna KWE 16.08.2019
        if RunTrigger then
            CustomerFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete_FN(var Rec: Record Customer; RunTrigger: Boolean)
    var
        CustomerFunctions_LC: Codeunit "Customer Functions";
    begin
        // beterna KWE 16.08.2019
        if RunTrigger then
            CustomerFunctions_LC.OnAfterDelete_FN(Rec);
    end;
}

