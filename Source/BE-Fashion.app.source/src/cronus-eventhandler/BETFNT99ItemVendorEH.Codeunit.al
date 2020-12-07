/// <summary>
/// Codeunit contains event subscribers for table 99 "Item Vendor".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407647 "BET FN T99ItemVendorEH"
{
    [EventSubscriber(ObjectType::Table, Database::"Item Vendor", 'OnBeforeValidateEvent', 'Vendor Item No.', false, false)]
    local procedure OnBeforeValidateVendorItemNo(var Rec: Record "Item Vendor"; var xRec: Record "Item Vendor"; CurrFieldNo: Integer)
    var
        ItemVendorFunctions_LC: Codeunit "BET FN Item Vendor Functions";
    begin
        // [cronus-object-functions] Convert item vendor no. to uppercase.
        ItemVendorFunctions_LC.SetItemVendorToUpperCase(Rec);
    end;
}

