/// <summary>
/// Codeunit contains event subscribers for table 123 "Purch. Inv. Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407650 "BET FN T123PurchInvLineEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Purch. Inv. Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Purch. Inv. Line"; var xRec: Record "Purch. Inv. Line"; CurrFieldNo: Integer)
    var
        PurchInvLineFunctions_LC: Codeunit "BET FN Purchase Inv Line Funcs";
    begin
        // [cronus-object-functions]
        PurchInvLineFunctions_LC.SetVendorItemNoToUppercase(Rec, xRec, CurrFieldNo);
    end;
}

