namespace BeTerna.Fashion.Demo.Inventory;

using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Item;
using BeTerna.Fashion.Demo.Tool;



codeunit 5240973 "Create GTIN"
{
    Access = Internal;
    Permissions =
        tabledata "Item Variant" = rimd,
        tabledata "Item Reference" = rimd;

    var
        ItemReferenceGlobal: Record "Item Reference";
        ItemModule: Codeunit "Create Fashion Item";
        UnitOfMeasureModule: Codeunit "Create Unit of Measure Codes";
        VariantModule: Codeunit "Create Item Variant";

    trigger OnRun()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        if DemoToolHelper.IsDataCreationTypeMinimal() then
            exit;

        CreateGTINsForJeansVivid();
        CreateGTINsForCreateItemBlouseThreads();
        CreateGTINsForItemSkirtSapporoCrest();
        CreateGTINsForItemTwitchUnisexChroma();
        CreateGTINsForItemTshirtLotOpal();
        CreateGTINsForItemSkirtZenith10();
        CreateGTINsForItemShirtModernFitKentMytikas();
        CreateGTINsForItemHatZenith();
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
        CreateGTINsForItemShirtShirt();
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
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000034', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForCreateItemBlouseThreads() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000176', ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000183', ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000190', ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000206', ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000213', ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000220', ItemModule.CreateItemBlouseThreads(), Format(VariantModule.CreateItemBlouseThreadsVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtSapporoCrest() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791014', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791021', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791038', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791045', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791052', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791069', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791076', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791083', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791090', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891867910106', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891867910113', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891867910120', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891867910137', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891867910144', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891806791151', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000367', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000374', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000381', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000398', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000404', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000411', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000428', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000435', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000442', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000459', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000466', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000473', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000497', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant32().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000503', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant33().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000510', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant34().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000527', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant35().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000534', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant36().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000541', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant37().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000558', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant38().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000640', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant47().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000657', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant48().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000695', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant52().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000732', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant56().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000749', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant57().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000978', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant60().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000985', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant61().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000992', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant62().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001067', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant69().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001074', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant70().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001081', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant71().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001098', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant72().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001104', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant73().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001111', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant74().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001128', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant75().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001135', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant76().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001142', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant77().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001159', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant78().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005942', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant79().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005959', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant80().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005966', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant81().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005973', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant82().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005980', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant83().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005997', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant84().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006000', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant85().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006017', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant86().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006024', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant87().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006864', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant88().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006871', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant89().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006888', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant90().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006895', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant91().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006901', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant92().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007533', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant93().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007540', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant94().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007557', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant95().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007564', ItemModule.CreateItemSkirtSapporoCrest(), Format(VariantModule.CreateItemSkirtSapporoCrestVariant96().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000794', ItemModule.CreateItemSkirtSapporoCrest(), '1', '', '32');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTwitchUnisexChroma() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610011', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610028', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610035', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610042', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610059', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610066', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610073', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610080', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610097', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610103', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant10().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610110', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant11().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610127', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant12().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702610134', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant13().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000763', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant14().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000770', ItemModule.CreateItemTwitchUnisexChroma(), Format(VariantModule.CreateItemTwitchUnisexChromaVariant15().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTshirtLotOpal() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000800', ItemModule.CreateItemTshirtLotOpal(), '2', '', 'JO');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710710019', ItemModule.CreateItemTshirtLotOpal(), Format(VariantModule.CreateItemTshirtLotOpalVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710710026', ItemModule.CreateItemTshirtLotOpal(), Format(VariantModule.CreateItemTshirtLotOpalVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710710033', ItemModule.CreateItemTshirtLotOpal(), Format(VariantModule.CreateItemTshirtLotOpalVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710710040', ItemModule.CreateItemTshirtLotOpal(), Format(VariantModule.CreateItemTshirtLotOpalVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtZenith10() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000817', ItemModule.CreateItemSkirtZenith10(), Format(VariantModule.CreateItemSkirtZenith10Variant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000824', ItemModule.CreateItemSkirtZenith10(), Format(VariantModule.CreateItemSkirtZenith10Variant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000831', ItemModule.CreateItemSkirtZenith10(), Format(VariantModule.CreateItemSkirtZenith10Variant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000848', ItemModule.CreateItemSkirtZenith10(), Format(VariantModule.CreateItemSkirtZenith10Variant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000000855', ItemModule.CreateItemSkirtZenith10(), Format(VariantModule.CreateItemSkirtZenith10Variant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtModernFitKentMytikas() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001166', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001173', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001180', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001197', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001203', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001210', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001227', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001234', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001241', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001258', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001265', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001272', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001289', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001296', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001302', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001319', ItemModule.CreateItemShirtModernFitKentMytikas(), Format(VariantModule.CreateItemShirtModernFitKentMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemHatZenith() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);

        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001326', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001333', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001340', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001357', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001364', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001371', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001388', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001395', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001401', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001418', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001425', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001432', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001449', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001456', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001463', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001470', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001487', ItemModule.CreateItemHatZenith(), Format(VariantModule.CreateItemHatZenithVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPantSlimRift() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001746', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001753', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001760', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001777', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001784', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001791', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001807', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001814', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001821', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001838', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001845', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001852', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001869', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001876', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001883', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001890', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001906', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001913', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001920', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001937', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001944', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001951', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001968', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001975', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001982', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001999', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002002', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002019', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002026', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002033', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002040', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002057', ItemModule.CreateItemPantsSlimRift(), Format(VariantModule.CreateItemPantsSlimRiftVariant32().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPantPerfectSlim() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007793', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007809', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007816', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007823', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007830', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007847', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007854', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007861', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007878', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007885', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007892', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007908', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007915', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007922', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008165', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008172', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008189', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008196', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008202', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008219', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008226', ItemModule.CreateItemPantPerfectSlimQuasar(), Format(VariantModule.CreateItemPantPerfectSlimQuasarVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJeggingsSlimFit() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007939', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007946', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007953', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007960', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007977', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007984', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007991', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008004', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008011', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008028', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008035', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008042', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008059', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008066', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008073', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008080', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008097', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008103', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008110', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008127', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008134', ItemModule.CreateItemJeggingsSlimFitEnigma(), Format(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtAlina() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006291', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006307', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006314', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006321', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006338', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006345', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006352', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006918', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006925', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006932', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006949', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006956', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006963', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006970', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006987', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000006994', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007007', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007014', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007021', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007038', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007045', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007052', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007069', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007076', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant32().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007083', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant33().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007090', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant34().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007106', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant35().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007113', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant36().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007120', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant37().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007137', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant38().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007144', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant39().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007151', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant40().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007168', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant41().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007175', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant42().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007182', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant43().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007199', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant44().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007205', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant45().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007212', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant46().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007229', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant47().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007236', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant48().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007243', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant49().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007250', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant50().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007267', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant51().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007274', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant52().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007281', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant53().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007298', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant54().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000007304', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant55().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510015', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510022', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510039', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510046', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510053', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510060', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510077', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510084', ItemModule.CreateItemSkirtAlinaMirage(), Format(VariantModule.CreateItemSkirtAlinaMirageVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtPegg() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810017', ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810024', ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810031', ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810048', ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810055', ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810062', ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810079', ItemModule.CreateItemSkirtPeggNebula(), Format(VariantModule.CreateItemSkirtPeggNebulaVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirtPetra() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008394', ItemModule.CreateItemSkirtPetraZenith(), Format(VariantModule.CreateItemSkirtPetraZenithVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008424', ItemModule.CreateItemSkirtPetraZenith(), Format(VariantModule.CreateItemSkirtPetraZenithVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008516', ItemModule.CreateItemSkirtPetraZenith(), Format(VariantModule.CreateItemSkirtPetraZenithVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008523', ItemModule.CreateItemSkirtPetraZenith(), Format(VariantModule.CreateItemSkirtPetraZenithVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008530', ItemModule.CreateItemSkirtPetraZenith(), Format(VariantModule.CreateItemSkirtPetraZenithVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008561', ItemModule.CreateItemSkirtPetraZenith(), Format(VariantModule.CreateItemSkirtPetraZenithVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008578', ItemModule.CreateItemSkirtPetraZenith(), Format(VariantModule.CreateItemSkirtPetraZenithVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008615', ItemModule.CreateItemSkirtPetraZenith(), Format(VariantModule.CreateItemSkirtPetraZenithVariant33().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlousePeru() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702910012', ItemModule.CreateItemBlousePeruVerve(), Format(VariantModule.CreateItemBlousePeruVerveVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702910029', ItemModule.CreateItemBlousePeruVerve(), Format(VariantModule.CreateItemBlousePeruVerveVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702910036', ItemModule.CreateItemBlousePeruVerve(), Format(VariantModule.CreateItemBlousePeruVerveVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702910043', ItemModule.CreateItemBlousePeruVerve(), Format(VariantModule.CreateItemBlousePeruVerveVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlousePeggy() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810086', ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810093', ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810109', ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810116', ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810123', ItemModule.CreateItemBlousePeggyNebula(), Format(VariantModule.CreateItemBlousePeggyNebulaVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPant() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010016', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010023', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010030', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010047', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010054', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010061', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010078', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010085', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010092', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010108', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010115', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010122', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010139', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010146', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010153', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010160', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010177', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010184', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010191', ItemModule.CreateItemPantQuasar(), Format(VariantModule.CreateItemPantQuasarVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCaroline() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880881410013', ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880881410020', ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880881410037', ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880881410044', ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880881410051', ItemModule.CreateItemCarolinePulse(), Format(VariantModule.CreateItemCarolinePulseVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJeansPantheon2() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700910014', ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700910021', ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700910038', ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700910045', ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700910052', ItemModule.CreateItemJeansPantheon2(), Format(VariantModule.CreateItemJeansPantheon2Variant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPantBrenda() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751017', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751024', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751031', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751048', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751055', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751062', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751079', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751086', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751093', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751109', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751116', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751123', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751130', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751147', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751154', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751161', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751178', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751185', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751192', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751208', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751215', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751222', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751239', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751246', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751253', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751260', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751277', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751284', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751291', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751307', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751314', ItemModule.CreateItemPantBrendaPulse2(), Format(VariantModule.CreateItemPantBrendaPulse2Variant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShortsBermudaCapri() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810130', ItemModule.CreateItemShortsBermudaCapriDream(), Format(VariantModule.CreateItemShortsBermudaCapriDreamVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810147', ItemModule.CreateItemShortsBermudaCapriDream(), Format(VariantModule.CreateItemShortsBermudaCapriDreamVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810154', ItemModule.CreateItemShortsBermudaCapriDream(), Format(VariantModule.CreateItemShortsBermudaCapriDreamVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810161', ItemModule.CreateItemShortsBermudaCapriDream(), Format(VariantModule.CreateItemShortsBermudaCapriDreamVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPulloverZena() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '960700191010', ItemModule.CreateSweatshirtVortex(), '1', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '960700191027', ItemModule.CreateSweatshirtVortex(), '2', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '960700191034', ItemModule.CreateSweatshirtVortex(), '3', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '960700191041', ItemModule.CreateSweatshirtVortex(), '4', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '960700191058', ItemModule.CreateSweatshirtVortex(), '5', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '960700191065', ItemModule.CreateSweatshirtVortex(), '6', UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTshirtShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710096', ItemModule.CreateItemTshirtShirtRift(), Format(VariantModule.CreateItemTshirtShirtRiftVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710102', ItemModule.CreateItemTshirtShirtRift(), Format(VariantModule.CreateItemTshirtShirtRiftVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710119', ItemModule.CreateItemTshirtShirtRift(), Format(VariantModule.CreateItemTshirtShirtRiftVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710126', ItemModule.CreateItemTshirtShirtRift(), Format(VariantModule.CreateItemTshirtShirtRiftVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLongtop() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210077', ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210084', ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210091', ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210107', ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210114', ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210121', ItemModule.CreateItemLongtopRhapsody(), Format(VariantModule.CreateItemLongtopRhapsodyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemVest() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110017', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110024', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110031', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110048', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110055', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110062', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110079', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110086', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110093', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110109', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110116', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110123', ItemModule.CreateItemVestRadiant(), Format(VariantModule.CreateItemVestRadiantVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJacket() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703210012', ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703210029', ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703210036', ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703210043', ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703210050', ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703210067', ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703210074', ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703210081', ItemModule.CreateItemJacketNoir(), Format(VariantModule.CreateItemJacketNoirVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlazerVortex() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751321', ItemModule.CreateItemBlazerVortex(), Format(VariantModule.CreateItemBlazerVortexVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751338', ItemModule.CreateItemBlazerVortex(), Format(VariantModule.CreateItemBlazerVortexVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751345', ItemModule.CreateItemBlazerVortex(), Format(VariantModule.CreateItemBlazerVortexVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812751352', ItemModule.CreateItemBlazerVortex(), Format(VariantModule.CreateItemBlazerVortexVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlazerPeggy() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710510053', ItemModule.CreateItemBlazerPeggyEpic(), Format(VariantModule.CreateItemBlazerPeggyEpicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710510060', ItemModule.CreateItemBlazerPeggyEpic(), Format(VariantModule.CreateItemBlazerPeggyEpicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710510077', ItemModule.CreateItemBlazerPeggyEpic(), Format(VariantModule.CreateItemBlazerPeggyEpicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710510084', ItemModule.CreateItemBlazerPeggyEpic(), Format(VariantModule.CreateItemBlazerPeggyEpicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJacketFurEdge() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702510014', ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702510021', ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702510038', ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702510045', ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702510052', ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702510069', ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702510076', ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702510083', ItemModule.CreateItemJacketFurEdgeOdyssey(), Format(VariantModule.CreateItemJacketFurEdgeOdysseyVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDressWithoutSleeves() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702810015', ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702810022', ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702810039', ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702810046', ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702810053', ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702810060', ItemModule.CreateItemDressWithoutSleevesObsidian(), Format(VariantModule.CreateItemDressWithoutSleevesObsidianVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDress() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410016', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410023', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410030', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410047', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410054', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410061', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410078', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410085', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410092', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410108', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410115', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410122', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410139', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410146', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410153', ItemModule.CreateItemDressWhimsy(), Format(VariantModule.CreateItemDressWhimsyVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCostume() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710133', ItemModule.CreateItemCostumeRift(), Format(VariantModule.CreateItemCostumeRiftVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710140', ItemModule.CreateItemCostumeRift(), Format(VariantModule.CreateItemCostumeRiftVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710157', ItemModule.CreateItemCostumeRift(), Format(VariantModule.CreateItemCostumeRiftVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710164', ItemModule.CreateItemCostumeRift(), Format(VariantModule.CreateItemCostumeRiftVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCostumeEpic() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710510091', ItemModule.CreateItemCostumeEpic(), Format(VariantModule.CreateItemCostumeEpicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710510107', ItemModule.CreateItemCostumeEpic(), Format(VariantModule.CreateItemCostumeEpicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710510114', ItemModule.CreateItemCostumeEpic(), Format(VariantModule.CreateItemCostumeEpicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400710510121', ItemModule.CreateItemCostumeEpic(), Format(VariantModule.CreateItemCostumeEpicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSetPeggy() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810178', ItemModule.CreateItemSetPeggyNebula(), Format(VariantModule.CreateItemSetPeggyNebulaVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810185', ItemModule.CreateItemSetPeggyNebula(), Format(VariantModule.CreateItemSetPeggyNebulaVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810192', ItemModule.CreateItemSetPeggyNebula(), Format(VariantModule.CreateItemSetPeggyNebulaVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810208', ItemModule.CreateItemSetPeggyNebula(), Format(VariantModule.CreateItemSetPeggyNebulaVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCostumeElegance() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510091', ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510107', ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510114', ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510121', ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510138', ItemModule.CreateItemCostumeEleganceMirage(), Format(VariantModule.CreateItemCostumeEleganceMirageVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSwimsuit() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191012', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191029', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191036', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191043', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191050', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191067', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191074', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191081', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191098', ItemModule.CreateItemSwimsuitOutdoor(), Format(VariantModule.CreateItemSwimsuitOutdoorVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSwimsuitRift() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710171', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710188', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710195', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710201', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710218', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710225', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710232', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710249', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710256', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710263', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710270', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710287', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710294', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710300', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700710317', ItemModule.CreateItemSwimsuitRift(), Format(VariantModule.CreateItemSwimsuitRiftVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBody() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110015', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110022', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110039', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110046', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110053', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110060', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110077', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110084', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110091', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110107', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110114', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110121', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110138', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110145', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110152', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110169', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110176', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110183', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110190', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110206', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110213', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110220', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110237', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110244', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110251', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110268', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110275', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110282', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110299', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110305', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703110312', ItemModule.CreateItemBodyZest(), Format(VariantModule.CreateItemBodyZestVariant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemWalkie() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701610012', ItemModule.CreateItemWalkiePetal(), Format(VariantModule.CreateItemWalkiePetalVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701610029', ItemModule.CreateItemWalkiePetal(), Format(VariantModule.CreateItemWalkiePetalVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701610036', ItemModule.CreateItemWalkiePetal(), Format(VariantModule.CreateItemWalkiePetalVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBag() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210213', ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210220', ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210237', ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210244', ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210299', ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210305', ItemModule.CreateItemBagRhapsody(), Format(VariantModule.CreateItemBagRhapsodyVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemStableSilverRing() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510016', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510023', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510030', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510047', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510054', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510061', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510078', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510085', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510092', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510108', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700510115', ItemModule.CreateItemStableSilverRingElysium(), Format(VariantModule.CreateItemStableSilverRingElysiumVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemRing() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810215', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810222', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810239', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810246', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810253', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810260', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810277', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810284', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810291', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810307', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810314', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810321', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810338', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810345', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810352', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810369', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810376', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810383', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810390', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810406', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810413', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810420', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810437', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810444', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810451', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810468', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810475', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810482', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700810499', ItemModule.CreateItemRingDream(), Format(VariantModule.CreateItemRingDreamVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemWomensShoes() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510145', ItemModule.CreateItemWomensShoesEleganceMirage(), Format(VariantModule.CreateItemWomensShoesEleganceMirageVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510152', ItemModule.CreateItemWomensShoesEleganceMirage(), Format(VariantModule.CreateItemWomensShoesEleganceMirageVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701510169', ItemModule.CreateItemWomensShoesEleganceMirage(), Format(VariantModule.CreateItemWomensShoesEleganceMirageVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtPatterned() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002866', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002873', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002880', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002897', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002903', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002910', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002927', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002934', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002941', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002958', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002965', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002972', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002989', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002996', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003009', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003016', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003023', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003030', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003047', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003054', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003061', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003078', ItemModule.CreateItemShirtPatternedMytikas(), Format(VariantModule.CreateItemShirtPatternedMytikasVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003085', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003092', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003108', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003115', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003122', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003139', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003146', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003153', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003160', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003177', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003184', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003191', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003207', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003214', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003221', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003238', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003245', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003252', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003269', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003276', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003283', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003290', ItemModule.CreateItemShirtMytikas(), Format(VariantModule.CreateItemShirtMytikasVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtPatternedRetro() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003306', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003313', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003320', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003337', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003344', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003351', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003368', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003375', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003382', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003399', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003405', ItemModule.CreateItemShirtPatternedRetroMytikas(), Format(VariantModule.CreateItemShirtPatternedRetroMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtStretch() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003412', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003429', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003436', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003443', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003450', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003467', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003474', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003481', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003498', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003504', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003511', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003528', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003535', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003542', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003559', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003566', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003573', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003580', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003597', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003603', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003610', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003627', ItemModule.CreateItemShirtStretchMytikas(), Format(VariantModule.CreateItemShirtStretchMytikasVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtFinePattern() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003634', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003641', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003658', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003665', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003672', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003689', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003696', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003702', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003719', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003726', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003733', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003740', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003757', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003764', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003771', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003788', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003795', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003801', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003818', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant19().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003825', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant20().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003832', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant21().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003849', ItemModule.CreateItemShirtFinePatternMytikas(), Format(VariantModule.CreateItemShirtFinePatternMytikasVariant22().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPumps() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002422', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002439', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002446', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002453', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002460', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002477', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002484', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002491', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002507', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002514', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant10().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002521', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant11().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002538', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant12().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002545', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant13().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002552', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant14().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002569', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant15().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002576', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant16().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002583', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant17().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002590', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant18().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002606', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant19().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002613', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant20().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002620', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant21().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002637', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant22().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002644', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant23().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002651', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant24().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002668', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant25().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002675', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant26().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002682', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant27().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002699', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant28().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002705', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant29().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002712', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant30().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002729', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant31().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002736', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant32().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002743', ItemModule.CreateItemPumpsStellar(), Format(VariantModule.CreateItemPumpsStellarVariant33().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemMensSuitSimon() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004297', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004303', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004310', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004327', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004334', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004341', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004358', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004365', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004372', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004389', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004396', ItemModule.CreateItemMensSuitSimonZephyr(), Format(VariantModule.CreateItemMensSuitSimonZephyrVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPulloverDidrick() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004143', ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004150', ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004167', ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004174', ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004181', ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004198', ItemModule.CreateItemPulloverDidrickZeohyr(), Format(VariantModule.CreateItemPulloverDidrickZeohyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemMensSuitFlint() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004402', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004419', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004426', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004433', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004440', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004457', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004464', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004471', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004488', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004495', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004501', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004570', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004587', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004594', ItemModule.CreateItemMensSuitFlintZephyr(), Format(VariantModule.CreateItemMensSuitFlintZephyrVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemCardiganDwayne() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004846', ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004853', ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004860', ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004877', ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004884', ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004891', ItemModule.CreateItemCardiganDwayneZephyr(), Format(VariantModule.CreateItemCardiganDwayneZephyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtElvio() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004068', ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004075', ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004082', ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004099', ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004105', ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004112', ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004129', ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004136', ItemModule.CreateItemShirtElvioZephyr(), Format(VariantModule.CreateItemShirtElvioZephyrVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlackLineBusinessShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004013', ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004020', ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004037', ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004044', ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004051', ItemModule.CreateItemShirtBlackLineBusinessZephyr(), Format(VariantModule.CreateItemShirtBlackLineBusinessZephyrVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlouseCarmen() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004518', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004525', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004532', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004549', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004556', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004563', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004600', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004617', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004624', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004631', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004648', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004655', ItemModule.CreateItemBlouseCarmenHarmonic(), Format(VariantModule.CreateItemBlouseCarmenHarmonicVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemMenRugbySocks() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005140', ItemModule.CreateItemMenRugbySocksVelour(), Format(VariantModule.CreateItemMenRugbySocksVelourVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005157', ItemModule.CreateItemMenRugbySocksVelour(), Format(VariantModule.CreateItemMenRugbySocksVelourVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005164', ItemModule.CreateItemMenRugbySocksVelour(), Format(VariantModule.CreateItemMenRugbySocksVelourVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPocketSquare() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005171', ItemModule.CreateItemPocketSquareEon(), Format(VariantModule.CreateItemPocketSquareEonVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlackLeatherShoe() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004204', ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004211', ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004228', ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004235', ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004242', ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004259', ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004266', ItemModule.CreateItemBlackLeatherShoeCrystal(), Format(VariantModule.CreateItemBlackLeatherShoeCrystalVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemNecktieSlim() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004273', ItemModule.CreateItemNecktieSlimMytikas(), Format(VariantModule.CreateItemNecktieSlimMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004280', ItemModule.CreateItemNecktieSlimMytikas(), Format(VariantModule.CreateItemNecktieSlimMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003856', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003863', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003870', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003887', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003894', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003900', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003917', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003924', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003931', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003948', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003955', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003962', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003979', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003986', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000003993', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004006', ItemModule.CreateItemShirtShirtMytikas(), Format(VariantModule.CreateItemShirtShirtMytikasVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtFinePatternParen() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005065', ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005072', ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005089', ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005096', ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005102', ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005119', ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005126', ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005133', ItemModule.CreateItemShirtFinePatternParenMytikas(), Format(VariantModule.CreateItemShirtFinePatternParenMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtBlueCollar() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004983', ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004990', ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005003', ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005010', ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005027', ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005034', ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005041', ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000005058', ItemModule.CreateItemShirtBlueCollarMytikas(), Format(VariantModule.CreateItemShirtBlueCollarMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtSuperSlim() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004907', ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004914', ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004921', ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004938', ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004945', ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004952', ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004969', ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004976', ItemModule.CreateItemShirtSuperSlimMytikas(), Format(VariantModule.CreateItemShirtSuperSlimMytikasVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSoftSocks() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004662', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004679', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004686', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004693', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004709', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004716', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004723', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004730', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004747', ItemModule.CreateItemSoftSocksNova(), Format(VariantModule.CreateItemSoftSocksNovaVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSportQuarter() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004754', ItemModule.CreateItemSportQuarterNova(), Format(VariantModule.CreateItemSportQuarterNovaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004761', ItemModule.CreateItemSportQuarterNova(), Format(VariantModule.CreateItemSportQuarterNovaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004778', ItemModule.CreateItemSportQuarterNova(), Format(VariantModule.CreateItemSportQuarterNovaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSportQuarter3Pair() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004785', ItemModule.CreateItemSportQuarter3PairNova(), Format(VariantModule.CreateItemSportQuarter3PairNovaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004792', ItemModule.CreateItemSportQuarter3PairNova(), Format(VariantModule.CreateItemSportQuarter3PairNovaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004808', ItemModule.CreateItemSportQuarter3PairNova(), Format(VariantModule.CreateItemSportQuarter3PairNovaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSportSocks() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004815', ItemModule.CreateItemSportSocksNova(), Format(VariantModule.CreateItemSportSocksNovaVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004822', ItemModule.CreateItemSportSocksNova(), Format(VariantModule.CreateItemSportSocksNovaVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000004839', ItemModule.CreateItemSportSocksNova(), Format(VariantModule.CreateItemSportSocksNovaVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDressMerle() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002750', ItemModule.CreateItemDressMerleMystique(), Format(VariantModule.CreateItemDressMerleMystiqueVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002767', ItemModule.CreateItemDressMerleMystique(), Format(VariantModule.CreateItemDressMerleMystiqueVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002774', ItemModule.CreateItemDressMerleMystique(), Format(VariantModule.CreateItemDressMerleMystiqueVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002781', ItemModule.CreateItemDressMerleMystique(), Format(VariantModule.CreateItemDressMerleMystiqueVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemFootballShoe() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210336', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210343', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210350', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210367', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210374', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210381', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210398', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210404', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210411', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210428', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant10().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210435', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant11().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210442', ItemModule.CreateItemFootballShoeRhapsody(), Format(VariantModule.CreateItemFootballShoeRhapsodyVariant12().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTreckingShoe() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110130', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110147', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110154', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110161', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110178', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110185', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110192', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110208', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110215', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110222', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant10().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110239', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant11().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110246', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant12().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110253', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant13().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110260', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant14().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110277', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant15().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110284', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant16().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110291', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant17().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110307', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant18().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110314', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant19().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110321', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant20().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110338', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant21().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110345', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant22().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110352', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant23().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110369', ItemModule.CreateItemTreckingShoeRadiant(), Format(VariantModule.CreateItemTreckingShoeRadiantVariant24().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShoeBernd() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110376', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110383', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110390', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant3().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110406', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110413', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110420', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant6().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110437', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant7().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110444', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant8().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110451', ItemModule.CreateItemShoeBerndRadiant(), Format(VariantModule.CreateItemShoeBerndRadiantVariant9().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemShirtKouture() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010010', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010027', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010034', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010041', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010058', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010065', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010072', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010089', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010096', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701010102', ItemModule.CreateItemShirtKouture(), Format(VariantModule.CreateItemShirtKoutureVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPantCipher() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880811610017', ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880811610024', ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880811610031', ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880811610048', ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880811610055', ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880811610062', ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880811610079', ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880811610086', ItemModule.CreateItemPantCipher(), Format(VariantModule.CreateItemPantCipherVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemFivePocketPant() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110162', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110179', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110186', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110193', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110209', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110216', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110223', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110230', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110247', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110254', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110261', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110278', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110285', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant13().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110292', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant14().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110308', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant15().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110315', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant16().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110322', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant17().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700110339', ItemModule.CreateItemFivePocketPantZenith(), Format(VariantModule.CreateItemFivePocketPantZenithVariant18().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDungarees() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702210013', ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702210020', ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702210037', ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702210044', ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702210051', ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702210068', ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702210075', ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702210082', ItemModule.CreateItemDungareesEcho(), Format(VariantModule.CreateItemDungareesEchoVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemDunagreess() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110016', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110023', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110030', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110047', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110054', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110061', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110078', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110085', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110092', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110108', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110115', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110122', ItemModule.CreateItemDunagreesMosaic(), Format(VariantModule.CreateItemDunagreesMosaicVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemJeans() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008233', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant23().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008240', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant24().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008257', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant25().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008264', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant26().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008271', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant27().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008288', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant28().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008295', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant29().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008301', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant30().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008318', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant31().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008325', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant32().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008332', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant33().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008349', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant34().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008356', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant35().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008363', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant36().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000008370', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant37().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310019', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310026', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310033', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310040', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310057', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310064', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310071', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310088', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310095', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310101', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400703310118', ItemModule.CreateItemJeansVivid(), Format(VariantModule.CreateItemJeansVividVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLeeNevadal() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710018', ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710025', ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710032', ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710049', ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710056', ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710063', ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710070', ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710087', ItemModule.CreateItemLeeNevadalVanguard(), Format(VariantModule.CreateItemLeeNevadalVanguardVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLeePhoenix() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710094', ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710100', ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710117', ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710124', ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710131', ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710148', ItemModule.CreateItemLeePhoenixVanguard(), Format(VariantModule.CreateItemLeePhoenixVanguardVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLeeBrooklyn() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710155', ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710162', ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710179', ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710186', ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710193', ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710209', ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710216', ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710223', ItemModule.CreateItemLeeBrooklynVanguard(), Format(VariantModule.CreateItemLeeBrooklynVanguardVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemLeeArizona() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710230', ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710247', ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710254', ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710261', ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710278', ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702710285', ItemModule.CreateItemLeeArizonaVanguard(), Format(VariantModule.CreateItemLeeArizonaVanguardVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemWorkJacket() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110139', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110146', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110153', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110160', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110177', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110184', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110191', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110207', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110214', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110221', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110238', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702110245', ItemModule.CreateItemWorkJacketMosaic(), Format(VariantModule.CreateItemWorkJacketMosaicVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPullover() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881017', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881024', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881031', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881048', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881055', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881062', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881079', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881086', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881093', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881109', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881116', ItemModule.CreateItemPulloverEthereal(), Format(VariantModule.CreateItemPulloverEtherealVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSweatshirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881123', ItemModule.CreateItemSweatshirtEthereal(), Format(VariantModule.CreateItemSweatshirtEtherealVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881130', ItemModule.CreateItemSweatshirtEthereal(), Format(VariantModule.CreateItemSweatshirtEtherealVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881147', ItemModule.CreateItemSweatshirtEthereal(), Format(VariantModule.CreateItemSweatshirtEtherealVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '891812881154', ItemModule.CreateItemSweatshirtEthereal(), Format(VariantModule.CreateItemSweatshirtEtherealVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTShirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210459', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210466', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210473', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210480', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210497', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210503', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210510', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210527', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400700210534', ItemModule.CreateItemTShirtRhapsody(), Format(VariantModule.CreateItemTShirtRhapsodyVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemBlouson() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110468', ItemModule.CreateItemBlousonRadiant(), Format(VariantModule.CreateItemBlousonRadiantVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110475', ItemModule.CreateItemBlousonRadiant(), Format(VariantModule.CreateItemBlousonRadiantVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400701110482', ItemModule.CreateItemBlousonRadiant(), Format(VariantModule.CreateItemBlousonRadiantVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemVestOutdoor() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010207', ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010214', ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010221', ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010238', ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010245', ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010252', ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010269', ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400804010276', ItemModule.CreateItemVestOutdoor(), Format(VariantModule.CreateItemVestOutdoorVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemWildbockJanker() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410017', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410024', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410031', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410048', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410055', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410062', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410079', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410086', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410093', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410109', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400702410116', ItemModule.CreateItemWildbockJankerNexus(), Format(VariantModule.CreateItemWildbockJankerNexusVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSaccoJanker() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410160', ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410177', ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410184', ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410191', ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410207', ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '540700410214', ItemModule.CreateItemSaccoJankerWhimsy(), Format(VariantModule.CreateItemSaccoJankerWhimsyVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemHandShoeParis() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400720100015', ItemModule.CreateItemHandShoeParisSynergy(), Format(VariantModule.CreateItemHandShoeParisSynergyVariant1().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400720100022', ItemModule.CreateItemHandShoeParisSynergy(), Format(VariantModule.CreateItemHandShoeParisSynergyVariant2().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400720100039', ItemModule.CreateItemHandShoeParisSynergy(), Format(VariantModule.CreateItemHandShoeParisSynergyVariant4().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '400720100046', ItemModule.CreateItemHandShoeParisSynergy(), Format(VariantModule.CreateItemHandShoeParisSynergyVariant5().Code), UnitOfMeasureModule.CreatePairUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemTieScarf() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813191004', ItemModule.CreateItemTieScarf(), Format(VariantModule.CreateItemTieScarfVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '880813190111', ItemModule.CreateItemTieScarf(), Format(VariantModule.CreateItemTieScarfVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkiJacket() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002064', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002071', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002088', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002095', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002101', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002118', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002125', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002132', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002149', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002156', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002163', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002170', ItemModule.CreateItemSkiJacketNouveau(), Format(VariantModule.CreateItemSkiJacketNouveauVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkiPant() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002187', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002194', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002200', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002217', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002224', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002231', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002248', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002255', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002262', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002279', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002286', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002293', ItemModule.CreateItemSkiPantNouveau(), Format(VariantModule.CreateItemSkiPantNouveauVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkiKombi() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002309', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002316', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002323', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002330', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002347', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002354', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002361', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002378', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant8().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002385', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant9().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002392', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant10().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002408', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant11().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000002415', ItemModule.CreateItemSkiKombiNouveau(), Format(VariantModule.CreateItemSkiKombiNouveauVariant12().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemHatStellar() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001494', ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001500', ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001517', ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001524', ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001531', ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001548', ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001555', ItemModule.CreateItemHatStellar(), Format(VariantModule.CreateItemHatStellarVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemSkirt() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001586', ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001593', ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001609', ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001616', ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant4().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001623', ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant5().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001630', ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant6().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001647', ItemModule.CreateItemSkirtPulse(), Format(VariantModule.CreateItemSkirtPulseVariant7().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTINsForItemPulloverLogoFront() GTINList: List of [Code[50]]
    var
        ReferenceType: Enum "Item Reference Type";
    begin
        ReferenceType := ReferenceType::"BET FN GTIN";

        Clear(ItemReferenceGlobal);
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001654', ItemModule.CreateItemPulloverLogoFrontZenith(), Format(VariantModule.CreateItemPulloverLogoFrontZenithVariant1().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001661', ItemModule.CreateItemPulloverLogoFrontZenith(), Format(VariantModule.CreateItemPulloverLogoFrontZenithVariant2().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
        CreateGTIN(ItemReferenceGlobal, ReferenceType, '200000001678', ItemModule.CreateItemPulloverLogoFrontZenith(), Format(VariantModule.CreateItemPulloverLogoFrontZenithVariant3().Code), UnitOfMeasureModule.CreatePieceUnitOfMeasure(), '');
        GTINList.Add(ItemReferenceGlobal."Reference No.");
    end;

    procedure CreateGTIN(var ItemReference: Record "Item Reference"; ReferenceType: Enum "Item Reference Type"; ReferenceNo: Code[20];
                                                                                            ItemNo: Code[20];
                                                                                            VariantCode: Code[10];
                                                                                            UnitOfMessure: Code[10];
                                                                                            Description: Text[100])
    var
        ItemVariant: Record "Item Variant";
        GTINMustBeGivenErr: Label 'The GTIN must be given to create a GTIN record.';

    begin
        if ItemReference.Get(ItemNo, VariantCode, UnitOfMessure, ReferenceType, '', ReferenceNo) then
            exit; // already exists

        if ReferenceNo = '' then
            Error(GTINMustBeGivenErr);

        if ItemVariant.Get(ItemNo, VariantCode) then // must exist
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
}