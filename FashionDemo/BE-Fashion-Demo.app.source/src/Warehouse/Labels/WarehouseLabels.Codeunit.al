namespace BeTerna.Fashion.Demo.Warehouse;

codeunit 5240959 "Warehouse Labels"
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
}
