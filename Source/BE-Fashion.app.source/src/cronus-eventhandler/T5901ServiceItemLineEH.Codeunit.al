/// <summary>
/// Codeunit contains event subscribers for table 5901 "Service Item Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232608 T_5901_ServiceItemLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Service Item Line", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo_FN(var Rec: Record "Service Item Line"; var xRec: Record "Service Item Line"; CurrFieldNo: Integer)
    var
        ServiceItemLineFunctions_LC: Codeunit "Service Item Line Functions";
    begin
        // [cronus-object-functions]
        ServiceItemLineFunctions_LC.SetVendorItemNoToUppercase(Rec);
    end;
}

