namespace BeTerna.Fashion.Demo.MerchandiseMgt;

codeunit 5240932 "Merchandise Labels"
{
    Access = Internal;
    Permissions =
                    tabledata "BET FN Shop Classification" = R;

    var
        // ========================================
        // ITEM REQUESTS
        // ========================================
        ItemRequestsLbl: Label 'Item Requests';

        // ========================================
        // SHOP CLASSIFICATION CODES
        // ========================================
        ShopClassATok: Label 'A', Locked = true;
        ShopClassBTok: Label 'B', Locked = true;
        ShopClassCTok: Label 'C', Locked = true;
        ShopClassDTok: Label 'D', Locked = true;

    // ========================================
    // GETTERS: ITEM REQUESTS
    // ========================================
    procedure GetItemRequestsLbl(): Code[20]
    begin
        exit(ItemRequestsLbl);
    end;

    // ========================================
    // GETTERS: SHOP CLASSIFICATION CODES
    // ========================================

    procedure GetShopClassATok(): Code[10]
    begin
        exit(ShopClassATok);
    end;

    procedure GetShopClassBTok(): Code[10]
    begin
        exit(ShopClassBTok);
    end;

    procedure GetShopClassCTok(): Code[10]
    begin
        exit(ShopClassCTok);
    end;

    procedure GetShopClassDTok(): Code[10]
    begin
        exit(ShopClassDTok);
    end;
}

