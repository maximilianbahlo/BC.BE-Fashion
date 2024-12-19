codeunit 92068 "BET FN C130512 Lib. Purch. EH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Library - Purchase", OnAfterCreateVendor, '', false, false)]
    local procedure OnAfterCreateVendor(var Vendor: Record Vendor)
    var
        BETFNLibraryWhseReceipt: Codeunit "BET FN Library Whse. Receipt";
    begin
        BETFNLibraryWhseReceipt.SetVendorFields(Vendor);
    end;
}