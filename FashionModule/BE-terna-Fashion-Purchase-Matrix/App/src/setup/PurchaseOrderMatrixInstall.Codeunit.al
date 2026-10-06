namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

codeunit 5618879 "Purchase Order Matrix Install"
{
    Access = Internal;
    Subtype = Install;
    Permissions =
        tabledata "Purchase Order Matrix Setup" = ri;

    trigger OnRun()
    begin
    end;

    trigger OnInstallAppPerCompany()
    begin
        InstallPurchaseOrderMatrixSetup();
        SetupItemDistributionCreationTypes();
    end;

    local procedure InstallPurchaseOrderMatrixSetup()
    var
        PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup";
    begin
        PurchaseOrderMatrixSetup.Reset();

        if not PurchaseOrderMatrixSetup.IsEmpty() then
            exit;

        PurchaseOrderMatrixSetup.Init();
        PurchaseOrderMatrixSetup.Insert(false);
    end;

    local procedure SetupItemDistributionCreationTypes()
    var
        ItemDistrCreationType: Record "Item Distr. Creation Type";
    begin
        ItemDistrCreationType.InitializeItemDistributionTypes();
    end;
}