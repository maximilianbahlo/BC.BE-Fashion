/// <summary>
/// Codeunit contains event subscribers for table 123 "Purch. Inv. Line".
/// </summary>
codeunit 5407650 "T_123_Purch.Inv.Line_EH"
{
    [EventSubscriber(ObjectType::Table, Database::"Purch. Inv. Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Purch. Inv. Line"; var xRec: Record "Purch. Inv. Line"; CurrFieldNo: Integer)
    var
        PurchInvLineFunctions_LC: Codeunit "Purch. Inv. Line Functions";
    begin
        // beterna KWE 15.08.2019
        PurchInvLineFunctions_LC.ValidateVendorItemNo_FN(Rec, xRec, CurrFieldNo);
    end;
}

