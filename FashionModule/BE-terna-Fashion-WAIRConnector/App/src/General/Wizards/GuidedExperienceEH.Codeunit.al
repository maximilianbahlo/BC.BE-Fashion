namespace BeTerna.Fashion.WAIRConnector;
using System.Environment.Configuration;

codeunit 5241103 "Guided Experience EH"
{
    Access = Internal;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Guided Experience", OnRegisterAssistedSetup, '', false, false)]
    local procedure GuidedExperience_OnRegisterAssistedSetup()
    var
        FashionWAIRWizard: Codeunit "Fashion-WAIR Wizard";
    begin
        // [setup] BE-terna Fashion wizard
        FashionWAIRWizard.RegistrySetupWizard();
    end;
}