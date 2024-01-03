/// <summary>
/// This codeunit provides helper functions for posting groups.
/// 
/// [FEATURE] [posting]
/// </summary>
codeunit 92042 "BET FN Posting Group Helper"
{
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
        Item.Validate("VAT Bus. Posting Gr. (Price)", 'NATIONAL');
        Item.Validate("Inventory Posting Group", '1');
    end;

    procedure SetDefaultPostinggroupsToItemCategory(var ItemCategory: Record "Item Category")
    var
        IsHandled: Boolean;
    begin
        OnBeforeSetDefaultPostinggroupsToItemCategory(ItemCategory, IsHandled);
        if IsHandled then
            exit;

        ItemCategory.Validate("BET FN Def Gen Prod Post Gr", 'BET FN HANDEL');
        ItemCategory.Validate("BET FN Def Inventory Post Gr", '1');
        ItemCategory.Validate("BET FN Def VAT Bus Post Gr Pr", 'NATIONAL');
    end;

    procedure GetDefaultVendorVATBusPostingGroup() VATBusPostingGroup: Code[20]
    var
        IsHandled: Boolean;
    begin
        OnBeforeGetDefaultVendorVATBusPostingGroup(VATBusPostingGroup, IsHandled);
        if IsHandled then
            exit;

        VATBusPostingGroup := 'NATIONAL';
        exit(VATBusPostingGroup);
    end;

    procedure GetDefaultCustomerVATBusPostingGroup() VATBusPostingGroup: Code[20]
    var
        IsHandled: Boolean;
    begin
        OnBeforeGetDefaultCustomerVATBusPostingGroup(VATBusPostingGroup, IsHandled);
        if IsHandled then
            exit;

        VATBusPostingGroup := 'NATIONAL';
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