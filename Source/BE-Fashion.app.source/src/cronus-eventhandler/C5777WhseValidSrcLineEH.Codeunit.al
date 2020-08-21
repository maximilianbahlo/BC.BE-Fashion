/// <summary>
/// Codeunit contains event subscribers for codeunit 5777 "Whse. Validate Source Line".
/// </summary>
codeunit 5232636 C_5777_WhseValidSrcLine_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Validate Source Line", 'OnBeforeVerifyFieldNotChanged', '', false, false)]
    local procedure OnBeforeVerifyFieldNotChanged_FN(NewRecRef: RecordRef; OldRecRef: RecordRef; FieldNumber: Integer; var IsHandled: Boolean)
    var
        PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
    begin
        // beterna SKe 27.01.2020
        // Skip verification
        PurchaseLineFunctions_LC.SkipQtyVerification(NewRecRef, OldRecRef, FieldNumber, IsHandled);
    end;
}
