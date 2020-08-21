/// <summary>
/// Codeunit contains event subscribers for table 7354 "Bin".
/// </summary>
codeunit 5232642 T_7354_Bin_EH
{
    [EventSubscriber(ObjectType::Table, Database::Bin, 'OnBeforeValidateEvent', 'Code', false, false)]
    local procedure OnBeforeValidateCode(var Rec: Record Bin; var xRec: Record Bin; CurrFieldNo: Integer)
    var
        BinFunctions_LC: Codeunit "Bin Functions";
    begin
        // beterna KWE 26.08.2019
        BinFunctions_LC.OnBeforeValidateCode_FN(Rec, xRec, CurrFieldNo);
    end;
}

