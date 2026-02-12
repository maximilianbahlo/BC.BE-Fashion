namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;

codeunit 5407569 "Shipping Station" implements "I Register Feature Key"
{
    Access = Internal;
    Permissions = tabledata "Feature Key" = rimd;

    procedure RegisterFeatureKey(): Record "Feature Key"
    var
        FeatureKey: Record "Feature Key";
        FunctionLbl: Label 'Enables Shipping Station functionality (Fashion).';
        LinkTok: Label 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/38690', Locked = true;
        NoRollbackReasonLbl: Label 'Shipping Station functionality cannot be rolled back automatically because it wasnt designed to be rolled back.';
    begin
        FeatureKey.Init();
        FeatureKey.Validate("Feature Key", Enum::"Feature Key"::"BET FN Shipping Station");
        FeatureKey.Validate(Function, FunctionLbl);
        FeatureKey.Validate(Status, FeatureKey.Status::Disabled);
        FeatureKey.Validate("Learn More Link", LinkTok);
        FeatureKey.Validate("Require Data Upgrade", false);
        FeatureKey.Validate("Rollback Allowed", false);
        FeatureKey.Validate("Mandatory At", 20261231D);
        FeatureKey.Validate("No Rollback Reason", NoRollbackReasonLbl);
        FeatureKey.SetModuleInfo();
        FeatureKey.Insert(true);
        exit(FeatureKey);
    end;
}