/// <summary>
/// This codeunit provides a library for Consignment related functionality.
/// 
/// [FEATURE] [Consignment]
/// </summary>
codeunit 92059 "BET FN Library - Consignment"
{
    Access = Internal;

    var
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";

    procedure CreateConsignmentItem(var Item: Record Item; var ItemCategory: Record "Item Category"; var ItemVariant: Record "Item Variant")
    begin
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        ItemCategory.SetRange(Code, Item."Item Category Code");
        if ItemCategory.FindFirst() then begin
            SetRetailConsignmentPostingGroupsToItemCategory(ItemCategory);
            ItemCategory.Modify(true);
        end;

        Item.LockTable();
        Item.Validate("Unit Price", 50);
        Item.Modify(true);
    end;

    procedure SetRetailConsignmentPostingGroupsToItemCategory(var ItemCategory: Record "Item Category")
    var
        IsHandled: Boolean;
    begin
        OnBeforeSetRetailConsignmentPostingGroupsToItemCategory(ItemCategory, IsHandled);
        if IsHandled then
            exit;

        ItemCategory."BET FN Rtl Con Def Gen Prod PG" := 'HANDEL';
        ItemCategory."BET FN Rtl Con Def Inv Prod PG" := 'FERTIG';
        ItemCategory.Modify(true);
    end;

    procedure CreateVendorConsgtCondition(var BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition"; VendorNo: Code[20]; StartingDate: Date; EndingDate: Date; Margin: Decimal)
    var
#pragma warning disable AL0432
        BETFNLibUtility: Codeunit "BET FN Lib. Utility";
#pragma warning restore AL0432
        RecordRef: RecordRef;
    begin
        BETFNVendorConsgtCondition.Init();
        BETFNVendorConsgtCondition."Vendor No." := VendorNo;
        RecordRef.GetTable(BETFNVendorConsgtCondition);
        BETFNVendorConsgtCondition."Line No." := BETFNLibUtility.GetNewLineNo(RecordRef, BETFNVendorConsgtCondition.FieldNo("Line No."));
        BETFNVendorConsgtCondition.Validate("Starting Date", StartingDate);
        BETFNVendorConsgtCondition.Validate("Ending Date", EndingDate);
        BETFNVendorConsgtCondition.Validate("Margin  %", Margin);
        BETFNVendorConsgtCondition.Insert(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetRetailConsignmentPostingGroupsToItemCategory(var ItemCategory: Record "Item Category"; var IsHandled: Boolean)
    begin
    end;
}