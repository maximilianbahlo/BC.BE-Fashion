namespace BeTerna.Fashion.Inventory.ItemCorrection;

using BeTerna.Core.FeatureKey;

codeunit 5594267 "Use Item Correction" implements "I Register Feature Key", "I Feature Key Data Upgrade"
#pragma warning disable AL0432
{
    Access = Internal;
    Permissions = tabledata "Feature Key" = i,
        tabledata "Item Correction Entry" = rimd,
        tabledata "BET FN Correction Entry Item" = rimd;

    procedure RegisterFeatureKey(): Record "Feature Key"
    var
        FeatureKey: Record "Feature Key";
        FunctionTok: Label 'Item Correction (Fashion).', MaxLength = 250, Locked = true;
        LinkTok: Label 'https://github.com/BE-terna-OneBC/BC.BE-Fashion/pull/4623', Locked = true;
    begin
        FeatureKey.Init();
        FeatureKey.Validate("Feature Key", Enum::"Feature Key"::"BET FN Item Correction");
        FeatureKey.Validate(Function, FunctionTok);
        FeatureKey.Validate(Status, FeatureKey.Status::Disabled);
        FeatureKey.Validate("Learn More Link", LinkTok);
        FeatureKey.Validate("Require Data Upgrade", true);
        FeatureKey.Validate("Rollback Allowed", true);
        FeatureKey.Validate("Mandatory At", 20271231D);
        FeatureKey.SetModuleInfo();
        FeatureKey.Insert(true);
        exit(FeatureKey);
    end;

    procedure CheckUpgradeConditions(): Boolean
    var
        LegacyCorrectionEntryItem: Record "BET FN Correction Entry Item";
    begin
        LegacyCorrectionEntryItem.SetCurrentKey("Item No.", "Correction Done");
        LegacyCorrectionEntryItem.SetRange("Correction Done", false);
        exit(LegacyCorrectionEntryItem.IsEmpty());
    end;

    procedure CheckRollbackConditions(): Boolean
    var
        ItemCorrectionEntry: Record "Item Correction Entry";
    begin
        ItemCorrectionEntry.SetCurrentKey("Item No.", "Correction Done");
        ItemCorrectionEntry.SetRange("Correction Done", false);
        exit(ItemCorrectionEntry.IsEmpty());
    end;

    procedure UpgradeData(): Boolean
    begin
        MigrateLegacyToNew();
        exit(true);
    end;

    procedure RollbackData(): Boolean
    begin
        MigrateNewToLegacy();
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
    begin
        exit(0);
    end;

    procedure GetUpgradeDescription(): Text
    var
        DescriptionLbl: Label 'Activates the Item Correction app and migrates processed correction entries between legacy and new tables.';
    begin
        exit(DescriptionLbl);
    end;

    local procedure MigrateLegacyToNew()
    var
        LegacyCorrectionEntryItem: Record "BET FN Correction Entry Item";
        ItemCorrectionEntry: Record "Item Correction Entry";
    begin
        if not LegacyCorrectionEntryItem.FindSet() then
            exit;

        repeat
            UpsertNewFromLegacy(LegacyCorrectionEntryItem, ItemCorrectionEntry);
        until LegacyCorrectionEntryItem.Next() = 0;
    end;

    local procedure MigrateNewToLegacy()
    var
        LegacyCorrectionEntryItem: Record "BET FN Correction Entry Item";
        ItemCorrectionEntry: Record "Item Correction Entry";
    begin
        if not ItemCorrectionEntry.FindSet() then
            exit;

        repeat
            UpsertLegacyFromNew(ItemCorrectionEntry, LegacyCorrectionEntryItem);
        until ItemCorrectionEntry.Next() = 0;
    end;

    local procedure UpsertNewFromLegacy(LegacyCorrectionEntryItem: Record "BET FN Correction Entry Item"; var ItemCorrectionEntry: Record "Item Correction Entry")
    begin
        ItemCorrectionEntry.Reset();
        ItemCorrectionEntry.SetRange("Entry No.", LegacyCorrectionEntryItem."Entry No.");

        if ItemCorrectionEntry.FindFirst() then begin
            CopyLegacyToNew(LegacyCorrectionEntryItem, ItemCorrectionEntry);
            ItemCorrectionEntry.Modify(false);
        end else begin
            ItemCorrectionEntry.Init();
            CopyLegacyToNew(LegacyCorrectionEntryItem, ItemCorrectionEntry);
            ItemCorrectionEntry.Insert(false);
        end;
    end;

    local procedure UpsertLegacyFromNew(ItemCorrectionEntry: Record "Item Correction Entry"; var LegacyCorrectionEntryItem: Record "BET FN Correction Entry Item")
    begin
        LegacyCorrectionEntryItem.Reset();
        LegacyCorrectionEntryItem.SetRange("Entry No.", ItemCorrectionEntry."Entry No.");

        if LegacyCorrectionEntryItem.FindFirst() then begin
            CopyNewToLegacy(ItemCorrectionEntry, LegacyCorrectionEntryItem);
            LegacyCorrectionEntryItem.Modify(false);
        end else begin
            LegacyCorrectionEntryItem.Init();
            CopyNewToLegacy(ItemCorrectionEntry, LegacyCorrectionEntryItem);
            LegacyCorrectionEntryItem.Insert(false);
        end;
    end;

    local procedure CopyLegacyToNew(LegacyCorrectionEntryItem: Record "BET FN Correction Entry Item"; var ItemCorrectionEntry: Record "Item Correction Entry")
    begin
        ItemCorrectionEntry.Validate("Entry No.", LegacyCorrectionEntryItem."Entry No.");
        ItemCorrectionEntry.Validate("Item No.", LegacyCorrectionEntryItem."Item No.");
        ItemCorrectionEntry.Validate("Change Field", LegacyCorrectionEntryItem."Change Field");
        ItemCorrectionEntry.Validate("Old Value", LegacyCorrectionEntryItem."Old Value");
        ItemCorrectionEntry.Validate("New Value", LegacyCorrectionEntryItem."New Value");
        ItemCorrectionEntry.Validate("Variant Code", LegacyCorrectionEntryItem."Variant Code");
        ItemCorrectionEntry.Validate("Correction Done", LegacyCorrectionEntryItem."Correction Done");
        ItemCorrectionEntry.Validate("Correction Done From User", LegacyCorrectionEntryItem."Corrcetion Done From User");
        ItemCorrectionEntry.Validate("Correction Done Date", LegacyCorrectionEntryItem."Corrcetion Done Date");
        ItemCorrectionEntry.Validate("Correction Done Time", LegacyCorrectionEntryItem."Corrcetion Done Time");
        ItemCorrectionEntry.Validate("Description", LegacyCorrectionEntryItem.Description);
    end;

    local procedure CopyNewToLegacy(ItemCorrectionEntry: Record "Item Correction Entry"; var LegacyCorrectionEntryItem: Record "BET FN Correction Entry Item")
    begin
        LegacyCorrectionEntryItem.Validate("Entry No.", ItemCorrectionEntry."Entry No.");
        LegacyCorrectionEntryItem.Validate("Item No.", ItemCorrectionEntry."Item No.");
        LegacyCorrectionEntryItem.Validate("Change Field", ItemCorrectionEntry."Change Field");
        LegacyCorrectionEntryItem.Validate("Old Value", ItemCorrectionEntry."Old Value");
        LegacyCorrectionEntryItem.Validate("New Value", ItemCorrectionEntry."New Value");
        LegacyCorrectionEntryItem.Validate("Variant Code", ItemCorrectionEntry."Variant Code");
        LegacyCorrectionEntryItem.Validate("Correction Done", ItemCorrectionEntry."Correction Done");
        LegacyCorrectionEntryItem.Validate("Corrcetion Done From User", ItemCorrectionEntry."Correction Done From User");
        LegacyCorrectionEntryItem.Validate("Corrcetion Done Date", ItemCorrectionEntry."Correction Done Date");
        LegacyCorrectionEntryItem.Validate("Corrcetion Done Time", ItemCorrectionEntry."Correction Done Time");
        LegacyCorrectionEntryItem.Validate("Description", ItemCorrectionEntry.Description);
    end;
}
#pragma warning restore AL0432


