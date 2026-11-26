namespace BeTerna.Fashion.WAIRConnector;

using BeTerna.Fashion.Inventory.Replenishment;
using System.Upgrade;

codeunit 5241107 "Upgrade Management"
{
    Access = Internal;
    Subtype = Upgrade;
    Permissions =
        tabledata "BET FN Keep In Stock Qties" = rm;

    trigger OnUpgradePerCompany()
    var
        RetentionPolicySetup: Codeunit "Retention Policy Setup";
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        RetentionPolicySetup.InsertAllowedTables();

        if not UpgradeTagMgt.HasUpgradeTag(GetWAIRStockTargetSourceTag()) then begin
            UpdateKeepInStockSourceForWAIR();
            UpgradeTagMgt.SetUpgradeTag(GetWAIRStockTargetSourceTag());
        end;
    end;

    #region KeepInStockSource
    local procedure UpdateKeepInStockSourceForWAIR()
    var
        KeepInStockQty: Record "BET FN Keep In Stock Qties";
        KeepInStockSourceType: Enum "Keep In Stock Source Type";
        DataTransferCopyFields: DataTransfer;
    begin
        DataTransferCopyFields.SetTables(Database::"BET FN Keep In Stock Qties", Database::"BET FN Keep In Stock Qties");
        DataTransferCopyFields.AddSourceFilter(KeepInStockQty.FieldNo("BET F2W Created from WAIR"), Format(true));
        DataTransferCopyFields.AddFieldValue(KeepInStockQty.FieldNo("BET F2W WAIR Source Doc No."), KeepInStockQty.FieldNo("Source No."));
        DataTransferCopyFields.AddConstantValue(KeepInStockSourceType::"BET F2W WAIR Stock Target", KeepInStockQty.FieldNo("Source Type"));
        DataTransferCopyFields.CopyFields();
    end;

    local procedure GetWAIRStockTargetSourceTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashionWAIR-1-UpdateKeepInStockSourceForWAIR-20260630');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure UpgradeTag_OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(GetWAIRStockTargetSourceTag());
    end;
    #endregion
}