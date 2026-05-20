/// <summary>
/// [product-planning]
/// Upgrade management for Product Delivery Planning migration
/// Migrates data from obsolete "BET FN Product Planning" to new "Product Delivery Planning"
/// Modules: 
/// </summary>
namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

using System.Upgrade;

codeunit 5594157 "Prod Deliv Plan Upgrade"
{
    Access = Internal;
    Subtype = Upgrade;

#pragma warning disable AL0432
    Permissions = tabledata "BET FN Product Planning" = r,
#pragma warning restore AL0432
                  tabledata "Product Delivery Planning" = rim;

    trigger OnUpgradePerCompany()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
    begin
        // Migrate Product Planning to Product Delivery Planning
        if not UpgradeTagMgt.HasUpgradeTag(GetMigrateProductPlanningTag()) then begin
            MigrateProductPlanningData();
            UpgradeTagMgt.SetUpgradeTag(GetMigrateProductPlanningTag());
        end;
    end;

    /// <summary>
    /// Migrates all records from "BET FN Product Planning" to "Product Delivery Planning"
    /// Transforms obsolete Season-based structure to new flexible search priority structure
    /// </summary>
    local procedure MigrateProductPlanningData()
    var
#pragma warning disable AL0432
        OldProductPlanning: Record "BET FN Product Planning";
#pragma warning restore AL0432
        NewProductPlanning: Record "Product Delivery Planning";
        MigrationCount: Integer;
        SkippedCount: Integer;
    begin
#pragma warning disable AL0432
        OldProductPlanning.Reset();
        if not OldProductPlanning.FindSet() then
            exit;

        repeat
            Clear(NewProductPlanning);
            NewProductPlanning.Init();

            // Map fields from old to new structure
            MapProductPlanningFields(OldProductPlanning, NewProductPlanning);

            // Validate and insert new record
            if ValidateProductPlanningRecord(NewProductPlanning) then begin
                if NewProductPlanning.Insert(true) then
                    MigrationCount += 1
                else
                    SkippedCount += 1;
            end else
                SkippedCount += 1;

        until OldProductPlanning.Next() = 0;
#pragma warning restore AL0432

        // Log migration result
        LogMigrationResult(MigrationCount, SkippedCount);
    end;

    /// <summary>
    /// Maps fields from old "BET FN Product Planning" to new "Product Delivery Planning"
    /// </summary>
    /// <param name="OldRecord">The old product planning record</param>
    /// <param name="NewRecord">The new product delivery planning record</param>
#pragma warning disable AL0432
    local procedure MapProductPlanningFields(var OldRecord: Record "BET FN Product Planning"; var NewRecord: Record "Product Delivery Planning")
#pragma warning restore AL0432
    begin
        // Direct field mappings
        NewRecord."Item No." := OldRecord."Item No.";
        NewRecord."Colour Code" := OldRecord.Colour;
        NewRecord."Vendor No." := OldRecord."Vendor No.";
        NewRecord."Division Code" := OldRecord.Division;
        NewRecord."Item Category Code" := OldRecord."Item Category Code";
        NewRecord."First Delivery Date" := OldRecord."1. Delivery Date";
        NewRecord."Delivery Rhythm" := OldRecord."Delivery Rhythm";
        NewRecord."End Date" := OldRecord."End Date";

        // Date mapping: Use Creating Date as Start Date if set, otherwise use 0D
        if OldRecord."Creating Date" <> 0D then
            NewRecord."Start Date" := OldRecord."Creating Date"
        else
            NewRecord."Start Date" := 0D;

        // Delivery Type: Option to Enum mapping
        // Old: Option -> Date=0, Periodicly=1
        // New: Enum -> Date=0, Periodically=1
        case OldRecord."Delivery Type" of
            OldRecord."Delivery Type"::Date:
                NewRecord."Delivery Type" := NewRecord."Delivery Type"::Date;
            OldRecord."Delivery Type"::Periodicly:
                NewRecord."Delivery Type" := NewRecord."Delivery Type"::Periodically;
        end;

        // Status: Boolean to Enum mapping
        // Old: "Not activ" = true means inactive
        // New: Status Enum -> Active=0, Inactive=1, Expired=2
        if OldRecord."Not activ" then
            NewRecord.Status := NewRecord.Status::Inactive
        else
            NewRecord.Status := NewRecord.Status::Active;

        // Note: Season and Plan Type are obsolete and not migrated
        // Note: Code and No. Series are not migrated (Entry No. is AutoIncrement)

        OnAfterMapProductPlanningFields(OldRecord, NewRecord);
    end;

    local procedure ValidateProductPlanningRecord(var NewRecord: Record "Product Delivery Planning"): Boolean
    var
        IsValid: Boolean;
    begin
        IsValid := true;
        /*
                // Basic validation: At least one key field should be filled
                if (NewRecord."Item No." = '') and
                   (NewRecord."Colour Code" = '') and
                   (NewRecord."Vendor No." = '') and
                   (NewRecord."Item Category Code" = '') and
                   (NewRecord."Division Code" = '') then
                    IsValid := false;

                // Validate First Delivery Date is set if Delivery Type is Date
                if (NewRecord."Delivery Type" = NewRecord."Delivery Type"::Date) and
                   (NewRecord."First Delivery Date" = 0D) then
                    IsValid := false;

                // Validate Delivery Rhythm is set if Delivery Type is Periodically
                if (NewRecord."Delivery Type" = NewRecord."Delivery Type"::Periodically) and
                   (Format(NewRecord."Delivery Rhythm") = '') then
                    IsValid := false;
        */
        OnAfterValidateProductPlanningRecord(NewRecord, IsValid);

        exit(IsValid);
    end;

    /// <summary>
    /// Logs the migration result
    /// </summary>
    /// <param name="MigrationCount">Number of records successfully migrated</param>
    /// <param name="SkippedCount">Number of records skipped during migration</param>
    local procedure LogMigrationResult(MigrationCount: Integer; SkippedCount: Integer)
    var
        MigrationCompletedMsg: Label 'Product Planning migration completed: %1 records migrated, %2 records skipped.', Comment = '%1 = Migrated Count, %2 = Skipped Count';
    begin
        if GuiAllowed() then
            Message(MigrationCompletedMsg, MigrationCount, SkippedCount);

        OnAfterLogMigrationResult(MigrationCount, SkippedCount);
    end;

    /// <summary>
    /// Returns the upgrade tag for Product Planning migration
    /// </summary>
    /// <returns>The upgrade tag code</returns>
    local procedure GetMigrateProductPlanningTag(): Code[250]
    begin
        // [CompanyPrefix]-[ID]-[Description]-[YYYYMMDD]
        exit('BeFashion-ProdDelivPlan-MigrateProductPlanning-20260427');
    end;

    #region Integration Events

    /// <summary>
    /// Event: After mapping fields from old to new structure
    /// Allows extensions to map additional custom fields
    /// </summary>
    /// <param name="OldRecord">The old product planning record</param>
    /// <param name="NewRecord">The new product delivery planning record</param>
#pragma warning disable AL0432
    [InternalEvent(false, false)]
    local procedure OnAfterMapProductPlanningFields(var OldRecord: Record "BET FN Product Planning"; var NewRecord: Record "Product Delivery Planning")
#pragma warning restore AL0432
    begin
    end;

    /// <summary>
    /// Event: After validating new record
    /// Allows extensions to add custom validation logic
    /// </summary>
    /// <param name="NewRecord">The new product delivery planning record to validate</param>
    /// <param name="IsValid">Validation result flag</param>
    [InternalEvent(false, false)]
    local procedure OnAfterValidateProductPlanningRecord(var NewRecord: Record "Product Delivery Planning"; var IsValid: Boolean)
    begin
    end;

    /// <summary>
    /// Event: After logging migration result
    /// Allows extensions to add custom logging
    /// </summary>
    /// <param name="MigrationCount">Number of records successfully migrated</param>
    /// <param name="SkippedCount">Number of records skipped during migration</param>
    [InternalEvent(false, false)]
    local procedure OnAfterLogMigrationResult(MigrationCount: Integer; SkippedCount: Integer)
    begin
    end;

    #endregion
}
