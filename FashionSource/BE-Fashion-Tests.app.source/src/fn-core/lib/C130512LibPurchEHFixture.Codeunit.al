namespace BeTerna.Fashion.Test.FnCore;

using Microsoft.Purchases.Vendor;
using BeTerna.Fashion.Test.Warehouse;
codeunit 92068 C130512LibPurchEHFixture
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Library - Purchase", OnAfterCreateVendor, '', false, false)]
    local procedure OnAfterCreateVendor(var Vendor: Record Vendor)
    var
        WhseReceiptFactoryLib: Codeunit "WhseReceiptFactory";
    begin
        WhseReceiptFactoryLib.SetVendorFields(Vendor);
    end;
}