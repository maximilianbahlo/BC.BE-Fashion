/// <summary>
/// Codeunit contains event subscribers for codeunit 1990 "Guided Experience Item".
/// Modules: [be-fashion-wizard]
/// </summary>
codeunit 5079284 "BET FN C1990GuidedExperienceEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Guided Experience", 'OnRegisterAssistedSetup', '', false, false)]
    local procedure OnRegisterAssistedSetup()
    var
        BETFNFashionSetupWizard: Codeunit "BET FN Fashion Setup Wizard";
    begin
        // [be-fashion-wizard]
        BETFNFashionSetupWizard.RegistrySetupWizard();
    end;
}