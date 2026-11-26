namespace BeTerna.Fashion.WAIRConnector;

codeunit 5241112 "On Install"
{
    Access = Internal;
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        RetentionPolicySetup: Codeunit "Retention Policy Setup";
    begin
        RetentionPolicySetup.InsertAllowedTables();
    end;
}