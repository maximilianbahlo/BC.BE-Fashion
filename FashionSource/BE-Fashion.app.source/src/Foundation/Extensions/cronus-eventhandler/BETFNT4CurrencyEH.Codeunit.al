/// <summary>
/// Codeunit contains event subscribers for table 4 "Currency".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407632 "BET FN T4CurrencyEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::Currency, OnBeforeInsertEvent, '', false, false)]
    local procedure OnBeforeInsert_FN(var Rec: Record Currency; RunTrigger: Boolean)
    var
        CurrencyFunctions_LC: Codeunit "BET FN Currency Functions";
    begin
        // [cronus-object-functions] Check if currency is company currency.
        if RunTrigger then
            CurrencyFunctions_LC.CheckCurrency_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Currency, OnBeforeModifyEvent, '', false, false)]
    local procedure OnBeforeModify_FN(var Rec: Record Currency; var xRec: Record Currency; RunTrigger: Boolean)
    var
        CurrencyFunctions_LC: Codeunit "BET FN Currency Functions";
    begin
        // [cronus-object-functions] Check if currency is company currency.
        if RunTrigger then
            CurrencyFunctions_LC.CheckCurrency_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Currency, OnAfterValidateEvent, "ISO Code", false, false)]
    local procedure OnAfterValidate_ISOCode(var Rec: Record Currency; var xRec: Record Currency; CurrFieldNo: Integer)
    var
        CurrencyFunctions_LC: Codeunit "BET FN Currency Functions";
    begin
        // [cronus-object-functions] Check if ISO code is already in use.
        CurrencyFunctions_LC.ValidateISOCode_FN(Rec, CurrFieldNo);
    end;
}

