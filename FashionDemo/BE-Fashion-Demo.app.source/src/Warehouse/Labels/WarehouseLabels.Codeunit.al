namespace BeTerna.Fashion.Demo.Warehouse;

codeunit 5241259 "Warehouse Labels"
{
    Access = Internal;

    var
        // ========================================
        // DEFICIENCY TASK CODES
        // ========================================
        DeficiencyCode01Tok: Label '01', Locked = true, MaxLength = 10;
        DeficiencyCode02Tok: Label '02', Locked = true, MaxLength = 10;
        DeficiencyCode03Tok: Label '03', Locked = true, MaxLength = 10;
        DeficiencyCode30Tok: Label '30', Locked = true, MaxLength = 10;
        DeficiencyCode31Tok: Label '31', Locked = true, MaxLength = 10;
        DeficiencyCode32Tok: Label '32', Locked = true, MaxLength = 10;
        DeficiencyCode33Tok: Label '33', Locked = true, MaxLength = 10;
        DeficiencyCode36Tok: Label '36', Locked = true, MaxLength = 10;

        // ========================================
        // DEFICIENCY TASK DESCRIPTIONS
        // ========================================
        AdminEffortLess200Lbl: Label 'Administration effort (debit note amount less € 200,00)', MaxLength = 80;
        AdminEffortMore200Lbl: Label 'Administration effort (debit note amount more than € 200,00)', MaxLength = 80;
        CartonsNotNumberedLbl: Label 'Cartons were not numbered consecutively', MaxLength = 80;
        ConsignorNotPrintedLbl: Label 'Consignor was not printed on the carton', MaxLength = 80;
        ExpensesPerBranchLbl: Label 'Expenses per Branch / Article ( € 2,50 x Number of Branches )', MaxLength = 80;
        MoreworkAtDischargeLbl: Label 'Morework at discharge because of goods for other consignees', MaxLength = 80;
        OtherLbl: Label 'Other', MaxLength = 80;
        ReceiverNotPrintedLbl: Label 'Receiver was not printed on the carton', MaxLength = 80;

        // ========================================
        // DEFICIENCY TEMPLATE CODES
        // ========================================
        TemplateMLV0002Tok: Label 'MLV0002', Locked = true, MaxLength = 20;
        TemplateMLV0003Tok: Label 'MLV0003', Locked = true, MaxLength = 20;

        // ========================================
        // DEFICIENCY TEMPLATE DESCRIPTIONS
        // ========================================
        ExpensesLbl: Label 'Expenses', MaxLength = 50;
        SmallTestsLbl: Label 'Small tests', MaxLength = 50;

        // ========================================
        // DEFICIENCY TEMPLATE LINE HEADLINES
        // ========================================
        AdditionalExpensesLbl: Label 'Additional expenses', MaxLength = 50;
        CartonsHeadlineLbl: Label 'Cartons', MaxLength = 50;

        // ========================================
        // WAREHOUSE SETUP
        // ========================================
        MDEWarehouseJournalTok: Label 'MDE', Locked = true, MaxLength = 10;
        ScanCodeWeightLbl: Label 'WEIGHT', MaxLength = 20;

        // ========================================
        // QUALITY CHECK
        // ========================================
        QualityCheckNoSeriesTok: Label 'QS', Locked = true, MaxLength = 20;
        QualityCheckDocumentsLbl: Label 'Quality Check Documents', MaxLength = 100;
        QltyCheckCriteria010Tok: Label '010', Locked = true, MaxLength = 10;
        QltyCheckCriteria020Tok: Label '020', Locked = true, MaxLength = 10;
        QltyCheckCriteria030Tok: Label '030', Locked = true, MaxLength = 10;
        QltyCheckCriteria040Tok: Label '040', Locked = true, MaxLength = 10;
        QltyCheckCriteria050Tok: Label '050', Locked = true, MaxLength = 10;
        QltyCheckCriteria060Tok: Label '060', Locked = true, MaxLength = 10;
        QltyCheckCriteria070Tok: Label '070', Locked = true, MaxLength = 10;
        QltyCheckCriteria080Tok: Label '080', Locked = true, MaxLength = 10;
        QltyCheckCriteria090Tok: Label '090', Locked = true, MaxLength = 10;
        QltyCheckCriteria100Tok: Label '100', Locked = true, MaxLength = 10;
        QltyCheckCriteria110Tok: Label '110', Locked = true, MaxLength = 10;
        QltyCheckPackagingLbl: Label 'Packaging', MaxLength = 50;
        QltyCheckSmellLbl: Label 'Smell', MaxLength = 50;
        QltyCheckWeightLbl: Label 'Weight', MaxLength = 50;
        QltyCheckColorLbl: Label 'Color', MaxLength = 50;
        QltyCheckFeaturesLbl: Label 'Features', MaxLength = 50;
        QltyCheckQualityLbl: Label 'Quality', MaxLength = 50;
        QltyCheckMeasurementLbl: Label 'Measurement', MaxLength = 50;
        QltyCheckProcessingLbl: Label 'Processing', MaxLength = 50;
        QltyCheckFitLbl: Label 'Fit', MaxLength = 50;
        QltyCheckCuttingLbl: Label 'Cutting', MaxLength = 50;
        QltyCheckWashingLbl: Label 'Washing', MaxLength = 50;
        QltyCheckTypeBigTok: Label 'BIG', Locked = true, MaxLength = 20;
        QltyCheckTypeMediumTok: Label 'MEDIUM', Locked = true, MaxLength = 20;
        QltyCheckTypeSmallTok: Label 'SMALL', Locked = true, MaxLength = 20;
        QltyCheckTypeBigLbl: Label 'Maximum quality check', MaxLength = 50;
        QltyCheckTypeMediumLbl: Label 'Normal quality check', MaxLength = 50;
        QltyCheckTypeSmallLbl: Label 'Small quality check', MaxLength = 50;
        QltyCheckRatingATok: Label 'A', Locked = true, MaxLength = 10;
        QltyCheckRatingBTok: Label 'B', Locked = true, MaxLength = 10;
        QltyCheckRatingCTok: Label 'C', Locked = true, MaxLength = 10;
        QltyCheckRatingDTok: Label 'D', Locked = true, MaxLength = 10;
        QltyCheckRatingALbl: Label 'Very high quality', MaxLength = 50;
        QltyCheckRatingBLbl: Label 'High quality', MaxLength = 50;
        QltyCheckRatingCLbl: Label 'Medium quality', MaxLength = 50;
        QltyCheckRatingDLbl: Label 'Low quality', MaxLength = 50;

    // ========================================
    // GETTERS: DEFICIENCY TASK CODES
    // ========================================

    procedure GetDeficiencyCode01Tok(): Code[10]
    begin
        exit(DeficiencyCode01Tok);
    end;

    procedure GetDeficiencyCode02Tok(): Code[10]
    begin
        exit(DeficiencyCode02Tok);
    end;

    procedure GetDeficiencyCode03Tok(): Code[10]
    begin
        exit(DeficiencyCode03Tok);
    end;

    procedure GetDeficiencyCode30Tok(): Code[10]
    begin
        exit(DeficiencyCode30Tok);
    end;

    procedure GetDeficiencyCode31Tok(): Code[10]
    begin
        exit(DeficiencyCode31Tok);
    end;

    procedure GetDeficiencyCode32Tok(): Code[10]
    begin
        exit(DeficiencyCode32Tok);
    end;

    procedure GetDeficiencyCode33Tok(): Code[10]
    begin
        exit(DeficiencyCode33Tok);
    end;

    procedure GetDeficiencyCode36Tok(): Code[10]
    begin
        exit(DeficiencyCode36Tok);
    end;

    // ========================================
    // GETTERS: DEFICIENCY TASK DESCRIPTIONS
    // ========================================

    procedure GetAdminEffortLess200Lbl(): Text[80]
    begin
        exit(AdminEffortLess200Lbl);
    end;

    procedure GetAdminEffortMore200Lbl(): Text[80]
    begin
        exit(AdminEffortMore200Lbl);
    end;

    procedure GetCartonsNotNumberedLbl(): Text[80]
    begin
        exit(CartonsNotNumberedLbl);
    end;

    procedure GetConsignorNotPrintedLbl(): Text[80]
    begin
        exit(ConsignorNotPrintedLbl);
    end;

    procedure GetExpensesPerBranchLbl(): Text[80]
    begin
        exit(ExpensesPerBranchLbl);
    end;

    procedure GetMoreworkAtDischargeLbl(): Text[80]
    begin
        exit(MoreworkAtDischargeLbl);
    end;

    procedure GetOtherLbl(): Text[80]
    begin
        exit(OtherLbl);
    end;

    procedure GetReceiverNotPrintedLbl(): Text[80]
    begin
        exit(ReceiverNotPrintedLbl);
    end;

    // ========================================
    // GETTERS: DEFICIENCY TEMPLATE CODES
    // ========================================

    procedure GetTemplateMLV0002Tok(): Code[20]
    begin
        exit(TemplateMLV0002Tok);
    end;

    procedure GetTemplateMLV0003Tok(): Code[20]
    begin
        exit(TemplateMLV0003Tok);
    end;

    // ========================================
    // GETTERS: DEFICIENCY TEMPLATE DESCRIPTIONS
    // ========================================

    procedure GetExpensesLbl(): Text[50]
    begin
        exit(ExpensesLbl);
    end;

    procedure GetSmallTestsLbl(): Text[50]
    begin
        exit(SmallTestsLbl);
    end;

    // ========================================
    // GETTERS: DEFICIENCY TEMPLATE LINE HEADLINES
    // ========================================

    procedure GetAdditionalExpensesLbl(): Text[50]
    begin
        exit(AdditionalExpensesLbl);
    end;

    procedure GetCartonsHeadlineLbl(): Text[50]
    begin
        exit(CartonsHeadlineLbl);
    end;

    // ========================================
    // WAREHOUSE SETUP
    // ========================================
    procedure GetMDEWarehouseJournal(): Code[10]
    begin
        exit(MDEWarehouseJournalTok);
    end;

    procedure GetScanCodeWeightLbl(): Text[20]
    begin
        exit(ScanCodeWeightLbl);
    end;

    // ========================================
    // GETTERS: QUALITY CHECK
    // ========================================

    procedure GetQualityCheckNoSeriesTok(): Code[20]
    begin
        exit(QualityCheckNoSeriesTok);
    end;

    procedure GetQualityCheckDocumentsLbl(): Text[100]
    begin
        exit(QualityCheckDocumentsLbl);
    end;

    procedure GetQltyCheckCriteria010Tok(): Code[10]
    begin
        exit(QltyCheckCriteria010Tok);
    end;

    procedure GetQltyCheckCriteria020Tok(): Code[10]
    begin
        exit(QltyCheckCriteria020Tok);
    end;

    procedure GetQltyCheckCriteria030Tok(): Code[10]
    begin
        exit(QltyCheckCriteria030Tok);
    end;

    procedure GetQltyCheckCriteria040Tok(): Code[10]
    begin
        exit(QltyCheckCriteria040Tok);
    end;

    procedure GetQltyCheckCriteria050Tok(): Code[10]
    begin
        exit(QltyCheckCriteria050Tok);
    end;

    procedure GetQltyCheckCriteria060Tok(): Code[10]
    begin
        exit(QltyCheckCriteria060Tok);
    end;

    procedure GetQltyCheckCriteria070Tok(): Code[10]
    begin
        exit(QltyCheckCriteria070Tok);
    end;

    procedure GetQltyCheckCriteria080Tok(): Code[10]
    begin
        exit(QltyCheckCriteria080Tok);
    end;

    procedure GetQltyCheckCriteria090Tok(): Code[10]
    begin
        exit(QltyCheckCriteria090Tok);
    end;

    procedure GetQltyCheckCriteria100Tok(): Code[10]
    begin
        exit(QltyCheckCriteria100Tok);
    end;

    procedure GetQltyCheckCriteria110Tok(): Code[10]
    begin
        exit(QltyCheckCriteria110Tok);
    end;

    procedure GetQltyCheckPackagingLbl(): Text[50]
    begin
        exit(QltyCheckPackagingLbl);
    end;

    procedure GetQltyCheckSmellLbl(): Text[50]
    begin
        exit(QltyCheckSmellLbl);
    end;

    procedure GetQltyCheckWeightLbl(): Text[50]
    begin
        exit(QltyCheckWeightLbl);
    end;

    procedure GetQltyCheckColorLbl(): Text[50]
    begin
        exit(QltyCheckColorLbl);
    end;

    procedure GetQltyCheckFeaturesLbl(): Text[50]
    begin
        exit(QltyCheckFeaturesLbl);
    end;

    procedure GetQltyCheckQualityLbl(): Text[50]
    begin
        exit(QltyCheckQualityLbl);
    end;

    procedure GetQltyCheckMeasurementLbl(): Text[50]
    begin
        exit(QltyCheckMeasurementLbl);
    end;

    procedure GetQltyCheckProcessingLbl(): Text[50]
    begin
        exit(QltyCheckProcessingLbl);
    end;

    procedure GetQltyCheckFitLbl(): Text[50]
    begin
        exit(QltyCheckFitLbl);
    end;

    procedure GetQltyCheckCuttingLbl(): Text[50]
    begin
        exit(QltyCheckCuttingLbl);
    end;

    procedure GetQltyCheckWashingLbl(): Text[50]
    begin
        exit(QltyCheckWashingLbl);
    end;

    procedure GetQltyCheckTypeBigTok(): Code[20]
    begin
        exit(QltyCheckTypeBigTok);
    end;

    procedure GetQltyCheckTypeMediumTok(): Code[20]
    begin
        exit(QltyCheckTypeMediumTok);
    end;

    procedure GetQltyCheckTypeSmallTok(): Code[20]
    begin
        exit(QltyCheckTypeSmallTok);
    end;

    procedure GetQltyCheckTypeBigLbl(): Text[50]
    begin
        exit(QltyCheckTypeBigLbl);
    end;

    procedure GetQltyCheckTypeMediumLbl(): Text[50]
    begin
        exit(QltyCheckTypeMediumLbl);
    end;

    procedure GetQltyCheckTypeSmallLbl(): Text[50]
    begin
        exit(QltyCheckTypeSmallLbl);
    end;

    procedure GetQltyCheckRatingATok(): Code[10]
    begin
        exit(QltyCheckRatingATok);
    end;

    procedure GetQltyCheckRatingBTok(): Code[10]
    begin
        exit(QltyCheckRatingBTok);
    end;

    procedure GetQltyCheckRatingCTok(): Code[10]
    begin
        exit(QltyCheckRatingCTok);
    end;

    procedure GetQltyCheckRatingDTok(): Code[10]
    begin
        exit(QltyCheckRatingDTok);
    end;

    procedure GetQltyCheckRatingALbl(): Text[50]
    begin
        exit(QltyCheckRatingALbl);
    end;

    procedure GetQltyCheckRatingBLbl(): Text[50]
    begin
        exit(QltyCheckRatingBLbl);
    end;

    procedure GetQltyCheckRatingCLbl(): Text[50]
    begin
        exit(QltyCheckRatingCLbl);
    end;

    procedure GetQltyCheckRatingDLbl(): Text[50]
    begin
        exit(QltyCheckRatingDLbl);
    end;
}
