namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;

codeunit 5407566 "EDI ItemConversion FieldLength" implements "I Register Feature Key", "I Feature Key Data Upgrade"
{
    Access = Internal;
    Permissions = tabledata "Feature Key" = rimd,
#pragma warning disable AL0432
                  tabledata "BET FN EDI Item Category Conv" = r,
#pragma warning restore AL0432
                  tabledata "BET FN EDI Item Category Con" = ri;

    procedure RegisterFeatureKey(): Record "Feature Key"
    var
        FeatureKey: Record "Feature Key";
        FunctionLbl: Label 'Enables increased field length for EDI Item Conversion fields (Fashion).', MaxLength = 250;
        LinkTok: Label 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/34976', Locked = true;
        NoRollbackReasonLbl: Label 'Increased field length for EDI Item Conversion fields cannot be rolled back automatically because it involves schema changes.', MaxLength = 2048;
    begin
        FeatureKey.Init();
        FeatureKey.Validate("Feature Key", Enum::"Feature Key"::"BET FN EDI ItemConversion FieldLength");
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
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        BETFNEDIItemCtgryConvUpd: Record "BET FN EDI Item Category Con";
    begin
        BETFNEDIItemCategoryConv.Reset();
        BETFNEDIItemCtgryConvUpd.Reset();

        if BETFNEDIItemCategoryConv.FindSet(true) then
            repeat
                if not BETFNEDIItemCtgryConvUpd.Get(BETFNEDIItemCategoryConv."Vendor No. internal", BETFNEDIItemCategoryConv."Vendor Item Category Code", BETFNEDIItemCategoryConv."BTE Item Category Code", BETFNEDIItemCategoryConv."MODA Item Category Code") then begin
                    BETFNEDIItemCtgryConvUpd.Init();
                    BETFNEDIItemCtgryConvUpd."Vendor No. internal" := BETFNEDIItemCategoryConv."Vendor No. internal";
                    BETFNEDIItemCtgryConvUpd."Vendor Item Category Code" := BETFNEDIItemCategoryConv."Vendor Item Category Code";
                    BETFNEDIItemCtgryConvUpd."BTE Item Category Code" := BETFNEDIItemCategoryConv."BTE Item Category Code";
                    BETFNEDIItemCtgryConvUpd."MODA Item Category Code" := BETFNEDIItemCategoryConv."MODA Item Category Code";
                    BETFNEDIItemCtgryConvUpd."Item Category Code" := BETFNEDIItemCategoryConv."Item Category Code";
                    BETFNEDIItemCtgryConvUpd."BTE Item Category Text" := BETFNEDIItemCategoryConv."BTE Item Category Text";
                    BETFNEDIItemCtgryConvUpd."BTE Standard Item Category" := BETFNEDIItemCategoryConv."BTE Standard Item Category";
                    BETFNEDIItemCtgryConvUpd."Vendor Name" := BETFNEDIItemCategoryConv."Vendor Name";
                    BETFNEDIItemCtgryConvUpd."Creation Date" := BETFNEDIItemCategoryConv."Creation Date";
                    BETFNEDIItemCtgryConvUpd."EDI Partner Code" := BETFNEDIItemCategoryConv."EDI Partner Code";
                    BETFNEDIItemCtgryConvUpd.Insert(true);
                end
            until BETFNEDIItemCategoryConv.Next() = 0;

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
        BETFNEDIItemCategoryConv: Record "BET FN EDI Item Category Conv";
#pragma warning restore AL0432
        TotalCount: Integer;
        EstimatedMillisecondsPerRecord: Integer;
    begin
        BETFNEDIItemCategoryConv.Reset();
        TotalCount := BETFNEDIItemCategoryConv.Count();
        EstimatedMillisecondsPerRecord := 10; // 10ms per record (simple copy operation)

        exit(TotalCount * EstimatedMillisecondsPerRecord); // Duration in milliseconds
    end;

    procedure GetUpgradeDescription(): Text
    var
        DescriptionLbl: Label 'This feature increases the field length for EDI Item Conversion fields to accommodate longer data entries, enhancing compatibility with various EDI standards and improving data handling capabilities.';
    begin
        exit(DescriptionLbl);
    end;
}