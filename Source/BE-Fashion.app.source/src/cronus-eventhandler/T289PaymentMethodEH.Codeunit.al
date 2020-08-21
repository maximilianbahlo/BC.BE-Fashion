/// <summary>
/// Codeunit contains event subscribers for table 289 "Payment Method".
/// </summary>
codeunit 5407648 "T_289_PaymentMethod_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Payment Method", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Payment Method"; RunTrigger: Boolean)
    var
        PaymentMethodFunctions_LC: Codeunit "Payment Method Functions";
    begin
        // beterna KWE 14.08.2019
        // Check Delete
        if RunTrigger then
            PaymentMethodFunctions_LC.CheckDelete_FN(Rec, RunTrigger);
    end;
}

