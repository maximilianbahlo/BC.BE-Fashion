namespace BeTerna.Fashion.Inventory.Lot;

using BeTerna.Fashion.Inventory.Lot.Document;
using Microsoft.Purchases.Document;
using Microsoft.Utilities;

codeunit 5232707 "Default Lot Select Purch Line" implements "I Default Lot Select"
{
    Access = Public;
    Permissions = tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "Default Lot Header" = ri,
                      tabledata "Purchase Line" = r;

    /// <summary>
    /// Shows the default lots for a given purchase line variant record.
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <param name="CollectedDefaultLotHeaders"></param>
    procedure ShowDefaultLots(VariantRecord: Variant; var CollectedDefaultLotHeaders: Record "Default Lot Header")
    var
        TempDefaultLotHeader: Record "Default Lot Header" temporary;
        PageManagement: Codeunit "Page Management";
    begin
        GetDefaultLots(VariantRecord, TempDefaultLotHeader);
        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(TempDefaultLotHeader), TempDefaultLotHeader);
    end;

    /// <summary>
    /// Retrieves default lots based on the provided purchase line variant record.
    /// </summary>
    /// <param name="VariantRecord"></param>
    /// <param name="CollectedDefaultLotHeaders"></param>
    procedure GetDefaultLots(VariantRecord: Variant; var CollectedDefaultLotHeaders: Record "Default Lot Header")
    var
        PurchaseLine: Record "Purchase Line";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        DefaultLotHeader: Record "Default Lot Header";
        VariantRecordRef: RecordRef;
        IsHandled: Boolean;
        SourceCodeFilter: Text;
    begin
        if not VariantRecord.IsRecord() then
            exit;

        if not CollectedDefaultLotHeaders.IsTemporary() then
            exit;

        VariantRecordRef.GetTable(VariantRecord);
        if VariantRecordRef.Number() <> Database::"Purchase Line" then
            exit;

        PurchaseLine := VariantRecord;
        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit;

        if PurchaseLine."No." = '' then
            exit;

        OnBeforeGetDefaultLots(PurchaseLine, DefaultLotHeader, CollectedDefaultLotHeaders, IsHandled);
        if IsHandled then
            exit;

        DefaultLotHeader.SetFilter("Vendor No.", '%1|%2', PurchaseLine."Buy-from Vendor No.", '');
        DefaultLotHeader.SetFilter(Division, '%1|%2', PurchaseLine."BET FN Division", '');
        DefaultLotHeader.SetFilter("Main Waregroup", '%1|%2', PurchaseLine."BET FN Main Waregroup", '');
        DefaultLotHeader.SetFilter("Item Category Code", '%1|%2', PurchaseLine."Item Category Code", '');
        DefaultLotHeader.SetFilter(Brand, '%1|%2', PurchaseLine."BET FN Brand", '');
        DefaultLotHeader.SetFilter(Season, '%1|%2', PurchaseLine."BET FN Order Season", '');
        DefaultLotHeader.SetRange(Blocked, false);

        BETFNSizeRunsAssigned.Reset();
        if BETFNSizeRunsAssigned.Get(PurchaseLine."BET FN Size Run", PurchaseLine."No.") then begin
            BETFNSizeRunsAssigned.CalcFields("Size Run Group");
            SourceCodeFilter := BETFNSizeRunsAssigned."Size Run";

            if BETFNSizeRunsAssigned."Size Run Group" <> '' then
                SourceCodeFilter := SourceCodeFilter + '|' + BETFNSizeRunsAssigned."Size Run Group"
        end;

        DefaultLotHeader.SetFilter("Source Code", SourceCodeFilter);

        OnAfterFilterDefaultLots_OnBeforeFindset(PurchaseLine, DefaultLotHeader);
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
        PurchaseLine: Record "Purchase Line";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        DefaultLotHeader: Record "Default Lot Header";
        VariantRecordRef: RecordRef;
        IsHandled: Boolean;
        SourceCodeFilter: Text;
    begin
        if not VariantRecord.IsRecord() then
            exit(false);

        VariantRecordRef.GetTable(VariantRecord);
        if VariantRecordRef.Number() <> Database::"Purchase Line" then
            exit(false);

        PurchaseLine := VariantRecord;
        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit(false);

        if PurchaseLine."No." = '' then
            exit(false);

        OnBeforeCheckIfDefaultLotsExist(PurchaseLine, DefaultLotHeader, IsHandled);
        if IsHandled then
            exit(not DefaultLotHeader.IsEmpty());

        DefaultLotHeader.SetFilter("Vendor No.", '%1|%2', PurchaseLine."Buy-from Vendor No.", '');
        DefaultLotHeader.SetFilter(Division, '%1|%2', PurchaseLine."BET FN Division", '');
        DefaultLotHeader.SetFilter("Main Waregroup", '%1|%2', PurchaseLine."BET FN Main Waregroup", '');
        DefaultLotHeader.SetFilter("Item Category Code", '%1|%2', PurchaseLine."Item Category Code", '');
        DefaultLotHeader.SetFilter(Brand, '%1|%2', PurchaseLine."BET FN Brand", '');
        DefaultLotHeader.SetFilter(Season, '%1|%2', PurchaseLine."BET FN Order Season", '');
        DefaultLotHeader.SetRange(Blocked, false);

        BETFNSizeRunsAssigned.Reset();
        if BETFNSizeRunsAssigned.Get(PurchaseLine."BET FN Size Run", PurchaseLine."No.") then begin
            BETFNSizeRunsAssigned.CalcFields("Size Run Group");
            SourceCodeFilter := BETFNSizeRunsAssigned."Size Run";

            if BETFNSizeRunsAssigned."Size Run Group" <> '' then
                SourceCodeFilter := SourceCodeFilter + '|' + BETFNSizeRunsAssigned."Size Run Group"
        end;

        DefaultLotHeader.SetFilter("Source Code", SourceCodeFilter);

        OnAfterCheckIfDefaultLotsExist_OnBeforeExit(PurchaseLine, DefaultLotHeader);
        exit(not DefaultLotHeader.IsEmpty());
    end;

    [Obsolete('#43129 Pending removal - Will be removed)', '27.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeFilterDefaultLots(PurchaseLine: Record "Purchase Line"; DefaultLotHeader: Record "Default Lot Header"; var CollectedDefaultLotHeaders: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetDefaultLots(PurchaseLine: Record "Purchase Line"; var DefaultLotHeader: Record "Default Lot Header"; var CollectedDefaultLotHeaders: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#43129 Pending removal - Will be removed)', '27.0')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterDefaultLots(PurchaseLine: Record "Purchase Line"; DefaultLotHeader: Record "Default Lot Header"; var CollectedDefaultLotHeaders: Record "Default Lot Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterDefaultLots_OnBeforeFindset(PurchaseLine: Record "Purchase Line"; var DefaultLotHeader: Record "Default Lot Header")
    begin
    end;

    [Obsolete('#43129 Pending removal - Will be removed)', '27.0')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeFilterExistingDefaultLots(PurchaseLine: Record "Purchase Line"; DefaultLotHeader: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfDefaultLotsExist(PurchaseLine: Record "Purchase Line"; var DefaultLotHeader: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#43129 Pending removal - Will be removed)', '27.0')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterExistingDefaultLots(PurchaseLine: Record "Purchase Line"; DefaultLotHeader: Record "Default Lot Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckIfDefaultLotsExist_OnBeforeExit(PurchaseLine: Record "Purchase Line"; var DefaultLotHeader: Record "Default Lot Header")
    begin
    end;

}
