namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Inventory.Ledger;
using Microsoft.Sales.History;
using System.IO;
using System.Reflection;
using System.Upgrade;
using BeTerna.Fashion.Commission.Agent;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Upgrade;
using BeTerna.Fashion.Commission.Ledger;

// [FEATURE] [Commission] [Upgrade] [Data Migration]
codeunit 91051 "Comm Data Migration UTest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;

    /// <summary>
    /// R06: All nine Commission upgrade tags are registered exactly once for company initialization.
    /// </summary>
    [Test]
    procedure AllHistoricalCommissionUpgradeTagsAreRegistered()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
        RegisteredTags: List of [Code[250]];
        ExpectedTags: List of [Code[250]];
        ExpectedTag: Code[250];
        RegisteredTag: Code[250];
        Occurrences: Integer;
        IncorrectRegistrationErr: Label 'Commission upgrade tag %1 must be registered exactly once.', Comment = '%1 = upgrade tag';
    begin
        GetExpectedHistoricalCommissionTags(ExpectedTags);

        UpgradeTagMgt.GetPerCompanyUpgradeTags(RegisteredTags);

        foreach ExpectedTag in ExpectedTags do begin
            Occurrences := 0;
            foreach RegisteredTag in RegisteredTags do
                if RegisteredTag = ExpectedTag then
                    Occurrences += 1;
            Assert.AreEqual(1, Occurrences, StrSubstNo(IncorrectRegistrationErr, ExpectedTag));
        end;
    end;

    /// <summary>
    /// R06: Standard tag seeding creates all Commission tags and preserves existing tag metadata on repeated calls.
    /// </summary>
    [Test]
    procedure StandardSeedingSetsHistoricalCommissionTagsIdempotently()
    var
        UpgradeTagMgt: Codeunit "Upgrade Tag";
        ExpectedTags: List of [Code[250]];
        ExpectedTag: Code[250];
        ExistingTag: Code[250];
        TestCompanyName: Code[30];
        CurrentCompanyName: Code[30];
        MissingTagErr: Label 'Standard company initialization must seed Commission upgrade tag %1.', Comment = '%1 = upgrade tag';
    begin
        GetExpectedHistoricalCommissionTags(ExpectedTags);
        TestCompanyName := CopyStr('R06-' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(TestCompanyName));
        CurrentCompanyName := CopyStr(CompanyName(), 1, MaxStrLen(CurrentCompanyName));
        ExistingTag := CopyStr('Commission-R06-' + Format(CreateGuid()), 1, MaxStrLen(ExistingTag));
        UpgradeTagMgt.SetUpgradeTag(ExistingTag);
        UpgradeTagMgt.SetSkippedUpgrade(ExistingTag, true);
        foreach ExpectedTag in ExpectedTags do
            Assert.IsFalse(UpgradeTagMgt.HasUpgradeTag(ExpectedTag, TestCompanyName), 'The isolated company key must initially have no Commission tags.');

        UpgradeTagMgt.SetAllUpgradeTags(TestCompanyName);

        foreach ExpectedTag in ExpectedTags do
            Assert.IsTrue(UpgradeTagMgt.HasUpgradeTag(ExpectedTag, TestCompanyName), StrSubstNo(MissingTagErr, ExpectedTag));
        UpgradeTagMgt.SetSkippedUpgrade(ExpectedTags.Get(1), TestCompanyName, true);

        UpgradeTagMgt.SetAllUpgradeTags(TestCompanyName);

        foreach ExpectedTag in ExpectedTags do
            Assert.IsTrue(UpgradeTagMgt.HasUpgradeTag(ExpectedTag, TestCompanyName), StrSubstNo(MissingTagErr, ExpectedTag));
        Assert.IsTrue(UpgradeTagMgt.HasUpgradeTagSkipped(ExpectedTags.Get(1), TestCompanyName), 'Repeated seeding must preserve existing Commission tag metadata.');
        Assert.IsTrue(UpgradeTagMgt.HasUpgradeTag(ExistingTag), 'The independent pre-existing tag must remain.');
        Assert.IsTrue(UpgradeTagMgt.HasUpgradeTagSkipped(ExistingTag, CurrentCompanyName), 'Standard seeding must preserve the independent pre-existing tag metadata.');
    end;

    local procedure GetExpectedHistoricalCommissionTags(var ExpectedTags: List of [Code[250]])
    begin
        Clear(ExpectedTags);
        ExpectedTags.Add('BeFashion-Commission-LineMgrExtMode-LegacyEvents-29.0-20261110');
        ExpectedTags.Add('BeFashion-Commission-AgentExtensionFields-29.0-20261110');
        ExpectedTags.Add('BeFashion-Commission-SalesFields-29.0-20261110');
        ExpectedTags.Add('BeFashion-Commission-SalesCrMemoFields-29.0-20261110');
        ExpectedTags.Add('BeFashion-Commission-PurchaseFields-29.0-20261110');
        ExpectedTags.Add('BeFashion-Commission-LegacyDataMigration-29.0-20261110');
        ExpectedTags.Add('BeFashion-Commission-RateLineNumbers-29.0-20261110');
        ExpectedTags.Add('BeFashion-Commission-EntryDocumentDates-29.0-20261110');
        ExpectedTags.Add('BeFashion-Commission-EmailSetup-29.0-20261110');
    end;

    [Test]
    procedure EveryLegacyDataFieldIsCopiedOrConverted()
    var
        LegacyField: Record Field;
        CommissionDataMigration: Codeunit CommissionDataMigration;
        TableMapping: Dictionary of [Integer, Integer];
        FieldNos: List of [Integer];
        LegacyTableNo: Integer;
        NewTableNo: Integer;
        FieldNotMigratedErr: Label 'Field %1 "%2" of table %3 is not migrated to table %4.', Comment = '%1 = field number, %2 = field name, %3 = legacy table number, %4 = new table number';
    begin
        // [SCENARIO] No data of the obsolete BE-terna Fashion commission tables is lost by the migration

        // [GIVEN] The table mapping of the data migration
        CommissionDataMigration.GetTableMapping(TableMapping);

        foreach LegacyTableNo in TableMapping.Keys() do begin
            NewTableNo := TableMapping.Get(LegacyTableNo);

            // [WHEN] The field mapping is determined
            CommissionDataMigration.GetFieldMapping(LegacyTableNo, NewTableNo, FieldNos);

            // [THEN] Every normal, not removed legacy field is copied 1:1 or converted
            CommissionDataMigration.FilterCopyableFields(LegacyField, LegacyTableNo);
            LegacyField.FindSet();
            repeat
                Assert.IsTrue(
                    FieldNos.Contains(LegacyField."No.") or CommissionDataMigration.IsConvertedField(NewTableNo, LegacyField."No."),
                    StrSubstNo(FieldNotMigratedErr, LegacyField."No.", LegacyField.FieldName, LegacyTableNo, NewTableNo));
            until LegacyField.Next() = 0;
        end;
    end;

    [Test]
    procedure CopiedFieldsHaveSameTypeInBothTables()
    var
        LegacyField: Record Field;
        NewField: Record Field;
        CommissionDataMigration: Codeunit CommissionDataMigration;
        TableMapping: Dictionary of [Integer, Integer];
        FieldNos: List of [Integer];
        FieldNo: Integer;
        LegacyTableNo: Integer;
        NewTableNo: Integer;
        NoCopiedFieldsErr: Label 'No fields are copied from table %1.', Comment = '%1 = legacy table number';
        FieldNotFoundErr: Label 'Field %1 does not exist in table %2.', Comment = '%1 = field number, %2 = table number';
        FieldTypeMismatchErr: Label 'Type of field %1 differs between table %2 and %3.', Comment = '%1 = field number, %2 = legacy table number, %3 = new table number';
        FieldLengthMismatchErr: Label 'Field %1 of table %2 is shorter than in table %3.', Comment = '%1 = field number, %2 = new table number, %3 = legacy table number';
        FieldClassMismatchErr: Label 'Field %1 of table %2 is not a normal field.', Comment = '%1 = field number, %2 = new table number';
    begin
        // [SCENARIO] DataTransfer requires matching field types for every copied field

        // [GIVEN] The table mapping of the data migration
        CommissionDataMigration.GetTableMapping(TableMapping);
        LegacyField.SetLoadFields(Type, Len);
        NewField.SetLoadFields(Type, Len, Class);

        foreach LegacyTableNo in TableMapping.Keys() do begin
            NewTableNo := TableMapping.Get(LegacyTableNo);

            // [WHEN] The field mapping is determined
            CommissionDataMigration.GetFieldMapping(LegacyTableNo, NewTableNo, FieldNos);

            // [THEN] Every copied field is a normal field of the same type and at least as long in the new table
            Assert.AreNotEqual(0, FieldNos.Count(), StrSubstNo(NoCopiedFieldsErr, LegacyTableNo));
            foreach FieldNo in FieldNos do begin
                Assert.IsTrue(LegacyField.Get(LegacyTableNo, FieldNo), StrSubstNo(FieldNotFoundErr, FieldNo, LegacyTableNo));
                Assert.IsTrue(NewField.Get(NewTableNo, FieldNo), StrSubstNo(FieldNotFoundErr, FieldNo, NewTableNo));
                Assert.AreEqual(LegacyField.Type, NewField.Type, StrSubstNo(FieldTypeMismatchErr, FieldNo, LegacyTableNo, NewTableNo));
                Assert.IsTrue(NewField.Len >= LegacyField.Len, StrSubstNo(FieldLengthMismatchErr, FieldNo, NewTableNo, LegacyTableNo));
                Assert.AreEqual(NewField.Class::Normal, NewField.Class, StrSubstNo(FieldClassMismatchErr, FieldNo, NewTableNo));
            end;
        end;
    end;

    [Test]
    procedure AgentAccountingTypePreservesLegacyOrdinals()
    var
        AccountingType: Enum AgentAccountingType;
    begin
        AccountingType := AccountingType::" ";
        Assert.AreEqual(0, AccountingType.AsInteger(), 'The blank accounting type must retain ordinal 0.');

        AccountingType := AccountingType::"Purchase Invoice";
        Assert.AreEqual(1, AccountingType.AsInteger(), 'Purchase Invoice must retain ordinal 1.');

        AccountingType := AccountingType::"Sales Credit Memo";
        Assert.AreEqual(2, AccountingType.AsInteger(), 'Sales Credit Memo must retain ordinal 2.');
    end;

    [Test]
    procedure DocumentTypeOfCommissionEntryIsConvertedByName()
    var
        CommissionEntry: Record CommissionEntry;
        CommissionDataMigration: Codeunit CommissionDataMigration;
    begin
        // [SCENARIO] Legacy option ,"Sales Invoice","Sales Credit Memo","Purchase Invoice","Purchase Credit Memo" is converted to Enum "Item Ledger Document Type"

        // [GIVEN] Field "Document Type" of table CommissionEntry
        // [WHEN] The legacy option values are converted
        // [THEN] Each value is mapped to the enum value with the same name
        Assert.IsTrue(CommissionDataMigration.IsConvertedField(Database::CommissionEntry, CommissionEntry.FieldNo("Document Type")), 'Document Type must be converted.');
        VerifyConversion(Database::CommissionEntry, CommissionEntry.FieldNo("Document Type"), 0, "Item Ledger Document Type"::" ");
        VerifyConversion(Database::CommissionEntry, CommissionEntry.FieldNo("Document Type"), 1, "Item Ledger Document Type"::"Sales Invoice");
        VerifyConversion(Database::CommissionEntry, CommissionEntry.FieldNo("Document Type"), 2, "Item Ledger Document Type"::"Sales Credit Memo");
        VerifyConversion(Database::CommissionEntry, CommissionEntry.FieldNo("Document Type"), 3, "Item Ledger Document Type"::"Purchase Invoice");
        VerifyConversion(Database::CommissionEntry, CommissionEntry.FieldNo("Document Type"), 4, "Item Ledger Document Type"::"Purchase Credit Memo");
    end;

    [Test]
    procedure SourceDocumentTypeOfCalculationLineIsConvertedByName()
    var
        CommissionCalculationLine: Record CommissionCalculationLine;
    begin
        // [SCENARIO] Legacy option ,"Sales Invoice","Sales Credit Memo","Purchase Invoice","Purchase Credit Memo" is converted to Enum "Item Ledger Document Type"

        // [GIVEN] Field "Source Document Type" of table CommissionCalculationLine
        // [WHEN] The legacy option values are converted
        // [THEN] Each value is mapped to the enum value with the same name
        VerifyConversion(Database::CommissionCalculationLine, CommissionCalculationLine.FieldNo("Source Document Type"), 1, "Item Ledger Document Type"::"Sales Invoice");
        VerifyConversion(Database::CommissionCalculationLine, CommissionCalculationLine.FieldNo("Source Document Type"), 2, "Item Ledger Document Type"::"Sales Credit Memo");
        VerifyConversion(Database::CommissionCalculationLine, CommissionCalculationLine.FieldNo("Source Document Type"), 3, "Item Ledger Document Type"::"Purchase Invoice");
        VerifyConversion(Database::CommissionCalculationLine, CommissionCalculationLine.FieldNo("Source Document Type"), 4, "Item Ledger Document Type"::"Purchase Credit Memo");
    end;

    [Test]
    procedure AppliesToDocumentTypeIsConvertedByName()
    var
        CommissionCalculationHeader: Record CommissionCalculationHeader;
        CommissionCalculationLine: Record CommissionCalculationLine;
    begin
        // [SCENARIO] Legacy option " ","Purchase Invoice","Sales Credit Memo","Purchase Credit Memo","Sales Invoice" is converted to Enum "Item Ledger Document Type"

        // [GIVEN] Field "Applies to Document Type" of the commission calculation header and line
        // [WHEN] The legacy option values are converted
        // [THEN] Each value is mapped to the enum value with the same name
        VerifyConversion(Database::CommissionCalculationHeader, CommissionCalculationHeader.FieldNo("Applies to Document Type"), 0, "Item Ledger Document Type"::" ");
        VerifyConversion(Database::CommissionCalculationHeader, CommissionCalculationHeader.FieldNo("Applies to Document Type"), 1, "Item Ledger Document Type"::"Purchase Invoice");
        VerifyConversion(Database::CommissionCalculationHeader, CommissionCalculationHeader.FieldNo("Applies to Document Type"), 2, "Item Ledger Document Type"::"Sales Credit Memo");
        VerifyConversion(Database::CommissionCalculationHeader, CommissionCalculationHeader.FieldNo("Applies to Document Type"), 3, "Item Ledger Document Type"::"Purchase Credit Memo");
        VerifyConversion(Database::CommissionCalculationHeader, CommissionCalculationHeader.FieldNo("Applies to Document Type"), 4, "Item Ledger Document Type"::"Sales Invoice");
        VerifyConversion(Database::CommissionCalculationLine, CommissionCalculationLine.FieldNo("Applies to Document Type"), 1, "Item Ledger Document Type"::"Purchase Invoice");
        VerifyConversion(Database::CommissionCalculationLine, CommissionCalculationLine.FieldNo("Applies to Document Type"), 4, "Item Ledger Document Type"::"Sales Invoice");
    end;

    [Test]
    procedure LegacyRateTiersAreCopiedIdempotently()
    var
        CommissionLine: Record CommissionLine;
        CommissionDataMigration: Codeunit CommissionDataMigration;
        CommissionCode: Code[20];
        FirstLineNo: Integer;
    begin
        CommissionCode := NewCommissionCode();
        CreateLegacyRate(CommissionCode, 0, 5);
        CreateLegacyRate(CommissionCode, 100, 7);

        CommissionDataMigration.CopyLegacyCommissionLines();
        CommissionLine.SetRange("Commission Code", CommissionCode);
        Assert.RecordCount(CommissionLine, 2);
        CommissionLine.SetRange("Minimum Amount (Document)", 0);
        if not CommissionLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionLine.TableCaption(), CommissionLine.GetFilters());
        FirstLineNo := CommissionLine."Line No.";
        Assert.IsTrue(FirstLineNo > 0, 'The first legacy tier needs a positive line number.');
        Assert.AreEqual(5, CommissionLine."Commission Rate", 'The first rate must be preserved.');
        CommissionLine.SetRange("Minimum Amount (Document)", 100);
        if not CommissionLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionLine.TableCaption(), CommissionLine.GetFilters());
        Assert.AreNotEqual(FirstLineNo, CommissionLine."Line No.", 'Legacy tiers must have different identities.');
        Assert.AreEqual(7, CommissionLine."Commission Rate", 'The second rate must be preserved.');

        CommissionDataMigration.CopyLegacyCommissionLines();
        CommissionLine.SetRange("Minimum Amount (Document)");
        Assert.RecordCount(CommissionLine, 2);
        Assert.IsTrue(CommissionLine.Get(CommissionCode, FirstLineNo), 'A retry must preserve existing line numbers.');
    end;

    [Test]
    procedure LegacyRateCopyPreservesChangedTarget()
    var
        CommissionLine: Record CommissionLine;
        CommissionDataMigration: Codeunit CommissionDataMigration;
        CommissionCode: Code[20];
    begin
        CommissionCode := NewCommissionCode();
        CreateLegacyRate(CommissionCode, 0, 5);
        CreateLegacyRate(CommissionCode, 100, 7);
        CommissionLine.Init();
        CommissionLine.Validate("Commission Code", CommissionCode);
        CommissionLine.Validate("Line No.", 30000);
        CommissionLine.Validate("Maximum Line Discount Rate", 100);
        CommissionLine.Validate("Commission Rate", 9);
        CommissionLine.Insert(false);

        CommissionDataMigration.CopyLegacyCommissionLines();
        if not CommissionLine.Get(CommissionCode, 30000) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionLine.TableCaption(), CommissionCode, 30000);
        Assert.AreEqual(9, CommissionLine."Commission Rate", 'A changed module rate must not be overwritten.');
        CommissionLine.SetRange("Commission Code", CommissionCode);
        Assert.RecordCount(CommissionLine, 2);
        CommissionDataMigration.CopyLegacyCommissionLines();
        Assert.RecordCount(CommissionLine, 2);
    end;

    [Test]
    procedure LegacyRateCopyRejectsAmbiguousTarget()
    var
        CommissionLine: Record CommissionLine;
        CommissionDataMigration: Codeunit CommissionDataMigration;
        TranslationHelper: Codeunit "Translation Helper";
        CommissionCode: Code[20];
    begin
        CommissionCode := NewCommissionCode();
        CreateLegacyRate(CommissionCode, 0, 5);
        CommissionLine.Init();
        CommissionLine.Validate("Commission Code", CommissionCode);
        CommissionLine.Validate("Line No.", 10000);
        CommissionLine.Validate("Maximum Line Discount Rate", 100);
        CommissionLine.Insert(false);
        CommissionLine.Validate("Line No.", 20000);
        CommissionLine.Insert(false);

        TranslationHelper.SetGlobalLanguageById(1033);
        asserterror CommissionDataMigration.CopyLegacyCommissionLines();
        TranslationHelper.RestoreGlobalLanguage();
        Assert.ExpectedError('More than one unrestricted general commission rate');
    end;

    [Test]
    procedure DocumentDateBackfillUsesPostedHeadersByType()
    var
        InvoiceEntry: Record CommissionEntry;
        CreditEntry: Record CommissionEntry;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        CommissionDataMigration: Codeunit CommissionDataMigration;
        DocumentNo: Code[20];
    begin
        DocumentNo := NewCommissionCode();
        SalesInvoiceHeader.Init();
        SalesInvoiceHeader.Validate("No.", DocumentNo);
        SalesInvoiceHeader.Validate("Document Date", 20260115D);
        SalesInvoiceHeader.Insert(false);
        SalesCrMemoHeader.Init();
        SalesCrMemoHeader.Validate("No.", DocumentNo);
        SalesCrMemoHeader.Validate("Document Date", 20260215D);
        SalesCrMemoHeader.Insert(false);
        CreateBackfillEntry(InvoiceEntry, "Item Ledger Document Type"::"Sales Invoice", DocumentNo, 0D);
        CreateBackfillEntry(CreditEntry, "Item Ledger Document Type"::"Sales Credit Memo", DocumentNo, 0D);

        CommissionDataMigration.BackfillEntryDocumentDates();

        if not InvoiceEntry.Get(InvoiceEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(InvoiceEntry.TableCaption(), InvoiceEntry."Entry No.");
        InvoiceEntry.TestField("Document Date", 20260115D);
        if not CreditEntry.Get(CreditEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CreditEntry.TableCaption(), CreditEntry."Entry No.");
        CreditEntry.TestField("Document Date", 20260215D);

        SalesInvoiceHeader.Validate("Document Date", 20260315D);
        SalesInvoiceHeader.Modify(false);
        CommissionDataMigration.BackfillEntryDocumentDates();
        if not InvoiceEntry.Get(InvoiceEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(InvoiceEntry.TableCaption(), InvoiceEntry."Entry No.");
        InvoiceEntry.TestField("Document Date", 20260115D);
        if not CreditEntry.Get(CreditEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CreditEntry.TableCaption(), CreditEntry."Entry No.");
        CreditEntry.TestField("Document Date", 20260215D);
    end;

    [Test]
    procedure DocumentDateBackfillPreservesTargetsAndPurchase()
    var
        SalesEntry: Record CommissionEntry;
        PurchaseEntry: Record CommissionEntry;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        CommissionDataMigration: Codeunit CommissionDataMigration;
        DocumentNo: Code[20];
    begin
        DocumentNo := NewCommissionCode();
        SalesInvoiceHeader.Init();
        SalesInvoiceHeader.Validate("No.", DocumentNo);
        SalesInvoiceHeader.Validate("Document Date", 20260115D);
        SalesInvoiceHeader.Insert(false);
        CreateBackfillEntry(SalesEntry, "Item Ledger Document Type"::"Sales Invoice", DocumentNo, 20260101D);
        CreateBackfillEntry(PurchaseEntry, "Item Ledger Document Type"::"Purchase Invoice", DocumentNo, 0D);

        CommissionDataMigration.BackfillEntryDocumentDates();

        if not SalesEntry.Get(SalesEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesEntry.TableCaption(), SalesEntry."Entry No.");
        SalesEntry.TestField("Document Date", 20260101D);
        if not PurchaseEntry.Get(PurchaseEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(PurchaseEntry.TableCaption(), PurchaseEntry."Entry No.");
        PurchaseEntry.TestField("Document Date", 0D);
    end;

    [Test]
    procedure DocumentDateBackfillLeavesMissingSourcesEmpty()
    var
        MissingInvoiceEntry: Record CommissionEntry;
        MissingCreditEntry: Record CommissionEntry;
        EmptyDateEntry: Record CommissionEntry;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        CommissionDataMigration: Codeunit CommissionDataMigration;
    begin
        CreateBackfillEntry(MissingInvoiceEntry, "Item Ledger Document Type"::"Sales Invoice", NewCommissionCode(), 0D);
        CreateBackfillEntry(MissingCreditEntry, "Item Ledger Document Type"::"Sales Credit Memo", NewCommissionCode(), 0D);
        SalesInvoiceHeader.Init();
        SalesInvoiceHeader.Validate("No.", NewCommissionCode());
        SalesInvoiceHeader.Insert(false);
        CreateBackfillEntry(EmptyDateEntry, "Item Ledger Document Type"::"Sales Invoice", SalesInvoiceHeader."No.", 0D);

        CommissionDataMigration.BackfillEntryDocumentDates();

        if not MissingInvoiceEntry.Get(MissingInvoiceEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(MissingInvoiceEntry.TableCaption(), MissingInvoiceEntry."Entry No.");
        MissingInvoiceEntry.TestField("Document Date", 0D);
        if not MissingCreditEntry.Get(MissingCreditEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(MissingCreditEntry.TableCaption(), MissingCreditEntry."Entry No.");
        MissingCreditEntry.TestField("Document Date", 0D);
        if not EmptyDateEntry.Get(EmptyDateEntry."Entry No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(EmptyDateEntry.TableCaption(), EmptyDateEntry."Entry No.");
        EmptyDateEntry.TestField("Document Date", 0D);
    end;

    local procedure CreateBackfillEntry(var CommissionEntry: Record CommissionEntry; DocumentType: Enum "Item Ledger Document Type"; DocumentNo: Code[20]; DocumentDate: Date)
    var
        LastEntry: Record CommissionEntry;
        NextEntryNo: Integer;
    begin
        LastEntry.SetLoadFields("Entry No.");
        if LastEntry.FindLast() then
            NextEntryNo := LastEntry."Entry No." + 1
        else
            NextEntryNo := 1;

        CommissionEntry.Init();
        CommissionEntry.Validate("Entry No.", NextEntryNo);
        CommissionEntry.Validate("Document Type", DocumentType);
#pragma warning disable PC0037
        CommissionEntry."Document No." := DocumentNo;
#pragma warning restore PC0037
        CommissionEntry.Validate("Document Date", DocumentDate);
        CommissionEntry.Validate("Posting Date", 20260115D);
        CommissionEntry.Insert(false);
    end;

    local procedure NewCommissionCode(): Code[20]
    begin
        exit(CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, 20));
    end;

#pragma warning disable AL0432
    local procedure CreateLegacyRate(CommissionCode: Code[20]; MinimumAmount: Decimal; Rate: Decimal)
    var
        Commission: Record Commission;
        LegacyCommission: Record "BET FN Commission";
        LegacyLine: Record "BET FN Commission Line 2";
    begin
        LegacyCommission.SetLoadFields(Code);
        if not LegacyCommission.Get(CommissionCode) then begin
            LegacyCommission.Init();
            LegacyCommission.Validate(Code, CommissionCode);
            LegacyCommission.Insert(false);
        end;
        Commission.SetLoadFields(Code);
        if not Commission.Get(CommissionCode) then begin
            Commission.Init();
            Commission.Validate(Code, CommissionCode);
            Commission.Insert(false);
        end;
        LegacyLine.Init();
        LegacyLine.Validate("Commission Code", CommissionCode);
        LegacyLine.Validate("Minimum Amount (Document)", MinimumAmount);
        LegacyLine.Validate("Maximum Line Discount %", 100);
        LegacyLine.Validate("Commission %", Rate);
        LegacyLine.Insert(false);
    end;
#pragma warning restore AL0432

    local procedure VerifyConversion(NewTableNo: Integer; FieldNo: Integer; LegacyOptionValue: Integer; ExpectedDocumentType: Enum "Item Ledger Document Type")
    var
        CommissionDataMigration: Codeunit CommissionDataMigration;
        LegacyValueConversionMismatchErr: Label 'Legacy value %1 of field %2 in table %3 is converted wrongly.', Comment = '%1 = legacy option value, %2 = field number, %3 = new table number';
    begin
        Assert.AreEqual(
            ExpectedDocumentType,
            CommissionDataMigration.ConvertDocumentType(NewTableNo, FieldNo, LegacyOptionValue),
            StrSubstNo(LegacyValueConversionMismatchErr, LegacyOptionValue, FieldNo, NewTableNo));
    end;
}
