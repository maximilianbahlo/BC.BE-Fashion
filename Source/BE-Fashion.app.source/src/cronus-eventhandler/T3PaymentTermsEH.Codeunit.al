/// <summary>
/// Codeunit contains event subscribers for table 3 "Payment Terms".
/// </summary>
codeunit 5407631 "T_3_PaymentTerms_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Payment Terms", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Payment Terms"; RunTrigger: Boolean)
    var
        PaymentTermsFunctions_LC: Codeunit "Payment Terms Functions";
    begin
        // beterna KWE 06.08.2019
        IF RunTrigger then
            PaymentTermsFunctions_LC.CheckDelete(Rec);
    end;
}

