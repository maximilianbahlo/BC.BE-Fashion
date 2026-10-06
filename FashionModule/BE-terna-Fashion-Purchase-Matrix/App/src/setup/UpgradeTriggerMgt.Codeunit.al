namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using System.Upgrade;

codeunit 5618878 "Upgrade Trigger Mgt."
{
    Subtype = Upgrade;
    Access = Internal;

    trigger OnRun()
    begin
    end;

    trigger OnCheckPreconditionsPerCompany()
    begin
        // Code to make sure company is OK to upgrade.
    end;

    trigger OnUpgradePerCompany()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if not UpgradeTag.HasUpgradeTag(GetSetItemDistributionCreationTypesUpgradeTag()) then begin
            UpgradeSetItemDistributionCreationTypes();
            UpgradeTag.SetUpgradeTag(GetSetItemDistributionCreationTypesUpgradeTag());
        end;

    end;

    trigger OnValidateUpgradePerCompany()
    begin
        // Code to make sure that upgrade was successful for each company
    end;

    #region [item ledger entry update]
    local procedure GetSetItemDistributionCreationTypesUpgradeTag(): Code[250]
    begin
        exit('BETERNA-PURCHASEMATRIX-38038-SETITEMDISTRIBUTIONCREATIONTYPES-20251107');
    end;

    local procedure UpgradeSetItemDistributionCreationTypes()
    var
        ItemDistrCreationType: Record "Item Distr. Creation Type";
    begin
        ItemDistrCreationType.InitializeItemDistributionTypes();
    end;
    #endregion

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure UpgradeTag_OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(GetSetItemDistributionCreationTypesUpgradeTag());
    end;
}
