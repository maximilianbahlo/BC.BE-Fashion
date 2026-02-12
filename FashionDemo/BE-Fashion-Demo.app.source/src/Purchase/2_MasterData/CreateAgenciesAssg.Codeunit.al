namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Tool;
codeunit 5240940 "Create Agencies Assg."
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Agencies Assigned" = RIMD;

    var
        BETFNAgenciesAssignedGlobal: Record "BET FN Agencies Assigned";
        VendorModule: Codeunit "Create Vendor";


    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateAgenciesAssignedVendorFashionLeatherProductsToKlassyBM();
        CreateAgenciesAssignedVendorDashingTextileCoLtdToGlamourTextileLtd();
        CreateAgenciesAssignedVendorFashionCraftCoLtdToKlassyBM();
        CreateAgenciesAssignedVendorFashionCraftCoLtdToGlamourTextileLtd();
        CreateAgenciesAssignedVendorEleganceGMBHPakistanToGlamourTextileLtd();
        CreateAgenciesAssignedVendorEleganceGMBHPakistanToGlobalInternationalLtd();
    end;

    procedure CreateAgenciesAssignedVendorFashionLeatherProductsToKlassyBM(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNAgenciesAssignedGlobal);
        CreateAgenciesAssigned(BETFNAgenciesAssignedGlobal, VendorModule.CreateVendorFashionLeatherProducts(), VendorModule.CreateVendorKlassyBM(), true);

        ResultList.Add(BETFNAgenciesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNAgenciesAssignedGlobal."Agency No."); //PK2
        exit(ResultList);
    end;

    procedure CreateAgenciesAssignedVendorDashingTextileCoLtdToGlamourTextileLtd(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNAgenciesAssignedGlobal);
        CreateAgenciesAssigned(BETFNAgenciesAssignedGlobal, VendorModule.CreateVendorDashingTextileCoLtd(), VendorModule.CreateVendorGlamourTextileLtd(), true);

        ResultList.Add(BETFNAgenciesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNAgenciesAssignedGlobal."Agency No."); //PK2
        exit(ResultList);
    end;

    procedure CreateAgenciesAssignedVendorEleganceGMBHPakistanToGlamourTextileLtd(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNAgenciesAssignedGlobal);
        CreateAgenciesAssigned(BETFNAgenciesAssignedGlobal, VendorModule.CreateVendorEleganceGMBHPakistan(), VendorModule.CreateVendorGlamourTextileLtd(), true);

        ResultList.Add(BETFNAgenciesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNAgenciesAssignedGlobal."Agency No."); //PK2
        exit(ResultList);
    end;

    procedure CreateAgenciesAssignedVendorEleganceGMBHPakistanToGlobalInternationalLtd(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNAgenciesAssignedGlobal);
        CreateAgenciesAssigned(BETFNAgenciesAssignedGlobal, VendorModule.CreateVendorEleganceGMBHPakistan(), VendorModule.CreateVendorGlobalInternationalLtd(), false);

        ResultList.Add(BETFNAgenciesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNAgenciesAssignedGlobal."Agency No."); //PK2
        exit(ResultList);
    end;

    procedure CreateAgenciesAssignedVendorFashionCraftCoLtdToKlassyBM(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNAgenciesAssignedGlobal);
        CreateAgenciesAssigned(BETFNAgenciesAssignedGlobal, VendorModule.CreateVendorFashionCraftCoLtd(), VendorModule.CreateVendorKlassyBM(), true);

        ResultList.Add(BETFNAgenciesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNAgenciesAssignedGlobal."Agency No."); //PK2
        exit(ResultList);
    end;

    procedure CreateAgenciesAssignedVendorFashionCraftCoLtdToGlamourTextileLtd(): List of [Code[20]]
    var
        ResultList: List of [Code[20]];
    begin
        Clear(BETFNAgenciesAssignedGlobal);
        CreateAgenciesAssigned(BETFNAgenciesAssignedGlobal, VendorModule.CreateVendorFashionCraftCoLtd(), VendorModule.CreateVendorGlamourTextileLtd(), false);

        ResultList.Add(BETFNAgenciesAssignedGlobal."Vendor No."); //PK1
        ResultList.Add(BETFNAgenciesAssignedGlobal."Agency No."); //PK2
        exit(ResultList);
    end;

    // AgencyNo is aswell a Vendor No.
    local procedure CreateAgenciesAssigned(var BETFNAgenciesAssigned: Record "BET FN Agencies Assigned"; VendorNo: Code[20]; AgencyNo: Code[20]; Default: Boolean)
    begin
        if BETFNAgenciesAssigned.Get(VendorNo, AgencyNo) then
            exit;
        BETFNAgenciesAssigned.Init();
        BETFNAgenciesAssigned.Validate("Vendor No.", VendorNo);
        BETFNAgenciesAssigned.Validate("Agency No.", AgencyNo);
        BETFNAgenciesAssigned.Validate(Default, Default);
        BETFNAgenciesAssigned.Insert(true);
    end;
}