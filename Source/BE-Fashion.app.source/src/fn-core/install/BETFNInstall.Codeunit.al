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
        BETFNWSSetup: Record "BET FN WS Setup";
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNCommissionSetup: Record "BET FN Commission Setup";
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFileTransferSetup: Record "BET FN File Transfer Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNPrintContainerSetup: Record "BET FN Print Container Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNPDMSetup: Record "BET FN PDM Setup";
        BETFNQualityCheckSetup: Record "BET FN Quality Check Setup";
        BETFNShippingAgtLblSetup: Record "BET FN Shipping Agt Lbl Setup";
    begin
        // [be-code]
        BETFNBECodeSetup.Insert();

        // [be-commerce]
        BETFNWSSetup.Insert();

        // [be-warehouse]
        BETFNBEWarehouseSetup.Insert();

        // [commission]
        BETFNCommissionSetup.Insert();

        // [component-providing]
        BETFNProvidingSetup.Insert();

        // [file-transfer]
        BETFNFileTransferSetup.Insert();

        // [fn-core]
        BETFNFashionSetup.Insert();

        // [helper]
        BETFNIntercompanySetup.Insert();

        // [pdm]
        BETFNPDMSetup.Insert();

        // [quality-check]
        BETFNQualityCheckSetup.Insert();

        // [shipping-agent-label]
        BETFNShippingAgtLblSetup.Insert();
    end;
}