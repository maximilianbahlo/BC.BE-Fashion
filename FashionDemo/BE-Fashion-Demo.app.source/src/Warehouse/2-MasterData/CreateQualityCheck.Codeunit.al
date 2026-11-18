namespace BeTerna.Fashion.Demo.Warehouse;

codeunit 5399188 "Create Quality Check"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Quality Check Criteria" = ri,
        tabledata "BET FN Quality Check Rating" = ri,
        tabledata "BET FN Quality Check Type" = ri,
        tabledata "BET FN Quality Check Type Crit" = ri;

    var
        WarehouseLabels: Codeunit "Warehouse Labels";

    trigger OnRun()
    begin
        // Quality Check Criteria
        CreateQualityCheckCriteriaPackaging();
        CreateQualityCheckCriteriaSmell();
        CreateQualityCheckCriteriaWeight();
        CreateQualityCheckCriteriaColor();
        CreateQualityCheckCriteriaFeatures();
        CreateQualityCheckCriteriaQuality();
        CreateQualityCheckCriteriaMeasurement();
        CreateQualityCheckCriteriaProcessing();
        CreateQualityCheckCriteriaFit();
        CreateQualityCheckCriteriaCutting();
        CreateQualityCheckCriteriaWashing();

        // Quality Check Types incl. assigned criteria
        CreateQualityCheckTypeBig();
        CreateQualityCheckTypeMedium();
        CreateQualityCheckTypeSmall();

        // Quality Check Ratings
        CreateQualityCheckRatingA();
        CreateQualityCheckRatingB();
        CreateQualityCheckRatingC();
        CreateQualityCheckRatingD();
    end;

    // Quality Check Criteria
    procedure CreateQualityCheckCriteriaPackaging(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria010Tok(), WarehouseLabels.GetQltyCheckPackagingLbl()));
    end;

    procedure CreateQualityCheckCriteriaSmell(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria020Tok(), WarehouseLabels.GetQltyCheckSmellLbl()));
    end;

    procedure CreateQualityCheckCriteriaWeight(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria030Tok(), WarehouseLabels.GetQltyCheckWeightLbl()));
    end;

    procedure CreateQualityCheckCriteriaColor(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria040Tok(), WarehouseLabels.GetQltyCheckColorLbl()));
    end;

    procedure CreateQualityCheckCriteriaFeatures(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria050Tok(), WarehouseLabels.GetQltyCheckFeaturesLbl()));
    end;

    procedure CreateQualityCheckCriteriaQuality(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria060Tok(), WarehouseLabels.GetQltyCheckQualityLbl()));
    end;

    procedure CreateQualityCheckCriteriaMeasurement(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria070Tok(), WarehouseLabels.GetQltyCheckMeasurementLbl()));
    end;

    procedure CreateQualityCheckCriteriaProcessing(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria080Tok(), WarehouseLabels.GetQltyCheckProcessingLbl()));
    end;

    procedure CreateQualityCheckCriteriaFit(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria090Tok(), WarehouseLabels.GetQltyCheckFitLbl()));
    end;

    procedure CreateQualityCheckCriteriaCutting(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria100Tok(), WarehouseLabels.GetQltyCheckCuttingLbl()));
    end;

    procedure CreateQualityCheckCriteriaWashing(): Code[10]
    begin
        exit(CreateQualityCheckCriteria(WarehouseLabels.GetQltyCheckCriteria110Tok(), WarehouseLabels.GetQltyCheckWashingLbl()));
    end;

    // Quality Check Types
    procedure CreateQualityCheckTypeBig(): Code[20]
    var
        TypeCode: Code[20];
    begin
        TypeCode := CreateQualityCheckType(WarehouseLabels.GetQltyCheckTypeBigTok(), WarehouseLabels.GetQltyCheckTypeBigLbl());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaPackaging());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaSmell());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaWeight());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaColor());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaFeatures());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaQuality());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaMeasurement());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaProcessing());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaFit());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaCutting());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaWashing());
        exit(TypeCode);
    end;

    procedure CreateQualityCheckTypeMedium(): Code[20]
    var
        TypeCode: Code[20];
    begin
        TypeCode := CreateQualityCheckType(WarehouseLabels.GetQltyCheckTypeMediumTok(), WarehouseLabels.GetQltyCheckTypeMediumLbl());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaPackaging());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaWeight());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaQuality());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaMeasurement());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaCutting());
        exit(TypeCode);
    end;

    procedure CreateQualityCheckTypeSmall(): Code[20]
    var
        TypeCode: Code[20];
    begin
        TypeCode := CreateQualityCheckType(WarehouseLabels.GetQltyCheckTypeSmallTok(), WarehouseLabels.GetQltyCheckTypeSmallLbl());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaSmell());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaColor());
        AssignCriteria(TypeCode, CreateQualityCheckCriteriaFit());
        exit(TypeCode);
    end;

    // Quality Check Ratings
    procedure CreateQualityCheckRatingA(): Code[10]
    begin
        exit(CreateQualityCheckRating(WarehouseLabels.GetQltyCheckRatingATok(), WarehouseLabels.GetQltyCheckRatingALbl()));
    end;

    procedure CreateQualityCheckRatingB(): Code[10]
    begin
        exit(CreateQualityCheckRating(WarehouseLabels.GetQltyCheckRatingBTok(), WarehouseLabels.GetQltyCheckRatingBLbl()));
    end;

    procedure CreateQualityCheckRatingC(): Code[10]
    begin
        exit(CreateQualityCheckRating(WarehouseLabels.GetQltyCheckRatingCTok(), WarehouseLabels.GetQltyCheckRatingCLbl()));
    end;

    procedure CreateQualityCheckRatingD(): Code[10]
    begin
        exit(CreateQualityCheckRating(WarehouseLabels.GetQltyCheckRatingDTok(), WarehouseLabels.GetQltyCheckRatingDLbl()));
    end;

    local procedure CreateQualityCheckCriteria(CriteriaCode: Code[10]; Description: Text[50]): Code[10]
    var
        QualityCheckCriteria: Record "BET FN Quality Check Criteria";
    begin
        if not QualityCheckCriteria.Get(CriteriaCode) then begin
            QualityCheckCriteria.Init();
            QualityCheckCriteria.Validate(Code, CriteriaCode);
            QualityCheckCriteria.Validate(Description, Description);
            QualityCheckCriteria.Insert(true);
        end;
        exit(QualityCheckCriteria.Code);
    end;

    local procedure CreateQualityCheckType(TypeCode: Code[20]; Description: Text[50]): Code[20]
    var
        QualityCheckType: Record "BET FN Quality Check Type";
    begin
        if not QualityCheckType.Get(TypeCode) then begin
            QualityCheckType.Init();
            QualityCheckType.Validate(Code, TypeCode);
            QualityCheckType.Validate(Description, Description);
            QualityCheckType.Insert(true);
        end;
        exit(QualityCheckType.Code);
    end;

    local procedure AssignCriteria(TypeCode: Code[20]; CriteriaCode: Code[10])
    var
        QualityCheckTypeCrit: Record "BET FN Quality Check Type Crit";
        NextLineNo: Integer;
    begin
        QualityCheckTypeCrit.SetRange("Quality Check Type", TypeCode);
        QualityCheckTypeCrit.SetRange("Quality Check Criteria", CriteriaCode);
        if not QualityCheckTypeCrit.IsEmpty() then
            exit;

        QualityCheckTypeCrit.SetRange("Quality Check Criteria");
        NextLineNo := 10000;
        if QualityCheckTypeCrit.FindLast() then
            NextLineNo := QualityCheckTypeCrit."Line No." + 10000;

        QualityCheckTypeCrit.Init();
        QualityCheckTypeCrit.Validate("Quality Check Type", TypeCode);
        QualityCheckTypeCrit."Line No." := NextLineNo;
        QualityCheckTypeCrit.Validate("Quality Check Criteria", CriteriaCode);
        QualityCheckTypeCrit.Validate(Sequence, NextLineNo div 10000);
        QualityCheckTypeCrit.Insert(true);
    end;

    local procedure CreateQualityCheckRating(RatingCode: Code[10]; Description: Text[50]): Code[10]
    var
        QualityCheckRating: Record "BET FN Quality Check Rating";
    begin
        if not QualityCheckRating.Get(RatingCode) then begin
            QualityCheckRating.Init();
            QualityCheckRating.Validate(Code, RatingCode);
            QualityCheckRating.Validate(Description, Description);
            QualityCheckRating.Insert(true);
        end;
        exit(QualityCheckRating.Code);
    end;
}
