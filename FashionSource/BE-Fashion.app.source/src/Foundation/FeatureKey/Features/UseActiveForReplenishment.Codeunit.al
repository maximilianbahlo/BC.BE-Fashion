namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;
using System.Environment;

codeunit 5407613 "Use Active For Replenishment" implements "I Register Feature Key", "I Feature Key Data Upgrade"
{
    Access = Internal;
    Permissions =
        tabledata "Feature Key" = rimd,
        tabledata "Company" = r,
        tabledata "BET FN Colours Assigned" = rm;

    procedure RegisterFeatureKey(): Record "Feature Key"
    var
        FeatureKey: Record "Feature Key";
        FunctionLbl: Label 'Enables the use of "Active For Replenishment" functionality instead of NOS-only replenishment (Fashion) and will become mandatory with 30.0.', MaxLength = 250;
        LinkTok: Label 'https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_workitems/edit/47284', Locked = true;
        NoRollbackReasonLbl: Label 'Handover of replenishment logic to "Active For Replenishment" cannot be rolled back as the NOS-only replenishment is more restricted.', MaxLength = 2048;
    begin
        FeatureKey.Init();
        FeatureKey.Validate("Feature Key", Enum::"Feature Key"::"BET FN Use Active For Replenishment");
        FeatureKey.Validate(Function, FunctionLbl);
        FeatureKey.Validate(Status, FeatureKey.Status::Disabled);
        FeatureKey.Validate("Learn More Link", LinkTok);
        FeatureKey.Validate("Require Data Upgrade", true);
        FeatureKey.Validate("Rollback Allowed", false);
        FeatureKey.Validate("Mandatory At", 20270331D);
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
#pragma warning restore AL0432
    begin
        if Company.FindSet() then
            repeat
                UpgradeDataForCompany(Company.Name);
            until Company.Next() = 0;
    end;

    local procedure UpgradeDataForCompany(TargetCompanyName: Text[30])
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
        ColoursAssignedMod: Record "BET FN Colours Assigned";
    begin
        ColoursAssigned.ChangeCompany(TargetCompanyName);
        ColoursAssignedMod.ChangeCompany(TargetCompanyName);

        ColoursAssigned.Reset();
        ColoursAssigned.SetRange("NOS", true);
        ColoursAssigned.SetRange("Active For Replenishment", false);
        if ColoursAssigned.FindSet(true) then
            repeat
                ColoursAssignedMod.Get(ColoursAssigned."Item No.", ColoursAssigned."Colour Code");
                ColoursAssignedMod."Active For Replenishment" := true;
                ColoursAssignedMod.Modify();
            until ColoursAssigned.Next() = 0;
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

        EstimatedMillisecondsPerRecord := 10; // 10ms per record

        exit(TotalCount * EstimatedMillisecondsPerRecord); // Duration in milliseconds
    end;

    local procedure GetUpgradeRecordCount(TargetCompanyName: Text[30]): Integer
    var
        ColoursAssigned: Record "BET FN Colours Assigned";
    begin
        ColoursAssigned.ChangeCompany(TargetCompanyName);
        ColoursAssigned.Reset();
        ColoursAssigned.SetRange("NOS", true);
        exit(ColoursAssigned.Count());
    end;

    procedure GetUpgradeDescription(): Text
    var
        DescriptionLbl: Label 'This feature enables the replenishment for all types of items based on their "Active For Replenishment" property instead of only for NOS items. During the data upgrade, all items that are marked as NOS will be also marked as "Active For Replenishment".';
    begin
        exit(DescriptionLbl);
    end;
}