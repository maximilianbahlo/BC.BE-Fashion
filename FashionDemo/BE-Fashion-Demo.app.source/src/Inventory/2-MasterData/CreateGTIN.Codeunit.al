namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;

codeunit 5240973 "Create GTIN"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = r,
        tabledata "Item Reference" = i,
        tabledata "Item Variant" = r;

    var
        ItemReferenceGlobal: Record "Item Reference";
        ItemModule: Codeunit "Create Fashion Item";
        UnitOfMeasureModule: Codeunit "Create Unit of Measure Codes";
        VariantModule: Codeunit "Create Item Variant";

    trigger OnRun()
    begin
        CreateGTINsForJeansVivid();
        CreateGTINsForCreateItemBlouseThreads();
        CreateGTINsForItemSkirtSapporoCrest();
        CreateGTINsForItemTwitchUnisexChroma();
        CreateGTINsForItemTshirtLotOpal();
        CreateGTINsForItemShirtModernFitKentMytikas();
        CreateGTINsForItemPantSlimRift();
        CreateGTINsForItemPantPerfectSlim();
        CreateGTINsForItemJeggingsSlimFit();
        CreateGTINsForItemSkirtAlina();
        CreateGTINsForItemSkirtPegg();
        CreateGTINsForItemSkirtPetra();
        CreateGTINsForItemBlousePeru();
        CreateGTINsForItemBlousePeggy();
        CreateGTINsForItemPant();
        CreateGTINsForItemCaroline();
        CreateGTINsForItemJeansPantheon2();
        CreateGTINsForItemPantBrenda();
        CreateGTINsForItemShortsBermudaCapri();
        CreateGTINsForItemPulloverZena();
        CreateGTINsForItemTshirtShirt();
        CreateGTINsForItemLongtop();
        CreateGTINsForItemVest();
        CreateGTINsForItemJacket();
        CreateGTINsForItemBlazerVortex();
        CreateGTINsForItemBlazerPeggy();
        CreateGTINsForItemJacketFurEdge();
        CreateGTINsForItemDressWithoutSleeves();
        CreateGTINsForItemDress();
        CreateGTINsForItemCostume();
        CreateGTINsForItemCostumeEpic();
        CreateGTINsForItemSetPeggy();
        CreateGTINsForItemCostumeElegance();
        CreateGTINsForItemSwimsuit();
        CreateGTINsForItemSwimsuitRift();
        CreateGTINsForItemBody();
        CreateGTINsForItemWalkie();
        CreateGTINsForItemBag();
        CreateGTINsForItemStableSilverRing();
        CreateGTINsForItemRing();
        CreateGTINsForItemWomensShoes();
        CreateGTINsForItemShirtPatterned();
        CreateGTINsForItemShirt();
        CreateGTINsForItemShirtPatternedRetro();
        CreateGTINsForItemShirtStretch();
        CreateGTINsForItemShirtFinePattern();
        CreateGTINsForItemPumps();
        CreateGTINsForItemMensSuitSimon();
        CreateGTINsForItemPulloverDidrick();
        CreateGTINsForItemMensSuitFlint();
        CreateGTINsForItemCardiganDwayne();
        CreateGTINsForItemShirtElvio();
        CreateGTINsForItemBlackLineBusinessShirt();
        CreateGTINsForItemBlouseCarmen();
        CreateGTINsForItemMenRugbySocks();
        CreateGTINsForItemPocketSquare();
        CreateGTINsForItemBlackLeatherShoe();
        CreateGTINsForItemNecktieSlim();
        CreateGTINsForItemShirtFinePatternParen();
        CreateGTINsForItemShirtBlueCollar();
        CreateGTINsForItemShirtSuperSlim();
        CreateGTINsForItemSoftSocks();
        CreateGTINsForItemSportQuarter();
        CreateGTINsForItemSportQuarter3Pair();
        CreateGTINsForItemSportSocks();
        CreateGTINsForItemDressMerle();
        CreateGTINsForItemFootballShoe();
        CreateGTINsForItemTreckingShoe();
        CreateGTINsForItemShoeBernd();
        CreateGTINsForItemShirtKouture();
        CreateGTINsForItemPantCipher();
        CreateGTINsForItemFivePocketPant();
        CreateGTINsForItemDungarees();
        CreateGTINsForItemDunagreess();
        CreateGTINsForItemJeans();
        CreateGTINsForItemLeeNevadal();
        CreateGTINsForItemLeePhoenix();
        CreateGTINsForItemLeeBrooklyn();
        CreateGTINsForItemLeeArizona();
        CreateGTINsForItemWorkJacket();
        CreateGTINsForItemPullover();
        CreateGTINsForItemSweatshirt();
        CreateGTINsForItemTShirt();
        CreateGTINsForItemBlouson();
        CreateGTINsForItemVestOutdoor();
        CreateGTINsForItemWildbockJanker();
        CreateGTINsForItemSaccoJanker();
        CreateGTINsForItemHandShoeParis();
        CreateGTINsForItemTieScarf();
        CreateGTINsForItemSkiJacket();
        CreateGTINsForItemSkiPant();
        CreateGTINsForItemSkiKombi();
        CreateGTINsForItemHatStellar();
        CreateGTINsForItemSkirt();
        CreateGTINsForItemPulloverLogoFront();
    end;

    procedure CreateGTINsForJeansVivid() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForCreateItemBlouseThreads() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtSapporoCrest() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant32().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant33().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant34().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant35().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant36().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant37().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant38().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant47().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant48().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant52().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant56().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant57().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant60().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant61().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant62().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant69().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant70().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant71().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant72().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant73().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant74().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant75().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant76().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant77().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant78().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant79().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant80().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant81().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant82().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant83().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant84().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant85().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant86().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant87().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant88().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant89().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant90().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant91().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant92().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant93().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant94().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant95().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant96().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtSapporoCrest(), '1', '', '32');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTwitchUnisexChroma() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant10().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant11().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant12().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant13().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant14().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant15().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTshirtLotOpal() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);

        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtLotOpal(), '2', '', 'JO');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtLotOpal(), Format(VariantModule.CreateItemTshirtLotOpalVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtLotOpal(), Format(VariantModule.CreateItemTshirtLotOpalVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtLotOpal(), Format(VariantModule.CreateItemTshirtLotOpalVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtLotOpal(), Format(VariantModule.CreateItemTshirtLotOpalVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtModernFitKentMytikas() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPantSlimRift() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant32().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPantPerfectSlim() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJeggingsSlimFit() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtAlina() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant32().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant33().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant34().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant35().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant36().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant37().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant38().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant39().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant40().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant41().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant42().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant43().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant44().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant45().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant46().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant47().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant48().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant49().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant50().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant51().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant52().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant53().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant54().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant55().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtPegg() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtPetra() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlousePeru() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeruVerve(), Format(VariantModule.CreateItemBlousePeruVerveVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeruVerve(), Format(VariantModule.CreateItemBlousePeruVerveVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeruVerve(), Format(VariantModule.CreateItemBlousePeruVerveVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeruVerve(), Format(VariantModule.CreateItemBlousePeruVerveVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlousePeggy() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPant() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCaroline() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJeansPantheon2() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPantBrenda() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShortsBermudaCapri() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShortsBermudaCapriDream(), Format(VariantModule.CreateItemShortsBermudaCapriDreamVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShortsBermudaCapriDream(), Format(VariantModule.CreateItemShortsBermudaCapriDreamVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShortsBermudaCapriDream(), Format(VariantModule.CreateItemShortsBermudaCapriDreamVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShortsBermudaCapriDream(), Format(VariantModule.CreateItemShortsBermudaCapriDreamVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPulloverZena() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateSweatshirtVortex(), '1', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateSweatshirtVortex(), '2', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateSweatshirtVortex(), '3', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateSweatshirtVortex(), '4', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateSweatshirtVortex(), '5', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateSweatshirtVortex(), '6', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTshirtShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtShirtRift(), Format(VariantModule.CreateItemTshirtShirtRiftVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtShirtRift(), Format(VariantModule.CreateItemTshirtShirtRiftVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtShirtRift(), Format(VariantModule.CreateItemTshirtShirtRiftVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTshirtShirtRift(), Format(VariantModule.CreateItemTshirtShirtRiftVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLongtop() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemVest() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJacket() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlazerVortex() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlazerVortex(), Format(VariantModule.CreateItemBlazerVortexVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlazerVortex(), Format(VariantModule.CreateItemBlazerVortexVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlazerVortex(), Format(VariantModule.CreateItemBlazerVortexVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlazerVortex(), Format(VariantModule.CreateItemBlazerVortexVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlazerPeggy() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlazerPeggyEpic(), Format(VariantModule.CreateItemBlazerPeggyEpicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlazerPeggyEpic(), Format(VariantModule.CreateItemBlazerPeggyEpicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlazerPeggyEpic(), Format(VariantModule.CreateItemBlazerPeggyEpicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlazerPeggyEpic(), Format(VariantModule.CreateItemBlazerPeggyEpicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJacketFurEdge() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDressWithoutSleeves() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDress() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCostume() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeRift(), Format(VariantModule.CreateItemCostumeRiftVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeRift(), Format(VariantModule.CreateItemCostumeRiftVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeRift(), Format(VariantModule.CreateItemCostumeRiftVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeRift(), Format(VariantModule.CreateItemCostumeRiftVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCostumeEpic() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEpic(), Format(VariantModule.CreateItemCostumeEpicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEpic(), Format(VariantModule.CreateItemCostumeEpicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEpic(), Format(VariantModule.CreateItemCostumeEpicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEpic(), Format(VariantModule.CreateItemCostumeEpicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSetPeggy() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSetPeggyNebula(), Format(VariantModule.CreateItemSetPeggyNebulaVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSetPeggyNebula(), Format(VariantModule.CreateItemSetPeggyNebulaVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSetPeggyNebula(), Format(VariantModule.CreateItemSetPeggyNebulaVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSetPeggyNebula(), Format(VariantModule.CreateItemSetPeggyNebulaVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCostumeElegance() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSwimsuit() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSwimsuitRift() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBody() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemWalkie() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWalkiePetal(), Format(VariantModule.CreateItemWalkiePetalVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWalkiePetal(), Format(VariantModule.CreateItemWalkiePetalVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWalkiePetal(), Format(VariantModule.CreateItemWalkiePetalVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBag() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemStableSilverRing() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemRing() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemWomensShoes() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWomensShoesEleganceMirage(), Format(VariantModule.CreateItemWomensShoesEleganceMirageVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWomensShoesEleganceMirage(), Format(VariantModule.CreateItemWomensShoesEleganceMirageVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWomensShoesEleganceMirage(), Format(VariantModule.CreateItemWomensShoesEleganceMirageVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtPatterned() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtPatternedRetro() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtStretch() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtFinePattern() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPumps() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant10().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant11().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant12().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant13().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant14().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant15().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant16().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant17().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant18().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant19().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant20().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant21().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant22().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant23().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant24().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant25().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant26().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant27().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant28().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant29().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant30().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant31().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant32().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant33().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemMensSuitSimon() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPulloverDidrick() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemMensSuitFlint() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCardiganDwayne() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtElvio() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlackLineBusinessShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlouseCarmen() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemMenRugbySocks() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMenRugbySocksVelour(), Format(VariantModule.CreateItemMenRugbySocksVelourVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMenRugbySocksVelour(), Format(VariantModule.CreateItemMenRugbySocksVelourVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemMenRugbySocksVelour(), Format(VariantModule.CreateItemMenRugbySocksVelourVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPocketSquare() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPocketSquareEon(), Format(VariantModule.CreateItemPocketSquareEonVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlackLeatherShoe() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemNecktieSlim() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemNecktieSlimMytikas(), Format(VariantModule.CreateItemNecktieSlimMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemNecktieSlimMytikas(), Format(VariantModule.CreateItemNecktieSlimMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtFinePatternParen() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtBlueCollar() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtSuperSlim() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSoftSocks() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSportQuarter() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportQuarterNova(), Format(VariantModule.CreateItemSportQuarterNovaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportQuarterNova(), Format(VariantModule.CreateItemSportQuarterNovaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportQuarterNova(), Format(VariantModule.CreateItemSportQuarterNovaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSportQuarter3Pair() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportQuarter3PairNova(), Format(VariantModule.CreateItemSportQuarter3PairNovaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportQuarter3PairNova(), Format(VariantModule.CreateItemSportQuarter3PairNovaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportQuarter3PairNova(), Format(VariantModule.CreateItemSportQuarter3PairNovaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSportSocks() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportSocksNova(), Format(VariantModule.CreateItemSportSocksNovaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportSocksNova(), Format(VariantModule.CreateItemSportSocksNovaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSportSocksNova(), Format(VariantModule.CreateItemSportSocksNovaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDressMerle() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressMerleMystique(), Format(VariantModule.CreateItemDressMerleMystiqueVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressMerleMystique(), Format(VariantModule.CreateItemDressMerleMystiqueVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressMerleMystique(), Format(VariantModule.CreateItemDressMerleMystiqueVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDressMerleMystique(), Format(VariantModule.CreateItemDressMerleMystiqueVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemFootballShoe() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant10().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant11().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant12().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTreckingShoe() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant10().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant11().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant12().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant13().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant14().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant15().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant16().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant17().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant18().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant19().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant20().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant21().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant22().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant23().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant24().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShoeBernd() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtKouture() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPantCipher() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemFivePocketPant() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDungarees() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDunagreess() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJeans() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant32().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant33().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant34().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant35().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant36().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant37().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLeeNevadal() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLeePhoenix() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLeeBrooklyn() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLeeArizona() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemWorkJacket() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPullover() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSweatshirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSweatshirtEthereal(), Format(VariantModule.CreateItemSweatshirtEtherealVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSweatshirtEthereal(), Format(VariantModule.CreateItemSweatshirtEtherealVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSweatshirtEthereal(), Format(VariantModule.CreateItemSweatshirtEtherealVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSweatshirtEthereal(), Format(VariantModule.CreateItemSweatshirtEtherealVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlouson() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousonRadiant(), Format(VariantModule.CreateItemBlousonRadiantVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousonRadiant(), Format(VariantModule.CreateItemBlousonRadiantVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemBlousonRadiant(), Format(VariantModule.CreateItemBlousonRadiantVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemVestOutdoor() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemWildbockJanker() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSaccoJanker() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemHandShoeParis() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHandShoeParisSynergy(), Format(VariantModule.CreateItemHandShoeParisSynergyVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHandShoeParisSynergy(), Format(VariantModule.CreateItemHandShoeParisSynergyVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHandShoeParisSynergy(), Format(VariantModule.CreateItemHandShoeParisSynergyVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHandShoeParisSynergy(), Format(VariantModule.CreateItemHandShoeParisSynergyVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTieScarf() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTieScarf(), Format(VariantModule.CreateItemTieScarfVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemTieScarf(), Format(VariantModule.CreateItemTieScarfVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkiJacket() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkiPant() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkiKombi() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemHatStellar() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPulloverLogoFront() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    [Obsolete('#47947. Pending removal - Hardcoded Reference No no longer needed (29.5)', '27.5')]
    procedure CreateGTIN(var ItemReference: Record "Item Reference"; ReferenceType: Enum "Item Reference Type"; ReferenceNo: Code[20];
                                                                                            ItemNo: Code[20];
                                                                                            VariantCode: Code[10];
                                                                                            UnitOfMessure: Code[10];
                                                                                            Description: Text[100])
    var
        ItemVariant: Record "Item Variant";
        FashionSetup: Record "BET FN Fashion Setup";
        GTINMustBeGivenErr: Label 'The GTIN must be given to create a GTIN record.';

    begin
        if ItemReference.Get(ItemNo, VariantCode, UnitOfMessure, ReferenceType, '', ReferenceNo) then
            exit; // already exists

        if ReferenceNo = '' then
            Error(GTINMustBeGivenErr);

        if not ItemVariant.Get(ItemNo, VariantCode) then // must exist
            exit;

        Clear(ItemReference);
        ItemReference.Validate("Reference Type", ReferenceType);
        ItemReference.Validate("Reference No.", ReferenceNo);
        ItemReference.Validate("Item No.", ItemVariant."Item No.");
        ItemReference.Validate("Variant Code", ItemVariant.Code);
        ItemReference.Validate("BET FN Size Run", ItemVariant."BET FN Size Run");
        ItemReference.Validate("BET FN Size", ItemVariant."BET FN Size");
        ItemReference.Validate("BET FN Colour", ItemVariant."BET FN Colour");
        ItemReference.Validate(Description, ItemVariant.Description);
        ItemReference.Insert(true);
    end;

    procedure CreateGTIN(var ItemReference: Record "Item Reference"; ReferenceType: Enum "Item Reference Type";
                                                                                            ItemNo: Code[20];
                                                                                            VariantCode: Code[10];
                                                                                            UnitOfMessure: Code[10];
                                                                                            Description: Text[100])
    var
        ItemVariant: Record "Item Variant";
        FashionSetup: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";

    begin
        FashionSetup.SetLoadFields("GTIN Codes");
        if not FashionSetup.Get() then
            exit;
        FashionSetup.TestField("GTIN Codes");

        ItemVariant.SetLoadFields("Item No.", Code, "BET FN Size Run", "BET FN Size", "BET FN Colour", Description);
        if not ItemVariant.Get(ItemNo, VariantCode) then // must exist
            exit;

        Clear(ItemReference);
        ItemReference.Validate("Reference Type", ReferenceType);
        ItemReference."Reference No." := NoSeries.GetNextNo(FashionSetup."GTIN Codes", WorkDate());
        ItemReference.Validate("Reference No.");
        ItemReference.Validate("Item No.", ItemVariant."Item No.");
        ItemReference.Validate("Variant Code", ItemVariant.Code);
        ItemReference.Validate("Unit of Measure", UnitOfMessure);
        ItemReference.Validate("BET FN Size Run", ItemVariant."BET FN Size Run");
        ItemReference.Validate("BET FN Size", ItemVariant."BET FN Size");
        ItemReference.Validate("BET FN Colour", ItemVariant."BET FN Colour");
        ItemReference.Validate(Description, ItemVariant.Description);
        ItemReference.Insert(true);
    end;
}
