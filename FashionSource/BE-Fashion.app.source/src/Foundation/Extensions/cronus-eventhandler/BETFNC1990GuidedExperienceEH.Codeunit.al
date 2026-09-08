/// <summary>
/// Codeunit contains event subscribers for codeunit 1990 "Guided Experience Item".
/// Modules: [setup]
/// </summary>
codeunit 5079284 "BET FN C1990GuidedExperienceEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Guided Experience", OnRegisterAssistedSetup, '', false, false)]
    local procedure GuidedExperience_OnRegisterAssistedSetup()
    var
        BETFNFashionSetupWizard: Codeunit "BET FN Fashion Setup Wizard";
    begin
        // [setup] BE-terna Fashion wizard
        BETFNFashionSetupWizard.RegistrySetupWizard();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Guided Experience", OnRegisterManualSetup, '', false, false)]
    local procedure GuidedExperience_OnRegisterManualSetup()
    var
        BETFNChecklistMgt: Codeunit "BET FN Checklist Mgt";
    begin
        // [setup] Register manual fn setups
        BETFNChecklistMgt.RegisterManualSetups();
    end;
}