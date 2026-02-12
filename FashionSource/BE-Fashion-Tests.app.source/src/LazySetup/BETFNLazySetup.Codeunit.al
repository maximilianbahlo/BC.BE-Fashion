namespace BeTerna.Fashion.Test.LazySetup;

using BEterna.Core.FeatureKey;
codeunit 92074 "BET FN Lazy Setup"
{
    Access = Internal;

    trigger OnRun()
    var
        BETFNFixCronus: Codeunit "BET FN FIX Cronus";
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        BETFNFixCronus.Run();
        FeatureKeyFacade.RegisterFeatureKeys();

        InsertSetupTables(); // Test app will not Install product App on AL-GO Pipelines 
        SetDefaultFashionSetup();
    end;


    local procedure InsertSetupTables()
    var
        BETFNOnInstall: Codeunit "BET FN OnInstall";
    begin
        BETFNOnInstall.FirstInsertAllSetups();
    end;

    local procedure SetDefaultFashionSetup()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Suppress Commit" := false;
        BETFNFashionSetup."PostWithemptGen.Bus.PosGr.allo" := true;
        BETFNFashionSetup.Modify();
    end;
}