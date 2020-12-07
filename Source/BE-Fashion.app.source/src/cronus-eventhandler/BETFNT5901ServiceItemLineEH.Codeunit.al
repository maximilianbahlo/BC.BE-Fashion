/// <summary>
/// Codeunit contains event subscribers for table 5901 "Service Item Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232608 "BET FN T5901ServiceItemLineEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Service Item Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo_FN(var Rec: Record "Service Item Line"; var xRec: Record "Service Item Line"; CurrFieldNo: Integer)
    var
        ServiceItemLineFunctions_LC: Codeunit "BET FN Service Item Line Funcs";
    begin
        // [cronus-object-functions]
        ServiceItemLineFunctions_LC.SetVendorItemNoToUppercase(Rec);
    end;
}

