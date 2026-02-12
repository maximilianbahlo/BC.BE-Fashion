namespace BeTerna.Fashion.Test.FnCore;

using Microsoft.Purchases.Vendor;
using BeTerna.Fashion.Test.Warehouse;
codeunit 92068 "BET FN C130512 LibPurch EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Library - Purchase", OnAfterCreateVendor, '', false, false)]
    local procedure OnAfterCreateVendor(var Vendor: Record Vendor)
    var
        BETFNLibraryWhseReceipt: Codeunit "BET FN Library Whse. Receipt";
    begin
        BETFNLibraryWhseReceipt.SetVendorFields(Vendor);
    end;
}