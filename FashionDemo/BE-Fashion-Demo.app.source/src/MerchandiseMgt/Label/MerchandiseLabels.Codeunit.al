namespace BeTerna.Fashion.Demo.MerchandiseMgt;

codeunit 5241232 "Merchandise Labels"
{
    Access = Internal;

    var
        // ========================================
        // ITEM REQUESTS
        // ========================================
        ItemRequestsLbl: Label 'Item Requests', MaxLength = 20;

        // ========================================
        // SHOP CLASSIFICATION CODES
        // ========================================
        ShopClassATok: Label 'A', Locked = true, MaxLength = 10;
        ShopClassBTok: Label 'B', Locked = true, MaxLength = 10;
        ShopClassCTok: Label 'C', Locked = true, MaxLength = 10;
        ShopClassDTok: Label 'D', Locked = true, MaxLength = 10;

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

