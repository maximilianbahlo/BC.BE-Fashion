codeunit 5079314 "BET FN Storage Type Upgrade"
{
    Subtype = Upgrade;

    trigger OnUpgradePerCompany()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(StrSubstNo(ReasonLbl, CompanyName)) then
            exit;

        PerformUpgrade();

        UpgradeTag.SetUpgradeTag(StrSubstNo(ReasonLbl, CompanyName));
    end;

    local procedure PerformUpgrade()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        BETFNFashionDocument.Reset();

        if BETFNFashionDocument.FindSet(true, false) then begin
            repeat
                BETFNFashionDocument."Storage Type Ex" := "BET FN FN Doc Stg Provider Ex".FromInteger(BETFNFashionDocument."Storage Type".AsInteger());
                BETFNFashionDocument.Modify();
            until BETFNFashionDocument.Next() = 0;
        end;

        BETFNFashionDocTypAssgd.Reset();

        if BETFNFashionDocTypAssgd.FindSet(true, false) then begin
            repeat
                BETFNFashionDocTypAssgd."Storage Type Ex" := "BET FN FN Doc Stg Provider Ex".FromInteger(BETFNFashionDocTypAssgd."Storage Type".AsInteger());
                BETFNFashionDocTypAssgd.Modify();
            until BETFNFashionDocTypAssgd.Next() = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", 'OnGetPerCompanyUpgradeTags', '', false, false)]
    local procedure OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]]);
    begin
        PerCompanyUpgradeTags.Add(StrSubstNo(ReasonLbl, CompanyName));
    end;

    var
        ReasonLbl: Label '%1-StorageTypeUpgrade-Task20239-20221005', Locked = true;
}