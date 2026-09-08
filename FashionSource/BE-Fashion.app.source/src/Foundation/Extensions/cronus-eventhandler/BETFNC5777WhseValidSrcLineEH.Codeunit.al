/// <summary>
/// Codeunit contains event subscribers for codeunit 5777 "Whse. Validate Source Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232636 "BET FN C5777WhseValidSrcLineEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Validate Source Line", OnBeforeVerifyFieldNotChanged, '', false, false)]
    local procedure WhseValidateSourceLine_OnBeforeVerifyFieldNotChanged(NewRecRef: RecordRef; OldRecRef: RecordRef; FieldNumber: Integer; var IsHandled: Boolean)
    var
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
    begin
        // [cronus-object-functions] Skip quantity verification.
        PurchaseLineFunctions_LC.SkipQtyVerification(NewRecRef, OldRecRef, FieldNumber, IsHandled);
    end;
}
