namespace BeTerna.Fashion.Demo.Purchase;

codeunit 5241195 "Purchase General Labels"
{
    Access = Internal;

    var
        // ========================================
        // BRANCH RANKING CODES
        // ========================================
        BranchRankingCode122Tok: Label '122', Locked = true, MaxLength = 10;
        BranchRankingCode123Tok: Label '123', Locked = true, MaxLength = 10;

        // ========================================
        // BRANCH RANKING DESCRIPTIONS
        // ========================================
        BranchRankingDescPantsIndivDistributionLbl: Label 'Pants indiv. Distribution', MaxLength = 30;
        BranchRankingDescSkirtsLbl: Label 'Skirts', MaxLength = 30;

        // ========================================
        // OVER RECEIPT CODES
        // ========================================
        OverReceiptCode10Tok: Label 'OVERRCPT10', Locked = true, MaxLength = 20;

        // ========================================
        // OVER RECEIPT DESCRIPTIONS
        // ========================================
        OverReceiptDescLbl: Label 'Over receipt up to 10% of quantity', MaxLength = 100;

        // ========================================
        // SUPPLIER CODES
        // ========================================
        SupplierCode001Tok: Label '001', Locked = true, MaxLength = 10;
        SupplierCode01Tok: Label '01', Locked = true, MaxLength = 10;
        SupplierCode1Tok: Label '1', Locked = true, MaxLength = 10;

        // ========================================
        // SUPPLIER DESCRIPTIONS
        // ========================================
        SupplierDescDiscountsFor1602Lbl: Label 'Discounts for 16/02', MaxLength = 30;
        SupplierDescStandardConditionLbl: Label 'Standard condition', MaxLength = 30;
        SupplierDescTestLbl: Label 'Test', MaxLength = 30;

    // ========================================
    // GETTERS: BRANCH RANKING CODES
    // ========================================

    procedure GetBranchRankingCode122Tok(): Code[10]
    begin
        exit(BranchRankingCode122Tok);
    end;

    procedure GetBranchRankingCode123Tok(): Code[10]
    begin
        exit(BranchRankingCode123Tok);
    end;

    // ========================================
    // GETTERS: BRANCH RANKING DESCRIPTIONS
    // ========================================

    procedure GetBranchRankingDescPantsIndivDistributionLbl(): Text[30]
    begin
        exit(BranchRankingDescPantsIndivDistributionLbl);
    end;

    procedure GetBranchRankingDescSkirtsLbl(): Text[30]
    begin
        exit(BranchRankingDescSkirtsLbl);
    end;

    // ========================================
    // GETTERS: OVER RECEIPT CODES
    // ========================================

    procedure GetOverReceiptCode10Tok(): Code[20]
    begin
        exit(OverReceiptCode10Tok);
    end;

    // ========================================
    // GETTERS: OVER RECEIPT DESCRIPTIONS
    // ========================================

    procedure GetOverReceiptDescLbl(): Text[100]
    begin
        exit(OverReceiptDescLbl);
    end;

    // ========================================
    // GETTERS: SUPPLIER CODES
    // ========================================

    procedure GetSupplierCode001Tok(): Code[10]
    begin
        exit(SupplierCode001Tok);
    end;

    procedure GetSupplierCode01Tok(): Code[10]
    begin
        exit(SupplierCode01Tok);
    end;

    procedure GetSupplierCode1Tok(): Code[10]
    begin
        exit(SupplierCode1Tok);
    end;

    // ========================================
    // GETTERS: SUPPLIER DESCRIPTIONS
    // ========================================

    procedure GetSupplierDescDiscountsFor1602Lbl(): Text[30]
    begin
        exit(SupplierDescDiscountsFor1602Lbl);
    end;

    procedure GetSupplierDescStandardConditionLbl(): Text[30]
    begin
        exit(SupplierDescStandardConditionLbl);
    end;

    procedure GetSupplierDescTestLbl(): Text[30]
    begin
        exit(SupplierDescTestLbl);
    end;
}
