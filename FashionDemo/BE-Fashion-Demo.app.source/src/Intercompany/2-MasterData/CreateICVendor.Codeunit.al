namespace BeTerna.Fashion.Demo.Intercompany;

using BeTerna.Fashion.Demo.Purchase;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Intercompany.Partner;
using Microsoft.Purchases.Vendor;

codeunit 5594406 "Create IC Vendor"
{
    Access = Internal;
    Permissions =
        tabledata Vendor = rm,
        tabledata "IC Partner" = rm;

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.GetDemoICRole() = Enum::"Demo IC Role"::"IC Sales" then
            CreateVendorICFashionWarehouse();
    end;

    procedure CreateVendorICFashionWarehouse(): Code[20]
    var
        CreateICPartner: Codeunit "Create IC Partner";
        CreateVendor: Codeunit "Create Vendor";
    begin
        exit(LinkVendorToICPartner(CreateVendor.CreateVendorICFashionWarehouse(), CreateICPartner.CreateICPartnerWarehouse()));
    end;

    local procedure LinkVendorToICPartner(VendorNo: Code[20]; ICPartnerCode: Code[20]): Code[20]
    var
        Vendor: Record Vendor;
        ICPartner: Record "IC Partner";
    begin
        if not ICPartner.Get(ICPartnerCode) then
            exit(VendorNo);

        if ICPartner."Vendor No." <> VendorNo then begin
            ICPartner.Validate("Vendor No.", VendorNo);
            ICPartner.Modify(true);
        end;

        // IC Partner validation normally sets the IC Partner Code on the vendor.
        if Vendor.Get(VendorNo) then
            if Vendor."IC Partner Code" <> ICPartnerCode then begin
                Vendor."IC Partner Code" := ICPartnerCode;
                Vendor.Modify(true);
            end;
        exit(VendorNo);
    end;
}
