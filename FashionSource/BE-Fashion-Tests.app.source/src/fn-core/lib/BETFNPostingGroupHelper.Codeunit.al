namespace BeTerna.Fashion.Test.FnCore;

using Microsoft.Inventory.Item;
/// <summary>
/// This codeunit provides helper functions for posting groups.
/// 
/// [FEATURE] [posting]
/// </summary>
codeunit 92042 "BET FN Posting Group Helper"
{
    Access = Public;

    procedure SetDefaultPostingGroupsToItem(var Item: Record Item)
    var
        IsHandled: Boolean;
    begin
        OnBeforeSetDefaultPostingGroupsToItem(Item, IsHandled);
        if IsHandled then
            exit;

        // Fashion AG Buchungsgruppen
        Item.Validate("Gen. Prod. Posting Group", 'HANDEL');
        Item.Validate("VAT Prod. Posting Group", 'VAT19');
        Item.Validate("VAT Bus. Posting Gr. (Price)", 'INLAND');
        Item.Validate("Inventory Posting Group", 'FERTIG');
    end;

    procedure SetDefaultPostinggroupsToItemCategory(var ItemCategory: Record "Item Category")
    var
        IsHandled: Boolean;
    begin
        OnBeforeSetDefaultPostinggroupsToItemCategory(ItemCategory, IsHandled);
        if IsHandled then
            exit;

        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", 'HANDEL');
        ItemCategory.Validate("BET FN Def Inventory Post Gr", 'FERTIG');
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", 'INLAND');
        ItemCategory.Validate("BET FN Def VAT Prod Post Gr", 'VAT19');
    end;

    procedure GetDefaultVendorVATBusPostingGroup() VATBusPostingGroup: Code[20]
    var
        IsHandled: Boolean;
    begin
        OnBeforeGetDefaultVendorVATBusPostingGroup(VATBusPostingGroup, IsHandled);
        if IsHandled then
            exit;

        VATBusPostingGroup := 'INLAND';
        exit(VATBusPostingGroup);
    end;

    procedure GetDefaultCustomerVATBusPostingGroup() VATBusPostingGroup: Code[20]
    var
        IsHandled: Boolean;
    begin
        OnBeforeGetDefaultCustomerVATBusPostingGroup(VATBusPostingGroup, IsHandled);
        if IsHandled then
            exit;

        VATBusPostingGroup := 'INLAND';
        exit(VATBusPostingGroup);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetDefaultPostingGroupsToItem(var Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetDefaultPostinggroupsToItemCategory(var ItemCategory: Record "Item Category"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetDefaultVendorVATBusPostingGroup(var VATBusPostingGroup: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetDefaultCustomerVATBusPostingGroup(var VATBusPostingGroup: Code[20]; var IsHandled: Boolean)
    begin
    end;
}