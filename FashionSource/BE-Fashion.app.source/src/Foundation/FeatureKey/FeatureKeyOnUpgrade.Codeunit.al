namespace BeTerna.Fashion.Foundation.FeatureKey;
using BEterna.Core.FeatureKey;
using System.Upgrade;

codeunit 5407605 "Feature Key OnUpgrade"
{
    Access = Internal;
    Subtype = Upgrade;

    Permissions = tabledata "BET FN Feature Key" = r;

    var
        LegacyCancelEntriesLbl: Label 'Be-Fashion-21730-CancelEntry-20250110', Locked = true;
        LegacyCronusEDIFieldLengthLbl: Label 'Be-Fashion-32422-EDIFieldLength-20241108', Locked = true;
        LegacyCronusWhseShipmentPostingLbl: Label 'Be-Fashion-20742-CronusWhseShipPosting-20240108', Locked = true;
        LegacyEDIPartnerAllocationTypeLbl: Label 'Be-Fashion-37881-EDIPtnrAllocTypeEnum-20250409', Locked = true;
        LegacyIngredientContentFibreLbl: Label 'Be-Fashion-34007-IngredientContentFibre-20241210', Locked = true;
        MigrateLegacyEnabledFeatureKeysUpgradeTagLbl: Label 'Be-Fashion-FeatureKey-MigrateLegacyEnabledFeatureKeys-20250413', Locked = true;
        EnableMandatoryFeatureKeysUpgradeTagLbl: Label 'Be-Fashion-FeatureKey-EnableMandatoryFeatureKeys-20261007', Locked = true;
        LegacyPurchasingBlockedLbl: Label 'Be-Fashion-32748-PurchasingBlocked-20250204', Locked = true;
        LegacyShippingStationLbl: Label 'Be-Fashion-5407509-ShippingStation-20250214', Locked = true;

    trigger OnUpgradePerDatabase()
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        FeatureKeyFacade.RegisterFeatureKeys();

        if not UpgradeTag.HasUpgradeTag(GetMigrateLegacyEnabledFeatureKeysUpgradeTag()) then begin
            MigrateLegacyEnabledFeatureKeys(FeatureKeyFacade);
            UpgradeTag.SetUpgradeTag(GetMigrateLegacyEnabledFeatureKeysUpgradeTag());
        end;

        if not UpgradeTag.HasUpgradeTag(EnableMandatoryFeatureKeysUpgradeTagLbl) then begin
            FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Purchasing Blocked", false);
            FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN EDI ItemConversion FieldLength", false);
            UpgradeTag.SetUpgradeTag(EnableMandatoryFeatureKeysUpgradeTagLbl);
        end;
    end;

    local procedure GetMigrateLegacyEnabledFeatureKeysUpgradeTag(): Code[250]
    begin
        exit(MigrateLegacyEnabledFeatureKeysUpgradeTagLbl);
    end;

    local procedure MigrateLegacyEnabledFeatureKeys(var FeatureKeyFacade: Codeunit "Feature Key Facade")
    var
        LegacyFeatureKey: Record "BET FN Feature Key";
    begin
        LegacyFeatureKey.SetLoadFields(ID, Enabled);
        LegacyFeatureKey.SetRange(Enabled, LegacyFeatureKey.Enabled::Enabled);

        if not LegacyFeatureKey.FindSet() then
            exit;

        repeat
            case LegacyFeatureKey.ID of
                LegacyCancelEntriesLbl:
                    FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Cancel Entries", false);
                LegacyCronusEDIFieldLengthLbl:
                    FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN EDI ItemConversion FieldLength", false);
                LegacyCronusWhseShipmentPostingLbl:
                    FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Cronus Warehouse Posting", false);
                LegacyEDIPartnerAllocationTypeLbl:
                    FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN EDI Partner Allocation Type", false);
                LegacyIngredientContentFibreLbl:
                    FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Ingredient Content Fibre", false);
                LegacyPurchasingBlockedLbl:
                    FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Purchasing Blocked", false);
                LegacyShippingStationLbl:
                    FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Shipping Station", false);
            end;
        until LegacyFeatureKey.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerDatabaseUpgradeTags, '', false, false)]
    local procedure UpgradeTag_OnGetPerDatabaseUpgradeTags(var PerDatabaseUpgradeTags: List of [Code[250]])
    begin
        PerDatabaseUpgradeTags.Add(GetMigrateLegacyEnabledFeatureKeysUpgradeTag());
        PerDatabaseUpgradeTags.Add(EnableMandatoryFeatureKeysUpgradeTagLbl);
    end;
}
