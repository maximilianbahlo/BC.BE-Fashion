/// <summary>
/// Codeunit contains event subscribers for table 289 "Payment Method".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407648 "BET FN T289PaymentMethodEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Payment Method", OnBeforeDeleteEvent, '', false, false)]
    local procedure PaymentMethod_OnBeforeDeleteEvent(var Rec: Record "Payment Method"; RunTrigger: Boolean)
    var
        PaymentMethodFunctions_LC: Codeunit "BET FN Payment Method Funcs";
    begin
        if RunTrigger then
            // [cronus-object-functions] Check if deletion is allowed.
            PaymentMethodFunctions_LC.CheckIfDeletionIsAllowed(Rec, RunTrigger);
    end;
}

