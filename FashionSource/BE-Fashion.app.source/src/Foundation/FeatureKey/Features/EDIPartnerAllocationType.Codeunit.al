namespace BeTerna.Fashion.Foundation.FeatureKey;
using BeTerna.Core.FeatureKey;
using System.Environment;

#pragma warning disable AL0432
codeunit 5407570 "EDI Partner Allocation Type" implements "I Register Feature Key", "I Feature Key Data Upgrade"
{
    Access = Internal;
    Permissions = tabledata "BET FN EDI Ptnr ItemHrchy Conv" = r,
        tabledata "BET FN Feature Key" = r,
        tabledata "BET FN EDI Ptnr ItemHrchyConv" = id,
        tabledata "BET FN EDI Ptnr Prod Gr Conv" = r,
        tabledata "BET FN EDI Ptnr ProdGrConv" = id,
        tabledata "Company" = r,
        tabledata "Feature Key" = i;
#pragma warning restore AL0432


    procedure RegisterFeatureKey(): Record "Feature Key"
    var
        FeatureKey: Record "Feature Key";
        FunctionLbl: Label 'Enables EDI Partner Allocation Type functionality (Fashion).', MaxLength = 250;
        LinkTok: Label 'https://dev.azure.com/BE-terna-Development/BC%20DACH/_workitems/edit/37924', Locked = true;
        NoRollbackReasonLbl: Label 'EDI Partner Allocation Type functionality cannot be rolled back automatically.', MaxLength = 2048;
    begin
        FeatureKey.Init();
        FeatureKey.Validate("Feature Key", Enum::"Feature Key"::"BET FN EDI Partner Allocation Type");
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
        LegacyEDIPartnerAllocationTypeLbl: Label 'Be-Fashion-37881-EDIPtnrAllocTypeEnum-20250409', Locked = true;
    begin
        if LegacyFeatureKey.Get(LegacyEDIPartnerAllocationTypeLbl) then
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
#pragma warning disable AL0432
        BETFNEDIPtnrItemHrchyConvOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
        BETFNEDIPtnrProdGrConvOld: Record "BET FN EDI Ptnr Prod Gr Conv";
#pragma warning restore AL0432
        BETFNEDIPtnrItemHrchyConvNew: Record "BET FN EDI Ptnr ItemHrchyConv";
        BETFNEDIPtnrProdGrConvNew: Record "BET FN EDI Ptnr ProdGrConv";
#pragma warning disable AL0432
        FeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
#pragma warning restore AL0432
        UnexpectedOptionValueErr: Label 'Unexpected Option Value: %1', Comment = '%1';
        OldOptionValue: Integer;
        IsHandled: Boolean;
    begin
        BETFNEDIPtnrItemHrchyConvOld.ChangeCompany(TargetCompanyName);
        BETFNEDIPtnrProdGrConvOld.ChangeCompany(TargetCompanyName);
        BETFNEDIPtnrItemHrchyConvNew.ChangeCompany(TargetCompanyName);
        BETFNEDIPtnrProdGrConvNew.ChangeCompany(TargetCompanyName);

        // Update Code for BETFNEDIPtnrItemHrchyConv
        FeatureKeyMgt.OnIsEDIPtnrAllocTypeEnumEnabled(IsHandled);
        if IsHandled then
            exit;

        BETFNEDIPtnrItemHrchyConvNew.DeleteAll();

        if BETFNEDIPtnrItemHrchyConvOld.FindSet(true) then
            repeat
                BETFNEDIPtnrItemHrchyConvNew.TransferFields(BETFNEDIPtnrItemHrchyConvOld);
                BETFNEDIPtnrItemHrchyConvNew.Reset();
                OldOptionValue := BETFNEDIPtnrItemHrchyConvOld."Allocation Type";

                case OldOptionValue of
                    0:
                        BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"All Items";
                    1:
                        BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::" ";
                    2:
                        BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Division";
                    3:
                        BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Main Waregroup";
                    4:
                        BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Item Category";
                    5:
                        BETFNEDIPtnrItemHrchyConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Item";
                    else
                        Error(UnexpectedOptionValueErr, OldOptionValue);
                end;

                BETFNEDIPtnrItemHrchyConvNew.Insert();
            until BETFNEDIPtnrItemHrchyConvOld.Next() = 0;

        // Update Code for BETFNEDIPtnrItemHrchyConv
        BETFNEDIPtnrProdGrConvNew.DeleteAll();

        if BETFNEDIPtnrProdGrConvOld.FindSet(true) then
            repeat
                BETFNEDIPtnrProdGrConvNew.TransferFields(BETFNEDIPtnrProdGrConvOld);

                BETFNEDIPtnrProdGrConvNew.Reset();
                OldOptionValue := BETFNEDIPtnrProdGrConvOld."Allocation Type";

                case OldOptionValue of
                    0:
                        BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"All Items";
                    1:
                        BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::" ";
                    2:
                        BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Division";
                    3:
                        BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Main Waregroup";
                    4:
                        BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Item Category";
                    5:
                        BETFNEDIPtnrProdGrConvNew."Allocation Type" := Enum::"BET FN EDI Allocation Type"::"Item";
                    else
                        Error(UnexpectedOptionValueErr, OldOptionValue);
                end;

                BETFNEDIPtnrProdGrConvNew.Insert();
            until BETFNEDIPtnrProdGrConvOld.Next() = 0;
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

        EstimatedMillisecondsPerRecord := 10; // 10ms per record (enum conversion + insert)

        exit(TotalCount * EstimatedMillisecondsPerRecord); // Duration in milliseconds
    end;

    local procedure GetUpgradeRecordCount(TargetCompanyName: Text[30]): Integer
    var
#pragma warning disable AL0432
        BETFNEDIPtnrItemHrchyConvOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
        BETFNEDIPtnrProdGrConvOld: Record "BET FN EDI Ptnr Prod Gr Conv";
#pragma warning restore AL0432
    begin
        BETFNEDIPtnrItemHrchyConvOld.ChangeCompany(TargetCompanyName);
        BETFNEDIPtnrProdGrConvOld.ChangeCompany(TargetCompanyName);
        BETFNEDIPtnrItemHrchyConvOld.Reset();
        BETFNEDIPtnrProdGrConvOld.Reset();
        exit(BETFNEDIPtnrItemHrchyConvOld.Count() + BETFNEDIPtnrProdGrConvOld.Count());
    end;

    procedure GetUpgradeDescription(): Text
    var
        DescriptionLbl: Label 'This feature upgrade migrates existing EDI Partner Allocation Type data from option fields to the new enumeration fields, ensuring compatibility with the updated data structure.';
    begin
        exit(DescriptionLbl);
    end;
}