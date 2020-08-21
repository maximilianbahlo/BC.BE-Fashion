/// <summary>
/// Codeunit contains event subscribers for table 99 "Item Vendor".
/// </summary>
codeunit 5407647 T_99_ItemVendor_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Item Vendor", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Item Vendor"; var xRec: Record "Item Vendor"; CurrFieldNo: Integer)
    var
        ItemVendorFunctions_LC: Codeunit "Item Vendor Functions";
    begin
        // beterna KWE 09.08.2019
        // Übernommen aus TAB99 Vendor Item No. - OnValidate().
        ItemVendorFunctions_LC.SetItemVendor_FN(Rec);
    end;
}

