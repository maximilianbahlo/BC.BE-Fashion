codeunit 5407631 "Payment Terms Events"
{
    // beterna KWE 06.08.2019 - angelegt

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Payment Terms", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Payment Terms"; RunTrigger: Boolean)
    var
        PaymentTermsFunctions_LC: Codeunit "Payment Terms Functions";
    begin
        // beterna KWE 06.08.2019
        PaymentTermsFunctions_LC.CheckDelete(Rec);
    end;
}

