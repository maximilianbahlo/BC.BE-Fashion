namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;
using Microsoft.Inventory.Item;
using System.Environment;

#pragma warning disable AL0432
codeunit 5407568 "Purchasing Blocked" implements "I Register Feature Key", "I Feature Key Data Upgrade"
{
    Access = Internal;
    Subtype = Upgrade;

    Permissions = tabledata "BET FN Feature Key" = r,
        tabledata "Company" = r,
        tabledata "Feature Key" = i,
        tabledata "Item Variant" = rm;
#pragma warning restore AL0432

    procedure RegisterFeatureKey(): Record "Feature Key"
    var
        FeatureKey: Record "Feature Key";
        FunctionLbl: Label 'Enables Purchasing Blocked functionality (Fashion).', MaxLength = 250;
        LinkTok: Label 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/32748', Locked = true;
        NoRollbackReasonLbl: Label 'Purchasing Blocked functionality cannot be rolled back automatically because it wasnt designed to be rolled back.', MaxLength = 2048;
    begin
        FeatureKey.Init();
        FeatureKey.Validate("Feature Key", Enum::"Feature Key"::"BET FN Purchasing Blocked");
        FeatureKey.Validate(Function, FunctionLbl);
        FeatureKey.Validate(Status, FeatureKey.Status::Disabled);
        FeatureKey.Validate("Learn More Link", LinkTok);
        FeatureKey.Validate("Require Data Upgrade", true);
        FeatureKey.Validate("Rollback Allowed", false);
        FeatureKey.Validate("Mandatory At", 20261231D);
        FeatureKey.Validate("No Rollback Reason", NoRollbackReasonLbl);
        FeatureKey.SetModuleInfo();
        FeatureKey.Insert(true);
        exit(FeatureKey);
    end;

    procedure CheckUpgradeConditions(): Boolean
    begin
        exit(true);
    end;

    procedure CheckRollbackConditions(): Boolean
    begin
        exit(true);
    end;

    procedure UpgradeData(): Boolean
    var
#pragma warning disable AL0432
        Company: Record Company;
        LegacyFeatureKey: Record "BET FN Feature Key";
#pragma warning restore AL0432
        LegacyPurchasingBlockedLbl: Label 'Be-Fashion-32748-PurchasingBlocked-20250204', Locked = true;
    begin
        if LegacyFeatureKey.Get(LegacyPurchasingBlockedLbl) then
            if LegacyFeatureKey.Enabled = LegacyFeatureKey.Enabled::Enabled then
                exit(true);

        if Company.FindSet() then
            repeat
                UpgradeDataForCompany(Company.Name);
            until Company.Next() = 0;

        exit(true);
    end;

    local procedure UpgradeDataForCompany(TargetCompanyName: Text[30])
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.ChangeCompany(TargetCompanyName);
#pragma warning disable AL0432
        ItemVariant.SetRange("BET FN Blocked For Purchase", true);
#pragma warning restore AL0432
        if ItemVariant.FindSet(true) then
            ItemVariant.ModifyAll("Purchasing Blocked", true);
    end;

    procedure RollbackData(): Boolean
    begin
        exit(true);
    end;

    procedure IsUpgradeSucessfull(): Boolean
    begin
        exit(true);
    end;

    procedure IsRollbackSucessfull(): Boolean
    begin
        exit(true);
    end;

    procedure GetUpgradeEstimate(): Duration
    var
#pragma warning disable AL0432
        Company: Record Company;
#pragma warning restore AL0432
        TotalCount: Integer;
        EstimatedMillisecondsPerRecord: Integer;
    begin
        if Company.FindSet() then
            repeat
                TotalCount += GetUpgradeRecordCount(Company.Name);
            until Company.Next() = 0;

        EstimatedMillisecondsPerRecord := 5; // 5ms per record (simple field copy)

        exit(TotalCount * EstimatedMillisecondsPerRecord); // Duration in milliseconds
    end;

    local procedure GetUpgradeRecordCount(TargetCompanyName: Text[30]): Integer
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.ChangeCompany(TargetCompanyName);
#pragma warning disable AL0432
        ItemVariant.SetRange("BET FN Blocked For Purchase", true);
#pragma warning restore AL0432
        exit(ItemVariant.Count());
    end;

    procedure GetUpgradeDescription(): Text
    var
        DescriptionLbl: Label 'This feature upgrade copies the values from the obsolete field "BET FN Blocked For Purchase" to the standard field "Purchasing Blocked" on Item Variant level.';
    begin
        exit(DescriptionLbl);
    end;
}