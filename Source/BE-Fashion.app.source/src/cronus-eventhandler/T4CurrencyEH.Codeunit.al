/// <summary>
/// Codeunit contains event subscribers for table 4 "Currency".
/// </summary>
codeunit 5407632 "T_4_Currency_EH"
{
    [EventSubscriber(ObjectType::Table, Database::Currency, 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record Currency; RunTrigger: Boolean)
    var
        CurrencyFunctions_LC: Codeunit "Currency Functions";
    begin
        // beterna KWE 07.08.2019
        // Übernommen aus TAB4 OnInsert()
        IF RunTrigger THEN
            CurrencyFunctions_LC.CheckCurrency_FN(Rec); // BEDAV LT 20.04.15
    end;

    [EventSubscriber(ObjectType::Table, Database::Currency, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModify(var Rec: Record Currency; var xRec: Record Currency; RunTrigger: Boolean)
    var
        CurrencyFunctions_LC: Codeunit "Currency Functions";
    begin
        // beterna KWE 07.08.2019
        // Übernommen aus TAB4 OnModify()
        IF RunTrigger THEN
            CurrencyFunctions_LC.CheckCurrency_FN(Rec);  // BEDAV LT 20.04.15
    end;

    [EventSubscriber(ObjectType::Table, Database::Currency, 'OnAfterValidateEvent', 'ISO Code', false, false)]
    local procedure OnAfterValidate_ISOCode(var Rec: Record Currency; var xRec: Record Currency; CurrFieldNo: Integer)
    var
        CurrencyFunctions_LC: Codeunit "Currency Functions";
    begin
        // beterna KWE 07.08.2019
        // Übernommen aus TAB4 ISO Code - OnValidate()
        CurrencyFunctions_LC.ValidateISOCode_FN(Rec, CurrFieldNo);
    end;
}

