namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;

codeunit 5407611 "UsePrimaryKeyValuesAsName" implements "I Register Feature Key"
{
    Access = Internal;
    Permissions = tabledata "Feature Key" = rimd;

    procedure RegisterFeatureKey(): Record "Feature Key"
    var
        FeatureKey: Record "Feature Key";
        FunctionLbl: Label 'Use Primary Key Values As Name (Fashion)', MaxLength = 250;
        LinkTok: Label 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/40146', Locked = true;
        NoRollbackReasonLbl: Label 'The Feature will change the way how file names are generated based on primary key values. This change cannot be rolled back automatically.', MaxLength = 2048;
    begin
        FeatureKey.Init();
        FeatureKey.Validate("Feature Key", Enum::"Feature Key"::"BET FN Use Primary Key Values As Name");
        FeatureKey.Validate(Function, FunctionLbl);
        FeatureKey.Validate("Learn More Link", LinkTok);
        FeatureKey.Validate("Mandatory At", 20270131D);
        FeatureKey.Validate("Require Data Upgrade", false);
        FeatureKey.Validate(Status, FeatureKey.Status::Disabled);
        FeatureKey.Validate("Rollback Allowed", false);
        FeatureKey.Validate("No Rollback Reason", NoRollbackReasonLbl);
        FeatureKey.SetModuleInfo();
        FeatureKey.Insert(true);
        exit(FeatureKey);
    end;
}