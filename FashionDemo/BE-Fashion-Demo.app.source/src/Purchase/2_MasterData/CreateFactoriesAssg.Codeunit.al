namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Tool;
codeunit 5240890 "Create Factories Assg."
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Factories Assigned" = RIMD;

    var
        BETFNFactoriesAssignedGlobal: Record "BET FN Factories Assigned";
        VendorModule: Codeunit "Create Vendor";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateFactoriesAssignedVendorFashionLeatherProductsToChicTextilesLtd();
        CreateFactoriesAssignedVendorEleganceGMBHPakistanToChicTextilesLtd();
        CreateFactoriesAssignedVendorFashionCraftCoLtdToChicTextilesLtd();
    end;

    procedure CreateFactoriesAssignedVendorFashionLeatherProductsToChicTextilesLtd(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNFactoriesAssignedGlobal);
        CreateFactoriesAssigned(BETFNFactoriesAssignedGlobal, VendorModule.CreateVendorFashionLeatherProducts(), VendorModule.CreateVendorChicTextilesLtd(), true, true);

        ResultList.Add(BETFNFactoriesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNFactoriesAssignedGlobal."Factory No."); //PK2
        exit(ResultList);
    end;

    procedure CreateFactoriesAssignedVendorEleganceGMBHPakistanToChicTextilesLtd(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNFactoriesAssignedGlobal);
        CreateFactoriesAssigned(BETFNFactoriesAssignedGlobal, VendorModule.CreateVendorEleganceGMBHPakistan(), VendorModule.CreateVendorChicTextilesLtd(), true, true);

        ResultList.Add(BETFNFactoriesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNFactoriesAssignedGlobal."Factory No."); //PK2
        exit(ResultList);
    end;

    procedure CreateFactoriesAssignedVendorFashionCraftCoLtdToChicTextilesLtd(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNFactoriesAssignedGlobal);
        CreateFactoriesAssigned(BETFNFactoriesAssignedGlobal, VendorModule.CreateVendorFashionCraftCoLtd(), VendorModule.CreateVendorChicTextilesLtd(), true, true);

        ResultList.Add(BETFNFactoriesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNFactoriesAssignedGlobal."Factory No."); //PK2
        exit(ResultList);
    end;

    local procedure CreateFactoriesAssigned(var BETFNFactoriesAssigned: Record "BET FN Factories Assigned"; VendorNo: Code[20]; FactoryNo: Code[20];
     Default: Boolean; Certified: Boolean)
    begin
        if BETFNFactoriesAssigned.Get(VendorNo, FactoryNo) then
            exit;
        BETFNFactoriesAssigned.Init();
        BETFNFactoriesAssigned.Validate("Vendor No.", VendorNo);
        BETFNFactoriesAssigned.Validate("Factory No.", FactoryNo);
        BETFNFactoriesAssigned.Validate(Default, Default);
        BETFNFactoriesAssigned.Validate(Certified, Certified);
        BETFNFactoriesAssigned.Insert(true);
    end;

}