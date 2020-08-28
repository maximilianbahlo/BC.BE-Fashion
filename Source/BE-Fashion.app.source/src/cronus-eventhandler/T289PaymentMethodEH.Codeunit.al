/// <summary>
/// Codeunit contains event subscribers for table 289 "Payment Method".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407648 "T_289_PaymentMethod_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Payment Method", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Payment Method"; RunTrigger: Boolean)
    var
        PaymentMethodFunctions_LC: Codeunit "Payment Method Functions";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if deletion is allowed.
            PaymentMethodFunctions_LC.CheckIfDeletionIsAllowed(Rec, RunTrigger);
    end;
}

