/// <summary>
/// [season]
/// Upgrade codeunit for Season Type Enum migration.
/// </summary>
codeunit 5407860 "BET FN Season Upgrade Mgt"
{
    Subtype = Upgrade;
    Access = Internal;
    Permissions = tabledata "BET FN Season" = rm,
        tabledata Item = rm,
        tabledata "Purchase Line" = rm,
        tabledata "Purchase Line Archive" = rm,
        tabledata "Item Journal Line" = rm,
        tabledata "BET FN In Season Ctrlg Mtx" = rm,
        tabledata "BET FN Purchase Statistic Ent" = rm,
        tabledata "BET FN Fashion Statistic Entry" = rm;

    trigger OnUpgradePerCompany()
    begin
        if not UpgradeTag.HasUpgradeTag(GetSeasonTypeEnumUpgradeTag()) then begin
            MigrateSeasonTypeInSeasonTable();
            MigrateSeasonTypeInItemTable();
            MigrateSeasonTypeInPurchaseLineTable();
            MigrateSeasonTypeInPurchaseLineArchiveTable();
            MigrateSeasonTypeInItemJournalLineTable();
            MigrateSeasonTypeInInSeasonCtrlgMtx();
            MigrateSeasonTypeInInSeasonCtrlgMtxSeasonType();
            MigrateSeasonTypeInPurchaseStatisticEntTable();
            MigrateSeasonTypeInFashionStatisticEntryTable();
            UpgradeTag.SetUpgradeTag(GetSeasonTypeEnumUpgradeTag());
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure UpgradeTag_OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(GetSeasonTypeEnumUpgradeTag());
    end;

    internal procedure GetSeasonTypeEnumUpgradeTag(): Code[250]
    begin
        exit('BET-FN-SeasonTypeEnum-20260707');
    end;

    internal procedure MigrateSeasonTypeInSeasonTable()
    var
        Season: Record "BET FN Season";
        DataTransferCompleteYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferCompleteYear.SetTables(Database::"BET FN Season", Database::"BET FN Season");
        DataTransferCompleteYear.AddSourceFilter(Season.FieldNo("SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferCompleteYear.AddSourceFilter(Season.FieldNo("Season Type"), '=%1', Season."Season Type"::"Complete Year");
        DataTransferCompleteYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", Season.FieldNo("SeasonType"));
        DataTransferCompleteYear.CopyFields();

        DataTransferSummer.SetTables(Database::"BET FN Season", Database::"BET FN Season");
        DataTransferSummer.AddSourceFilter(Season.FieldNo("SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(Season.FieldNo("Season Type"), '=%1', Season."Season Type"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, Season.FieldNo("SeasonType"));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::"BET FN Season", Database::"BET FN Season");
        DataTransferWinter.AddSourceFilter(Season.FieldNo("SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(Season.FieldNo("Season Type"), '=%1', Season."Season Type"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, Season.FieldNo("SeasonType"));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    internal procedure MigrateSeasonTypeInItemTable()
    var
        Item: Record Item;
        DataTransferCompleteYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferCompleteYear.SetTables(Database::Item, Database::Item);
        DataTransferCompleteYear.AddSourceFilter(Item.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferCompleteYear.AddSourceFilter(Item.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferCompleteYear.AddSourceFilter(Item.FieldNo("BET FN Season Type"), '=%1', Item."BET FN Season Type"::"Complete Year");
        DataTransferCompleteYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", Item.FieldNo("BET FN SeasonType"));
        DataTransferCompleteYear.CopyFields();

        DataTransferSummer.SetTables(Database::Item, Database::Item);
        DataTransferSummer.AddSourceFilter(Item.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(Item.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferSummer.AddSourceFilter(Item.FieldNo("BET FN Season Type"), '=%1', Item."BET FN Season Type"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, Item.FieldNo("BET FN SeasonType"));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::Item, Database::Item);
        DataTransferWinter.AddSourceFilter(Item.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(Item.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferWinter.AddSourceFilter(Item.FieldNo("BET FN Season Type"), '=%1', Item."BET FN Season Type"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, Item.FieldNo("BET FN SeasonType"));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    internal procedure MigrateSeasonTypeInPurchaseLineTable()
    var
        PurchaseLine: Record "Purchase Line";
        DataTransferCompleteYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferCompleteYear.SetTables(Database::"Purchase Line", Database::"Purchase Line");
        DataTransferCompleteYear.AddSourceFilter(PurchaseLine.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferCompleteYear.AddSourceFilter(PurchaseLine.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferCompleteYear.AddSourceFilter(PurchaseLine.FieldNo("BET FN Season Type"), '=%1', PurchaseLine."BET FN Season Type"::"Complete Year");
        DataTransferCompleteYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", PurchaseLine.FieldNo("BET FN SeasonType"));
        DataTransferCompleteYear.CopyFields();

        DataTransferSummer.SetTables(Database::"Purchase Line", Database::"Purchase Line");
        DataTransferSummer.AddSourceFilter(PurchaseLine.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(PurchaseLine.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferSummer.AddSourceFilter(PurchaseLine.FieldNo("BET FN Season Type"), '=%1', PurchaseLine."BET FN Season Type"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, PurchaseLine.FieldNo("BET FN SeasonType"));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::"Purchase Line", Database::"Purchase Line");
        DataTransferWinter.AddSourceFilter(PurchaseLine.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(PurchaseLine.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferWinter.AddSourceFilter(PurchaseLine.FieldNo("BET FN Season Type"), '=%1', PurchaseLine."BET FN Season Type"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, PurchaseLine.FieldNo("BET FN SeasonType"));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    internal procedure MigrateSeasonTypeInPurchaseLineArchiveTable()
    var
        PurchaseLineArchive: Record "Purchase Line Archive";
        DataTransferCompleteYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferCompleteYear.SetTables(Database::"Purchase Line Archive", Database::"Purchase Line Archive");
        DataTransferCompleteYear.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferCompleteYear.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferCompleteYear.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN Season Type"), '=%1', PurchaseLineArchive."BET FN Season Type"::"Complete Year");
        DataTransferCompleteYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", PurchaseLineArchive.FieldNo("BET FN SeasonType"));
        DataTransferCompleteYear.CopyFields();

        DataTransferSummer.SetTables(Database::"Purchase Line Archive", Database::"Purchase Line Archive");
        DataTransferSummer.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferSummer.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN Season Type"), '=%1', PurchaseLineArchive."BET FN Season Type"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, PurchaseLineArchive.FieldNo("BET FN SeasonType"));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::"Purchase Line Archive", Database::"Purchase Line Archive");
        DataTransferWinter.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferWinter.AddSourceFilter(PurchaseLineArchive.FieldNo("BET FN Season Type"), '=%1', PurchaseLineArchive."BET FN Season Type"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, PurchaseLineArchive.FieldNo("BET FN SeasonType"));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    internal procedure MigrateSeasonTypeInItemJournalLineTable()
    var
        ItemJournalLine: Record "Item Journal Line";
        DataTransferCompleteYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferCompleteYear.SetTables(Database::"Item Journal Line", Database::"Item Journal Line");
        DataTransferCompleteYear.AddSourceFilter(ItemJournalLine.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferCompleteYear.AddSourceFilter(ItemJournalLine.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferCompleteYear.AddSourceFilter(ItemJournalLine.FieldNo("BET FN Season Type"), '=%1', ItemJournalLine."BET FN Season Type"::"Complete Year");
        DataTransferCompleteYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", ItemJournalLine.FieldNo("BET FN SeasonType"));
        DataTransferCompleteYear.CopyFields();

        DataTransferSummer.SetTables(Database::"Item Journal Line", Database::"Item Journal Line");
        DataTransferSummer.AddSourceFilter(ItemJournalLine.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(ItemJournalLine.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferSummer.AddSourceFilter(ItemJournalLine.FieldNo("BET FN Season Type"), '=%1', ItemJournalLine."BET FN Season Type"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, ItemJournalLine.FieldNo("BET FN SeasonType"));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::"Item Journal Line", Database::"Item Journal Line");
        DataTransferWinter.AddSourceFilter(ItemJournalLine.FieldNo("BET FN SeasonType"), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(ItemJournalLine.FieldNo("BET FN Season"), '<>%1', '');
        DataTransferWinter.AddSourceFilter(ItemJournalLine.FieldNo("BET FN Season Type"), '=%1', ItemJournalLine."BET FN Season Type"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, ItemJournalLine.FieldNo("BET FN SeasonType"));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    internal procedure MigrateSeasonTypeInInSeasonCtrlgMtxSeasonType()
    var
        InSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx";
        DataTransferCompleteYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferCompleteYear.SetTables(Database::"BET FN In Season Ctrlg Mtx", Database::"BET FN In Season Ctrlg Mtx");
        DataTransferCompleteYear.AddSourceFilter(InSeasonCtrlgMtx.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferCompleteYear.AddSourceFilter(InSeasonCtrlgMtx.FieldNo("Season Type"), '=%1', InSeasonCtrlgMtx."Season Type"::"Complete Year");
        DataTransferCompleteYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", InSeasonCtrlgMtx.FieldNo(SeasonType));
        DataTransferCompleteYear.CopyFields();

        DataTransferSummer.SetTables(Database::"BET FN In Season Ctrlg Mtx", Database::"BET FN In Season Ctrlg Mtx");
        DataTransferSummer.AddSourceFilter(InSeasonCtrlgMtx.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(InSeasonCtrlgMtx.FieldNo("Season Type"), '=%1', InSeasonCtrlgMtx."Season Type"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, InSeasonCtrlgMtx.FieldNo(SeasonType));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::"BET FN In Season Ctrlg Mtx", Database::"BET FN In Season Ctrlg Mtx");
        DataTransferWinter.AddSourceFilter(InSeasonCtrlgMtx.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(InSeasonCtrlgMtx.FieldNo("Season Type"), '=%1', InSeasonCtrlgMtx."Season Type"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, InSeasonCtrlgMtx.FieldNo(SeasonType));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    internal procedure MigrateSeasonTypeInPurchaseStatisticEntTable()
    var
        PurchaseStatisticEnt: Record "BET FN Purchase Statistic Ent";
        DataTransferCompleteYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferCompleteYear.SetTables(Database::"BET FN Purchase Statistic Ent", Database::"BET FN Purchase Statistic Ent");
        DataTransferCompleteYear.AddSourceFilter(PurchaseStatisticEnt.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferCompleteYear.AddSourceFilter(PurchaseStatisticEnt.FieldNo(Season), '<>%1', '');
        DataTransferCompleteYear.AddSourceFilter(PurchaseStatisticEnt.FieldNo("Season Type"), '=%1', PurchaseStatisticEnt."Season Type"::"Complete Year");
        DataTransferCompleteYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", PurchaseStatisticEnt.FieldNo(SeasonType));
        DataTransferCompleteYear.CopyFields();

        DataTransferSummer.SetTables(Database::"BET FN Purchase Statistic Ent", Database::"BET FN Purchase Statistic Ent");
        DataTransferSummer.AddSourceFilter(PurchaseStatisticEnt.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(PurchaseStatisticEnt.FieldNo(Season), '<>%1', '');
        DataTransferSummer.AddSourceFilter(PurchaseStatisticEnt.FieldNo("Season Type"), '=%1', PurchaseStatisticEnt."Season Type"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, PurchaseStatisticEnt.FieldNo(SeasonType));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::"BET FN Purchase Statistic Ent", Database::"BET FN Purchase Statistic Ent");
        DataTransferWinter.AddSourceFilter(PurchaseStatisticEnt.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(PurchaseStatisticEnt.FieldNo(Season), '<>%1', '');
        DataTransferWinter.AddSourceFilter(PurchaseStatisticEnt.FieldNo("Season Type"), '=%1', PurchaseStatisticEnt."Season Type"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, PurchaseStatisticEnt.FieldNo(SeasonType));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    internal procedure MigrateSeasonTypeInFashionStatisticEntryTable()
    var
        FashionStatisticEntry: Record "BET FN Fashion Statistic Entry";
        DataTransferCompleteYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferCompleteYear.SetTables(Database::"BET FN Fashion Statistic Entry", Database::"BET FN Fashion Statistic Entry");
        DataTransferCompleteYear.AddSourceFilter(FashionStatisticEntry.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferCompleteYear.AddSourceFilter(FashionStatisticEntry.FieldNo(Season), '<>%1', '');
        DataTransferCompleteYear.AddSourceFilter(FashionStatisticEntry.FieldNo("Season Type"), '=%1', FashionStatisticEntry."Season Type"::"Complete Year");
        DataTransferCompleteYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", FashionStatisticEntry.FieldNo(SeasonType));
        DataTransferCompleteYear.CopyFields();

        DataTransferSummer.SetTables(Database::"BET FN Fashion Statistic Entry", Database::"BET FN Fashion Statistic Entry");
        DataTransferSummer.AddSourceFilter(FashionStatisticEntry.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(FashionStatisticEntry.FieldNo(Season), '<>%1', '');
        DataTransferSummer.AddSourceFilter(FashionStatisticEntry.FieldNo("Season Type"), '=%1', FashionStatisticEntry."Season Type"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, FashionStatisticEntry.FieldNo(SeasonType));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::"BET FN Fashion Statistic Entry", Database::"BET FN Fashion Statistic Entry");
        DataTransferWinter.AddSourceFilter(FashionStatisticEntry.FieldNo(SeasonType), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(FashionStatisticEntry.FieldNo(Season), '<>%1', '');
        DataTransferWinter.AddSourceFilter(FashionStatisticEntry.FieldNo("Season Type"), '=%1', FashionStatisticEntry."Season Type"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, FashionStatisticEntry.FieldNo(SeasonType));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    internal procedure MigrateSeasonTypeInInSeasonCtrlgMtx()
    var
        InSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx";
        DataTransferAllYear: DataTransfer;
        DataTransferSummer: DataTransfer;
        DataTransferWinter: DataTransfer;
    begin
#pragma warning disable AL0432
        DataTransferAllYear.SetTables(Database::"BET FN In Season Ctrlg Mtx", Database::"BET FN In Season Ctrlg Mtx");
        DataTransferAllYear.AddSourceFilter(InSeasonCtrlgMtx.FieldNo(SeasonTypeFilter), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferAllYear.AddSourceFilter(InSeasonCtrlgMtx.FieldNo("Season Type Filter"), '=%1', InSeasonCtrlgMtx."Season Type Filter"::"All Year");
        DataTransferAllYear.AddConstantValue(Enum::"BET FN Season Type"::"All Year", InSeasonCtrlgMtx.FieldNo(SeasonTypeFilter));
        DataTransferAllYear.CopyFields();

        DataTransferSummer.SetTables(Database::"BET FN In Season Ctrlg Mtx", Database::"BET FN In Season Ctrlg Mtx");
        DataTransferSummer.AddSourceFilter(InSeasonCtrlgMtx.FieldNo(SeasonTypeFilter), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferSummer.AddSourceFilter(InSeasonCtrlgMtx.FieldNo("Season Type Filter"), '=%1', InSeasonCtrlgMtx."Season Type Filter"::Summer);
        DataTransferSummer.AddConstantValue(Enum::"BET FN Season Type"::Summer, InSeasonCtrlgMtx.FieldNo(SeasonTypeFilter));
        DataTransferSummer.CopyFields();

        DataTransferWinter.SetTables(Database::"BET FN In Season Ctrlg Mtx", Database::"BET FN In Season Ctrlg Mtx");
        DataTransferWinter.AddSourceFilter(InSeasonCtrlgMtx.FieldNo(SeasonTypeFilter), '=%1', Enum::"BET FN Season Type"::" ");
        DataTransferWinter.AddSourceFilter(InSeasonCtrlgMtx.FieldNo("Season Type Filter"), '=%1', InSeasonCtrlgMtx."Season Type Filter"::Winter);
        DataTransferWinter.AddConstantValue(Enum::"BET FN Season Type"::Winter, InSeasonCtrlgMtx.FieldNo(SeasonTypeFilter));
        DataTransferWinter.CopyFields();
#pragma warning restore AL0432
    end;

    var
        UpgradeTag: Codeunit "Upgrade Tag";
}
