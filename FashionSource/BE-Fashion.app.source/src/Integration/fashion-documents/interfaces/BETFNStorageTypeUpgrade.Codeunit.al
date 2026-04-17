#pragma warning disable AC0007
codeunit 5079314 "BET FN Storage Type Upgrade"
{
    Subtype = Upgrade;
    Access = Public;
#pragma warning restore AC0007
    Permissions = tabledata "BET FN Fashion Doc Typ Assgd" = rm,
                      tabledata "BET FN Fashion Document" = rm;

    trigger OnUpgradePerCompany()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(StrSubstNo(ReasonLbl, CompanyName())) then
            exit;

        PerformUpgrade();

        UpgradeTag.SetUpgradeTag(StrSubstNo(ReasonLbl, CompanyName()));
    end;

    local procedure PerformUpgrade()
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        BETFNFashionDocument: Record "BET FN Fashion Document";
    begin
        BETFNFashionDocument.Reset();

        if BETFNFashionDocument.FindSet(true) then
            repeat
                BETFNFashionDocument."Storage Type Ex" := "BET FN FN Doc Stg Provider Ex".FromInteger(BETFNFashionDocument."Storage Type".AsInteger());
                BETFNFashionDocument.Modify();
            until BETFNFashionDocument.Next() = 0;

        BETFNFashionDocTypAssgd.Reset();

        if BETFNFashionDocTypAssgd.FindSet(true) then
            repeat
                BETFNFashionDocTypAssgd."Storage Type Ex" := "BET FN FN Doc Stg Provider Ex".FromInteger(BETFNFashionDocTypAssgd."Storage Type Ex".AsInteger());
                BETFNFashionDocTypAssgd.Modify();
            until BETFNFashionDocTypAssgd.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]]);
    begin
        PerCompanyUpgradeTags.Add(StrSubstNo(ReasonLbl, CompanyName()));
    end;

    var
#pragma warning disable AA0240
        ReasonLbl: Label '%1-StorageTypeUpgrade-Task20239-20221005', Locked = true;
#pragma warning restore AA0240
}