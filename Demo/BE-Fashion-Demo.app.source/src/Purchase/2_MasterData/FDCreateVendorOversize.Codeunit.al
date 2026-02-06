namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240894 "FD Create Vendor Oversize"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Vendor Oversizes" = RIMD;

    var
        BETFNVendorOversizesGlobal: Record "BET FN Vendor Oversizes";
        VendorModule: Codeunit "Create Vendor";
        SizeRunModule: Codeunit "Create Size Run";
        SizeModule: Codeunit "Create Size";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateVendorOversizesForVendorStilvollModeGmbH();
        CreateVendorOversizesForVendorFashionEmpireGmbH();
    end;

    procedure CreateVendorOversizesForVendorStilvollModeGmbH() Result: Dictionary of [Code[20], Dictionary of [Code[10], List of [Code[10]]]]
    var
        ResultDict: Dictionary of [Code[10], List of [Code[10]]];
        ResultList: List of [Code[10]];
    begin
        Clear(BETFNVendorOversizesGlobal);
        CreateVendorOversizes(BETFNVendorOversizesGlobal, VendorModule.CreateVendorStilvollModeGmbH(), '', '', 0.00);

        ResultList.Add(BETFNVendorOversizesGlobal.Size);
        ResultDict.Add(BETFNVendorOversizesGlobal."Size Run", ResultList);
        Result.Add(BETFNVendorOversizesGlobal."Vendor No.", ResultDict);
    end;

    procedure CreateVendorOversizesForVendorFashionEmpireGmbH() Result: Dictionary of [Code[20], Dictionary of [Code[10], List of [Code[10]]]]
    var
        ResultDict: Dictionary of [Code[10], List of [Code[10]]];
        ResultList: List of [Code[10]];
    begin
        //WomensSize34to56, Size44
        Clear(BETFNVendorOversizesGlobal);
        CreateVendorOversizes(BETFNVendorOversizesGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize44(), 10.00);
        ResultList.Add(BETFNVendorOversizesGlobal.Size);
        ResultDict.Add(BETFNVendorOversizesGlobal."Size Run", ResultList);
        //WomensSize34to56, Size46
        Clear(BETFNVendorOversizesGlobal);
        CreateVendorOversizes(BETFNVendorOversizesGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize46(), 10.00);
        ResultList.Add(BETFNVendorOversizesGlobal.Size);
        if not ResultDict.ContainsKey(BETFNVendorOversizesGlobal."Size Run") then
            ResultDict.Add(BETFNVendorOversizesGlobal."Size Run", ResultList);
        //WomensSize34to56, Size48
        Clear(BETFNVendorOversizesGlobal);
        CreateVendorOversizes(BETFNVendorOversizesGlobal, VendorModule.CreateVendorFashionEmpireGmbH(), SizeRunModule.CreateSizeRunWomensSize34to56(), SizeModule.CreateSize48(), 10.00);
        ResultList.Add(BETFNVendorOversizesGlobal.Size);
        if not ResultDict.ContainsKey(BETFNVendorOversizesGlobal."Size Run") then
            ResultDict.Add(BETFNVendorOversizesGlobal."Size Run", ResultList);

        Result.Add(BETFNVendorOversizesGlobal."Vendor No.", ResultDict);
    end;

    local procedure CreateVendorOversizes(var BETFNVendorOversizes: Record "BET FN Vendor Oversizes";
    VendorNo: Code[20]; SizeRun: Code[10]; Size: Code[10]; OversizeCharge: Decimal)
    begin
        if BETFNVendorOversizes.Get(VendorNo, SizeRun, Size) then
            exit;
        BETFNVendorOversizes.Init();
        BETFNVendorOversizes.Validate("Vendor No.", VendorNo);
        BETFNVendorOversizes.Validate("Size Run", SizeRun);
        BETFNVendorOversizes.Validate(Size, Size);
        BETFNVendorOversizes.Validate("Oversize Charge %", OversizeCharge);
        BETFNVendorOversizes.Insert(true);
    end;
}