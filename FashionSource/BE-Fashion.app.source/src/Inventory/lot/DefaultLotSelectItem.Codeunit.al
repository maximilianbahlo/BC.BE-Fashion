namespace BeTerna.Fashion.Inventory.Lot;

using BeTerna.Fashion.Inventory.Lot.Document;
using Microsoft.Inventory.Item;
using Microsoft.Utilities;

codeunit 5232694 "Default Lot Select Item" implements "I Default Lot Select"
{
    Access = Public;
    Permissions = tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Default Lot Header" = ri,
    tabledata "Item" = r;

    /// <summary>
    /// Collects and shows the default lots for the given variant record.
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <param name="CollectedDefaultLotHeaders"></param>
    internal procedure ShowDefaultLots(VariantRecord: Variant; var CollectedDefaultLotHeaders: Record "Default Lot Header")
    var
        TempDefaultLotHeader: Record "Default Lot Header" temporary;
        PageManagement: Codeunit "Page Management";
    begin
        GetDefaultLots(VariantRecord, TempDefaultLotHeader);
        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(TempDefaultLotHeader), TempDefaultLotHeader);
    end;

    /// <summary>
    /// Gets the default lots for the given variant record and collects them in the provided record.
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <param name="CollectedDefaultLotHeaders"></param>
    internal procedure GetDefaultLots(VariantRecord: Variant; var CollectedDefaultLotHeaders: Record "Default Lot Header")
    var
        Item: Record Item;
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        DefaultLotHeader: Record "Default Lot Header";
        VariantRecordRef: RecordRef;
        SourceCodeFilter: Text;
        IsHandled: Boolean;
    begin
        if not VariantRecord.IsRecord() then
            exit;

        if not CollectedDefaultLotHeaders.IsTemporary() then
            exit;

        VariantRecordRef.GetTable(VariantRecord);
        if VariantRecordRef.Number() <> Database::Item then
            exit;

        Item := VariantRecord;

        OnBeforeGetDefaultLots(Item, DefaultLotHeader, CollectedDefaultLotHeaders, IsHandled);
        if IsHandled then
            exit;

        DefaultLotHeader.SetFilter("Vendor No.", '%1|%2', Item."Vendor No.", '');
        DefaultLotHeader.SetFilter(Division, '%1|%2', Item."BET FN Division", '');
        DefaultLotHeader.SetFilter("Main Waregroup", '%1|%2', Item."BET FN Main Waregroup", '');
        DefaultLotHeader.SetFilter("Item Category Code", '%1|%2', Item."Item Category Code", '');
        DefaultLotHeader.SetFilter(Brand, '%1|%2', Item."BET FN Brand", '');
        DefaultLotHeader.SetFilter(Season, '%1|%2', Item."BET FN Season", '');
        DefaultLotHeader.SetRange(Blocked, false);

        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run");
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        BETFNSizeRunsAssigned.SetAutoCalcFields("Size Run Group");
        if BETFNSizeRunsAssigned.FindSet() then
            repeat
                if SourceCodeFilter <> '' then
                    SourceCodeFilter := SourceCodeFilter + '|' + BETFNSizeRunsAssigned."Size Run"
                else
                    SourceCodeFilter := BETFNSizeRunsAssigned."Size Run";

                if BETFNSizeRunsAssigned."Size Run Group" <> '' then
                    SourceCodeFilter := SourceCodeFilter + '|' + BETFNSizeRunsAssigned."Size Run Group"
            until BETFNSizeRunsAssigned.Next() = 0;

        DefaultLotHeader.SetFilter("Source Code", SourceCodeFilter);

        OnAfterFilterDefaultLots_OnBeforeFindset(Item, DefaultLotHeader);
        if DefaultLotHeader.FindSet() then
            repeat
                CollectedDefaultLotHeaders.Init();
                CollectedDefaultLotHeaders := DefaultLotHeader;
                CollectedDefaultLotHeaders.Insert();
            until DefaultLotHeader.Next() = 0;
    end;

    /// <summary>
    /// Checks if default lots exist for the given variant record.
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <returns></returns>
    procedure CheckIfDefaultLotsExist(VariantRecord: Variant): Boolean
    var
        Item: Record Item;
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        DefaultLotHeader: Record "Default Lot Header";
        VariantRecordRef: RecordRef;
        SourceCodeFilter: Text;
        IsHandled: Boolean;
    begin
        if not VariantRecord.IsRecord() then
            exit(false);

        VariantRecordRef.GetTable(VariantRecord);
        if VariantRecordRef.Number() <> Database::Item then
            exit(false);

        Item := VariantRecord;

        OnBeforeCheckIfDefaultLotsExist(Item, DefaultLotHeader, IsHandled);
        if IsHandled then
            exit(not DefaultLotHeader.IsEmpty());

        DefaultLotHeader.SetFilter("Vendor No.", '%1|%2', Item."Vendor No.", '');
        DefaultLotHeader.SetFilter(Division, '%1|%2', Item."BET FN Division", '');
        DefaultLotHeader.SetFilter("Main Waregroup", '%1|%2', Item."BET FN Main Waregroup", '');
        DefaultLotHeader.SetFilter("Item Category Code", '%1|%2', Item."Item Category Code", '');
        DefaultLotHeader.SetFilter(Brand, '%1|%2', Item."BET FN Brand", '');
        DefaultLotHeader.SetFilter(Season, '%1|%2', Item."BET FN Season", '');
        DefaultLotHeader.SetRange(Blocked, false);

        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run");
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        BETFNSizeRunsAssigned.SetAutoCalcFields("Size Run Group");
        if BETFNSizeRunsAssigned.FindSet() then
            repeat
                if SourceCodeFilter <> '' then
                    SourceCodeFilter := SourceCodeFilter + '|' + BETFNSizeRunsAssigned."Size Run"
                else
                    SourceCodeFilter := BETFNSizeRunsAssigned."Size Run";

                if BETFNSizeRunsAssigned."Size Run Group" <> '' then
                    SourceCodeFilter := SourceCodeFilter + '|' + BETFNSizeRunsAssigned."Size Run Group"
            until BETFNSizeRunsAssigned.Next() = 0;

        DefaultLotHeader.SetFilter("Source Code", SourceCodeFilter);

        OnAfterCheckIfDefaultLotsExist_OnBeforeExit(Item, DefaultLotHeader);
        exit(not DefaultLotHeader.IsEmpty());
    end;

    [Obsolete('#43129 Pending removal - Will be removed)', '27.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeFilterDefaultLots(Item: Record Item; DefaultLotHeader: Record "Default Lot Header"; var CollectedDefaultLotHeaders: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetDefaultLots(Item: Record Item; var DefaultLotHeader: Record "Default Lot Header"; var CollectedDefaultLotHeaders: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#43129 Pending removal - Will be removed)', '27.0')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterDefaultLots(Item: Record Item; DefaultLotHeader: Record "Default Lot Header"; var CollectedDefaultLotHeaders: Record "Default Lot Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterDefaultLots_OnBeforeFindset(Item: Record Item; var DefaultLotHeader: Record "Default Lot Header")
    begin
    end;

    [Obsolete('#43129 Pending removal - Will be removed)', '27.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeFilterExistingDefaultLots(Item: Record Item; DefaultLotHeader: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfDefaultLotsExist(Item: Record Item; var DefaultLotHeader: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#43129 Pending removal - Will be removed)', '27.0')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterExistingDefaultLots(Item: Record Item; DefaultLotHeader: Record "Default Lot Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckIfDefaultLotsExist_OnBeforeExit(Item: Record Item; var DefaultLotHeader: Record "Default Lot Header")
    begin
    end;
}
