/// <summary>
/// [fn-core] [install]
/// This codeunit initializes BE-Fashion when the extensions is installed. 
/// Modules: [be-code] [be-commerce] [be-warehouse] [commission] [component-providing] [file-transfer] [fn-core] 
///          [helper] [pdm] [quality-check] [shipping-agent-label]
/// </summary>
codeunit 5079258 "BET FN Install"
{
    Subtype = Install;

    trigger OnInstallAppPerDatabase();
    var
        myAppInfo: ModuleInfo;
    begin
        // Get info about the currently executing module
        NavApp.GetCurrentModuleInfo(myAppInfo);

        // A 'DataVersion' of 0.0.0.0 indicates a 'fresh/new' install
        if myAppInfo.DataVersion = Version.Create(0, 0, 0, 0) then
            HandleFreshInstall
        else
            // If not a fresh install, then we are Re-installing the same version of the extension
            HandleReinstall;
    end;

    local procedure HandleFreshInstall();
    begin
        // Do work needed the first time this extension is ever installed for this tenant.
        InsertSetups();
    end;

    local procedure HandleReinstall();
    begin
        // Do work needed when reinstalling the same version of this extension back on this tenant.
    end;

    local procedure InsertSetups()
    var
        BETFNBECodeSetup: Record "BET FN BE-Code Setup";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        #if ONPREM
        BETFNFileTransferSetup: Record "BET FN File Transfer Setup";
        #endif
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        BETFNPrintContainerSetup: Record "BET FN Print Container Setup";
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        BETFNQualityCheckSetup: Record "BET FN Quality Check Setup";
        BETFNShippingAgtLblSetup: Record "BET FN Shipping Agt Lbl Setup";
        BETFNWSSetup: Record "BET FN WS Setup";
        Company: Record Company;
    begin

        Company.Reset();
        if Company.FindSet() then begin
            repeat
                // [be-code]
                BETFNBECodeSetup.ChangeCompany(Company.Name);
                if not BETFNBECodeSetup.Get() then
                    BETFNBECodeSetup.Insert();

                // [be-commerce]
                BETFNWSSetup.ChangeCompany(Company.Name);
                if not BETFNWSSetup.Get() then
                    BETFNWSSetup.Insert();

                // [be-warehouse]
                BETFNBEWarehouseSetup.ChangeCompany(Company.Name);
                if not BETFNBEWarehouseSetup.Get() then
                    BETFNBEWarehouseSetup.Insert();

                // [commission]
                BETFNCommissionSetup.ChangeCompany(Company.Name);
                if not BETFNCommissionSetup.Get() then
                    BETFNCommissionSetup.Insert();

                // [component-providing]
                BETFNProvidingSetup.ChangeCompany(Company.Name);
                if not BETFNProvidingSetup.Get() then
                    BETFNProvidingSetup.Insert();

                #if ONPREM
                // [file-transfer]
                BETFNFileTransferSetup.ChangeCompany(Company.Name);
                if not BETFNFileTransferSetup.Get() then
                    BETFNFileTransferSetup.Insert();
                #endif

                // [fn-core]
                BETFNFashionSetup.ChangeCompany(Company.Name);
                if not BETFNFashionSetup.Get() then
                    BETFNFashionSetup.Insert();

                // [helper]
                BETFNIntercompanySetup.ChangeCompany(Company.Name);
                if not BETFNIntercompanySetup.Get() then
                    BETFNIntercompanySetup.Insert();

                // [pdm]
                BETFNPDMSetup.ChangeCompany(Company.Name);
                if not BETFNPDMSetup.Get() then
                    BETFNPDMSetup.Insert();

                // [quality-check]
                BETFNQualityCheckSetup.ChangeCompany(Company.Name);
                if not BETFNQualityCheckSetup.Get() then
                    BETFNQualityCheckSetup.Insert();

                // [shipping-agent-label]
                BETFNShippingAgtLblSetup.ChangeCompany(Company.Name);
                if not BETFNShippingAgtLblSetup.Get() then
                    BETFNShippingAgtLblSetup.Insert();
            until Company.Next() = 0;
        end;
    end;
}
