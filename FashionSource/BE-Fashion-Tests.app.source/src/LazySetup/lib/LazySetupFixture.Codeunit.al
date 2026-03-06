namespace BeTerna.Fashion.Test.LazySetup;

using BEterna.Core.FeatureKey;
codeunit 92074 LazySetupFixture
{
    Access = Internal;
    SingleInstance = true;

    var
        CoreSetupInitialized: Boolean;

    trigger OnRun()
    var
        BETFNFixCronus: Codeunit FixCronusHelper;
        FeatureKeyFacade: Codeunit "Feature Key Facade";
    begin
        if not CoreSetupInitialized then begin
            BETFNFixCronus.Run();
            FeatureKeyFacade.RegisterFeatureKeys();

            InsertSetupTables(); // Test app will not Install product App on AL-GO Pipelines
            CoreSetupInitialized := true;
        end;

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