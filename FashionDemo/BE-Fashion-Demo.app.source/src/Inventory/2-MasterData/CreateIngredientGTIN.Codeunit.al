namespace BeTerna.Fashion.Demo.Inventory;

codeunit 5399186 "Create Ingredient GTIN"
{
    Access = Internal;

    var
        FashionItem: Codeunit "Create Fashion Item";
        GTINModule: Codeunit "Create GTIN";

    trigger OnRun()
    begin
        CreateGTINsForItemOuterFabricD51963Crest();
        CreateGTINsForItemPremiumYarn30Crest();
        CreateGTINsForItemPremiumYarn50Crest();
        CreateGTINsForItemPremiumYarn75Crest();
        CreateGTINsForItemZipperBandElastic();
        CreateGTINsForItemSizelabelDetail();
        CreateGTINsForItemCareLabel();
        CreateGTINsForItemHangtag();
        CreateGTINsForItemZipperCrest();
        CreateGTINsForItemOuterFabric67130Cerulean();
        CreateGTINsForItemIronOnFleeceG813();
        CreateGTINsForItemNetLiningForBags();
        CreateGTINsForItemKragenfleece();
        CreateGTINsForItemMetalButton();
        CreateGTINsForItemZipperCenterConicGrip();
        CreateGTINsForItemAufstickerCouture();
    end;

    procedure CreateGTINsForItemOuterFabricD51963Crest()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemOuterFabricD51963Crest());
    end;

    procedure CreateGTINsForItemPremiumYarn30Crest()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemPremiumYarn30Crest());
    end;

    procedure CreateGTINsForItemPremiumYarn50Crest()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemPremiumYarn50Crest());
    end;

    procedure CreateGTINsForItemPremiumYarn75Crest()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemPremiumYarn75Crest());
    end;

    procedure CreateGTINsForItemZipperBandElastic()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemZipperBandElastic());
    end;

    procedure CreateGTINsForItemSizelabelDetail()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemSizelabelDetail());
    end;

    procedure CreateGTINsForItemCareLabel()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemCareLabel());
    end;

    procedure CreateGTINsForItemHangtag()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemHangtag());
    end;

    procedure CreateGTINsForItemZipperCrest()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemZipperCrest());
    end;

    procedure CreateGTINsForItemOuterFabric67130Cerulean()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemOuterFabric67130Cerulean());
    end;

    procedure CreateGTINsForItemIronOnFleeceG813()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemIronOnFleeceG813());
    end;

    procedure CreateGTINsForItemNetLiningForBags()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemNetLiningForBags());
    end;

    procedure CreateGTINsForItemKragenfleece()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemKragenfleece());
    end;

    procedure CreateGTINsForItemMetalButton()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemMetalButton());
    end;

    procedure CreateGTINsForItemZipperCenterConicGrip()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemZipperCenterConicGrip());
    end;

    procedure CreateGTINsForItemAufstickerCouture()
    begin
        GTINModule.CreateGTINsForItem(FashionItem.CreateItemAufstickerCouture());
    end;
}