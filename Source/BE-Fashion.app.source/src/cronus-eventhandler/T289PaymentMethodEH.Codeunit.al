codeunit 5407648 "T_289_PaymentMethod_EH"
{
    // beterna KWE 14.08.2019 - angelegt

    trigger OnRun()
    begin
    end;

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

