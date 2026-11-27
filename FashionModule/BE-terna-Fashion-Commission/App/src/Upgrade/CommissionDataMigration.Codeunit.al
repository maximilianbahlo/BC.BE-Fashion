namespace BeTerna.Fashion.Commission.Upgrade;

using Microsoft.Inventory.Ledger;
using Microsoft.Sales.History;
using System.Reflection;
using System.Upgrade;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Ledger;

#pragma warning disable AL0432 // Reads the obsolete BE-terna Fashion commission tables to copy their data into this app.
/// <summary>
/// [commission]
/// Copies the data of the obsolete BE-terna Fashion commission tables ("BET FN ...") into the tables of this app.
/// The tables are not moved (different IDs and names), so the data is copied once per company.
/// DataTransfer is only allowed while an install or upgrade is running, so this codeunit must only be called
/// from "Commission Install" and "Commission Upgrade" (via "Commission Line Mgr Upgrade").
/// Fields are matched by field number. Normal fields of the same type are copied 1:1; option fields that became
/// Enum "Item Ledger Document Type" are converted value by value because the ordinal values differ.
/// </summary>
codeunit 5595068 CommissionDataMigration
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Commission" = r,
        tabledata "BET FN Commission Calcu Hdr" = r,
        tabledata "BET FN Commission Calcu Ln" = r,
        tabledata "BET FN Commission Entry" = r,
        tabledata "BET FN Commission Line 2" = r,
        tabledata "BET FN Commission Setup" = r,
        tabledata "BET FN Document Comm Ln Arch" = r,
        tabledata "BET FN Document Commission Ln" = r,
        tabledata "BET FN Posted Document Comm Ln" = r,
        tabledata Commission = rim,
        tabledata CommissionCalculationHeader = rim,
        tabledata CommissionCalculationLine = rim,
        tabledata CommissionEntry = rim,
        tabledata CommissionLine = rim,
        tabledata CommissionSetup = rim,
        tabledata DocumentCommissionLnArch = rim,
        tabledata DocumentCommissionLine = rim,
        tabledata PostedDocCommissionLine = rim,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Invoice Header" = r;

    var
        AmbiguousRateErr: Label 'More than one unrestricted general commission rate matches legacy commission %1, minimum amount %2, and maximum discount %3. Resolve the duplicate rates before upgrading.', Comment = '%1 = commission code, %2 = minimum amount, %3 = maximum discount';

    /// <summary>
    /// Copies all legacy commission tables into the tables of this app. Runs only once per company.
    /// Empty destination tables are filled with DataTransfer. If a destination table already contains data
    /// (e.g. a test or development company), only the missing records are inserted record by record.
    /// </summary>
    internal procedure MigrateLegacyData()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
        TableMapping: Dictionary of [Integer, Integer];
        LegacyTableNo: Integer;
    begin
        if UpgradeTag.HasUpgradeTag(GetLegacyDataMigrationTag()) then
            exit;

        GetTableMapping(TableMapping);
        foreach LegacyTableNo in TableMapping.Keys() do
            CopyLegacyTable(LegacyTableNo, TableMapping.Get(LegacyTableNo));

        UpgradeTag.SetUpgradeTag(GetLegacyDataMigrationTag());
    end;

    /// <summary>
    /// Returns true if the company has used the legacy commission functionality of BE-terna Fashion.
    /// The legacy setup table is ignored: BE-terna Fashion creates its record on install in every company.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    internal procedure HasLegacyCommissionData(): Boolean
    var
        TableMapping: Dictionary of [Integer, Integer];
        LegacyTableNo: Integer;
    begin
        GetTableMapping(TableMapping);
        foreach LegacyTableNo in TableMapping.Keys() do
            if LegacyTableNo <> Database::"BET FN Commission Setup" then
                if not IsTableEmpty(LegacyTableNo) then
                    exit(true);
        exit(false);
    end;

    /// <summary>
    /// Returns the legacy table numbers (key) and the table numbers of this app they are copied to (value).
    /// </summary>
    /// <param name="TableMapping">VAR Dictionary of [Integer, Integer].</param>
    internal procedure GetTableMapping(var TableMapping: Dictionary of [Integer, Integer])
    begin
        Clear(TableMapping);
        TableMapping.Add(Database::"BET FN Commission Setup", Database::CommissionSetup);
        TableMapping.Add(Database::"BET FN Commission", Database::Commission);
        TableMapping.Add(Database::"BET FN Commission Line 2", Database::CommissionLine);
        TableMapping.Add(Database::"BET FN Document Commission Ln", Database::DocumentCommissionLine);
        TableMapping.Add(Database::"BET FN Document Comm Ln Arch", Database::DocumentCommissionLnArch);
        TableMapping.Add(Database::"BET FN Posted Document Comm Ln", Database::PostedDocCommissionLine);
        TableMapping.Add(Database::"BET FN Commission Calcu Hdr", Database::CommissionCalculationHeader);
        TableMapping.Add(Database::"BET FN Commission Calcu Ln", Database::CommissionCalculationLine);
        TableMapping.Add(Database::"BET FN Commission Entry", Database::CommissionEntry);
    end;

    /// <summary>
    /// Returns the numbers of the fields that are copied 1:1 from the legacy table to the new table:
    /// normal, not removed fields that exist with the same number and type in both tables.
    /// Fields that need a value conversion are excluded (see IsConvertedField).
    /// </summary>
    /// <param name="LegacyTableNo">Integer.</param>
    /// <param name="NewTableNo">Integer.</param>
    /// <param name="FieldNos">VAR List of [Integer].</param>
    internal procedure GetFieldMapping(LegacyTableNo: Integer; NewTableNo: Integer; var FieldNos: List of [Integer])
    var
        LegacyField: Record Field;
    begin
        Clear(FieldNos);
        FilterCopyableFields(LegacyField, LegacyTableNo);
        LegacyField.SetLoadFields("No.", Type);
        if LegacyField.FindSet() then
            repeat
                if IsCopiedField(LegacyField, NewTableNo) then
                    FieldNos.Add(LegacyField."No.");
            until LegacyField.Next() = 0;
    end;

    local procedure IsCopiedField(LegacyField: Record Field; NewTableNo: Integer): Boolean
    var
        NewField: Record Field;
    begin
        if IsConvertedField(NewTableNo, LegacyField."No.") then
            exit(false);
        NewField.SetLoadFields(Class, ObsoleteState, Type);
        if not NewField.Get(NewTableNo, LegacyField."No.") then
            exit(false);
        exit(
            (NewField.Class = NewField.Class::Normal) and
            (NewField.ObsoleteState <> NewField.ObsoleteState::Removed) and
            (NewField.Type = LegacyField.Type));
    end;

    /// <summary>
    /// Sets the filters for the fields of a table that hold data that can be copied.
    /// </summary>
    /// <param name="Field">VAR Record Field.</param>
    /// <param name="TableNo">Integer.</param>
    internal procedure FilterCopyableFields(var Field: Record Field; TableNo: Integer)
    begin
        Field.Reset();
        Field.SetRange(TableNo, TableNo);
        // System fields (SystemId, SystemCreatedAt, ...) are maintained by the platform.
        Field.SetRange("No.", 1, 1999999999);
        Field.SetRange(Class, Field.Class::Normal);
        Field.SetFilter(ObsoleteState, '<>%1', Field.ObsoleteState::Removed);
    end;

    /// <summary>
    /// Returns true for the option fields that became Enum "Item Ledger Document Type" and are therefore converted
    /// value by value instead of being copied 1:1.
    /// </summary>
    /// <param name="NewTableNo">Integer.</param>
    /// <param name="FieldNo">Integer.</param>
    /// <returns>Return value of type Boolean.</returns>
    internal procedure IsConvertedField(NewTableNo: Integer; FieldNo: Integer): Boolean
    var
        ConvertedFieldNos: List of [Integer];
    begin
        GetConvertedFieldNos(NewTableNo, ConvertedFieldNos);
        exit(ConvertedFieldNos.Contains(FieldNo));
    end;

    /// <summary>
    /// Converts a legacy option value of a converted field to the matching value of Enum "Item Ledger Document Type".
    /// </summary>
    /// <param name="NewTableNo">Integer.</param>
    /// <param name="FieldNo">Integer.</param>
    /// <param name="LegacyOptionValue">Integer.</param>
    /// <returns>Return value of type Enum "Item Ledger Document Type".</returns>
    internal procedure ConvertDocumentType(NewTableNo: Integer; FieldNo: Integer; LegacyOptionValue: Integer): Enum "Item Ledger Document Type"
    begin
        if IsAppliesToDocumentTypeField(NewTableNo, FieldNo) then
            // Legacy OptionMembers = " ","Purchase Invoice","Sales Credit Memo","Purchase Credit Memo","Sales Invoice"
            exit(SelectDocumentType(
                LegacyOptionValue,
                "Item Ledger Document Type"::"Purchase Invoice",
                "Item Ledger Document Type"::"Sales Credit Memo",
                "Item Ledger Document Type"::"Purchase Credit Memo",
                "Item Ledger Document Type"::"Sales Invoice"));

        // Legacy OptionMembers = ,"Sales Invoice","Sales Credit Memo","Purchase Invoice","Purchase Credit Memo"
        exit(SelectDocumentType(
            LegacyOptionValue,
            "Item Ledger Document Type"::"Sales Invoice",
            "Item Ledger Document Type"::"Sales Credit Memo",
            "Item Ledger Document Type"::"Purchase Invoice",
            "Item Ledger Document Type"::"Purchase Credit Memo"));
    end;

    local procedure SelectDocumentType(LegacyOptionValue: Integer; Option1: Enum "Item Ledger Document Type"; Option2: Enum "Item Ledger Document Type"; Option3: Enum "Item Ledger Document Type"; Option4: Enum "Item Ledger Document Type"): Enum "Item Ledger Document Type"
    begin
        case LegacyOptionValue of
            1:
                exit(Option1);
            2:
                exit(Option2);
            3:
                exit(Option3);
            4:
                exit(Option4);
        end;
        exit("Item Ledger Document Type"::" ");
    end;

    local procedure CopyLegacyTable(LegacyTableNo: Integer; NewTableNo: Integer)
    var
        DataTransfer: DataTransfer;
        FieldNos: List of [Integer];
        FieldNo: Integer;
    begin
        if LegacyTableNo = Database::"BET FN Commission Line 2" then begin
            CopyLegacyCommissionLines();
            exit;
        end;

        if IsTableEmpty(LegacyTableNo) then
            exit;

        GetFieldMapping(LegacyTableNo, NewTableNo, FieldNos);
        if not IsTableEmpty(NewTableNo) then begin
            // DataTransfer.CopyRows fails on duplicate primary keys.
            CopyMissingRecords(LegacyTableNo, NewTableNo, FieldNos);
            exit;
        end;

        DataTransfer.SetTables(LegacyTableNo, NewTableNo);
        foreach FieldNo in FieldNos do
            DataTransfer.AddFieldValue(FieldNo, FieldNo);
        DataTransfer.CopyRows();

        ConvertDocumentTypeFields(LegacyTableNo, NewTableNo);
    end;

    internal procedure CopyLegacyCommissionLines()
    var
        LegacyLine: Record "BET FN Commission Line 2";
        CommissionLine: Record CommissionLine;
        MatchingLine: Record CommissionLine;
    begin
        CommissionLine.ReadIsolation(IsolationLevel::UpdLock);
        LegacyLine.SetLoadFields("Commission Code", "Minimum Amount (Document)", "Maximum Line Discount %", "Commission %");
        if LegacyLine.FindSet() then
            repeat
                MatchingLine.Reset();
                MatchingLine.SetCurrentKey("Commission Code", "Minimum Amount (Document)", "Maximum Line Discount Rate");
                MatchingLine.SetRange("Commission Code", LegacyLine."Commission Code");
                MatchingLine.SetRange("Minimum Amount (Document)", LegacyLine."Minimum Amount (Document)");
                MatchingLine.SetRange("Maximum Line Discount Rate", LegacyLine."Maximum Line Discount %");
                MatchingLine.SetRange("Customer No.", '');
                MatchingLine.SetRange("Start Date", 0D);
                MatchingLine.SetRange("End Date", 0D);
                if MatchingLine.Count() > 1 then
                    Error(AmbiguousRateErr, LegacyLine."Commission Code", LegacyLine."Minimum Amount (Document)", LegacyLine."Maximum Line Discount %");
                if MatchingLine.IsEmpty() then begin
                    CommissionLine.Init();
#pragma warning disable PC0037
                    CommissionLine."Commission Code" := LegacyLine."Commission Code";
                    CommissionLine."Line No." := GetNextCommissionLineNo(LegacyLine."Commission Code");
                    CommissionLine."Minimum Amount (Document)" := LegacyLine."Minimum Amount (Document)";
                    CommissionLine."Maximum Line Discount Rate" := LegacyLine."Maximum Line Discount %";
                    CommissionLine."Commission Rate" := LegacyLine."Commission %";
#pragma warning restore PC0037
                    CommissionLine.CheckValidity();
                    CommissionLine.Insert(false);
                end;
            until LegacyLine.Next() = 0;
    end;

    internal procedure UpgradeRateLineNumbers()
    var
        CommissionLine: Record CommissionLine;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(GetRateLineNumbersTag()) then
            exit;
        CommissionLine.ReadIsolation(IsolationLevel::UpdLock);
        CommissionLine.SetRange("Line No.", 0);
        while CommissionLine.FindFirst() do
            CommissionLine.Rename(CommissionLine."Commission Code", GetNextCommissionLineNo(CommissionLine."Commission Code"));
        UpgradeTag.SetUpgradeTag(GetRateLineNumbersTag());
    end;

    internal procedure UpgradeEntryDocumentDates()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(GetEntryDocumentDatesTag()) then
            exit;

        BackfillEntryDocumentDates();
        UpgradeTag.SetUpgradeTag(GetEntryDocumentDatesTag());
    end;

    internal procedure BackfillEntryDocumentDates()
    var
        CommissionEntry: Record CommissionEntry;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        DocumentDate: Date;
    begin
        SalesInvoiceHeader.SetLoadFields("Document Date");
        SalesCrMemoHeader.SetLoadFields("Document Date");
        CommissionEntry.SetLoadFields("Document Type", "Document No.", "Document Date");
        CommissionEntry.SetFilter("Document Type", '%1|%2', CommissionEntry."Document Type"::"Sales Invoice", CommissionEntry."Document Type"::"Sales Credit Memo");
        CommissionEntry.SetRange("Document Date", 0D);
        if CommissionEntry.FindSet(true) then
            repeat
                DocumentDate := this.GetEntryDocumentDate(CommissionEntry, SalesInvoiceHeader, SalesCrMemoHeader);
                if DocumentDate <> 0D then begin
#pragma warning disable PC0037
                    CommissionEntry."Document Date" := DocumentDate;
#pragma warning restore PC0037
                    CommissionEntry.Modify(false);
                end;
            until CommissionEntry.Next() = 0;
    end;

    local procedure GetEntryDocumentDate(CommissionEntry: Record CommissionEntry; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"): Date
    begin
        case CommissionEntry."Document Type" of
            CommissionEntry."Document Type"::"Sales Invoice":
                if SalesInvoiceHeader.Get(CommissionEntry."Document No.") then
                    exit(SalesInvoiceHeader."Document Date");
            CommissionEntry."Document Type"::"Sales Credit Memo":
                if SalesCrMemoHeader.Get(CommissionEntry."Document No.") then
                    exit(SalesCrMemoHeader."Document Date");
        end;
        exit(0D);
    end;

    internal procedure GetEntryDocumentDatesTag(): Code[250]
    begin
        exit('BeFashion-Commission-EntryDocumentDates-29.0-20261110');
    end;

    local procedure GetNextCommissionLineNo(CommissionCode: Code[20]): Integer
    var
        CommissionLine: Record CommissionLine;
    begin
        CommissionLine.SetRange("Commission Code", CommissionCode);
        CommissionLine.SetFilter("Line No.", '>%1', 0);
        CommissionLine.SetLoadFields("Line No.");
        if CommissionLine.FindLast() then
            exit(CommissionLine."Line No." + 10000);
        exit(10000);
    end;

    internal procedure GetRateLineNumbersTag(): Code[250]
    begin
        exit('BeFashion-Commission-RateLineNumbers-29.0-20261110');
    end;

    local procedure CopyMissingRecords(LegacyTableNo: Integer; NewTableNo: Integer; FieldNos: List of [Integer])
    var
        LegacyRecordRef: RecordRef;
        NewRecordRef: RecordRef;
        ExistingRecordRef: RecordRef;
        ConvertedFieldNos: List of [Integer];
        FieldNo: Integer;
    begin
        GetConvertedFieldNos(NewTableNo, ConvertedFieldNos);
        LegacyRecordRef.Open(LegacyTableNo);
        foreach FieldNo in FieldNos do
            LegacyRecordRef.AddLoadFields(FieldNo);
        foreach FieldNo in ConvertedFieldNos do
            LegacyRecordRef.AddLoadFields(FieldNo);
        NewRecordRef.Open(NewTableNo);
#pragma warning disable PC0030 // The load fields are added with AddLoadFields above.
        if LegacyRecordRef.FindSet() then
#pragma warning restore PC0030
            repeat
                TransferFieldValues(LegacyRecordRef, NewRecordRef, FieldNos, ConvertedFieldNos);
                ExistingRecordRef := NewRecordRef.Duplicate();
                ExistingRecordRef.SetRecFilter();
                if ExistingRecordRef.IsEmpty() then
                    NewRecordRef.Insert(false);
            until LegacyRecordRef.Next() = 0;
        LegacyRecordRef.Close();
        NewRecordRef.Close();
    end;

    local procedure TransferFieldValues(var LegacyRecordRef: RecordRef; var NewRecordRef: RecordRef; FieldNos: List of [Integer]; ConvertedFieldNos: List of [Integer])
    var
        FieldNo: Integer;
        LegacyOptionValue: Integer;
    begin
        NewRecordRef.Init();
        foreach FieldNo in FieldNos do
            NewRecordRef.Field(FieldNo).Value(LegacyRecordRef.Field(FieldNo).Value());
        foreach FieldNo in ConvertedFieldNos do begin
            LegacyOptionValue := LegacyRecordRef.Field(FieldNo).Value();
            NewRecordRef.Field(FieldNo).Value(ConvertDocumentType(NewRecordRef.Number(), FieldNo, LegacyOptionValue));
        end;
    end;

    local procedure ConvertDocumentTypeFields(LegacyTableNo: Integer; NewTableNo: Integer)
    var
        ConvertedFieldNos: List of [Integer];
        FieldNo: Integer;
        LegacyOptionValue: Integer;
    begin
        GetConvertedFieldNos(NewTableNo, ConvertedFieldNos);
        foreach FieldNo in ConvertedFieldNos do
            for LegacyOptionValue := 1 to 4 do
                CopyConvertedValue(LegacyTableNo, NewTableNo, FieldNo, LegacyOptionValue);
    end;

    local procedure CopyConvertedValue(LegacyTableNo: Integer; NewTableNo: Integer; FieldNo: Integer; LegacyOptionValue: Integer)
    var
        DataTransfer: DataTransfer;
        PrimaryKeyFieldNos: List of [Integer];
        PrimaryKeyFieldNo: Integer;
    begin
        // Both tables use the same field numbers, so the rows are joined on the primary key fields of the new table.
        GetPrimaryKeyFieldNos(NewTableNo, PrimaryKeyFieldNos);
        DataTransfer.SetTables(LegacyTableNo, NewTableNo);
        foreach PrimaryKeyFieldNo in PrimaryKeyFieldNos do
            DataTransfer.AddJoin(PrimaryKeyFieldNo, PrimaryKeyFieldNo);
        DataTransfer.AddSourceFilter(FieldNo, '=%1', LegacyOptionValue);
        DataTransfer.AddConstantValue(ConvertDocumentType(NewTableNo, FieldNo, LegacyOptionValue), FieldNo);
        DataTransfer.CopyFields();
    end;

    local procedure GetConvertedFieldNos(NewTableNo: Integer; var ConvertedFieldNos: List of [Integer])
    var
        CommissionCalculationHeader: Record CommissionCalculationHeader;
        CommissionCalculationLine: Record CommissionCalculationLine;
        CommissionEntry: Record CommissionEntry;
    begin
        Clear(ConvertedFieldNos);
        case NewTableNo of
            Database::CommissionEntry:
                ConvertedFieldNos.Add(CommissionEntry.FieldNo("Document Type"));
            Database::CommissionCalculationHeader:
                ConvertedFieldNos.Add(CommissionCalculationHeader.FieldNo("Applies to Document Type"));
            Database::CommissionCalculationLine:
                begin
                    ConvertedFieldNos.Add(CommissionCalculationLine.FieldNo("Source Document Type"));
                    ConvertedFieldNos.Add(CommissionCalculationLine.FieldNo("Applies to Document Type"));
                end;
        end;
    end;

    local procedure IsAppliesToDocumentTypeField(NewTableNo: Integer; FieldNo: Integer): Boolean
    var
        CommissionCalculationHeader: Record CommissionCalculationHeader;
        CommissionCalculationLine: Record CommissionCalculationLine;
    begin
        case NewTableNo of
            Database::CommissionCalculationHeader:
                exit(FieldNo = CommissionCalculationHeader.FieldNo("Applies to Document Type"));
            Database::CommissionCalculationLine:
                exit(FieldNo = CommissionCalculationLine.FieldNo("Applies to Document Type"));
        end;
        exit(false);
    end;

    local procedure GetPrimaryKeyFieldNos(TableNo: Integer; var PrimaryKeyFieldNos: List of [Integer])
    var
        RecordRef: RecordRef;
        KeyRef: KeyRef;
        FieldIndex: Integer;
    begin
        Clear(PrimaryKeyFieldNos);
        RecordRef.Open(TableNo);
        KeyRef := RecordRef.KeyIndex(1);
        for FieldIndex := 1 to KeyRef.FieldCount() do
            PrimaryKeyFieldNos.Add(KeyRef.FieldIndex(FieldIndex).Number());
        RecordRef.Close();
    end;

    local procedure IsTableEmpty(TableNo: Integer): Boolean
    var
        RecordRef: RecordRef;
        TableIsEmpty: Boolean;
    begin
        RecordRef.Open(TableNo);
        TableIsEmpty := RecordRef.IsEmpty();
        RecordRef.Close();
        exit(TableIsEmpty);
    end;

    internal procedure GetLegacyDataMigrationTag(): Code[250]
    begin
        exit('BeFashion-Commission-LegacyDataMigration-29.0-20261110');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure "Upgrade Tag_OnGetPerCompanyUpgradeTags"(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(GetLegacyDataMigrationTag());
        PerCompanyUpgradeTags.Add(GetRateLineNumbersTag());
        PerCompanyUpgradeTags.Add(GetEntryDocumentDatesTag());
    end;
}
#pragma warning restore AL0432
