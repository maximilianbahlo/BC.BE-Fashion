codeunit 5407574 "BET FN Init Company"
{
    Access = Internal;

    var
        OnInstall: Codeunit "BET FN OnInstall";

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Company-Initialize", OnCompanyInitialize, '', false, false)]
    local procedure CompanyInitialize_OnCompanyInitialize()
    begin
        OnInstall.FirstInsertAllSetups();
    end;
}
