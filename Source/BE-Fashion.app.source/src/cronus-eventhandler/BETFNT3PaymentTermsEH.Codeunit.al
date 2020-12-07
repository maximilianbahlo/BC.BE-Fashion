/// <summary>
/// Codeunit contains event subscribers for table 3 "Payment Terms".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407631 "BET FN T3PaymentTermsEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Payment Terms", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete_FN(var Rec: Record "Payment Terms"; RunTrigger: Boolean)
    var
        PaymentTermsFunctions_LC: Codeunit "BET FN Payment Terms Functions";
    begin
        // [cronus-object-functions] check if deletion is allowed
        IF RunTrigger then
            PaymentTermsFunctions_LC.CheckDelete(Rec);
    end;
}

