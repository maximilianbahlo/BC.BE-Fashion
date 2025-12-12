namespace BeTerna.Fashion.Demo.Tool;

using Microsoft.Foundation.Company;

codeunit 5240974 "Initialize Demo Company"
{
    Access = Internal;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Company-Initialize", OnCompanyInitialize, '', false, false)]
    local procedure OnCompanyInitialize()
    var
        DefaultSetupCreation: Codeunit "Default Setup Creation";
    begin
        DefaultSetupCreation.CreateDefaultSetup();
    end;
} 