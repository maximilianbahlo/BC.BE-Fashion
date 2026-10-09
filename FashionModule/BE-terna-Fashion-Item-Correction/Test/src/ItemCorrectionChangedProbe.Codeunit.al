namespace BeTerna.Fashion.Inventory.ItemCorrection.Test;

using BeTerna.Fashion.Inventory.ItemCorrection;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Purchases.Document;

codeunit 91005 "Item Correction Changed Probe"
{
    Access = Internal;
    EventSubscriberInstance = Manual;

    var
        PurchaseLineChanged: Boolean;
        ItemJournalLineChanged: Boolean;

    procedure Clear()
    begin
        PurchaseLineChanged := false;
        ItemJournalLineChanged := false;
    end;

    procedure GetPurchaseLineChanged(): Boolean
    begin
        exit(PurchaseLineChanged);
    end;

    procedure GetItemJournalLineChanged(): Boolean
    begin
        exit(ItemJournalLineChanged);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Event Bridge", OnBeforeModifyData, '', false, false)]
    local procedure OnBeforeModifyData(var CorrectionEntryItem: Record "Item Correction Entry"; var VariantTarget: Variant; var VariantSource: Variant; var Changed: Boolean)
    var
        RecordRef: RecordRef;
    begin
        if not VariantTarget.IsRecordRef() then
            exit;

        RecordRef := VariantTarget;
        if RecordRef.Number() = Database::"Purchase Line" then
            PurchaseLineChanged := Changed;

        if RecordRef.Number() = Database::"Item Journal Line" then
            ItemJournalLineChanged := Changed;
    end;
}
