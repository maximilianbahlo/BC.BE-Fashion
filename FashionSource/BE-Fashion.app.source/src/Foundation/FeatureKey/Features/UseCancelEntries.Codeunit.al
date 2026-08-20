namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;

#pragma warning disable AL0432
codeunit 5407565 "Use Cancel Entries" implements "I Register Feature Key", "I Feature Key Data Upgrade"
{
    Access = Internal;
    Permissions = tabledata "BET FN Feature Key" = r,
        tabledata "Feature Key" = i;
#pragma warning restore AL0432

    procedure RegisterFeatureKey(): Record "Feature Key"
    var
        FeatureKey: Record "Feature Key";
        FunctionLbl: Label 'Use Cancel Entries (Fashion)', MaxLength = 250;
        LinkTok: Label 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/21730', Locked = true;
        NoRollbackReasonLbl: Label 'The Feature has many occurances (44) and cannot be rolled back.', MaxLength = 2048;
    begin
        FeatureKey.Init();
        FeatureKey.Validate("Feature Key", Enum::"Feature Key"::"BET FN Cancel Entries");
        FeatureKey.Validate(Function, FunctionLbl);
        FeatureKey.Validate("Learn More Link", LinkTok);
        FeatureKey.Validate("Mandatory At", 20261231D);
        FeatureKey.Validate("Require Data Upgrade", true);
        FeatureKey.Validate(Status, FeatureKey.Status::Disabled);
        FeatureKey.Validate("Rollback Allowed", false);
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
        LegacyFeatureKey: Record "BET FN Feature Key";
#pragma warning restore AL0432
        UseCancelEntriesUpgrade: Codeunit "Use Cancel Entries Upgrade";
        LegacyCancelEntriesLbl: Label 'Be-Fashion-21730-CancelEntry-20250110', Locked = true;
    begin
        if LegacyFeatureKey.Get(LegacyCancelEntriesLbl) then
            if LegacyFeatureKey.Enabled = LegacyFeatureKey.Enabled::Enabled then
                exit(true);

        UseCancelEntriesUpgrade.Run();
        exit(true);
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
        UseCancelEntriesUpgrade: Codeunit "Use Cancel Entries Upgrade";
    begin
        exit(UseCancelEntriesUpgrade.GetUpgradeEstimate());
    end;

    procedure GetUpgradeDescription(): Text
    var
        DescriptionLbl: Label 'This feature enables the functionality to cancel posted sales and purchase document entries. When enabled, users can cancel entries directly from the posted documents, streamlining the correction process and improving efficiency.';
    begin
        exit(DescriptionLbl);
    end;
}